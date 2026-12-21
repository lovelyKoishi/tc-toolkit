/* codegen/codegen.cc - `sema::Hir` -> LLVM IR (interface in codegen.hh).
 *
 * Emission logic, block/instruction naming, alloca placement and the on-demand
 * function order are all observable in the object bytes: keep them stable.
 */
#include "codegen.hh"

#include <algorithm>
#include <cassert>
#include <functional>
#include <set>
#include <utility>

#include "../sema/builtins.hh"
#include "asm_x64.hh"
#include "host_features.hh"
#include "passes/pass_manager.hh"

namespace simplexc {
namespace codegen {
namespace {

/* The one global declared by the stdlib prefix (`var global_seed = Seed 1`);
 * it is created on first reference, see `Program::make_globals`. */
bool is_prefix_global(const std::string &n) { return n == "global_seed"; }

/* 1970-01-01 as FILETIME (100ns units), for `get_time`. */
constexpr uint64_t kFileTimeUnix = 116444736000000000ull;
constexpr uint64_t kNsPerMs = 1000000ull;

/* xorshift multiplier from the prefix: the source writes 15 hex digits, not the
 * textbook `0x2545F4914F6CDD1D`, and the two are distinguishable. */
constexpr uint64_t kSeedMul = 0x2545F4914F6CDD1ull;

/* `HBuiltin` ids (append only). `Call.callee.index` is an int, so these are int
 * constants usable as switch case labels. */
constexpr int kBuiltinLoad = static_cast<int>(sema::HBuiltin::Load);
constexpr int kBuiltinStore = static_cast<int>(sema::HBuiltin::Store);
constexpr int kBuiltinRawCast = static_cast<int>(sema::HBuiltin::RawCast);
constexpr int kBuiltinAsr = static_cast<int>(sema::HBuiltin::Asr);
constexpr int kBuiltinClz = static_cast<int>(sema::HBuiltin::Clz);
constexpr int kBuiltinCtz = static_cast<int>(sema::HBuiltin::Ctz);
constexpr int kBuiltinRor = static_cast<int>(sema::HBuiltin::Ror);
constexpr int kBuiltinRol = static_cast<int>(sema::HBuiltin::Rol);
constexpr int kBuiltinMin = static_cast<int>(sema::HBuiltin::Min);
constexpr int kBuiltinMax = static_cast<int>(sema::HBuiltin::Max);
constexpr int kBuiltinArray = static_cast<int>(sema::HBuiltin::Array);
constexpr int kBuiltinRandom = static_cast<int>(sema::HBuiltin::Random);
constexpr int kBuiltinLen = static_cast<int>(sema::HBuiltin::Len);
constexpr int kBuiltinMs = static_cast<int>(sema::HBuiltin::Ms);
constexpr int kBuiltinModsMmioWrite =
    static_cast<int>(sema::HBuiltin::ModsMmioWrite);
constexpr int kBuiltinModsMmioRead =
    static_cast<int>(sema::HBuiltin::ModsMmioRead);

/* Node kind names for error text, one per `HKind`. */
const char *hkind_name(sema::HKind k) {
  switch (k) {
  case sema::HKind::Const:
    return "Const";
  case sema::HKind::StrLit:
    return "StrLit";
  case sema::HKind::Local:
    return "Local";
  case sema::HKind::Global:
    return "Global";
  case sema::HKind::Capture:
    return "Capture";
  case sema::HKind::Unary:
    return "Unary";
  case sema::HKind::Binary:
    return "Binary";
  case sema::HKind::Cond:
    return "Cond";
  case sema::HKind::Call:
    return "Call";
  case sema::HKind::Member:
    return "Member";
  case sema::HKind::Index:
    return "Index";
  case sema::HKind::Cast:
    return "Cast";
  case sema::HKind::ArrayLit:
    return "ArrayLit";
  case sema::HKind::CompositeLit:
    return "CompositeLit";
  case sema::HKind::Template:
    return "Template";
  case sema::HKind::Block:
    return "Block";
  case sema::HKind::VarDecl:
    return "VarDecl";
  case sema::HKind::Assign:
    return "Assign";
  case sema::HKind::ExprStmt:
    return "ExprStmt";
  case sema::HKind::If:
    return "If";
  case sema::HKind::While:
    return "While";
  case sema::HKind::Switch:
    return "Switch";
  case sema::HKind::Break:
    return "Break";
  case sema::HKind::Return:
    return "Return";
  case sema::HKind::Asm:
    return "Asm";
  }
  return "?";
}

LLVMIntPredicate cmp_pred(sema::HBinOp op, bool sgn) {
  switch (op) {
  case sema::HBinOp::Eq:
    return LLVMIntEQ;
  case sema::HBinOp::Ne:
    return LLVMIntNE;
  case sema::HBinOp::Lt:
    return sgn ? LLVMIntSLT : LLVMIntULT;
  case sema::HBinOp::Le:
    return sgn ? LLVMIntSLE : LLVMIntULE;
  case sema::HBinOp::Gt:
    return sgn ? LLVMIntSGT : LLVMIntUGT;
  case sema::HBinOp::Ge:
    return sgn ? LLVMIntSGE : LLVMIntUGE;
  default:
    break;
  }
  return LLVMIntEQ; /* StrEq/StrNe and arithmetic ops take other paths in `e_binary` */
}

/* Operator spelling, for the arithmetic family only. */
const char *arith_op_name(sema::HBinOp op) {
  switch (op) {
  case sema::HBinOp::Add:
    return "+";
  case sema::HBinOp::Sub:
    return "-";
  case sema::HBinOp::Mul:
    return "*";
  case sema::HBinOp::Div:
    return "/";
  case sema::HBinOp::Rem:
    return "%";
  case sema::HBinOp::BitAnd:
    return "&";
  case sema::HBinOp::BitOr:
    return "|";
  case sema::HBinOp::BitXor:
    return "^";
  case sema::HBinOp::Shl:
    return "<<";
  case sema::HBinOp::Shr:
    return ">>";
  default:
    break;
  }
  return "";
}

/* Name of the callee when a template segment is a direct call by name, else
 * nullptr; used by `template_expr` to emulate the reference's one-frame-per-def. */
const std::string *callee_name_of(const sema::Hir &hir, const sema::HNode &n) {
  if (n.kind != sema::HKind::Call || n.callee.kind != sema::HCalleeKind::Func)
    return nullptr;
  if (n.callee.index < 0 ||
      n.callee.index >= static_cast<int>(hir.funcs.size()))
    return nullptr;
  return &hir.funcs[static_cast<std::size_t>(n.callee.index)].name;
}

} // namespace

/* Module skeleton. */

/* Base context: `cur_fn()` must be valid before the first function starts (global
 * initializers read it). It has no builder or builder scope; `finish_function`
 * refuses to pop it. */
Codegen::Codegen(const sema::Hir &hir, const CodegenOptions &opts)
    : hir_(hir), opts_(opts) {
  fn_ctxs_.push_back(std::make_unique<FnCtx>());
  fnrefs_.assign(hir.funcs.size(), nullptr);
}

Codegen::~Codegen() {
  if (cur_fn().bd != nullptr)
    LLVMDisposeBuilder(cur_fn().bd);
}

void Codegen::open_module(const char *name) {
  init_native_target();
  ctx_ = std::make_unique<Context>();
  mod_ = std::make_unique<Module>(ctx_->get(), name);
  /* Debug info must exist before any instruction: the CU and the two module flags
   * are fixed on the module here and never touched again. */
  if (opts_.debug_info) {
    dbg_ =
        std::make_unique<DebugInfo>(ctx_->get(), module(), opts_.source_path);
  }
  i64_ = LLVMInt64TypeInContext(ctx_->get());
  ptr_ = LLVMPointerType(i64_, 0);
  void_ty_ = LLVMVoidTypeInContext(ctx_->get());
  int_types_[64] = i64_;
}

LLVMTypeRef Codegen::val_ll(const Type &ty) {
  /* LLVM type of a value (not its memory or ABI width): ints are always i64 bit
   * patterns with masks; `Str`/`Arr` are real `ptr`s (feeding them into integer
   * arithmetic would emit ADDR64 absolute relocations, which the assembler rejects). */
  if (ty.kind == TypeKind::Struct || ty.kind == TypeKind::Str ||
      ty.kind == TypeKind::Array) {
    return ll_type(ty);
  }
  return i64_;
}

LLVMTypeRef Codegen::ll_type(const Type &ty) {
  if (ty.kind == TypeKind::Struct) {
    auto it = struct_ll_.find(ty.name);
    if (it == struct_ll_.end())
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{},
                               "struct type not built: " + ty.name};
    return it->second;
  }
  if (ty.kind == TypeKind::Str || ty.kind == TypeKind::Array)
    return ptr_;
  return storage_ll(ty);
}

LLVMTypeRef Codegen::storage_ll(const Type &ty) {
  /* Only computes a width from the type and has no source position, so a rejected
   * `Void`/`Struct` can only report `diag::Span{}`. */
  const unsigned n =
      static_cast<unsigned>(std::max(8, storage_bytes(ty, diag::Span{}) * 8));
  auto it = int_types_.find(n);
  if (it != int_types_.end())
    return it->second;
  LLVMTypeRef t = LLVMIntTypeInContext(ctx(), n);
  int_types_[n] = t;
  return t;
}

LLVMValueRef Codegen::const_int(uint64_t v) const {
  return LLVMConstInt(i64_, v & kMask64, 0);
}

LLVMValueRef Codegen::const_ptr(uint64_t addr) const {
  return LLVMConstIntToPtr(const_int(addr), ptr_);
}

LLVMValueRef Codegen::const_for_storage(const V &v, diag::Span span) {
  if (v.ty->kind == TypeKind::Struct) {
    auto it = struct_ll_.find(v.ty->name);
    if (it == struct_ll_.end())
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{},
                               "struct type not built: " + v.ty->name};
    return LLVMConstNull(it->second);
  }
  if (v.ty->kind == TypeKind::Str || v.ty->kind == TypeKind::Array) {
    return v.ll != nullptr ? v.ll : const_ptr(v.c.value_or(0));
  }
  if (!v.c)
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{span},
                             "(internal) const_for_storage got non-const"};
  return LLVMConstInt(storage_ll(*v.ty), *v.c & mask_of(v.ty->bits), 0);
}

/* For a bare bit pattern with no value handle (global initializers): Str/Arr get a
 * constant pointer, aggregates null. */
LLVMValueRef Codegen::const_for_bits(const TypeRef &ty, uint64_t bits) {
  if (ty->kind == TypeKind::Struct) {
    auto it = struct_ll_.find(ty->name);
    if (it == struct_ll_.end())
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{},
                               "struct type not built: " + ty->name};
    return LLVMConstNull(it->second);
  }
  if (ty->kind == TypeKind::Str || ty->kind == TypeKind::Array)
    return const_ptr(bits);
  return LLVMConstInt(storage_ll(*ty), bits & mask_of(ty->bits), 0);
}

std::pair<LLVMValueRef, TypeRef> Codegen::add_global(const sema::HirGlobal &g) {
  LLVMValueRef ref = LLVMAddGlobal(module(), ll_type(*g.ty), g.name.c_str());
  LLVMSetLinkage(ref, LLVMInternalLinkage);
  LLVMSetInitializer(ref, const_for_bits(g.ty, g.init_bits.value_or(0)));
  globals_[g.name] = {ref, g.ty};
  return globals_[g.name];
}

void Codegen::mark_no_builtin(LLVMValueRef fnref) {
  /* The reference compiler tags every function `nobuiltin`, else LLVM treats
   * names like `memory_copy` as intrinsics. */
  const unsigned kind = LLVMGetEnumAttributeKindForName("nobuiltin", 9);
  if (kind != 0) {
    LLVMAddAttributeAtIndex(fnref, LLVMAttributeFunctionIndex,
                            LLVMCreateEnumAttribute(ctx(), kind, 0));
  }
}

FnCtx &Codegen::begin_function(LLVMValueRef fnref, const TypeRef &ret_ty,
                               int decl_line) {
  mark_no_builtin(fnref);
  /* Internal functions default to `alwaysinline`: global-mirror allocas live in the
   * `tc_main` frame, so another function referencing them is invalid IR, and
   * inlining lets O2 optimize across the whole call tree. `tc_main` is an external
   * entry and externs have no body, so neither reaches here.
   * With `gsa` off there is no global mirror, so functions named `mode_*` get
   * `noinline` instead: inlining `mode_step` (the non-DCE copy used for
   * single-step) into `tc_main` would duplicate the whole circuit in the hot
   * function (one case: 91 KB -> 190 KB) and cost ~20% simulation frequency to L1i
   * pressure. With `gsa` on this is not allowed for the alloca reason above. */
  if (LLVMGetLinkage(fnref) == LLVMInternalLinkage) {
    size_t nm_len = 0;
    const char *nm = LLVMGetValueName2(fnref, &nm_len);
    const std::string fn_name =
        nm != nullptr ? std::string(nm, nm_len) : std::string();
    const bool noinline_mode =
        !opts_.global_ssa && fn_name.compare(0, 5, "mode_") == 0;
    const unsigned kind = LLVMGetEnumAttributeKindForName(
        noinline_mode ? "noinline" : "alwaysinline", noinline_mode ? 8 : 12);
    if (kind != 0) {
      LLVMAddAttributeAtIndex(fnref, LLVMAttributeFunctionIndex,
                              LLVMCreateEnumAttribute(ctx(), kind, 0));
    }
  }
  const FnCtx &outer =
      cur_fn(); /* push only moves the `unique_ptr`, so this reference stays valid */
  auto child = std::make_unique<FnCtx>();
  child->parent = &outer;
  /* Identity fields are inherited from the outer context: inline helpers and
   * prefix functions take the caller's `is_top_def`; `ensure_func` overrides it per
   * instance and `emit_main` clears it. */
  child->name = outer.name;
  child->is_top_def = outer.is_top_def;
  child->bd = LLVMCreateBuilderInContext(ctx());
  child->fnref = fnref;
  child->ret_ty = ret_ty;
  child->entry = LLVMAppendBasicBlockInContext(ctx(), fnref, "entry");
  LLVMPositionBuilderAtEnd(child->bd, child->entry);
  child->block = child->entry;
  child->scopes.emplace_back();
  fn_ctxs_.push_back(std::move(child));
  if (dbg_ != nullptr) {
    /* Every LLVM function needs its own DISubprogram and every instruction's debug
     * location must point at it, or the verifier reports the location is not for
     * this function. */
    size_t sym_len = 0;
    const char *sym = LLVMGetValueName2(fnref, &sym_len);
    const std::string sym_name =
        sym != nullptr ? std::string(sym, sym_len) : std::string();
    const int line =
        decl_line >= 1 ? decl_line : (outer.dbg_line >= 1 ? outer.dbg_line : 1);
    cur_fn().dbg_scope = dbg_->attach_subprogram(fnref, sym_name, line);
    set_loc(line);
  }
  return cur_fn();
}

void Codegen::set_loc(int line) {
  if (dbg_ == nullptr)
    return;
  const int at = line >= 1 ? line : 0;
  cur_fn().dbg_line = at;
  dbg_->set_loc(cur_fn().bd, cur_fn().dbg_scope, at);
}

void Codegen::finish_function() {
  if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr) {
    if (cur_fn().ret_ty->kind == TypeKind::Void) {
      LLVMBuildRetVoid(cur_fn().bd);
    } else {
      warnings_.push_back(cur_fn().name +
                          ": control flow fell off the end; appended ret zero");
      LLVMBuildRet(cur_fn().bd, LLVMConstNull(val_ll(*cur_fn().ret_ty)));
    }
  }
  LLVMDisposeBuilder(cur_fn().bd);
  cur_fn().bd = nullptr;
  /* The base context (`parent == nullptr`) belongs to no function: popping it means a
   * missing push. */
  assert(cur_fn().parent != nullptr);
  fn_ctxs_.pop_back();
}

LLVMBasicBlockRef Codegen::new_block(const char *name) {
  LLVMBasicBlockRef bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, name);
  LLVMPositionBuilderAtEnd(cur_fn().bd, bb);
  cur_fn().block = bb;
  return bb;
}

LLVMBasicBlockRef Codegen::br_new_block(const char *name) {
  LLVMBasicBlockRef bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, name);
  LLVMBuildBr(cur_fn().bd, bb);
  LLVMPositionBuilderAtEnd(cur_fn().bd, bb);
  cur_fn().block = bb;
  return bb;
}

LLVMValueRef Codegen::alloca_in_entry(LLVMTypeRef ty, const std::string &name) {
  /* Inserted at the very top of the entry block: a declaration inside a loop must
       not grow the stack per iteration, and LLVM only treats an alloca as static
       when it sits in the entry block with a constant size (otherwise it emits
       `___chkstk_ms` and grows the stack). */
  LLVMValueRef first = LLVMGetFirstInstruction(cur_fn().entry);
  if (first == nullptr) {
    LLVMPositionBuilderAtEnd(cur_fn().bd, cur_fn().entry);
  } else {
    LLVMPositionBuilderBefore(cur_fn().bd, first);
  }
  LLVMValueRef a = LLVMBuildAlloca(cur_fn().bd, ty, name.c_str());
  LLVMSetAlignment(a, 1);
  LLVMPositionBuilderAtEnd(cur_fn().bd, cur_fn().block);
  return a;
}

LLVMValueRef Codegen::alloca_slot(const TypeRef &ty, const std::string &name) {
  return alloca_in_entry(ll_type(*ty), name);
}

/* Scopes and bindings. */

void Codegen::bind(const std::string &name, Binding b) {
  cur_fn().scopes.back()[name] = std::move(b);
}

void Codegen::bind_root_scope(const std::string &name, Binding b) {
  cur_fn().scopes.front()[name] = std::move(b);
}

const Binding *Codegen::lookup(const std::string &name) const {
  for (auto it = cur_fn().scopes.rbegin(); it != cur_fn().scopes.rend(); ++it) {
    auto f = it->find(name);
    if (f != it->end())
      return &f->second;
  }
  return nullptr;
}

/* Value helpers. */

/* "Both constant and instruction empty" can only be a broken internal invariant and
 * has no source line to blame, hence `diag::Span{}`. Do not add a span parameter:
 * no caller can supply one. */
LLVMValueRef Codegen::llv(const V &v) {
  if (v.ll != nullptr)
    return v.ll;
  if (!v.c)
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{},
                             "(internal) const and instr both empty"};
  if (v.ty->kind == TypeKind::Str || v.ty->kind == TypeKind::Array)
    return const_ptr(*v.c);
  return const_int(*v.c);
}

std::optional<uint64_t> Codegen::pat_const(const V &v) {
  /* For constants: the 64-bit content sign/zero-extended per the source type. */
  if (!v.c)
    return std::nullopt;
  if (!is_int(*v.ty))
    return *v.c & kMask64;
  uint64_t n = *v.c & mask_of(v.ty->bits);
  if (v.ty->is_signed && v.ty->bits < 64 && ((n >> (v.ty->bits - 1)) & 1)) {
    n |= ~mask_of(v.ty->bits) & kMask64;
  }
  return n & kMask64;
}

LLVMValueRef Codegen::pattern_of(const V &v) {
  /* Constants get sext/zext by signedness; runtime values are already
   * `zext(trunc_W)` shaped, so they pass through unchanged. */
  auto c = pat_const(v);
  if (c)
    return const_int(*c);
  return llv(v);
}

LLVMValueRef Codegen::mask_ll(LLVMValueRef ll, int bits) {
  if (bits >= 64)
    return ll;
  return LLVMBuildAnd(cur_fn().bd, ll, const_int(mask_of(bits)), "m");
}

V Codegen::convert(const V &v, const TypeRef &target, int line) {
  if (target->kind == TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{line},
                             "convert to None"};
  if (v.ty->kind == TypeKind::Struct || target->kind == TypeKind::Struct) {
    if (v.ty->kind == TypeKind::Struct && target->kind == TypeKind::Struct &&
        v.ty->name == target->name) {
      return v;
    }
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             "convert " + std::string(kind_name(v.ty->kind)) +
                                 " -> " + kind_name(target->kind)};
  }
  auto c = pat_const(v);
  if (target->kind == TypeKind::Int) {
    if (v.ty->kind == TypeKind::Str ||
        v.ty->kind == TypeKind::Array) { /* real pointer -> integer */
      return V::instr(LLVMBuildPtrToInt(cur_fn().bd, llv(v), i64_, "pi"),
                      target);
    }
    if (c)
      return V::konst(target, *c & mask_of(target->bits));
    return V::instr(mask_ll(llv(v), target->bits), target);
  }
  if (target->kind == TypeKind::Str ||
      target->kind == TypeKind::Array) { /* integer address -> real pointer */
    if (v.ty->kind == TypeKind::Str || v.ty->kind == TypeKind::Array) {
      return V::instr(llv(v), target);
    }
    if (c)
      return V::konst(target, *c & kMask64);
    return V::instr(to_ptr(v), target);
  }
  /* ptr / enum: reinterpret between i64 bits, only the type tag changes. */
  if (c)
    return V::konst(target, *c & kMask64);
  return V::instr(llv(v), target);
}

LLVMValueRef Codegen::anchor_for(uint64_t page) {
  const auto hit = cur_fn().anchors.find(page);
  if (hit != cur_fn().anchors.end())
    return hit->second;

  LLVMValueRef slot = nullptr;
  const auto seen = anchor_slots_.find(page);
  if (seen != anchor_slots_.end()) {
    slot = seen->second;
  } else {
    /* An integer constant, not a pointer: plain data word, no relocation at assembly. */
    char name[40];
    snprintf(name, sizeof name, "tc.page.%llx", (unsigned long long)page);
    slot = LLVMAddGlobal(module(), i64_, name);
    LLVMSetInitializer(slot, const_int(page));
    LLVMSetLinkage(slot, LLVMInternalLinkage);
#if defined(__APPLE__)
    /* Mach-O section name. Cannot be used on COFF: the assembler's `classify()`
           only knows `.text/.rdata/.data/.bss`, so `__DATA,__data` would be dropped and
           the anchor symbol would end up undefined. */
    LLVMSetSection(slot, "__DATA,__data");
#else
    LLVMSetSection(slot, ".data");
#endif
    LLVMSetAlignment(slot, 8);
    anchor_slots_.emplace(page, slot);
  }

  /* The anchor must stay a runtime value: a constant base would be folded back to
     * `inttoptr (i64 <abs>)` by InstCombine, losing both alias precision and
     * addressing-mode folding. The volatile load keeps it opaque. */
  LLVMBuilderRef tmp = LLVMCreateBuilderInContext(ctx());
  LLVMValueRef first = LLVMGetFirstInstruction(cur_fn().entry);
  if (first != nullptr) {
    LLVMPositionBuilderBefore(tmp, first);
  } else {
    LLVMPositionBuilderAtEnd(tmp, cur_fn().entry);
  }
  LLVMValueRef raw = LLVMBuildLoad2(tmp, i64_, slot, "page");
  /* A/B experiment: volatile is disabled here to see whether LLVM can drop an
     * unusable load by itself. With it off the load can be CSE'd / propagated and
     * the alias precision the anchor design buys is lost. Must be restored. */
  // LLVMSetVolatile(raw, 1);
  LLVMValueRef base = LLVMBuildIntToPtr(tmp, raw, ptr_, "anchor");
  LLVMDisposeBuilder(tmp);
  cur_fn().anchors.emplace(page, base);
  return base;
}

LLVMValueRef Codegen::to_ptr(const V &v) {
  /* `Str`/`Arr` are already pointers, use them directly: global and local addresses
   * then only emit `lea rip+...` (REL32), never an absolute relocation. */
  if (v.ty->kind == TypeKind::Str || v.ty->kind == TypeKind::Array)
    return llv(v);

  /* `Ptr` (i64 game address): bucket by 4 KB and GEP a constant offset off the bucket
     * base. A per-address `inttoptr` instead would make every pair of addresses
     * possibly-aliasing, so redundant stores and reloads across blocks could never be
     * removed. Page-size buckets are needed so the in-bucket offset stays < 4096 and
     * folds into the `ldr/str` immediate. */
  if (v.c.has_value()) {
    const uint64_t page = *v.c & ~static_cast<uint64_t>(0xFFF);
    LLVMValueRef off = const_int(*v.c - page);
    LLVMTypeRef i8 = LLVMInt8TypeInContext(ctx());
    return LLVMBuildGEP2(cur_fn().bd, i8, anchor_for(page), &off, 1, "p");
  }
  return LLVMBuildIntToPtr(cur_fn().bd, llv(v), ptr_, "p");
}

V Codegen::load_addr(LLVMValueRef p, const TypeRef &ty) {
  LLVMTypeRef st = ll_type(*ty);
  LLVMValueRef inst = LLVMBuildLoad2(cur_fn().bd, st, p, "ld");
  LLVMSetAlignment(
      inst,
      1); /* addresses are byte addresses with no alignment guarantee; no alignment checks */
  if (!is_int(*ty))
    return V::instr(inst, ty);
  LLVMValueRef v = inst;
  if (st != i64_)
    v = LLVMBuildZExt(cur_fn().bd, v, i64_, "z");
  if (ty->bits < 64)
    v = mask_ll(v, ty->bits);
  return V::instr(v, ty);
}

void Codegen::store_addr(LLVMValueRef p, const V &v, const TypeRef &ty,
                         int line) {
  if (!is_int(*ty)) {
    LLVMValueRef inst = LLVMBuildStore(cur_fn().bd, llv(v), p);
    LLVMSetAlignment(inst, 1);
    return;
  }
  V conv = convert(v, ty, line);
  LLVMTypeRef st = storage_ll(*ty);
  LLVMValueRef ll = llv(conv);
  if (st != i64_)
    ll = LLVMBuildTrunc(cur_fn().bd, ll, st,
                        "t"); /* narrow store writes only that width */
  LLVMValueRef inst = LLVMBuildStore(cur_fn().bd, ll, p);
  LLVMSetAlignment(inst, 1);
}

std::pair<LLVMValueRef, TypeRef> Codegen::global_slot(int global_id, int line) {
  if (global_id < 0 || global_id >= static_cast<int>(hir_.globals.size())) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{line},
                             "(internal) global index out of bounds"};
  }
  const sema::HirGlobal &g = hir_.globals[static_cast<std::size_t>(global_id)];
  auto it = globals_.find(g.name);
  if (it != globals_.end())
    return it->second;
  return add_global(g);
}

std::pair<LLVMValueRef, TypeRef> Codegen::lvalue(const sema::HNode &node) {
  const int line = node.span.line;
  switch (node.kind) {
  case sema::HKind::Local: {
    const Binding *b = lookup(node.name);
    if (b == nullptr)
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{line},
                               "(internal) not in scope: " + node.name};
    if (b->kind == Binding::Kind::Local || b->kind == Binding::Kind::Capture) {
      return {b->ptr, b->ty};
    }
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{line},
                             "assign to const " + node.name};
  }
  case sema::HKind::Capture: {
    const int idx = node.capture_index;
    if (idx < 0 || idx >= static_cast<int>(cur_fn().captures.size())) {
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{line},
                               "(internal) capture index out of bounds"};
    }
    const Binding &b = cur_fn().captures[static_cast<std::size_t>(idx)];
    return {b.ptr, b.ty};
  }
  case sema::HKind::Global:
    return global_slot(node.global_id, line);
  case sema::HKind::Index: {
    V base = e(node.kids[0]);
    if (base.ty->kind != TypeKind::Array && base.ty->kind != TypeKind::Str) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Codegen, diag::Span{line},
                               "index applied to " +
                                   std::string(kind_name(base.ty->kind))};
    }
    V idx = convert(e(node.kids[1]), i64_type(), line);
    const int step = storage_bytes(
        *base.ty->elem, diag::Span{line}); /* addresses are byte addresses */
    LLVMValueRef off =
        LLVMBuildMul(cur_fn().bd, llv(idx), const_int(uint64_t(step)), "io");
    std::vector<LLVMValueRef> gi{off};
    LLVMValueRef p = LLVMBuildGEP2(cur_fn().bd, storage_ll(*make_int(8, false)),
                                   to_ptr(base), gi.data(), 1, "ea");
    return {p, base.ty->elem};
  }
  case sema::HKind::Member: {
    auto base = lvalue(node.kids[0]);
    const TypeRef &bty = base.second;
    if (bty->kind != TypeKind::Struct) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Codegen, diag::Span{line},
                               "field access applied to " +
                                   std::string(kind_name(bty->kind))};
    }
    /* The offset is precomputed by sema (`Hir.structs`, laid out in `sema/layout.cc`).
             * A zero-offset field reuses the base address, skipping this GEP. */
    if (node.offset == 0)
      return {base.first, node.ty};
    std::vector<LLVMValueRef> gi{const_int(static_cast<uint64_t>(node.offset))};
    LLVMValueRef p = LLVMBuildGEP2(cur_fn().bd, storage_ll(*make_int(8, false)),
                                   base.first, gi.data(), 1, "fa");
    return {p, node.ty};
  }
  default:
    throw diag::CompileError{
        diag::Responsibility::Unimplemented, diag::Stage::Codegen,
        diag::Span{line}, "lvalue form " + std::string(hkind_name(node.kind))};
  }
}

/* Statements. */

void Codegen::lower_block(const sema::HNode &block) {
  cur_fn().scopes.emplace_back();
  for (const sema::HNode &st : block.kids)
    lower_stmt(st);
  cur_fn().scopes.pop_back();
}

void Codegen::lower_stmt(const sema::HNode &st) {
  set_loc(st.span.line);
  switch (st.kind) {
  case sema::HKind::VarDecl:
    s_VarDecl(st);
    break;
  case sema::HKind::Assign:
    s_Assign(st);
    break;
  case sema::HKind::ExprStmt:
    s_ExprStmt(st);
    break;
  case sema::HKind::If:
    s_If(st);
    break;
  case sema::HKind::While:
    s_While(st);
    break;
  case sema::HKind::Break:
    s_Break(st);
    break;
  case sema::HKind::Return:
    s_Return(st);
    break;
  case sema::HKind::Asm:
    s_Asm(st);
    break;
  case sema::HKind::Switch:
    s_Switch(st);
    break;
  /* A bare block is one scope; `lower_block` does the push/pop. */
  case sema::HKind::Block:
    lower_block(st);
    break;
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{st.span.line},
                             "stmt form " + std::string(hkind_name(st.kind))};
  }
  /* The block is already terminated (return / break): keep emitting into a fresh
   * unreachable block. */
  if (LLVMGetBasicBlockTerminator(cur_fn().block) != nullptr)
    new_block("dead");
}

void Codegen::s_VarDecl(const sema::HNode &st) {
  /* Compile-time constant `let`/`const` does not reach codegen (sema folds uses into
     * `Const`), so only the slot-plus-store path is left here. */
  if (st.kids.empty()) {
    /* Declaration without an initializer: just open the slot; a later assignment
       defines it. `VarDecl` with zero kids is legal HIR (define-after-use) that the
       source language does not produce. */
    LLVMValueRef a = alloca_slot(st.ty, st.name);
    bind(st.name, Binding::local(a, st.ty));
    return;
  }
  V v = e(st.kids[0]);
  if (v.ty->kind == TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{st.span.line},
                             st.name + " init has no value"};
  LLVMValueRef a = alloca_slot(v.ty, st.name);
  store_addr(a, v, v.ty, st.span.line);
  bind(st.name, Binding::local(a, v.ty));
}

void Codegen::s_Assign(const sema::HNode &st) {
  auto target = lvalue(st.kids[0]);
  /* Compound assignment is already expanded by sema into read + binop, and the RHS
   * already has the target type (`Cast` inserted). */
  V val = convert(e(st.kids[1]), target.second, st.span.line);
  store_addr(target.first, val, target.second, st.span.line);
}

void Codegen::s_ExprStmt(const sema::HNode &st) { e(st.kids[0]); }

/* An `elif` chain is a nested `If` in the HIR, but the block structure is flat (all
 * cases share one `ifend`), so nested chains are flattened back here. The synthetic
 * `Block` on the else branch (holds only the inner `If`, declares no names) is
 * recognized as "one kid on the same line as the block", which a hand-written
 * `else { if ... }` spanning two lines does not match. */
namespace {
bool is_elif_wrapper(const sema::HNode &n) {
  return n.kind == sema::HKind::Block && n.kids.size() == 1 &&
         n.kids[0].kind == sema::HKind::If &&
         n.span.line == n.kids[0].span.line;
}
} // namespace

void Codegen::s_If(const sema::HNode &st) {
  std::vector<const sema::HNode *> conds;
  std::vector<const sema::HNode *> blocks;
  const sema::HNode *node = &st;
  const sema::HNode *else_block = nullptr;
  for (;;) {
    conds.push_back(&node->kids[0]);
    blocks.push_back(&node->kids[1]);
    if (node->kids.size() < 3)
      break;
    const sema::HNode &rest = node->kids[2];
    if (is_elif_wrapper(rest)) {
      node = &rest.kids[0];
      continue;
    }
    else_block = &rest;
    break;
  }
  lower_if_runtime(conds, blocks, else_block);
}

void Codegen::lower_if_runtime(const std::vector<const sema::HNode *> &conds,
                               const std::vector<const sema::HNode *> &blocks,
                               const sema::HNode *else_block) {
  /* All arms join the same `cont` block, created lazily. */
  LLVMBasicBlockRef cont = nullptr;
  auto join = [&]() {
    if (cont == nullptr)
      cont = LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "ifend");
    LLVMBuildBr(cur_fn().bd, cont);
  };
  for (std::size_t i = 0; i < conds.size(); ++i) {
    LLVMValueRef cond = as_cond(e(*conds[i]), conds[i]->span);
    LLVMBasicBlockRef then_bb =
        LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "then");
    LLVMBasicBlockRef next_bb =
        LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "next");
    LLVMBuildCondBr(cur_fn().bd, cond, then_bb, next_bb);
    LLVMPositionBuilderAtEnd(cur_fn().bd, then_bb);
    cur_fn().block = then_bb;
    lower_block(*blocks[i]);
    if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
      join();
    LLVMPositionBuilderAtEnd(cur_fn().bd, next_bb);
    cur_fn().block = next_bb;
  }
  if (else_block != nullptr) {
    lower_block(*else_block);
    if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
      join();
  }
  if (cont != nullptr) {
    /* Without an else, `next_bb` is the fall-through path and must join cont too. */
    if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
      LLVMBuildBr(cur_fn().bd, cont);
    LLVMPositionBuilderAtEnd(cur_fn().bd, cont);
    cur_fn().block = cont;
  }
}

LLVMValueRef Codegen::hot_cycle_metadata() {
  if (hot_cycle_meta_ == nullptr) {
    LLVMMetadataRef text = LLVMMDStringInContext2(ctx(), "tc.hotcycle", 11);
    LLVMMetadataRef node = LLVMMDNodeInContext2(ctx(), &text, 1);
    hot_cycle_meta_ = LLVMMetadataAsValue(ctx(), node);
  }
  return hot_cycle_meta_;
}

void Codegen::mark_hot_blocks(LLVMBasicBlockRef after) {
  const unsigned kind = LLVMGetMDKindIDInContext(ctx(), "annotation", 10);
  const LLVMValueRef node = hot_cycle_metadata();
  auto bb = after != nullptr ? LLVMGetNextBasicBlock(after)
                             : LLVMGetFirstBasicBlock(cur_fn().fnref);
  for (; bb != nullptr; bb = LLVMGetNextBasicBlock(bb)) {
    for (auto inst = LLVMGetFirstInstruction(bb); inst != nullptr;
         inst = LLVMGetNextInstruction(inst))
      LLVMSetMetadata(inst, kind, node);
  }
}

void Codegen::s_While(const sema::HNode &st) {
  /* On completion every instruction in the blocks created here gets the `tc.hotcycle`
   * tag; remember the last pre-existing block first. */
  const LLVMBasicBlockRef before = LLVMGetLastBasicBlock(cur_fn().fnref);
  LLVMBasicBlockRef head = br_new_block("loop");
  LLVMBasicBlockRef body_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "body");
  LLVMBasicBlockRef exit_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "exit");
  LLVMValueRef cond = as_cond(e(st.kids[0]), st.span);
  LLVMBuildCondBr(cur_fn().bd, cond, body_bb, exit_bb);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body_bb);
  cur_fn().block = body_bb;
  cur_fn().breaks.push_back({st.label, exit_bb});
  lower_block(st.kids[1]);
  cur_fn().breaks.pop_back();
  if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
    LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, exit_bb);
  cur_fn().block = exit_bb;
  if (st.hot_cycle)
    mark_hot_blocks(before);
}

void Codegen::s_Break(const sema::HNode &st) {
  LLVMBasicBlockRef target = nullptr;
  for (auto it = cur_fn().breaks.rbegin(); it != cur_fn().breaks.rend(); ++it) {
    if (st.label.empty() || st.label == it->first) {
      target = it->second;
      break;
    }
  }
  if (target == nullptr)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{st.span.line},
                             "break " + st.label};
  LLVMBuildBr(cur_fn().bd, target);
}

void Codegen::s_Return(const sema::HNode &st) {
  if (st.kids.empty()) {
    if (cur_fn().ret_ty->kind != TypeKind::Void) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Codegen, diag::Span{st.span.line},
                               "bare return in non-None function"};
    }
    LLVMBuildRetVoid(cur_fn().bd);
    return;
  }
  if (cur_fn().ret_ty->kind == TypeKind::Void) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{st.span.line},
                             "return value in None function"};
  }
  /* The return value is already converted by the kid's `Cast` node (emitted by sema). */
  LLVMBuildRet(cur_fn().bd, llv(e(st.kids[0])));
}

void Codegen::s_Switch(const sema::HNode &st) {
  V subj = e(st.kids[0]);
  /* A `Str` subject switches on content (the case values are literals). Comparing a
     * `pat_const` as an integer would fail IR verification with `icmp eq ptr, i64`. */
  const bool str_subj = subj.ty->kind == TypeKind::Str;
  LLVMValueRef subj_ll =
      str_subj ? nullptr
               : (subj.c ? const_int(pat_const(subj).value_or(0)) : subj.ll);
  /* HIR kid order: subject, then `[value]? Block` per case, with default last. */
  std::vector<const sema::HNode *> values;
  std::vector<const sema::HNode *> blocks;
  const sema::HNode *default_block = nullptr;
  for (std::size_t i = 1; i < st.kids.size(); ++i) {
    if (st.kids[i].kind == sema::HKind::Block) {
      if (values.empty() || values.size() == blocks.size()) {
        default_block = &st.kids[i];
        continue;
      }
      blocks.push_back(&st.kids[i]);
      continue;
    }
    values.push_back(&st.kids[i]);
    if (i + 1 >= st.kids.size() || st.kids[i + 1].kind != sema::HKind::Block) {
      throw diag::CompileError{
          diag::Responsibility::OurBug, diag::Stage::Codegen,
          diag::Span{st.span.line},
          "(internal) switch case value has no block after it"};
    }
    blocks.push_back(&st.kids[i + 1]);
    ++i;
  }
  LLVMBasicBlockRef end = nullptr;
  auto join = [&]() {
    if (end == nullptr)
      end = LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "swend");
    LLVMBuildBr(cur_fn().bd, end);
  };
  for (std::size_t i = 0; i < values.size(); ++i) {
    LLVMValueRef cnd = nullptr;
    if (str_subj) {
      V cvv = e(*values[i]);
      if (cvv.ty->kind != TypeKind::Str) {
        throw diag::CompileError{diag::Responsibility::UserSource,
                                 diag::Stage::Codegen,
                                 diag::Span{values[i]->span.line},
                                 "Str switch case value not a Str constant"};
      }
      cnd = as_cond(str_compare(subj, cvv, values[i]->span.line, false),
                    values[i]->span);
    } else {
      auto cvv = pat_const(e(*values[i]));
      if (!cvv)
        throw diag::CompileError{
            diag::Responsibility::UserSource, diag::Stage::Codegen,
            diag::Span{values[i]->span.line}, "switch case value not constant"};
      cnd =
          LLVMBuildICmp(cur_fn().bd, LLVMIntEQ, subj_ll, const_int(*cvv), "sc");
    }
    LLVMBasicBlockRef then_bb =
        LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "case");
    LLVMBasicBlockRef next_bb =
        LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "casenext");
    LLVMBuildCondBr(cur_fn().bd, cnd, then_bb, next_bb);
    LLVMPositionBuilderAtEnd(cur_fn().bd, then_bb);
    cur_fn().block = then_bb;
    lower_block(*blocks[i]);
    if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
      join();
    LLVMPositionBuilderAtEnd(cur_fn().bd, next_bb);
    cur_fn().block = next_bb;
  }
  if (default_block != nullptr) {
    lower_block(*default_block);
    if (LLVMGetBasicBlockTerminator(cur_fn().block) == nullptr)
      join();
  } else if (end != nullptr) {
    LLVMBuildBr(cur_fn().bd, end);
  }
  if (end != nullptr) {
    LLVMPositionBuilderAtEnd(cur_fn().bd, end);
    cur_fn().block = end;
  }
}

/* Expressions. */

V Codegen::e(const sema::HNode &node) {
  set_loc(node.span.line);
  switch (node.kind) {
  case sema::HKind::Const:
    return e_const(node);
  case sema::HKind::StrLit:
    return e_strlit(node);
  case sema::HKind::Local:
    return e_local(node);
  case sema::HKind::Global:
    return e_global(node);
  case sema::HKind::Capture:
    return e_capture(node);
  case sema::HKind::Unary:
    return e_unary(node);
  case sema::HKind::Binary:
    return e_binary(node);
  case sema::HKind::Cond:
    return e_cond(node);
  case sema::HKind::Call:
    return e_call(node);
  case sema::HKind::Member:
    return e_member(node);
  case sema::HKind::Index:
    return e_index(node);
  case sema::HKind::Cast:
    return e_cast(node);
  case sema::HKind::ArrayLit:
    return e_array_lit(node);
  case sema::HKind::CompositeLit:
    return e_composite_lit(node);
  case sema::HKind::Template:
    return e_template(node);
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "expr form " + std::string(hkind_name(node.kind))};
  }
}

V Codegen::e_const(const sema::HNode &node) {
  /* Integer constant: the bit pattern is already in `const_bits`, nothing to emit. */
  if (node.const_id < 0)
    return V::konst(node.ty, node.const_bits);
  /* Non-integer constants (str/array/aggregate) live in a pool keyed by `const_id`, so
     * all N uses of the same constant share one global: one per use would bloat the
     * output and duplicate global names. */
  const std::size_t id = static_cast<std::size_t>(node.const_id);
  if (id >= hir_.consts.size())
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) const index out of bounds"};
  auto hit = const_pool_.find(node.const_id);
  if (hit != const_pool_.end())
    return hit->second;
  V v = e(hir_.consts[id].value);
  const_pool_[node.const_id] = v;
  return v;
}

V Codegen::e_strlit(const sema::HNode &node) {
  return string_literal(node.string_id, node.span.line);
}

V Codegen::e_local(const sema::HNode &node) {
  const Binding *b = lookup(node.name);
  if (b == nullptr)
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) not in scope: " + node.name};
  if (b->kind == Binding::Kind::Local || b->kind == Binding::Kind::Capture) {
    return load_addr(b->ptr, b->ty);
  }
  return *b->value;
}

V Codegen::e_global(const sema::HNode &node) {
  auto g = global_slot(node.global_id, node.span.line);
  return load_addr(g.first, g.second);
}

V Codegen::e_capture(const sema::HNode &node) {
  const int idx = node.capture_index;
  if (idx < 0 || idx >= static_cast<int>(cur_fn().captures.size())) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) capture index out of bounds"};
  }
  const Binding &b = cur_fn().captures[static_cast<std::size_t>(idx)];
  return load_addr(b.ptr, b.ty);
}

V Codegen::e_unary(const sema::HNode &node) {
  const V v = e(node.kids[0]);
  const int line = node.span.line;
  if (node.un_op == sema::HUnOp::Not) {
    /* `!`: booleanize to "is zero" (the inverse of `as_cond`); result is always `Bool`. */
    LLVMValueRef cnd =
        LLVMBuildICmp(cur_fn().bd, LLVMIntEQ, llv(v), const_int(0), "n");
    return V::instr(LLVMBuildZExt(cur_fn().bd, cnd, i64_, "nb"), bool_type());
  }
  if (!is_int(*v.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             "unary op applied to " +
                                 std::string(kind_name(v.ty->kind))};
  }
  LLVMValueRef ll = nullptr;
  if (node.un_op == sema::HUnOp::Neg) {
    ll = LLVMBuildSub(cur_fn().bd, const_int(0), llv(v), "neg");
  } else {
    ll = LLVMBuildXor(cur_fn().bd, llv(v), const_int(mask_of(v.ty->bits)),
                      "bnot");
  }
  return V::instr(mask_ll(ll, v.ty->bits), v.ty);
}

V Codegen::e_binary(const sema::HNode &node) {
  switch (node.bin_op) {
  case sema::HBinOp::LogAnd:
  case sema::HBinOp::LogOr:
    return logical(node);
  case sema::HBinOp::Eq:
  case sema::HBinOp::Ne:
  case sema::HBinOp::Lt:
  case sema::HBinOp::Le:
  case sema::HBinOp::Gt:
  case sema::HBinOp::Ge:
    return compare(node);
  case sema::HBinOp::StrEq:
    return str_compare(e(node.kids[0]), e(node.kids[1]), node.span.line, false);
  case sema::HBinOp::StrNe:
    return str_compare(e(node.kids[0]), e(node.kids[1]), node.span.line, true);
  default:
    break;
  }
  return binop(node);
}

V Codegen::e_cond(const sema::HNode &node) {
  /* condbr + phi, not `select`: both arms may contain `load(...)` and `select` would
     * evaluate both, breaking short-circuit semantics. Type conversions are already
     * done by sema (`Cast` nodes inside each arm). */
  LLVMValueRef cond = as_cond(e(node.kids[0]), node.span);
  LLVMBasicBlockRef then_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "t_then");
  LLVMBasicBlockRef else_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "t_else");
  LLVMBasicBlockRef end_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "t_end");
  LLVMBuildCondBr(cur_fn().bd, cond, then_bb, else_bb);

  LLVMPositionBuilderAtEnd(cur_fn().bd, then_bb);
  cur_fn().block = then_bb;
  auto dt = eval_deferred(node.kids[1]);
  LLVMBasicBlockRef t_bb = cur_fn().block;
  LLVMPositionBuilderAtEnd(cur_fn().bd, else_bb);
  cur_fn().block = else_bb;
  auto de = eval_deferred(node.kids[2]);
  LLVMBasicBlockRef e_bb = cur_fn().block;

  const V &tv = dt.second;
  const V &ev = de.second;
  if (tv.ty->kind == TypeKind::Void || ev.ty->kind == TypeKind::Void) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "one arm of the conditional has no value"};
  }
  const TypeRef &ty = node.ty;
  /* Each arm's top-level `Cast` must be emitted inside that arm's own block and only
     * after both arms have been evaluated; instruction numbering follows this order. */
  LLVMPositionBuilderAtEnd(cur_fn().bd, t_bb);
  const V t_fin = settle(dt);
  LLVMBuildBr(cur_fn().bd, end_bb);
  LLVMPositionBuilderAtEnd(cur_fn().bd, e_bb);
  const V e_fin = settle(de);
  LLVMBuildBr(cur_fn().bd, end_bb);

  LLVMPositionBuilderAtEnd(cur_fn().bd, end_bb);
  cur_fn().block = end_bb;
  /* The phi type is the value type (narrow ints are i64 bit patterns), not the memory
   * width. */
  LLVMValueRef phi = LLVMBuildPhi(cur_fn().bd, val_ll(*ty), "cnd");
  std::vector<LLVMValueRef> vals{llv(t_fin), llv(e_fin)};
  std::vector<LLVMBasicBlockRef> blks{t_bb, e_bb};
  LLVMAddIncoming(phi, vals.data(), blks.data(), 2);
  return V::instr(phi, ty);
}

V Codegen::e_call(const sema::HNode &node) {
  if (node.callee.kind == sema::HCalleeKind::Builtin)
    return call_builtin(node);
  if (node.callee.kind == sema::HCalleeKind::Extern)
    return call_extern(node);
  return call_func(node);
}

V Codegen::e_member(const sema::HNode &node) {
  auto addr = lvalue(node);
  return load_addr(addr.first, addr.second);
}

V Codegen::e_index(const sema::HNode &node) {
  auto addr = lvalue(node);
  return load_addr(addr.first, addr.second);
}

V Codegen::e_cast(const sema::HNode &node) {
  return apply_cast(node, e(node.kids[0]));
}

/* The only place implicit casts emit instructions. Values are "i64 bit pattern plus
 * mask", so `trunc`/`zext` are both masks, not LLVM trunc/zext. */
V Codegen::apply_cast(const sema::HNode &node, V v) {
  const int line = node.span.line;
  switch (node.cast_kind) {
  case sema::HCastKind::Trunc:
  case sema::HCastKind::Zext:
    return V::instr(mask_ll(llv(v), node.ty->bits), node.ty);
  case sema::HCastKind::Sext: {
    /* sema never emits Sext today (widening uses Zext only); kept so the switch stays exhaustive. */
    LLVMValueRef ll = sext64(llv(v), v.ty->bits);
    return V::instr(mask_ll(ll, node.ty->bits), node.ty);
  }
  case sema::HCastKind::PtrToInt:
    return V::instr(LLVMBuildPtrToInt(cur_fn().bd, llv(v), i64_, "pi"),
                    node.ty);
  case sema::HCastKind::IntToPtr:
    return V::instr(to_ptr(v), node.ty);
  case sema::HCastKind::Raw:
    /* Integer targets are masked too: a same-width signedness or nominal retype
             * (Bool vs U1) arrives as Raw and still needs the `and`. */
    if (is_int(*node.ty))
      return V::instr(mask_ll(llv(v), node.ty->bits), node.ty);
    return V::instr(llv(v), node.ty);
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Codegen, diag::Span{line},
                           "convert form"};
}

/* Binops evaluate both operands before converting either. HIR keeps the conversion in the
 * kid as a Cast node; emitting it inline would move the left mask ahead of the right load
 * and change instruction order. So only the kid's top-level Cast is peeled here and
 * settled once both operands have been evaluated. */
std::pair<const sema::HNode *, V>
Codegen::eval_deferred(const sema::HNode &kid) {
  if (kid.kind != sema::HKind::Cast)
    return {nullptr, e(kid)};
  return {&kid, e(kid.kids[0])};
}

V Codegen::settle(const std::pair<const sema::HNode *, V> &d) {
  return d.first == nullptr ? d.second : apply_cast(*d.first, d.second);
}

V Codegen::e_array_lit(const sema::HNode &node) {
  /* An empty array literal (Arr[T] []) is a kid-less ArrayLit; the type sits on the enclosing cast. */
  if (node.kids.empty())
    return empty_array(node.ty, node.span.line);
  return array_literal(node);
}

V Codegen::e_composite_lit(const sema::HNode &node) {
  return composite_literal(node);
}

V Codegen::e_template(const sema::HNode &node) { return template_expr(node); }

LLVMValueRef Codegen::as_cond(const V &v, diag::Span span) {
  if (v.ty->kind == TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{span},
                             "None value as condition"};
  return LLVMBuildICmp(cur_fn().bd, LLVMIntNE, llv(v), const_int(0), "c");
}

LLVMValueRef Codegen::sext64(LLVMValueRef ll, int bits) {
  if (bits >= 64)
    return ll;
  const int sh = 64 - bits;
  return LLVMBuildAShr(
      cur_fn().bd, LLVMBuildShl(cur_fn().bd, ll, const_int(uint64_t(sh)), "sh"),
      const_int(uint64_t(sh)), "sa");
}

V Codegen::compare(const sema::HNode &node) {
  /* The result is always Bool, so the operand type is read from the left kid (sema unified
   * both sides). Both operands are evaluated before either is converted. */
  const TypeRef &ty = node.kids[0].ty;
  auto da = eval_deferred(node.kids[0]);
  auto db = eval_deferred(node.kids[1]);
  const V a = settle(da);
  const V b = settle(db);
  LLVMValueRef x = llv(a);
  LLVMValueRef y = llv(b);
  const bool sgn = is_int(*ty) && ty->is_signed;
  if (sgn && ty->bits < 64) {
    x = sext64(x, ty->bits);
    y = sext64(y, ty->bits);
  }
  LLVMValueRef cnd =
      LLVMBuildICmp(cur_fn().bd, cmp_pred(node.bin_op, sgn), x, y, "cmp");
  return V::instr(LLVMBuildZExt(cur_fn().bd, cnd, i64_, "cmpz"), bool_type());
}

V Codegen::str_compare(const V &a, const V &b, int line, bool ne) {
  LLVMValueRef la = len_of(a, line);
  LLVMValueRef lb = len_of(b, line);
  LLVMValueRef same = LLVMBuildICmp(cur_fn().bd, LLVMIntEQ, la, lb, "sleq");
  /* Different lengths compare 0 bytes; otherwise the byte loop would read past the shorter payload. */
  LLVMValueRef n = LLVMBuildSelect(cur_fn().bd, same, la, const_int(0), "sln");
  LLVMValueRef eqv = emit_call(ensure_streq_fn(), {to_ptr(a), to_ptr(b), n});
  LLVMValueRef eq =
      LLVMBuildICmp(cur_fn().bd, LLVMIntNE, eqv, const_int(0), "seq");
  LLVMValueRef res = LLVMBuildAnd(cur_fn().bd, eq, same, "seqb");
  if (ne)
    res = LLVMBuildNot(cur_fn().bd, res, "snot");
  return V::instr(LLVMBuildZExt(cur_fn().bd, res, i64_, "seqz"), bool_type());
}

V Codegen::logical(const sema::HNode &node) {
  /* && / || short-circuit (operands read game memory, so order matters). Neither side is
   * converted (as_cond only tests non-zero), so the types may differ. */
  const bool is_and = node.bin_op == sema::HBinOp::LogAnd;
  LLVMValueRef lhs = as_cond(e(node.kids[0]), node.span);
  LLVMBasicBlockRef lhs_bb = cur_fn().block;
  LLVMBasicBlockRef rhs_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "rhs");
  LLVMBasicBlockRef end_bb =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "lend");
  if (is_and)
    LLVMBuildCondBr(cur_fn().bd, lhs, rhs_bb, end_bb);
  else
    LLVMBuildCondBr(cur_fn().bd, lhs, end_bb, rhs_bb);
  LLVMPositionBuilderAtEnd(cur_fn().bd, rhs_bb);
  cur_fn().block = rhs_bb;
  LLVMValueRef rhs = as_cond(e(node.kids[1]), node.span);
  LLVMBasicBlockRef rhs_end = cur_fn().block;
  LLVMBuildBr(cur_fn().bd, end_bb);
  LLVMPositionBuilderAtEnd(cur_fn().bd, end_bb);
  cur_fn().block = end_bb;
  LLVMTypeRef i1 = LLVMIntTypeInContext(ctx(), 1);
  LLVMValueRef phi = LLVMBuildPhi(cur_fn().bd, i1, "lg");
  std::vector<LLVMValueRef> vals{LLVMConstInt(i1, is_and ? 0 : 1, 0), rhs};
  std::vector<LLVMBasicBlockRef> blks{lhs_bb, rhs_end};
  LLVMAddIncoming(phi, vals.data(), blks.data(), 2);
  return V::instr(LLVMBuildZExt(cur_fn().bd, phi, i64_, "lgz"), bool_type());
}

V Codegen::binop(const sema::HNode &node) {
  const char *op = arith_op_name(node.bin_op);
  const int line = node.span.line;
  const TypeRef &ty = node.ty;
  /* Both operands are evaluated before either is converted (see eval_deferred). */
  auto da = eval_deferred(node.kids[0]);
  auto db = eval_deferred(node.kids[1]);
  const V a = settle(da);
  const V b = settle(db);
  if (ty->kind == TypeKind::Str) {
    /* + is the only Str operator. */
    if (node.bin_op != sema::HBinOp::Add)
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               std::string("Str ") + op};
    return str_concat(a, b, line);
  }
  if (ty->kind == TypeKind::Ptr) {
    if (node.bin_op != sema::HBinOp::Add && node.bin_op != sema::HBinOp::Sub) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               std::string("Ptr ") + op};
    }
    if (node.bin_op == sema::HBinOp::Add) {
      return V::instr(LLVMBuildAdd(cur_fn().bd, llv(a), llv(b), "pa"), ty);
    }
    return V::instr(LLVMBuildSub(cur_fn().bd, llv(a), llv(b), "pa"), ty);
  }
  const int bits = ty->bits;
  LLVMValueRef x = llv(a);
  LLVMValueRef y = llv(b);
  if (node.bin_op == sema::HBinOp::Div || node.bin_op == sema::HBinOp::Rem) {
    /* div/rem results are not truncated to W, so no mask here. */
    const std::string kind(node.bin_op == sema::HBinOp::Div ? "/" : "%");
    return V::instr(div(kind, x, y, *ty), ty);
  }
  if (node.bin_op == sema::HBinOp::Shl) {
    LLVMValueRef amt = LLVMBuildAnd(
        cur_fn().bd, y, const_int(shift_mask(*ty, diag::Span{line})), "amt");
    return V::instr(mask_ll(LLVMBuildShl(cur_fn().bd, x, amt, "shl"), bits),
                    ty);
  }
  if (node.bin_op == sema::HBinOp::Shr) {
    /* >> always uses lshr (never ashr): the left operand goes through pattern_of, then is cut back to W. */
    LLVMValueRef amt = LLVMBuildAnd(
        cur_fn().bd, y, const_int(shift_mask(*ty, diag::Span{line})), "amt");
    LLVMValueRef ll = LLVMBuildLShr(cur_fn().bd, pattern_of(a), amt, "shr");
    return V::instr(mask_ll(ll, bits), ty);
  }
  LLVMValueRef r = nullptr;
  switch (node.bin_op) {
  case sema::HBinOp::Add:
    r = LLVMBuildAdd(cur_fn().bd, x, y, "op");
    break;
  case sema::HBinOp::Sub:
    r = LLVMBuildSub(cur_fn().bd, x, y, "op");
    break;
  case sema::HBinOp::Mul:
    r = LLVMBuildMul(cur_fn().bd, x, y, "op");
    break;
  case sema::HBinOp::BitAnd:
    r = LLVMBuildAnd(cur_fn().bd, x, y, "op");
    break;
  case sema::HBinOp::BitOr:
    r = LLVMBuildOr(cur_fn().bd, x, y, "op");
    break;
  case sema::HBinOp::BitXor:
    r = LLVMBuildXor(cur_fn().bd, x, y, "op");
    break;
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             std::string("operator ") + op};
  }
  return V::instr(mask_ll(r, bits), ty);
}

LLVMValueRef Codegen::div(const std::string &op, LLVMValueRef x, LLVMValueRef y,
                          const Type &ty) {
  /* Opcode follows the dividend's signedness. A zero divisor never traps (quotient 0,
   * remainder = dividend) and the signed path also avoids INT_MIN / -1. Operands are not
   * run through pattern_of: constants arrive as raw W-bit-masked patterns, matching the
   * original compiler; do not "fix" that. */
  const int bits = ty.bits;
  LLVMValueRef zero = const_int(0);
  LLVMValueRef bz = LLVMBuildICmp(cur_fn().bd, LLVMIntEQ, y, zero, "bz");
  LLVMValueRef safe = LLVMBuildSelect(cur_fn().bd, bz, const_int(1), y, "sb");
  LLVMValueRef bm1 = nullptr;
  if (ty.is_signed) {
    bm1 = LLVMBuildICmp(cur_fn().bd, LLVMIntEQ, y, const_int(mask_of(bits)),
                        "bm1");
    safe = LLVMBuildSelect(cur_fn().bd, bm1, const_int(1), safe, "sb2");
  }
  LLVMValueRef raw = nullptr;
  if (op == "/") {
    raw = ty.is_signed ? LLVMBuildSDiv(cur_fn().bd, x, safe, "q")
                       : LLVMBuildUDiv(cur_fn().bd, x, safe, "q");
  } else {
    raw = ty.is_signed ? LLVMBuildSRem(cur_fn().bd, x, safe, "r")
                       : LLVMBuildURem(cur_fn().bd, x, safe, "r");
  }
  LLVMValueRef res = nullptr;
  if (op == "/") {
    res = LLVMBuildSelect(cur_fn().bd, bz, zero, raw, "qz");
    if (bm1 != nullptr) {
      LLVMValueRef neg =
          mask_ll(LLVMBuildSub(cur_fn().bd, zero, x, "nq"), bits);
      res = LLVMBuildSelect(cur_fn().bd, bm1, neg, res, "qz2");
    }
  } else {
    res = LLVMBuildSelect(cur_fn().bd, bz, x, raw, "rz");
    if (bm1 != nullptr)
      res = LLVMBuildSelect(cur_fn().bd, bm1, zero, res, "rz2");
  }
  return res;
}

namespace {

/* Nested def test. sema's instance key is `owner|name@decl_line[|cap_sig]` for a nested
 * def and a bare name or `name$<inst>[|cap_sig]` for a top-level one, so a `|`-separated
 * part that is exactly `name@<digits>` marks a nested def: a top-level part either holds
 * `$` or is a `name:type` capture signature. */
bool hir_func_is_nested(const sema::HirFunc &f) {
  const std::string want = f.name + "@";
  std::size_t start = 0;
  while (start <= f.key.size()) {
    std::size_t end = f.key.find('|', start);
    if (end == std::string::npos)
      end = f.key.size();
    const std::string part = f.key.substr(start, end - start);
    if (part.size() > want.size() && part.compare(0, want.size(), want) == 0 &&
        part.find_first_not_of("0123456789", want.size()) ==
            std::string::npos) {
      return true;
    }
    if (end == f.key.size())
      break;
    start = end + 1;
  }
  return false;
}

} // namespace

LLVMValueRef Codegen::emit_call(LLVMValueRef fnref,
                                const std::vector<LLVMValueRef> &args) {
  std::vector<LLVMValueRef> a = args;
  return LLVMBuildCall2(cur_fn().bd, LLVMGlobalGetValueType(fnref), fnref,
                        a.data(), static_cast<unsigned>(a.size()), "");
}

/* Artifact symbol names. sema hands over a plain def name plus a few facts; the name is
 * derived here:
 *   program root: `tc_main`;
 *   top-level instance: `name` (plus `#L` + decl_line when line_suffix), then `$inst_sig`
 *             for generics, then `$c<cap_index>`;
 *   nested def: `owner$name#L<decl_line>`, where owner is the logical name of the
 *             function at the call site (`closure` outside a def instance).
 * The logical name is not the artifact name: a top-level instance keeps the bare def name
 * unless it has captures or a generic signature, and a nested instance's logical name is
 * `owner$name` without the `#L` part. */
std::string Codegen::nested_owner() const {
  return cur_fn().is_top_def ? cur_fn().name : std::string("closure");
}

std::string Codegen::symbol_of(const sema::HirFunc &f) const {
  if (hir_func_is_nested(f)) {
    return nested_owner() + "$" + f.name + "#L" + std::to_string(f.decl_line);
  }
  std::string name = f.name;
  if (f.line_suffix)
    name += "#L" + std::to_string(f.decl_line);
  if (!f.inst_sig.empty())
    name += "$" + f.inst_sig;
  if (f.cap_index >= 0)
    name += "$c" + std::to_string(f.cap_index);
  return name;
}

std::string Codegen::logical_name_of(const sema::HirFunc &f) const {
  if (hir_func_is_nested(f))
    return nested_owner() + "$" + f.name;
  /* Bare def name unless it has captures or a generic signature. */
  return f.cap_index >= 0 || !f.inst_sig.empty() ? symbol_of(f) : f.name;
}

LLVMValueRef Codegen::ensure_func(int index) {
  const std::size_t idx = static_cast<std::size_t>(index);
  const sema::HirFunc &f = hir_.funcs[idx];
  const bool nested = hir_func_is_nested(f);
  /* Instance key: the instance itself for a top-level def; for a nested def the pair
   * (current function at the call site, index), so one nested def called from two outer
   * functions is emitted twice. The key uses the call site's logical name, not the
   * artifact name's owner part. */
  const auto nested_key = std::make_pair(cur_fn().name, index);
  if (!nested) {
    if (fnrefs_[idx] != nullptr)
      return fnrefs_[idx];
  } else {
    auto hit = nested_fnrefs_.find(nested_key);
    if (hit != nested_fnrefs_.end())
      return hit->second;
  }
  std::vector<LLVMTypeRef> ptypes;
  for (const sema::HParam &p : f.params)
    ptypes.push_back(p.by_ref ? ptr_ : val_ll(*p.ty));
  for (std::size_t j = 0; j < f.caps.size(); ++j)
    ptypes.push_back(ptr_);
  LLVMTypeRef rty = f.ret->kind == TypeKind::Void ? void_ty_ : val_ll(*f.ret);
  const std::string gname = symbol_of(f);
  LLVMValueRef fnref = LLVMAddFunction(
      module(), gname.c_str(),
      LLVMFunctionType(rty, ptypes.data(), static_cast<unsigned>(ptypes.size()),
                       0));
  LLVMSetLinkage(fnref, LLVMInternalLinkage);
  if (nested)
    nested_fnrefs_[nested_key] = fnref;
  else
    fnrefs_[idx] = fnref;
  fn_seen_++;
  FnCtx &fc = begin_function(fnref, f.ret, f.decl_line);
  fc.name = logical_name_of(f);
  /* A nested def inherits the enclosing function's def identity. */
  if (!nested)
    fc.is_top_def = true;
  for (std::size_t i = 0; i < f.params.size(); ++i) {
    const std::string &pname = f.params[i].name;
    const TypeRef &ty = f.params[i].ty;
    if (f.params[i].by_ref) {
      /* By-ref parameter: the parameter is a pointer into the caller's storage, so no
             * slot and no store -- every read/write inside (e_local / lvalue) lands on the
             * caller's storage directly (alias semantics, not copy-in/copy-out). */
      bind_root_scope(
          pname,
          Binding::local(LLVMGetParam(fnref, static_cast<unsigned>(i)), ty));
      continue;
    }
    LLVMValueRef a = alloca_slot(ty, pname);
    store_addr(a, V::instr(LLVMGetParam(fnref, static_cast<unsigned>(i)), ty),
               ty, f.body.span.line);
    bind_root_scope(pname, Binding::local(a, ty));
  }
  fc.captures.clear();
  for (std::size_t j = 0; j < f.caps.size(); ++j) {
    /* Captures pass a pointer, not a copy: reads and writes land on the caller's slot. */
    Binding b = Binding::capture(
        LLVMGetParam(fnref, static_cast<unsigned>(f.params.size() + j)),
        f.caps[j].ty);
    fc.captures.push_back(b);
    bind_root_scope(f.caps[j].name, b);
  }
  lower_block(f.body);
  finish_function();
  return fnref;
}

V Codegen::call_func(const sema::HNode &node) {
  const int idx = node.callee.index;
  if (idx < 0 || idx >= static_cast<int>(hir_.funcs.size())) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) callee index out of bounds"};
  }
  const sema::HirFunc &f = hir_.funcs[static_cast<std::size_t>(idx)];
  /* The 5 stdlib prefix defs use codegen's own optimized bodies (body_*); their bodies are
     * not compiled here. */
  if (f.pre_body != sema::HPreBody::None)
    return call_prefix(f, node);
  /* Create the function (emitting its body now) before evaluating the arguments: the order
   * fixes function layout and `$c<n>` numbering. */
  LLVMValueRef fnref = ensure_func(idx);
  std::vector<LLVMValueRef> vals;
  for (std::size_t i = 0; i < node.kids.size(); ++i) {
    /* Arguments already have the parameter type (sema casts at the call site); capture
         * pointers come below. A by-ref parameter ($x) has no value: pass its address,
         * which sema already lowered to an lvalue node. */
    if (i < f.params.size() && f.params[i].by_ref) {
      vals.push_back(lvalue(node.kids[i]).first);
      continue;
    }
    const V arg = e(node.kids[i]);
    vals.push_back(arg.ty->kind == TypeKind::Struct ? arg.ll : llv(arg));
  }
  /* Capture pointers follow the arguments in HirFunc.caps order, taken from the call site's
   * binding of the same name. */
  for (const sema::HCapture &c : f.caps) {
    const Binding *b = lookup(c.name);
    if (b == nullptr || b->ptr == nullptr) {
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{node.span.line},
                               "(internal) capture " + c.name +
                                   " has no address at the call site"};
    }
    vals.push_back(b->ptr);
  }
  LLVMValueRef ll = emit_call(fnref, vals);
  if (f.ret->kind == TypeKind::Void)
    return V::instr(nullptr, void_type());
  return V::instr(ll, f.ret);
}

V Codegen::call_extern(const sema::HNode &node) {
  /* A call to an undefined symbol: the assembler emits a 12-byte stub
     * (`movabs rax,imm64 ; jmp rax`) and records the name in the `<blob>.stubs` sidecar. */
  const int idx = node.callee.index;
  if (idx < 0 || idx >= static_cast<int>(hir_.externs.size())) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) extern index out of bounds"};
  }
  const sema::HirExtern &ext = hir_.externs[static_cast<std::size_t>(idx)];
  if (ext.shape == sema::HExternShape::OutParam64) {
    /* Host shape is pointer-out -> void while the source form is no-arg -> value:
         * local slot, call, load. */
    LLVMValueRef slot = alloca_slot(make_int(64, false), "ft");
    LLVMValueRef fn = get_extern(ext.name, void_type(), {ptr_type()});
    emit_call(fn, {slot});
    return load_addr(slot, ext.ty);
  }
  /* Declare the symbol before evaluating the arguments (same order as call_func); the
   * arguments already have the host parameter type. */
  LLVMValueRef fn = get_extern(ext.name, ext.ty, ext.params);
  std::vector<LLVMValueRef> vals;
  vals.reserve(node.kids.size());
  for (std::size_t i = 0; i < node.kids.size(); ++i) {
    vals.push_back(extern_arg(e(node.kids[i]), ext.params[i]));
  }
  LLVMValueRef ll = emit_call(fn, vals);
  if (ext.ty->kind == TypeKind::Void)
    return V::instr(nullptr, void_type());
  return V::instr(ll, ext.ty);
}

/* Values are i64 bit patterns internally (narrow ints are masked), while host parameters
 * have real narrow widths: narrow ints (DWORD/UINT) truncate, and Ptr becomes inttoptr
 * (addresses travel as i64 internally while get_extern declares a real pointer). */
LLVMValueRef Codegen::extern_arg(const V &v, const TypeRef &param_ty) {
  LLVMValueRef ll = llv(v);
  if (param_ty->kind == TypeKind::Ptr)
    return LLVMBuildIntToPtr(cur_fn().bd, ll, ptr_, "ap");
  if (param_ty->kind == TypeKind::Int && param_ty->bits < 64) {
    return LLVMBuildTrunc(cur_fn().bd, ll, storage_ll(*param_ty), "m");
  }
  return ll;
}

V Codegen::call_builtin(const sema::HNode &node) {
  switch (node.callee.index) {
  case kBuiltinLoad:
    return builtin_load(node);
  case kBuiltinStore:
    return builtin_store(node);
  case kBuiltinRawCast:
    return builtin_raw_cast(node);
  case kBuiltinAsr:
    return builtin_asr(node);
  case kBuiltinClz:
    return builtin_clz(node);
  case kBuiltinCtz:
    return builtin_ctz(node);
  case kBuiltinRor:
    return builtin_rot(node, /*left=*/false);
  case kBuiltinRol:
    return builtin_rot(node, /*left=*/true);
  case kBuiltinMin:
    return builtin_minmax(node, true);
  case kBuiltinMax:
    return builtin_minmax(node, false);
  case kBuiltinArray:
    return builtin_array(node);
  case kBuiltinRandom:
    return builtin_random(node);
  case kBuiltinLen:
    return builtin_len(node);
  case kBuiltinMs:
    return builtin_ms(node);
  case kBuiltinModsMmioWrite:
    return builtin_mods_mmio_write(node);
  case kBuiltinModsMmioRead:
    return builtin_mods_mmio_read(node);
  default:
    break;
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Codegen, diag::Span{node.span.line},
                           "builtin index " +
                               std::to_string(node.callee.index)};
}

V Codegen::builtin_load(const sema::HNode &node) {
  /* load(<T>, p): the result type is Call.ty (fixed by sema) and there is one argument. */
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "load(<T>, p) form"};
  return load_addr(to_ptr(e(node.kids[0])), node.ty);
}

V Codegen::builtin_store(const sema::HNode &node) {
  if (node.kids.size() != 2)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "store(p, v) form"};
  LLVMValueRef addr = to_ptr(e(node.kids[0]));
  V val = e(node.kids[1]);
  if (val.ty->kind == TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "store value is None"};
  store_addr(addr, val, val.ty, node.span.line);
  return V::instr(nullptr, void_type());
}

V Codegen::builtin_raw_cast(const sema::HNode &node) {
  /* sema folds this into Cast{Raw} or a Const; reached only with hand-built HIR. */
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "raw_cast(<T>, v) form"};
  return V::instr(llv(e(node.kids[0])), node.ty);
}

V Codegen::builtin_asr(const sema::HNode &node) {
  /* asr is an arithmetic shift within W bits (unlike >>), saturating when n >= W. */
  if (node.kids.size() != 2)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "asr(x, n) form"};
  const int line = node.span.line;
  const V x = e(node.kids[0]);
  if (!is_int(*x.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             std::string("asr applied to ") +
                                 kind_name(x.ty->kind)};
  }
  const int bits = x.ty->bits;
  /* Constants are folded by sema, which has also cast the shift amount's bit pattern. */
  const V n = e(node.kids[1]);
  LLVMValueRef amt = llv(n);
  if (bits == 64) {
    amt = LLVMBuildAnd(cur_fn().bd, amt, const_int(63), "amt");
  } else {
    amt = LLVMBuildSelect(cur_fn().bd,
                          LLVMBuildICmp(cur_fn().bd, LLVMIntULT, amt,
                                        const_int(uint64_t(bits)), "lt"),
                          amt, const_int(uint64_t(bits - 1)), "sat");
  }
  LLVMValueRef ll =
      LLVMBuildAShr(cur_fn().bd, sext64(llv(x), bits), amt, "asr");
  return V::instr(mask_ll(ll, bits), x.ty);
}

LLVMValueRef Codegen::ensure_clz_fn() {
  auto hit = helpers_.find("ctlz");
  if (hit != helpers_.end())
    return hit->second;
  /* The i1 argument is is_zero_undef: false so that clz(0) yields 64. */
  LLVMTypeRef params[2] = {i64_, LLVMInt1TypeInContext(ctx())};
  LLVMValueRef fn = LLVMAddFunction(module(), "llvm.ctlz.i64",
                                    LLVMFunctionType(i64_, params, 2, 0));
  helpers_["ctlz"] = fn;
  return fn;
}

LLVMValueRef Codegen::ensure_ctz_fn() {
  auto hit = helpers_.find("cttz");
  if (hit != helpers_.end())
    return hit->second;
  /* is_zero_undef = false: ctz(0) yields 64 (the caller clamps it to W). */
  LLVMTypeRef params[2] = {i64_, LLVMInt1TypeInContext(ctx())};
  LLVMValueRef fn = LLVMAddFunction(module(), "llvm.cttz.i64",
                                    LLVMFunctionType(i64_, params, 2, 0));
  helpers_["cttz"] = fn;
  return fn;
}

/* builtin_handle_mods_mmio_write(base, size, addr, value) and
 * builtin_handle_mods_mmio_read(addr) call the host DLL's tc_mods_mmio_write /
 * tc_mods_mmio_read. Every parameter is i64 (internal values are i64 bit patterns) and the
 * assembler resolves the symbol through ExternResolver to an implementation in this
 * process, which both platforms register on the caller side because it is not in any
 * system module's export table. Write returns None, read a U32 bit pattern. */
V Codegen::builtin_mods_mmio_read(const sema::HNode &node) {
  if (node.kids.size() != 3) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "builtin_handle_mods_mmio_read form"};
  }
  const TypeRef i64ty = make_int(64, false);
  LLVMValueRef fn =
      get_extern("tc_mods_mmio_read", i64ty, {i64ty, i64ty, i64ty});
  std::vector<LLVMValueRef> vals;
  vals.reserve(3);
  for (const sema::HNode &k : node.kids)
    vals.push_back(llv(e(k)));
  LLVMValueRef call = emit_call(fn, vals);
  return V::instr(call, make_int(32, false));
}

V Codegen::builtin_mods_mmio_write(const sema::HNode &node) {
  if (node.kids.size() != 4) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "builtin_handle_mods_mmio_write form"};
  }
  const TypeRef i64ty = make_int(64, false);
  LLVMValueRef fn = get_extern("tc_mods_mmio_write", void_type(),
                               {i64ty, i64ty, i64ty, i64ty});
  std::vector<LLVMValueRef> vals;
  vals.reserve(4);
  for (const sema::HNode &k : node.kids)
    vals.push_back(llv(e(k)));
  emit_call(fn, vals);
  return V::instr(nullptr, void_type());
}

V Codegen::builtin_clz(const sema::HNode &node) {
  /* Leading zeros are counted within the operand's declared width, not 64 bits (Int
     * operands are pinned at 64). So use the i64 ctlz and subtract 64 - width instead of
     * declaring one intrinsic per width. */
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "clz(x) form"};
  V x = e(node.kids[0]);
  if (!is_int(*x.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             std::string("clz applied to ") +
                                 kind_name(x.ty->kind)};
  }
  const int bits = x.ty->bits;
  LLVMValueRef v = mask_ll(llv(x), bits);
  /* The second argument is i1 (const_int yields i64, which would be a type mismatch). */
  LLVMValueRef zero = LLVMConstInt(LLVMInt1TypeInContext(ctx()), 0, 0);
  LLVMValueRef call = emit_call(ensure_clz_fn(), {v, zero});
  if (bits == 64)
    return V::instr(call, x.ty);
  return V::instr(
      LLVMBuildSub(cur_fn().bd, call, const_int(uint64_t(64 - bits)), "clz"),
      x.ty);
}

V Codegen::builtin_ctz(const sema::HNode &node) {
  /* Same rule as builtin_clz: trailing zeros within the operand's declared width.
     * llvm.cttz yields 64 for 0 (with the second argument false) while the reference yields
     * the width itself (ctz(U8 0) = 8, ctz(U64 0) = 64), so clamp to min(result, W): a
     * non-zero result is already < W and only 0 gets pressed down to W. */
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "ctz(x) form"};
  V x = e(node.kids[0]);
  if (!is_int(*x.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             std::string("ctz applied to ") +
                                 kind_name(x.ty->kind)};
  }
  const int bits = x.ty->bits;
  LLVMValueRef v = mask_ll(llv(x), bits);
  LLVMValueRef zero = LLVMConstInt(LLVMInt1TypeInContext(ctx()), 0, 0);
  LLVMValueRef call = emit_call(ensure_ctz_fn(), {v, zero});
  if (bits == 64)
    return V::instr(call, x.ty);
  LLVMValueRef over = LLVMBuildICmp(cur_fn().bd, LLVMIntUGT, call,
                                    const_int(uint64_t(bits)), "ctzc");
  LLVMValueRef r = LLVMBuildSelect(cur_fn().bd, over, const_int(uint64_t(bits)),
                                   call, "ctz");
  return V::instr(r, x.ty);
}

V Codegen::builtin_rot(const sema::HNode &node, bool left) {
  /* rol / ror follow standard rotate semantics: rotate within the operand's declared
     * width W with a count of n mod W (not the barrel-shifter rule "n >= W gives 0").
     *
     * The constant path is folded in sema with the same rule; only the runtime path is
     * left here. The reference's runtime path already took a modulo as well (its rotate is
     * two shifts plus an or, with no bounds test); its constant folding differed (rotate 64
     * bits, then keep the low W bits) and we deliberately follow the standard there.
     *
     * The count is taken modulo unsigned, as x86/ARM rotate does, so the shift amount is
     * always < W <= 64 and never poisons. */
  const char *what = left ? "rol" : "ror";
  if (node.kids.size() != 2)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             std::string(what) + "(x, n) form"};
  const int line = node.span.line;
  V x = e(node.kids[0]);
  V n = e(node.kids[1]);
  if (!is_int(*x.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             std::string(what) + " applied to " +
                                 kind_name(x.ty->kind)};
  }
  if (!is_int(*n.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             std::string(what) + " rotate amount is " +
                                 kind_name(n.ty->kind)};
  }
  const int bits = x.ty->bits;
  LLVMValueRef v = mask_ll(llv(x), bits);
  LLVMValueRef w = const_int(uint64_t(bits));
  LLVMValueRef amt = LLVMBuildURem(cur_fn().bd, llv(n), w, "amt");
  LLVMValueRef inv = LLVMBuildURem(
      cur_fn().bd, LLVMBuildSub(cur_fn().bd, w, amt, "amtc"), w, "amti");
  LLVMValueRef a;
  LLVMValueRef b;
  if (left) {
    a = LLVMBuildShl(cur_fn().bd, v, amt, "rl");
    b = LLVMBuildLShr(cur_fn().bd, v, inv, "rr");
  } else {
    a = LLVMBuildLShr(cur_fn().bd, v, amt, "rr");
    b = LLVMBuildShl(cur_fn().bd, v, inv, "rl");
  }
  return V::instr(
      mask_ll(LLVMBuildOr(cur_fn().bd, a, b, left ? "rol" : "ror"), bits),
      x.ty);
}

V Codegen::builtin_minmax(const sema::HNode &node, bool is_min) {
  if (node.kids.size() != 2)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "min/max form"};
  const TypeRef &ty = node.ty;
  /* Both sides are already unified + converted by sema (constants folded there);
   * only the runtime select is left. Conversions stay attached to each operand,
   * so kids are evaluated directly instead of via eval_deferred. */
  const V a = e(node.kids[0]);
  const V b = e(node.kids[1]);
  LLVMIntPredicate pred = LLVMIntEQ;
  if (is_min)
    pred = ty->is_signed ? LLVMIntSLT : LLVMIntULT;
  else
    pred = ty->is_signed ? LLVMIntSGT : LLVMIntUGT;
  LLVMValueRef x = llv(a);
  LLVMValueRef y = llv(b);
  if (ty->is_signed && ty->bits < 64) {
    x = sext64(x, ty->bits);
    y = sext64(y, ty->bits);
  }
  LLVMValueRef cnd = LLVMBuildICmp(cur_fn().bd, pred, x, y, "mm");
  LLVMValueRef ll = LLVMBuildSelect(cur_fn().bd, cnd, llv(a), llv(b), "mmv");
  return V::instr(mask_ll(ll, ty->bits), ty);
}

V Codegen::builtin_array(const sema::HNode &node) {
  /* `array(<T>, n)`: fixed-length array builtin. The value is a pointer to a
   * zero-initialized payload whose 8-byte Nim head satisfies head >> 16 == n
   * (same read as .len()); elements are packed with byte stride = storage size.
   * Every evaluation allocates fresh memory via tc_array_alloc (rt_min.cc), so
   * a per-callsite private global is not an option: inside a loop each tick
   * needs a clean block, a reused global would carry the previous tick's bytes. */
  if (node.kids.size() != 1 || node.ty->kind != TypeKind::Array) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "array(<T>, n) form"};
  }
  const TypeRef &elem = node.ty->elem;
  /* The length may be a runtime value; keep the evaluation order identical to
   * the constant path, which must stay byte-identical (not one extra instruction). */
  V count_v = e(node.kids[0]);
  const std::optional<uint64_t> count_opt = pat_const(count_v);
  const uint64_t elem_bytes =
      static_cast<uint64_t>(storage_bytes(*elem, node.span));
  if (count_opt && *count_opt > (uint64_t{1} << 32)) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "array length " + std::to_string(*count_opt) +
                                 " too large"};
  }
  LLVMValueRef fn =
      get_extern("tc_array_alloc", ptr_type(), {i64_type(), i64_type()});
  LLVMValueRef count = count_opt ? const_int(*count_opt) : llv(count_v);
  LLVMValueRef p = emit_call(fn, {count, const_int(elem_bytes)});
  return V::instr(p, make_array(elem));
}

V Codegen::empty_array(const TypeRef &arr_ty, int line) {
  /* `Arr[T] []`: an empty literal carries no element type of its own (the type
   * lives on `ty`), so it can only arrive from an outer conversion. Same layout
   * as array(<T>, 0): 8 zero head bytes (len = head >> 16 = 0) plus an empty
   * payload, i.e. a private constant global. Empty arrays are never written, so
   * one global per site is enough. */
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  std::vector<LLVMValueRef> elems(8, LLVMConstInt(i8, 0, 0));
  LLVMTypeRef arrty = LLVMArrayType2(i8, elems.size());
  const std::string gname =
      ".empty" + std::to_string(line) + "_" + std::to_string(array_serial_++);
  LLVMValueRef g = LLVMAddGlobal(module(), arrty, gname.c_str());
  LLVMSetLinkage(g, LLVMPrivateLinkage);
  LLVMSetGlobalConstant(g, 1);
  LLVMSetInitializer(g, LLVMConstArray2(i8, elems.data(), elems.size()));
  std::vector<LLVMValueRef> gi{const_int(0), const_int(8)};
  return V::instr(LLVMConstGEP2(arrty, g, gi.data(), 2), arr_ty);
}

V Codegen::builtin_random(const sema::HNode &node) {
  /* `random` is defined in the stdlib prefix but only needs an 8-byte global and
   * a few arithmetic ops, so it is inlined here. Three-step xorshift with
   * sequential assignments, then multiply by 0x2545F4914F6CDD1 (15 hex digits,
   * not the textbook 16-digit constant); returns the new full 64-bit state;
   * random(n) is U64(state) % U64(n). The seed is the prefix's global_seed, the
   * same global source-level `global_seed = Seed (...)` assigns to. */
  if (node.kids.empty() || node.kids.size() > 2)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "random arg count"};
  if (node.kids[0].kind != sema::HKind::Global) {
    throw diag::CompileError{
        diag::Responsibility::OurBug, diag::Stage::Codegen,
        diag::Span{node.span.line},
        "(internal) random's first operand is not the seed global"};
  }
  const auto sg = global_slot(node.kids[0].global_id, node.span.line);
  const TypeRef &ty = sg.second;
  LLVMValueRef old = llv(load_addr(sg.first, ty));
  LLVMValueRef x =
      LLVMBuildXor(cur_fn().bd, old,
                   LLVMBuildShl(cur_fn().bd, old, const_int(12), "l"), "x1");
  x = LLVMBuildXor(cur_fn().bd, x,
                   LLVMBuildLShr(cur_fn().bd, x, const_int(25), "s"), "x2");
  x = LLVMBuildXor(cur_fn().bd, x,
                   LLVMBuildLShr(cur_fn().bd, x, const_int(27), "s"), "x3");
  LLVMValueRef next = LLVMBuildMul(cur_fn().bd, x, const_int(kSeedMul), "seed");
  store_addr(sg.first, V::instr(next, ty), ty, node.span.line);
  V out = V::instr(next, ty);
  if (node.kids.size() == 1)
    return out;
  /* Same `%` semantics as div (zero divisor does not trap, remainder = dividend),
   * so random(0) returns the dividend. */
  V m = e(node.kids[1]);
  return V::instr(div("%", llv(out), llv(m), *ty), ty);
}

/* `.len()` (builtin 10): reads the head at p[-8] via len_of rather than doing
 * inttoptr/ptrtoint arithmetic, which would change the IR shape. */
V Codegen::builtin_len(const sema::HNode &node) {
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "len(obj) form"};
  V obj = e(node.kids[0]);
  if (obj.ty->kind != TypeKind::Str && obj.ty->kind != TypeKind::Array) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             ".len() applied to " +
                                 std::string(kind_name(obj.ty->kind))};
  }
  return V::instr(len_of(obj, node.span.line), i64_type());
}

/* `.ms()` (builtin 11): milliseconds to Time (nanoseconds). Constant folding
 * happens here (pat_const yields a 64-bit value already sign-extended per the
 * source type; folding belongs in one place), runtime is a single multiply. */
V Codegen::builtin_ms(const sema::HNode &node) {
  if (node.kids.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             "ms(obj) form"};
  V obj = e(node.kids[0]);
  if (!is_int(*obj.ty)) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             ".ms() applied to " +
                                 std::string(kind_name(obj.ty->kind))};
  }
  auto c = pat_const(obj);
  if (c)
    return V::konst(time_type(), (*c * kNsPerMs) & kMask64);
  return V::instr(
      LLVMBuildMul(cur_fn().bd, llv(obj), const_int(kNsPerMs), "ns"),
      time_type());
}

LLVMValueRef Codegen::heap_array(LLVMValueRef count, int /*line*/) {
  /* Same route as builtin_array (tc_array_alloc: 8-byte head = n << 16, zeroed
   * payload); element width is always 1 since these helpers write bytes.
   * get_extern types Ptr results as i64, so inttoptr back to a real pointer for
   * the byte GEPs that follow (same shape as `payload` in str_concat). */
  LLVMValueRef fn =
      get_extern("tc_array_alloc", ptr_type(), {i64_type(), i64_type()});
  LLVMValueRef raw = emit_call(fn, {count, const_int(1)});
  return LLVMBuildIntToPtr(cur_fn().bd, raw, ptr_, "hp");
}

void Codegen::set_array_len(LLVMValueRef payload, LLVMValueRef end, int line) {
  /* Backfill p[-8] from the actual cursor (.len() reads its high 48 bits); the
   * buffer size is only an upper bound, so the digit count need not be known. */
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMValueRef len =
      LLVMBuildSub(cur_fn().bd, LLVMBuildPtrToInt(cur_fn().bd, end, i64_, "fl"),
                   LLVMBuildPtrToInt(cur_fn().bd, payload, i64_, "fp"), "flen");
  std::vector<LLVMValueRef> gm8{const_int(uint64_t{0} - 8)};
  LLVMValueRef head =
      LLVMBuildGEP2(cur_fn().bd, i8, payload, gm8.data(), 1, "fhd");
  store_addr(head,
             V::instr(LLVMBuildShl(cur_fn().bd, len, const_int(16), "fshl"),
                      i64_type()),
             i64_type(), line);
}

V Codegen::call_prefix(const sema::HirFunc &f, const sema::HNode &node) {
  /* Signature comes from the HirFunc parameter list (fixed by sema); args are
   * already converted to the parameter types, so only the bit pattern is passed.
   * thread_exit is an external symbol (the assembler provides the stub); the
   * other four are inlined implementations inside the object. */
  if (f.pre_body == sema::HPreBody::ThreadExit) {
    if (!node.kids.empty())
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Codegen, diag::Span{node.span.line},
                               "thread_exit arg count"};
    LLVMValueRef fn = get_extern(f.name, f.ret, {});
    emit_call(fn, {});
    return V::instr(nullptr, void_type());
  }
  if (node.kids.size() != f.params.size()) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             f.name + "(...) arg count"};
  }
  std::vector<TypeRef> param_tys;
  for (const sema::HParam &p : f.params)
    param_tys.push_back(p.ty);
  LLVMValueRef fn = ensure_prefix_fn(f.name, f.ret, param_tys, node.span);
  std::vector<LLVMValueRef> vals;
  vals.reserve(node.kids.size());
  for (const sema::HNode &kid : node.kids)
    vals.push_back(llv(e(kid)));
  LLVMValueRef ll = emit_call(fn, vals);
  if (f.ret->kind == TypeKind::Void)
    return V::instr(nullptr, void_type());
  return V::instr(ll, f.ret);
}

LLVMValueRef Codegen::get_extern(const std::string &name, const TypeRef &ret_ty,
                                 const std::vector<TypeRef> &param_tys) {
  /* Declaration only, no definition (the assembler provides the stub). Signature
   * follows the target ABI: Ptr parameters are real pointers (only internal
   * functions pass addresses as i64). */
  const std::string key = "extern:" + name;
  auto hit = fns_.find(key);
  if (hit != fns_.end())
    return hit->second;
  std::vector<LLVMTypeRef> ptypes;
  for (const auto &t : param_tys) {
    ptypes.push_back(t->kind == TypeKind::Ptr ? ptr_ : ll_type(*t));
  }
  LLVMTypeRef rty =
      ret_ty->kind == TypeKind::Void ? void_ty_ : ll_type(*ret_ty);
  LLVMValueRef fnref = LLVMAddFunction(
      module(), name.c_str(),
      LLVMFunctionType(rty, ptypes.data(), static_cast<unsigned>(ptypes.size()),
                       0));
  fns_[key] = fnref;
  return fnref;
}

void Codegen::body_get_time() {
  LLVMValueRef slot = alloca_slot(make_int(64, false), "ft");
  LLVMValueRef ext =
      get_extern("GetSystemTimePreciseAsFileTime", void_type(), {ptr_type()});
  emit_call(ext, {slot});
  V ft = load_addr(slot, make_int(64, false));
  LLVMValueRef d =
      LLVMBuildSub(cur_fn().bd, llv(ft), const_int(kFileTimeUnix), "d");
  LLVMBuildRet(cur_fn().bd, LLVMBuildMul(cur_fn().bd, d, const_int(100), "ns"));
}

void Codegen::body_sleep() {
  LLVMValueRef ms = LLVMBuildUDiv(cur_fn().bd, LLVMGetParam(cur_fn().fnref, 0),
                                  const_int(kNsPerMs), "ms");
  LLVMValueRef ext = get_extern("Sleep", void_type(), {make_int(32, false)});
  emit_call(ext, {LLVMBuildTrunc(cur_fn().bd, ms,
                                 storage_ll(*make_int(32, false)), "m")});
  LLVMBuildRetVoid(cur_fn().bd);
}

LLVMValueRef Codegen::byte_loop_prologue(unsigned n_param,
                                         LLVMBasicBlockRef *head_out,
                                         LLVMValueRef *n_out) {
  LLVMValueRef slot = alloca_slot(i64_type(), "i");
  V zero;
  zero.ll = const_int(0);
  zero.ty = i64_type();
  zero.c = 0;
  store_addr(slot, zero, i64_type(), 0);
  *head_out = br_new_block("lp");
  *n_out = LLVMGetParam(cur_fn().fnref, n_param);
  return slot;
}

void Codegen::body_memory_clear() {
  LLVMValueRef addr = LLVMBuildIntToPtr(
      cur_fn().bd, LLVMGetParam(cur_fn().fnref, 0), ptr_, "ap");
  LLVMBasicBlockRef head = nullptr;
  LLVMValueRef n = nullptr;
  LLVMValueRef slot = byte_loop_prologue(1, &head, &n);
  V i = load_addr(slot, i64_type());
  LLVMValueRef cnd = LLVMBuildICmp(cur_fn().bd, LLVMIntULT, llv(i), n, "lt");
  LLVMBasicBlockRef body =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "lpb");
  LLVMBasicBlockRef done =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "lpd");
  LLVMBuildCondBr(cur_fn().bd, cnd, body, done);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body);
  cur_fn().block = body;
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  std::vector<LLVMValueRef> gi{llv(i)};
  LLVMValueRef p = LLVMBuildGEP2(cur_fn().bd, i8, addr, gi.data(), 1, "p");
  LLVMValueRef st = LLVMBuildStore(cur_fn().bd, LLVMConstInt(i8, 0, 0), p);
  LLVMSetAlignment(st, 1);
  /* Volatile store: this clears game-visible memory (#SIMULATION_STATE/#DATA_*)
   * byte by byte in order, and the game may be reading it concurrently. Without
   * volatile LLVM can vectorize it into a memset that crosses region boundaries
   * or reorders against other writes. */
  // LLVMSetVolatile(st, 1);
  store_addr(slot,
             V::instr(LLVMBuildAdd(cur_fn().bd, llv(i), const_int(1), "i1"),
                      i64_type()),
             i64_type(), 0);
  LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, done);
  cur_fn().block = done;
  LLVMBuildRetVoid(cur_fn().bd);
}

void Codegen::body_memory_copy() {
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMValueRef src = LLVMBuildIntToPtr(
      cur_fn().bd, LLVMGetParam(cur_fn().fnref, 0), ptr_, "sp0");
  LLVMValueRef dst = LLVMBuildIntToPtr(
      cur_fn().bd, LLVMGetParam(cur_fn().fnref, 1), ptr_, "dp0");
  LLVMBasicBlockRef head = nullptr;
  LLVMValueRef n = nullptr;
  LLVMValueRef slot = byte_loop_prologue(2, &head, &n);
  V i = load_addr(slot, i64_type());
  LLVMValueRef cnd = LLVMBuildICmp(cur_fn().bd, LLVMIntULT, llv(i), n, "lt");
  LLVMBasicBlockRef body =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "lpb");
  LLVMBasicBlockRef done =
      LLVMAppendBasicBlockInContext(ctx(), cur_fn().fnref, "lpd");
  LLVMBuildCondBr(cur_fn().bd, cnd, body, done);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body);
  cur_fn().block = body;
  std::vector<LLVMValueRef> gi{llv(i)};
  LLVMValueRef s = LLVMBuildGEP2(cur_fn().bd, i8, src, gi.data(), 1, "sp");
  LLVMValueRef d = LLVMBuildGEP2(cur_fn().bd, i8, dst, gi.data(), 1, "dp");
  LLVMValueRef ld = LLVMBuildLoad2(cur_fn().bd, i8, s, "b");
  LLVMSetAlignment(ld, 1);
  /* Volatile load/store: this copies game-visible memory, whose source the game
   * may also modify (reload reads it back), so every byte must be read and
   * written in order. Without volatile LLVM can vectorize the loop into memcpy. */
  // LLVMSetVolatile(ld, 1);
  LLVMValueRef st = LLVMBuildStore(cur_fn().bd, ld, d);
  LLVMSetAlignment(st, 1);
  // LLVMSetVolatile(st, 1);   /* volatile store, same reason as the load above */
  store_addr(slot,
             V::instr(LLVMBuildAdd(cur_fn().bd, llv(i), const_int(1), "i1"),
                      i64_type()),
             i64_type(), 0);
  LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, done);
  cur_fn().block = done;
  LLVMBuildRetVoid(cur_fn().bd);
}

LLVMValueRef Codegen::ensure_prefix_fn(const std::string &name,
                                       const TypeRef &ret_ty,
                                       const std::vector<TypeRef> &param_tys,
                                       diag::Span span) {
  const std::string key = "prefix:" + name;
  auto hit = fns_.find(key);
  if (hit != fns_.end())
    return hit->second;
  std::vector<LLVMTypeRef> ptypes;
  for (const auto &t : param_tys)
    ptypes.push_back(val_ll(*t));
  LLVMTypeRef rty = ret_ty->kind == TypeKind::Void ? void_ty_ : val_ll(*ret_ty);
  LLVMValueRef fnref = LLVMAddFunction(
      module(), name.c_str(),
      LLVMFunctionType(rty, ptypes.data(), static_cast<unsigned>(ptypes.size()),
                       0));
  LLVMSetLinkage(fnref, LLVMInternalLinkage);
  fns_[key] = fnref;
  fn_seen_++;
  FnCtx &f = begin_function(fnref, ret_ty, span.line);
  f.name = name;
  if (name == "get_time")
    body_get_time();
  else if (name == "sleep")
    body_sleep();
  else if (name == "memory_clear")
    body_memory_clear();
  else if (name == "memory_copy")
    body_memory_copy();
  else
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{span},
                             "prefix function " + name};
  finish_function();
  return fnref;
}

/* asm blocks.
 *
 * The reference re-assembles the instructions inside a block: register names act
 * as mutable source variables, name operands are replaced by values, and
 * mnemonics outside the whitelist are compile errors. Minimal subset here:
 *   - register/immediate operands -> asm_x64::encode, written out as .byte lines
 *     (like the reference, including "mov immediate is always 32-bit");
 *   - an operand that is a name (param / $local) is a value read: emit inline asm
 *     that loads the value into rsi, constraint `i` for constants (assembles to
 *     `be imm32`) and `r` otherwise;
 *   - `mov $local, <reg>` is a writeback: the value comes back through an output
 *     constraint and is stored to the stack slot. No version glue (the reference's
 *     `mov rdx, rcx`): that compensates its own SSA, while a hardware register
 *     holds one value here, so an extra move only changes bytes.
 * One inline asm call per block: instructions share hardware registers (rdtsc
 * writes eax/edx, a later `shl rdx, cl` consumes them), so splitting the block
 * would require moving values between the calls.
 * Rejected (reported as unimplemented, no guessing): in-block labels, `define`
 * aliases (blocked in sema), `mov $local, imm`, more than one writeback,
 * mnemonics outside the whitelist, 8-bit registers receiving a non-constant name. */
void Codegen::s_Asm(const sema::HNode &st) {
  if (st.asm_insts.empty())
    return;
#if defined(__APPLE__)
  /* On mac the asm is aarch64, a different register/constraint model from the
   * x86 path below, so it uses a separate implementation. */
  s_asm_aarch64(st);
  return;
#endif

  /* Emission plan per instruction. Planning comes before text building because
   * inline asm $N numbering puts all outputs first and inputs after, while loads
   * and writebacks interleave in the source. */
  enum class What { Bytes, Load, StoreReg };
  struct Plan {
    What what = What::Bytes;
    std::string reg;  /* Load/StoreReg: register name as spelled in source */
    std::string name; /* Load/StoreReg: variable name without '$' */
    int line = 0;
    std::vector<std::uint8_t> bytes;
  };
  std::vector<Plan> plans;

  /* Is a `mov` operand a variable rather than a register/immediate? `$x` is
       always a variable; a bare name counts only when it resolves to a binding in
       scope (param/local/capture/const), else the encoder reports the error. */
  auto var_name = [&](const std::string &op, std::string *name) -> bool {
    if (!op.empty() && op[0] == '$') {
      *name = op.substr(1);
      return true;
    }
    if (asm_x64::is_register(op))
      return false;
    if (!op.empty() &&
        (op[0] == '-' || op[0] == '+' || (op[0] >= '0' && op[0] <= '9'))) {
      return false;
    }
    if (lookup(op) == nullptr)
      return false;
    *name = op;
    return true;
  };
  /* Value of a variable: a const binding gives its bit pattern, the rest load
       from their stack slot. Only integers and Ptr are accepted - both are i64 in
       our value representation, so they can be a register value; Str/Arr and
       aggregates are real ptrs and would build mismatched IR. */
  auto value_of = [&](const std::string &name, int line) -> V {
    const Binding *b = lookup(name);
    if (b == nullptr) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               "asm operand '" + name +
                                   "' is not a local/param of this function"};
    }
    if (b->kind == Binding::Kind::Const) {
      if (!b->value.has_value()) {
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Codegen, diag::Span{line},
                                 "asm operand '" + name +
                                     "' is const but has no bit pattern"};
      }
      return *b->value;
    }
    if (!is_int(*b->ty) && b->ty->kind != TypeKind::Ptr) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               "asm only takes integer or Ptr names ('" + name +
                                   "' is " + kind_name(b->ty->kind) + ")"};
    }
    return load_addr(b->ptr, b->ty);
  };
  /* Writeback target must be an addressable local/capture (consts have no slot). */
  auto target_of = [&](const std::string &name, int line) -> const Binding * {
    const Binding *b = lookup(name);
    if (b == nullptr || (b->kind != Binding::Kind::Local &&
                         b->kind != Binding::Kind::Capture)) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               "asm store target '" + name +
                                   "' is not an addressable local/param"};
    }
    if (!is_int(*b->ty) && b->ty->kind != TypeKind::Ptr) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{line},
                               "asm store only takes integer or Ptr names ('" +
                                   name + "' is " + kind_name(b->ty->kind) +
                                   ")"};
    }
    return b;
  };

  for (const sema::HAsmInst &in : st.asm_insts) {
    Plan p;
    p.line = in.line;
    if (in.mnemonic == "mov" && in.ops.size() == 2) {
      std::string dst;
      std::string src;
      const bool dst_var = var_name(in.ops[0], &dst);
      const bool src_var = var_name(in.ops[1], &src);
      if (dst_var && !src_var) {
        target_of(dst, in.line);
        if (!asm_x64::is_register(in.ops[1])) {
          throw diag::CompileError{
              diag::Responsibility::Unimplemented, diag::Stage::Codegen,
              diag::Span{in.line},
              "asm store only does `mov $var, <register>` ('" + in.ops[1] +
                  "' is not a register)"};
        }
        p.what = What::StoreReg;
        p.reg = in.ops[1];
        p.name = dst;
        plans.push_back(std::move(p));
        continue;
      }
      if (!dst_var && src_var) {
        if (!asm_x64::is_register(in.ops[0])) {
          throw diag::CompileError{
              diag::Responsibility::Unimplemented, diag::Stage::Codegen,
              diag::Span{in.line},
              "asm load only does `mov <register>, <var>` ('" + in.ops[0] +
                  "' is not a register)"};
        }
        p.what = What::Load;
        p.reg = in.ops[0];
        p.name = src;
        plans.push_back(std::move(p));
        continue;
      }
    }
    for (const std::string &op : in.ops) {
      if (!op.empty() && op[0] == '$') {
        throw diag::CompileError{
            diag::Responsibility::Unimplemented, diag::Stage::Codegen,
            diag::Span{in.line},
            "asm $var unsupported at this position (only mov's two sides): " +
                in.mnemonic + " " + op};
      }
    }
    asm_x64::Inst one;
    one.mnemonic = in.mnemonic;
    one.ops = in.ops;
    const asm_x64::Result r = asm_x64::encode(one, {});
    if (!r.ok) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Codegen, diag::Span{in.line},
                               "asm encoding failed: " + r.error};
    }
    p.what = What::Bytes;
    p.bytes = r.bytes;
    plans.push_back(std::move(p));
  }

  /* Output (writeback): at most one, as in the reference's live asm blocks. */
  const Plan *out = nullptr;
  for (const Plan &p : plans) {
    if (p.what != What::StoreReg)
      continue;
    if (out != nullptr) {
      throw diag::CompileError{
          diag::Responsibility::Unimplemented, diag::Stage::Codegen,
          diag::Span{p.line},
          "asm block has multiple store targets (at most one)"};
    }
    out = &p;
  }
  std::string constraints;
  if (out != nullptr) {
    constraints = "={" + asm_x64::reg_parent(out->reg) + "}";
  }

  /* Inputs (loads) plus the asm text. */
  std::vector<LLVMValueRef> args;
  std::vector<LLVMTypeRef> arg_tys;
  std::vector<std::string> lines;
  std::size_t next_index = out != nullptr ? 1 : 0;
  for (const Plan &p : plans) {
    if (p.what == What::Bytes) {
      std::string line = ".byte ";
      for (std::size_t i = 0; i < p.bytes.size(); ++i) {
        static const char *kDigits = "0123456789abcdef";
        if (i != 0)
          line += ",";
        line += "0x";
        line.push_back(kDigits[p.bytes[i] >> 4]);
        line.push_back(kDigits[p.bytes[i] & 0xF]);
      }
      lines.push_back(std::move(line));
      continue;
    }
    if (p.what == What::StoreReg)
      continue; /* value comes from the output constraint, nothing in the text */
    const V v = value_of(p.name, p.line);
    const std::optional<uint64_t> c = pat_const(v);
    if (c.has_value()) {
      if (*c > 0xFFFFFFFFull) {
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Codegen, diag::Span{p.line},
                                 "asm load constant exceeds imm32 (the "
                                 "reference only ever emitted <=0xFFFFFFFF)"};
      }
      args.push_back(const_int(*c));
      arg_tys.push_back(i64_);
      if (!constraints.empty())
        constraints += ",";
      constraints += "i";
      lines.push_back("mov " + asm_x64::reg32_name(p.reg) + ", $" +
                      std::to_string(next_index));
    } else {
      if (asm_x64::reg32_name(p.reg).empty()) {
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Codegen, diag::Span{p.line},
                                 "asm load target register unrecognized: '" +
                                     p.reg + "'"};
      }
      args.push_back(llv(v));
      arg_tys.push_back(i64_);
      if (!constraints.empty())
        constraints += ",";
      constraints += "r";
      lines.push_back("mov " + asm_x64::reg_parent(p.reg) + ", $" +
                      std::to_string(next_index));
    }
    ++next_index;
  }

  if (lines.empty())
    return; /* writeback only, no instruction: emit no code */

  /* Clobbers: registers seen in the block (parent names) minus the outputs, plus
       memory and flags. Missing clobbers let LLVM keep live values in registers we
       clobber (silent miscompile), so over-declaring is the safe side. rsp/rbp
       cannot be listed - LLVM treats them as reserved and errors out. */
  std::set<std::string> clob;
  for (const Plan &p : plans) {
    if (p.what == What::Bytes)
      continue;
    const std::string parent = asm_x64::reg_parent(p.reg);
    if (parent != "rsp" && parent != "rbp")
      clob.insert(parent);
  }
  for (const sema::HAsmInst &in : st.asm_insts) {
    for (const std::string &op : in.ops) {
      const std::string parent = asm_x64::reg_parent(op);
      if (!parent.empty() && parent != "rsp" && parent != "rbp")
        clob.insert(parent);
    }
  }
  if (out != nullptr)
    clob.erase(asm_x64::reg_parent(out->reg));
  for (const std::string &c : clob)
    constraints += ",~{" + c + "}";
  constraints += ",~{memory},~{dirflag},~{fpsr},~{flags}";

  std::string text;
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (i != 0)
      text += "\n";
    text += lines[i];
  }

  LLVMTypeRef ret_ty = out != nullptr ? i64_ : void_ty_;
  LLVMTypeRef fn_ty = LLVMFunctionType(
      ret_ty, arg_tys.data(), static_cast<unsigned>(arg_tys.size()), 0);
  LLVMValueRef asm_val =
      LLVMGetInlineAsm(fn_ty, text.c_str(), text.size(), constraints.c_str(),
                       constraints.size(), 1, 0, LLVMInlineAsmDialectIntel, 0);
  LLVMValueRef call = LLVMBuildCall2(cur_fn().bd, fn_ty, asm_val, args.data(),
                                     static_cast<unsigned>(args.size()), "");

  if (out != nullptr) {
    const Binding *b = target_of(out->name, out->line);
    store_addr(b->ptr, V::instr(call, b->ty), b->ty, out->line);
  }
}

#if defined(__APPLE__)
/* mac `asm aarch64`: the whole block goes to LLVM's MC assembler (inline asm,
 * ATT dialect); we only identify which tokens are Simplex variables - labels,
 * mnemonic encoding and addressing modes are LLVM's job.
 *
 * Variable recognition: an operand that is an identifier found by lookup() is a
 * variable; everything else (x0, sp, CNTVCT_EL0, numbers, [x5, 16]) is passed
 * to the assembler verbatim. Direction: a variable in operand 0 counts as a
 * writeback target (mov fd, x0 / mrs $c, CNTVCT_EL0), the rest are read-only.
 * More than one writeback target is unsupported (no block needs it).
 *
 * All those clobbers are required: the asm text writes registers directly and
 * LLVM cannot know, so a missing clobber leaves a live value in a clobbered
 * register - code that runs but computes the wrong answer. */
void Codegen::s_asm_aarch64(const sema::HNode &st) {
  struct VarRef {
    std::string name;
    bool output = false;
  };
  std::vector<VarRef>
      vars; /* order is the $N order: outputs first, inputs after */

  auto is_ident = [](const std::string &t) {
    if (t.empty())
      return false;
    if (!(std::isalpha(static_cast<unsigned char>(t[0])) || t[0] == '_'))
      return false;
    for (char c : t) {
      if (!(std::isalnum(static_cast<unsigned char>(c)) || c == '_'))
        return false;
    }
    return true;
  };
  auto var_name = [&](const std::string &op) -> std::string {
    const std::string t = op[0] == '$' ? op.substr(1) : op;
    if (!is_ident(t))
      return std::string();
    if (lookup(t) == nullptr)
      return std::string();
    return t;
  };

  /* Pass 1: decide directions (at most one writeback target). */
  std::size_t outputs = 0;
  for (const sema::HAsmInst &in : st.asm_insts) {
    if (!in.mnemonic.empty() && in.mnemonic.back() == ':')
      continue;
    for (std::size_t i = 0; i < in.ops.size(); ++i) {
      const std::string name = var_name(in.ops[i]);
      if (name.empty())
        continue;
      const bool out =
          (i == 0) && (in.mnemonic == "mov" || in.mnemonic == "mrs");
      if (out) {
        if (outputs != 0) {
          throw diag::CompileError{
              diag::Responsibility::Unimplemented, diag::Stage::Codegen,
              diag::Span{in.line},
              "asm aarch64 does not support multiple store targets yet"};
        }
        outputs = 1;
      }
      bool seen = false;
      for (VarRef &v : vars) {
        if (v.name == name) {
          v.output = v.output || out;
          seen = true;
          break;
        }
      }
      if (!seen)
        vars.push_back(VarRef{name, out});
    }
  }
  /* Outputs first: inline asm $N numbering requires all outputs up front. */
  std::stable_sort(
      vars.begin(), vars.end(),
      [](const VarRef &a, const VarRef &b) { return a.output && !b.output; });
  auto index_of = [&](const std::string &name) -> int {
    for (std::size_t i = 0; i < vars.size(); ++i) {
      if (vars[i].name == name)
        return static_cast<int>(i);
    }
    return -1;
  };

  /* LLVM's assembler requires assembler-local labels to start with L, otherwise
     * it treats them as external symbols (conditional branch requires
     * assembler-local label), so definitions and branch targets get an L prefix. */
  std::vector<std::string> labels;
  for (const sema::HAsmInst &in : st.asm_insts) {
    if (in.ops.size() == 1 && in.ops[0] == ":")
      labels.push_back(in.mnemonic);
    else if (!in.mnemonic.empty() && in.mnemonic.back() == ':' &&
             in.mnemonic.size() > 1) {
      labels.push_back(in.mnemonic.substr(0, in.mnemonic.size() - 1));
    }
  }
  auto is_label = [&](const std::string &t) {
    for (const std::string &l : labels)
      if (l == t)
        return true;
    return false;
  };

  /* Pass 2: build the asm text. */
  std::string text;
  for (const sema::HAsmInst &in : st.asm_insts) {
    if (!in.mnemonic.empty() && in.mnemonic.back() == ':') {
      if (!text.empty())
        text += "\n";
      text += "L" + in.mnemonic;
      continue;
    }
    /* sema's whitespace split turns `loop:` into `loop` + `:`, rebuild the label. */
    if (in.ops.size() == 1 && in.ops[0] == ":") {
      if (!text.empty())
        text += "\n";
      text += "L" + in.mnemonic + ":";
      continue;
    }
    std::string line = in.mnemonic;
    for (std::size_t i = 0; i < in.ops.size(); ++i) {
      line += (i == 0 ? " " : ", ");
      const std::string name = var_name(in.ops[i]);
      const int idx = name.empty() ? -1 : index_of(name);
      /* The last operand of a branch is a label: if it is an identifier that is
             * not a Simplex variable, treat it as an assembler-local label (needs the
             * L prefix, otherwise LLVM reports it as an external symbol). */
      const bool is_branch = in.mnemonic == "b" || in.mnemonic == "cbz" ||
                             in.mnemonic == "cbnz" || in.mnemonic == "tbz" ||
                             in.mnemonic == "tbnz";
      const bool branch_target = is_branch && i + 1 == in.ops.size() &&
                                 is_ident(in.ops[i]) &&
                                 !is_label(in.ops[i]) == false;
      if (idx >= 0)
        line += "$" + std::to_string(idx);
      else if (is_branch && i + 1 == in.ops.size() && is_ident(in.ops[i])) {
        line += "L" + in.ops[i];
      } else {
        line += in.ops[i];
      }
      (void)branch_target;
    }
    if (!text.empty())
      text += "\n";
    text += line;
  }
  if (text.empty())
    return;

  std::vector<LLVMTypeRef> arg_tys;
  std::vector<LLVMValueRef> args;
  for (const VarRef &v : vars) {
    if (v.output)
      continue;
    const Binding *b = lookup(v.name);
    arg_tys.push_back(i64_);
    args.push_back(llv(load_addr(b->ptr, b->ty)));
  }
  std::string constraints = outputs != 0 ? "=r" : "";
  for (std::size_t i = 0; i < args.size(); ++i)
    constraints += constraints.empty() ? "r" : ",r";
  for (int r = 0; r <= 17; ++r)
    constraints += ",~{x" + std::to_string(r) + "}";
  constraints += ",~{x30},~{nzcv},~{memory}";

  LLVMTypeRef ret_ty = outputs != 0 ? i64_ : void_ty_;
  LLVMTypeRef fn_ty = LLVMFunctionType(
      ret_ty, arg_tys.data(), static_cast<unsigned>(arg_tys.size()), 0);
  LLVMValueRef asm_val = LLVMGetInlineAsm(
      fn_ty, text.c_str(), text.size(), constraints.c_str(), constraints.size(),
      /*hasSideEffects=*/1, /*isAlignStack=*/0, LLVMInlineAsmDialectATT, 0);
  LLVMValueRef call = LLVMBuildCall2(cur_fn().bd, fn_ty, asm_val, args.data(),
                                     static_cast<unsigned>(args.size()), "");
  for (const VarRef &v : vars) {
    if (!v.output)
      continue;
    const Binding *b = lookup(v.name);
    store_addr(b->ptr, V::instr(call, b->ty), b->ty, st.span.line);
  }
}
#endif

/* Template interpolation and strings.
 *
 * Rendering: Int / S* -> signed decimal (sign-extended per declared width); U* ->
 * unsigned decimal; Bool -> true/false; Str -> raw bytes; Ptr -> unsigned decimal
 * address. Shape: each interpolated part is evaluated once, a buffer is opened
 * for the worst-case size, filled in order, and p[-8] = len << 16 is backfilled
 * from the actual cursor. Decimal conversion and copy are inlined in the object
 * (__simplexc_dec / __simplexc_copy) - the reference object has no externs
 * either, so no external symbols may be pulled in. */

LLVMValueRef Codegen::len_of(const V &obj, int line) {
  if (obj.ty->kind != TypeKind::Str && obj.ty->kind != TypeKind::Array) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             "len applied to " +
                                 std::string(kind_name(obj.ty->kind))};
  }
  std::vector<LLVMValueRef> gi{const_int(static_cast<uint64_t>(-8))};
  LLVMValueRef lp = LLVMBuildGEP2(cur_fn().bd, storage_ll(*make_int(8, false)),
                                  to_ptr(obj), gi.data(), 1, "lp");
  V raw = load_addr(lp, make_int(64, false));
  return LLVMBuildLShr(cur_fn().bd, llv(raw), const_int(16), "len");
}

V Codegen::str_concat(const V &a, const V &b, int line) {
  /* The buffer comes from the heap (tc_array_alloc), not alloca: the result is a
       Str that must outlive this frame (a def may return the concatenation). A
       pointer to our own alloca is dangling for LLVM - after the return nobody
       reads that memory, so DSE drops both copies and the head store as dead,
       leaving only the stack pointer that ___chkstk_ms wrote where the head was,
       and `>> 16` of it becomes the length. */
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMValueRef la = len_of(a, line);
  LLVMValueRef lb = len_of(b, line);
  LLVMValueRef total = LLVMBuildAdd(cur_fn().bd, la, lb, "sl");
  LLVMValueRef payload =
      heap_array(LLVMBuildAdd(cur_fn().bd, total, const_int(8), "sb"), line);
  LLVMValueRef copy = ensure_copy_fn();
  LLVMValueRef cur = emit_call(copy, {payload, to_ptr(a), la});
  emit_call(copy, {cur, to_ptr(b), lb});
  std::vector<LLVMValueRef> gm8{const_int(uint64_t{0} - 8)};
  LLVMValueRef head =
      LLVMBuildGEP2(cur_fn().bd, i8, payload, gm8.data(), 1, "shdr");
  store_addr(head,
             V::instr(LLVMBuildShl(cur_fn().bd, total, const_int(16), "shl"),
                      i64_type()),
             i64_type(), line);
  return V::instr(payload, str_type());
}

V Codegen::template_expr(const sema::HNode &node) {
  /* HIR kids alternate: even indices are text segments (StrLit, may be empty),
     * odd indices are the interpolated expressions; one text segment more. */
  std::vector<const sema::HNode *> parts;
  std::vector<std::string> texts;
  for (std::size_t i = 0; i < node.kids.size(); ++i) {
    if (i % 2 == 0) {
      const sema::HNode &seg = node.kids[i];
      if (seg.kind != sema::HKind::StrLit) {
        throw diag::CompileError{
            diag::Responsibility::OurBug, diag::Stage::Codegen,
            diag::Span{seg.span.line},
            "(internal) template text segment is not a StrLit"};
      }
      const int id = seg.string_id;
      if (id < 0 || id >= static_cast<int>(hir_.strings.size())) {
        throw diag::CompileError{diag::Responsibility::OurBug,
                                 diag::Stage::Codegen,
                                 diag::Span{seg.span.line},
                                 "(internal) string pool index out of bounds"};
      }
      texts.push_back(hir_.strings[static_cast<std::size_t>(id)].bytes);
    } else {
      parts.push_back(&node.kids[i]);
    }
  }
  if (node.kids.size() % 2 == 0) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line},
                             "(internal) template kid count must be odd"};
  }
  std::vector<V> vals;
  vals.reserve(parts.size());
  for (const sema::HNode *p : parts)
    vals.push_back(e(*p));

  /* Each def in the reference has a single frame (non-reentrant), so repeated
       calls to the same def inside one template share one result buffer: the later
       call overwrites the contents and the head length, so every segment renders
       the last call's result (different defs and literals do not alias). The calls
       are already evaluated here, so just point earlier segments at the last value. */
  std::map<std::string, std::size_t> last_same_callee;
  for (std::size_t i = 0; i < parts.size(); ++i) {
    const std::string *name = callee_name_of(hir_, *parts[i]);
    if (name != nullptr && vals[i].ty->kind == TypeKind::Str)
      last_same_callee[*name] = i;
  }
  for (std::size_t i = 0; i < parts.size(); ++i) {
    const std::string *name = callee_name_of(hir_, *parts[i]);
    if (name == nullptr || vals[i].ty->kind != TypeKind::Str)
      continue;
    if (last_same_callee[*name] != i)
      vals[i] = vals[last_same_callee[*name]];
  }

  /* Buffer size: text segments plus the worst-case bytes of each part; with a Str
       part the size is only known at runtime. The buffer is on the heap, same reason
       as str_concat: a Str can be returned and must outlive this frame. */
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  uint64_t fixed = 8;
  for (std::size_t i = 0; i < texts.size(); ++i) {
    fixed += texts[i].size();
    if (i >= vals.size())
      break;
    fixed += part_capacity(vals[i], node.span.line);
  }
  LLVMValueRef size = const_int(fixed);
  for (const V &v : vals) {
    if (v.ty->kind == TypeKind::Str) {
      size = LLVMBuildAdd(cur_fn().bd, size, len_of(v, node.span.line), "ts");
    }
  }
  LLVMValueRef payload = heap_array(size, node.span.line);
  LLVMValueRef cur = payload;
  for (std::size_t i = 0; i < texts.size(); ++i) {
    cur = write_literal(cur, texts[i], node.span.line);
    if (i < vals.size())
      cur = render_part(cur, vals[i], node.span.line);
  }
  /* Length comes from the actual cursor, not the buffer size: the size is only an
     * upper bound, so the decimal digit count need not be known up front. */
  LLVMValueRef len = LLVMBuildSub(
      cur_fn().bd, LLVMBuildPtrToInt(cur_fn().bd, cur, i64_, "tce"),
      LLVMBuildPtrToInt(cur_fn().bd, payload, i64_, "tpe"), "tlen");
  std::vector<LLVMValueRef> gm8{const_int(uint64_t{0} - 8)};
  LLVMValueRef head =
      LLVMBuildGEP2(cur_fn().bd, i8, payload, gm8.data(), 1, "thdr");
  store_addr(head,
             V::instr(LLVMBuildShl(cur_fn().bd, len, const_int(16), "thl"),
                      i64_type()),
             i64_type(), node.span.line);
  return V::instr(payload, str_type());
}

/* Worst-case bytes for one part: Bool 5, other integers/Ptr 21 (20 digits plus
   '-'). A Str length is a runtime value and is not counted here (the caller adds
   it with len_of), so it returns 0. */
uint64_t Codegen::part_capacity(const V &v, int line) {
  if (v.ty->kind == TypeKind::Str)
    return 0;
  if (v.ty->kind == TypeKind::Ptr)
    return 21;
  if (v.ty->kind == TypeKind::Int)
    return v.ty->is_bool ? 5 : 21;
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Codegen, diag::Span{line},
                           "template interpolation got " +
                               std::string(kind_name(v.ty->kind))};
}

LLVMValueRef Codegen::write_literal(LLVMValueRef cur, const std::string &text,
                                    int line) {
  /* A literal containing a backslash is an error (escape semantics undecided).
     * HIR strings are already escape-decoded by sema, so this only catches source
     * backslashes; decoded escapes would have to be rejected in sema. */
  if (text.find('\\') != std::string::npos) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             "string literal with escapes (undecided)"};
  }
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  for (std::size_t k = 0; k < text.size(); ++k) {
    std::vector<LLVMValueRef> gi{const_int(k)};
    LLVMValueRef p = LLVMBuildGEP2(cur_fn().bd, i8, cur, gi.data(), 1, "lp");
    LLVMValueRef st = LLVMBuildStore(
        cur_fn().bd, LLVMConstInt(i8, static_cast<unsigned char>(text[k]), 0),
        p);
    LLVMSetAlignment(st, 1);
  }
  std::vector<LLVMValueRef> gn{const_int(text.size())};
  return LLVMBuildGEP2(cur_fn().bd, i8, cur, gn.data(), 1, "lc");
}

LLVMValueRef Codegen::render_part(LLVMValueRef cur, const V &v, int line) {
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  if (v.ty->kind == TypeKind::Str) {
    return emit_call(ensure_copy_fn(), {cur, to_ptr(v), len_of(v, line)});
  }
  if (v.ty->kind == TypeKind::Int && v.ty->is_bool) {
    /* `true` / `false`: the first 4 bytes are selected by the condition, byte 5 is
     * always 'e', so the length is 4 or 5. */
    const char *yes = "true";
    const char *no = "false";
    LLVMValueRef nz =
        LLVMBuildICmp(cur_fn().bd, LLVMIntNE, llv(v), const_int(0), "bn");
    for (std::size_t k = 0; k < 4; ++k) {
      std::vector<LLVMValueRef> gi{const_int(k)};
      LLVMValueRef p = LLVMBuildGEP2(cur_fn().bd, i8, cur, gi.data(), 1, "bp");
      LLVMValueRef ch = LLVMBuildSelect(
          cur_fn().bd, nz, const_int(static_cast<unsigned char>(yes[k])),
          const_int(static_cast<unsigned char>(no[k])), "bc");
      LLVMValueRef st = LLVMBuildStore(
          cur_fn().bd, LLVMBuildTrunc(cur_fn().bd, ch, i8, "bt"), p);
      LLVMSetAlignment(st, 1);
    }
    std::vector<LLVMValueRef> g4{const_int(4)};
    LLVMValueRef p4 = LLVMBuildGEP2(cur_fn().bd, i8, cur, g4.data(), 1, "bp");
    LLVMValueRef st4 =
        LLVMBuildStore(cur_fn().bd, LLVMConstInt(i8, 'e', 0), p4);
    LLVMSetAlignment(st4, 1);
    std::vector<LLVMValueRef> gn{
        LLVMBuildSelect(cur_fn().bd, nz, const_int(4), const_int(5), "bl")};
    return LLVMBuildGEP2(cur_fn().bd, i8, cur, gn.data(), 1, "bend");
  }
  if (v.ty->kind == TypeKind::Int || v.ty->kind == TypeKind::Ptr) {
    LLVMValueRef x = llv(v);
    LLVMValueRef minus = const_int(0);
    if (v.ty->kind == TypeKind::Int) {
      x = mask_ll(x, v.ty->bits);
      if (v.ty->is_signed) {
        x = sext64(x, v.ty->bits);
        LLVMValueRef neg =
            LLVMBuildICmp(cur_fn().bd, LLVMIntSLT, x, const_int(0), "dneg");
        minus = LLVMBuildZExt(cur_fn().bd, neg, i64_, "dm");
        /* Magnitude is a two's-complement negate, so S64 min works too. */
        x = LLVMBuildSelect(cur_fn().bd, neg,
                            LLVMBuildSub(cur_fn().bd, const_int(0), x, "dmg"),
                            x, "dv");
      }
    }
    return emit_call(ensure_dec_fn(), {cur, x, minus});
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Codegen, diag::Span{line},
                           "template interpolation got " +
                               std::string(kind_name(v.ty->kind))};
}

LLVMValueRef Codegen::ensure_copy_fn() {
  auto hit = helpers_.find("copy");
  if (hit != helpers_.end())
    return hit->second;
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMTypeRef params[3] = {ptr_, ptr_, i64_};
  LLVMValueRef fn = LLVMAddFunction(module(), "__simplexc_copy",
                                    LLVMFunctionType(ptr_, params, 3, 0));
  LLVMSetLinkage(fn, LLVMInternalLinkage);
  helpers_["copy"] = fn;
  fn_seen_++;
  FnCtx &f = begin_function(fn, ptr_type());
  f.name = "__simplexc_copy";
  LLVMValueRef dst = LLVMGetParam(fn, 0);
  LLVMValueRef src = LLVMGetParam(fn, 1);
  LLVMValueRef n = LLVMGetParam(fn, 2);
  LLVMValueRef slot = alloca_slot(i64_type(), "ci");
  store_addr(slot, V::instr(const_int(0), i64_type()), i64_type(), 0);
  LLVMBasicBlockRef head = br_new_block("ch");
  LLVMValueRef i = llv(load_addr(slot, i64_type()));
  LLVMValueRef lt = LLVMBuildICmp(cur_fn().bd, LLVMIntULT, i, n, "clt");
  LLVMBasicBlockRef body = LLVMAppendBasicBlockInContext(ctx(), fn, "cb");
  LLVMBasicBlockRef done = LLVMAppendBasicBlockInContext(ctx(), fn, "cd");
  LLVMBuildCondBr(cur_fn().bd, lt, body, done);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body);
  cur_fn().block = body;
  std::vector<LLVMValueRef> gi{i};
  LLVMValueRef sp = LLVMBuildGEP2(cur_fn().bd, i8, src, gi.data(), 1, "csp");
  LLVMValueRef dp = LLVMBuildGEP2(cur_fn().bd, i8, dst, gi.data(), 1, "cdp");
  LLVMValueRef b = LLVMBuildLoad2(cur_fn().bd, i8, sp, "cb0");
  LLVMSetAlignment(b, 1);
  LLVMValueRef st = LLVMBuildStore(cur_fn().bd, b, dp);
  LLVMSetAlignment(st, 1);
  store_addr(
      slot,
      V::instr(LLVMBuildAdd(cur_fn().bd, i, const_int(1), "ci1"), i64_type()),
      i64_type(), 0);
  LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, done);
  cur_fn().block = done;
  std::vector<LLVMValueRef> gn{n};
  LLVMBuildRet(cur_fn().bd,
               LLVMBuildGEP2(cur_fn().bd, i8, dst, gn.data(), 1, "cr"));
  finish_function();
  return fn;
}

LLVMValueRef Codegen::ensure_streq_fn() {
  auto hit = helpers_.find("streq");
  if (hit != helpers_.end())
    return hit->second;
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMTypeRef params[3] = {ptr_, ptr_, i64_};
  LLVMValueRef fn = LLVMAddFunction(module(), "__simplexc_streq",
                                    LLVMFunctionType(i64_, params, 3, 0));
  LLVMSetLinkage(fn, LLVMInternalLinkage);
  helpers_["streq"] = fn;
  fn_seen_++;
  FnCtx &f = begin_function(fn, i64_type());
  f.name = "__simplexc_streq";
  LLVMValueRef a = LLVMGetParam(fn, 0);
  LLVMValueRef b = LLVMGetParam(fn, 1);
  LLVMValueRef n = LLVMGetParam(fn, 2);
  LLVMValueRef slot = alloca_slot(i64_type(), "qi");
  store_addr(slot, V::instr(const_int(0), i64_type()), i64_type(), 0);
  LLVMBasicBlockRef head = br_new_block("qh");
  LLVMValueRef i = llv(load_addr(slot, i64_type()));
  LLVMValueRef lt = LLVMBuildICmp(cur_fn().bd, LLVMIntULT, i, n, "qlt");
  LLVMBasicBlockRef body = LLVMAppendBasicBlockInContext(ctx(), fn, "qb");
  LLVMBasicBlockRef done = LLVMAppendBasicBlockInContext(ctx(), fn, "qd");
  LLVMBuildCondBr(cur_fn().bd, lt, body, done);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body);
  cur_fn().block = body;
  std::vector<LLVMValueRef> gi{i};
  LLVMValueRef ap = LLVMBuildGEP2(cur_fn().bd, i8, a, gi.data(), 1, "qap");
  LLVMValueRef bp = LLVMBuildGEP2(cur_fn().bd, i8, b, gi.data(), 1, "qbp");
  LLVMValueRef av = LLVMBuildLoad2(cur_fn().bd, i8, ap, "qa0");
  LLVMSetAlignment(av, 1);
  LLVMValueRef bv = LLVMBuildLoad2(cur_fn().bd, i8, bp, "qb0");
  LLVMSetAlignment(bv, 1);
  LLVMValueRef ne = LLVMBuildICmp(cur_fn().bd, LLVMIntNE, av, bv, "qne");
  LLVMBasicBlockRef cont = LLVMAppendBasicBlockInContext(ctx(), fn, "qc");
  LLVMBasicBlockRef diff = LLVMAppendBasicBlockInContext(ctx(), fn, "qx");
  LLVMBuildCondBr(cur_fn().bd, ne, diff, cont);
  LLVMPositionBuilderAtEnd(cur_fn().bd, cont);
  cur_fn().block = cont;
  store_addr(
      slot,
      V::instr(LLVMBuildAdd(cur_fn().bd, i, const_int(1), "qi1"), i64_type()),
      i64_type(), 0);
  LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, diff);
  cur_fn().block = diff;
  LLVMBuildRet(cur_fn().bd, const_int(0));
  LLVMPositionBuilderAtEnd(cur_fn().bd, done);
  cur_fn().block = done;
  LLVMBuildRet(cur_fn().bd, const_int(1));
  finish_function();
  return fn;
}

LLVMValueRef Codegen::ensure_dec_fn() {
  auto hit = helpers_.find("dec");
  if (hit != helpers_.end())
    return hit->second;
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  LLVMTypeRef params[3] = {ptr_, i64_, i64_};
  LLVMValueRef fn = LLVMAddFunction(module(), "__simplexc_dec",
                                    LLVMFunctionType(ptr_, params, 3, 0));
  LLVMSetLinkage(fn, LLVMInternalLinkage);
  helpers_["dec"] = fn;
  fn_seen_++;
  FnCtx &f = begin_function(fn, ptr_type());
  f.name = "__simplexc_dec";
  LLVMValueRef p = LLVMGetParam(fn, 0);
  LLVMValueRef v = LLVMGetParam(fn, 1);
  LLVMValueRef minus = LLVMGetParam(fn, 2);
  /* Digit count: 19 comparisons (10^1..10^19) unrolled instead of looped; every
   * interpolation site runs this, so keep the shape flat. */
  LLVMValueRef n = const_int(1);
  uint64_t thr = 1;
  for (int d = 1; d <= 19; ++d) {
    thr *= 10;
    LLVMValueRef ge =
        LLVMBuildICmp(cur_fn().bd, LLVMIntUGE, v, const_int(thr), "dge");
    n = LLVMBuildSelect(cur_fn().bd, ge,
                        const_int(static_cast<uint64_t>(d + 1)), n, "dn");
  }
  LLVMValueRef total = LLVMBuildAdd(cur_fn().bd, n, minus, "dtot");
  std::vector<LLVMValueRef> gt{total};
  LLVMValueRef end = LLVMBuildGEP2(cur_fn().bd, i8, p, gt.data(), 1, "dend");
  LLVMValueRef has_minus =
      LLVMBuildICmp(cur_fn().bd, LLVMIntNE, minus, const_int(0), "dhm");
  LLVMBasicBlockRef neg = LLVMAppendBasicBlockInContext(ctx(), fn, "dneg");
  LLVMBasicBlockRef head = LLVMAppendBasicBlockInContext(ctx(), fn, "dh");
  LLVMBuildCondBr(cur_fn().bd, has_minus, neg, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, neg);
  cur_fn().block = neg;
  std::vector<LLVMValueRef> g0{const_int(0)};
  LLVMValueRef p0 = LLVMBuildGEP2(cur_fn().bd, i8, p, g0.data(), 1, "dp0");
  LLVMValueRef sm = LLVMBuildStore(cur_fn().bd, LLVMConstInt(i8, '-', 0), p0);
  LLVMSetAlignment(sm, 1);
  LLVMBuildBr(cur_fn().bd, head);
  LLVMPositionBuilderAtEnd(cur_fn().bd, head);
  cur_fn().block = head;
  /* Fill backwards from the end: i starts at the total length and is decremented
   * before each store. */
  LLVMValueRef slot_i = alloca_slot(i64_type(), "di");
  store_addr(slot_i, V::instr(total, i64_type()), i64_type(), 0);
  LLVMValueRef slot_x = alloca_slot(i64_type(), "dx");
  store_addr(slot_x, V::instr(v, i64_type()), i64_type(), 0);
  LLVMBasicBlockRef body = LLVMAppendBasicBlockInContext(ctx(), fn, "db");
  LLVMBasicBlockRef done = LLVMAppendBasicBlockInContext(ctx(), fn, "dd");
  LLVMBuildBr(cur_fn().bd, body);
  LLVMPositionBuilderAtEnd(cur_fn().bd, body);
  cur_fn().block = body;
  LLVMValueRef i2 = LLVMBuildSub(
      cur_fn().bd, llv(load_addr(slot_i, i64_type())), const_int(1), "di2");
  store_addr(slot_i, V::instr(i2, i64_type()), i64_type(), 0);
  LLVMValueRef x = llv(load_addr(slot_x, i64_type()));
  LLVMValueRef dg = LLVMBuildURem(cur_fn().bd, x, const_int(10), "ddg");
  LLVMValueRef ch = LLVMBuildAdd(cur_fn().bd, dg, const_int('0'), "dch");
  std::vector<LLVMValueRef> gi{i2};
  LLVMValueRef dp = LLVMBuildGEP2(cur_fn().bd, i8, p, gi.data(), 1, "ddp");
  LLVMValueRef st = LLVMBuildStore(
      cur_fn().bd, LLVMBuildTrunc(cur_fn().bd, ch, i8, "dbt"), dp);
  LLVMSetAlignment(st, 1);
  LLVMValueRef x2 = LLVMBuildUDiv(cur_fn().bd, x, const_int(10), "dqx");
  store_addr(slot_x, V::instr(x2, i64_type()), i64_type(), 0);
  LLVMValueRef more =
      LLVMBuildICmp(cur_fn().bd, LLVMIntNE, x2, const_int(0), "dmr");
  LLVMBuildCondBr(cur_fn().bd, more, body, done);
  LLVMPositionBuilderAtEnd(cur_fn().bd, done);
  cur_fn().block = done;
  LLVMBuildRet(cur_fn().bd, end);
  finish_function();
  return fn;
}

/* Aggregates. */

V Codegen::array_literal(const sema::HNode &node) {
  std::vector<V> ev;
  ev.reserve(node.kids.size());
  for (const sema::HNode &item : node.kids)
    ev.push_back(e(item));
  if (ev.empty())
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{node.span.line}, "empty array literal"};
  /* The element type comes from the first element (later elements are not
   * converted; each is truncated to its own width when stored). */
  const TypeRef &ty = ev[0].ty;
  LLVMTypeRef el = storage_ll(*ty);
  std::vector<LLVMValueRef> elems;
  for (const auto &e : ev)
    elems.push_back(const_for_storage(e, node.span));
  /* The payload must be preceded by the 8-byte Nim head (p[-8] = len << 16, read
   * as in len_of): without it the constant load in .len() is out of bounds and
   * therefore undef under O2, and the whole if branching on it gets folded away.
   * The low 16 bits are the log2 capacity, 0 for static data (same as
   * array(<T>, n) and empty_array).
   *
   * This global must NOT be LLVMGlobalConstant: array values are writable
   * (var a = [0,0]; a[1] = 5) and the reference evaluates the literal to a fresh
   * seq. With the constant attribute the write lands in read-only memory: O2
   * drops it and folds the load to the initializer, so a read after a write
   * returns the initial value. */
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  const uint64_t header = elems.size() << 16;
  std::vector<LLVMValueRef> head;
  for (int i = 0; i < 8; ++i)
    head.push_back(LLVMConstInt(i8, (header >> (8 * i)) & 0xFF, 0));
  LLVMTypeRef head_ty = LLVMArrayType2(i8, head.size());
  LLVMTypeRef payload_ty = LLVMArrayType2(el, elems.size());
  LLVMTypeRef fields[2] = {head_ty, payload_ty};
  LLVMTypeRef sty = LLVMStructTypeInContext(ctx(), fields, 2, 0);
  const std::string gname = ".arr" + std::to_string(node.span.line) + "_" +
                            std::to_string(array_serial_++);
  LLVMValueRef g = LLVMAddGlobal(module(), sty, gname.c_str());
  LLVMSetLinkage(g, LLVMPrivateLinkage);
  LLVMValueRef parts[2] = {LLVMConstArray2(i8, head.data(), head.size()),
                           LLVMConstArray2(el, elems.data(), elems.size())};
  LLVMSetInitializer(g, LLVMConstStructInContext(ctx(), parts, 2, 0));
  std::vector<LLVMValueRef> gi{const_int(0), const_int(1)};
  return V::instr(LLVMConstGEP2(sty, g, gi.data(), 2), make_array(ty));
}

/* Storage-form value of an element/struct field, same convention as store_addr:
 * integers are truncated to the field width (narrow writes store only that many
 * bytes), non-integers pass through. */
LLVMValueRef Codegen::field_storage_value(const V &v, const TypeRef &ty,
                                          int line) {
  if (!is_int(*ty))
    return llv(v);
  V conv = convert(v, ty, line);
  LLVMTypeRef st = storage_ll(*ty);
  LLVMValueRef ll = llv(conv);
  if (st != i64_)
    ll = LLVMBuildTrunc(cur_fn().bd, ll, st, "t");
  return ll;
}

V Codegen::composite_literal(const sema::HNode &node) {
  const TypeRef &ty = node.ty;
  if (ty->kind != TypeKind::Struct) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{node.span.line},
                             std::string("composite literal type ") +
                                 kind_name(ty->kind)};
  }
  auto it = struct_ll_.find(ty->name);
  if (it == struct_ll_.end())
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{},
                             "struct type not built: " + ty->name};
  /* HIR kids follow declaration order, one kid per field (unwritten fields are a
   * zero Const), so kids[i] always maps to ty->fields[i].
   *
   * Evaluation/assembly order must follow source writing order (visible when an
   * initializer has side effects), but in HIR only each kid's span line survives
   * (the frontend records no col). So stable-sort by line: one field per line
   * restores the writing order; fields on the same line fall back to declaration
   * order, and sema has already made that disagreement an error (the
   * composite_lit_node check in analyze.cc). The padding zero Consts carry the
   * first line of the literal, so they sort first and are skipped below. */
  std::vector<std::size_t> order(node.kids.size());
  for (std::size_t i = 0; i < order.size(); ++i)
    order[i] = i;
  std::stable_sort(order.begin(), order.end(),
                   [&node](std::size_t a, std::size_t b) {
                     return node.kids[a].span.line < node.kids[b].span.line;
                   });
  std::vector<V> vals(node.kids.size());
  bool all_const = true;
  for (std::size_t i : order) {
    /* Each kid already has the field type (sema inserted the Cast; unwritten
     * fields are zero Consts). */
    vals[i] = e(node.kids[i]);
    all_const = all_const && vals[i].c.has_value();
  }
  if (all_const) {
    /* Constant aggregate: the initializer of a top-level var x = T {...} also
     * comes through here (no builder available). */
    std::vector<LLVMValueRef> elems;
    elems.reserve(vals.size());
    for (const V &v : vals)
      elems.push_back(const_for_storage(v, node.span));
    LLVMValueRef agg = LLVMConstStructInContext(
        ctx(), elems.data(), static_cast<unsigned>(elems.size()), 1);
    return V::instr(agg, ty);
  }
  if (cur_fn().bd == nullptr || cur_fn().block == nullptr) {
    throw diag::CompileError{
        diag::Responsibility::Unimplemented, diag::Stage::Codegen,
        diag::Span{node.span.line},
        "composite literal field value not compile-time constant"};
  }
  LLVMPositionBuilderAtEnd(cur_fn().bd, cur_fn().block);
  LLVMValueRef agg = LLVMConstNull(it->second);
  for (std::size_t i : order) {
    /* HIR pads kids in declaration order (unwritten fields are zero Consts, see
         * hir.hh). Zero-valued constant fields emit no insertvalue: they add nothing
         * to the zeroinitializer, and emitting them would change the IR shape. */
    const TypeRef &fty = ty->fields[i].second;
    const uint64_t mask = is_int(*fty) ? mask_of(fty->bits) : kMask64;
    if (vals[i].c && (*vals[i].c & mask) == 0)
      continue;
    LLVMValueRef el = vals[i].c
                          ? const_for_storage(vals[i], node.span)
                          : field_storage_value(vals[i], fty, node.span.line);
    agg = LLVMBuildInsertValue(cur_fn().bd, agg, el, static_cast<unsigned>(i),
                               "cl");
  }
  return V::instr(agg, ty);
}

/* String literals. */

V Codegen::string_literal(int string_id, int line) {
  auto hit = str_pool_.find(string_id);
  if (hit != str_pool_.end())
    return hit->second;
  if (string_id < 0 || string_id >= static_cast<int>(hir_.strings.size())) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{line},
                             "(internal) string pool index out of bounds"};
  }
  const sema::HirString &s = hir_.strings[static_cast<std::size_t>(string_id)];
  /* String literal as a Nim-layout constant (p[-8] = (len << 16) | cap_log2);
   * cap_log2 stays 0 since only the len half is read, and a NUL is appended.
   * Escape semantics are undecided, so a backslash is still an error. */
  if (s.bytes.find('\\') != std::string::npos) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Codegen, diag::Span{line},
                             "string literal with escapes (undecided)"};
  }
  std::string raw;
  const uint64_t header = static_cast<uint64_t>(s.bytes.size()) << 16;
  for (int i = 0; i < 8; ++i)
    raw.push_back(static_cast<char>((header >> (8 * i)) & 0xFF));
  raw += s.bytes;
  raw.push_back('\0');
  LLVMTypeRef i8 = storage_ll(*make_int(8, false));
  std::vector<LLVMValueRef> elems;
  elems.reserve(raw.size());
  for (char ch : raw) {
    elems.push_back(LLVMConstInt(i8, static_cast<unsigned char>(ch), 0));
  }
  LLVMTypeRef arrty = LLVMArrayType2(i8, elems.size());
  LLVMValueRef g = LLVMAddGlobal(module(), arrty, ".str");
  LLVMSetLinkage(g, LLVMPrivateLinkage);
  LLVMSetGlobalConstant(g, 1);
  LLVMSetInitializer(g, LLVMConstArray2(i8, elems.data(), elems.size()));
  std::vector<LLVMValueRef> gi{const_int(0), const_int(8)};
  LLVMValueRef payload = LLVMConstGEP2(arrty, g, gi.data(), 2);
  V v = V::instr(payload, str_type());
  str_pool_[string_id] = v;
  return v;
}

/* Program. */

Program::Program(const sema::Hir &hir, const CodegenOptions &opts)
    : Codegen(hir, opts) {
  open_module("simplex");
  make_types();
  make_globals();
}

void Program::make_types() {
  /* Build in name order: LLVM's type table follows the build order, and a
   * different order changes the printed IR. */
  std::map<std::string, const sema::HirStruct *> by_name;
  for (const sema::HirStruct &s : hir_.structs)
    by_name[s.name] = &s;
  for (const auto &entry : by_name) {
    const sema::HirStruct &s = *entry.second;
    std::vector<LLVMTypeRef> elems;
    for (const sema::HirField &f : s.fields)
      elems.push_back(storage_ll(*f.ty));
    /* Empty struct (rv32im's Input/Output): use a 1-byte placeholder instead of a
         * zero-width aggregate, since a zero-size alloca/global is unverified ground. */
    if (elems.empty())
      elems.push_back(storage_ll(*make_int(s.bits, false)));
    struct_ll_[entry.first] = LLVMStructTypeInContext(
        ctx(), elems.data(), static_cast<unsigned>(elems.size()), 1);
  }
}

void Program::make_globals() {
  /* The initial value is already folded into a bit pattern by sema
   * (HirGlobal.init_bits): a global initializer must be a compile-time constant,
   * otherwise codegen would have to demote it to a store in tc_main and the object
   * would change. */
  /* Build order: source-level globals are pre-created here in hir.globals order,
   * while prefix globals (global_seed) are created on demand at first reference, so
   * they end up after the private globals next to that statement. HIR does not say
   * where a global comes from, so that prefix name list lives in codegen (the
   * stdlib prefix only contributes this one name). */
  for (const sema::HirGlobal &g : hir_.globals) {
    if (is_prefix_global(g.name))
      continue;
    add_global(g);
  }
}

namespace {
/* Mirroring handles only first-class scalars: Int / Ptr / Enum (stored as integers)
 * and Str (stored as ptr). Struct / Array are skipped - aggregates on the stack
 * would overflow the JIT thread stack (the same lesson as the kMaxStateBytes cap),
 * and SROA cannot split accesses with variable indices. */
bool scalar_global_ty(const Type &ty) {
  return ty.kind == TypeKind::Int || ty.kind == TypeKind::Ptr ||
         ty.kind == TypeKind::Enum || ty.kind == TypeKind::Str;
}
} // namespace

/* Global mirroring (opts_.global_ssa): replace each top-level scalar global with an
 * alloca in the tc_main frame, copied in at entry and written back at exit. All
 * intermediate accesses (e_global / lvalue both go through globals_) become direct
 * loads/stores of the alloca, which O2's mem2reg/SROA promotes to phis/registers
 * after inlining.
 *
 * Mirror rather than delete the global: entry reads the global's current value, so
 * re-entering tc_main stays bit-identical to the global - no need to prove the
 * program only runs once. */
void Program::mirror_globals() {
  for (const sema::HirGlobal &g : hir_.globals) {
    if (is_prefix_global(g.name))
      continue; /* global_seed is created on demand, skip it */
    if (!scalar_global_ty(*g.ty))
      continue;
    auto it = globals_.find(g.name);
    if (it == globals_.end())
      continue;
    LLVMValueRef gv = it->second.first;
    LLVMTypeRef gt = LLVMGlobalGetValueType(gv);
    LLVMValueRef a = alloca_in_entry(gt, "g." + g.name);
    /* The entry copy reads the global's current value (not the source
         * initializer). This read also keeps the global live, so the writeback is
         * not dropped by GlobalDCE as a dead store. */
    LLVMValueRef init = LLVMBuildLoad2(cur_fn().bd, gt, gv, "g.init");
    LLVMSetAlignment(init, 1);
    LLVMBuildStore(cur_fn().bd, init, a);
    it->second.first =
        a; /* e_global / lvalue resolve to this alloca from now on */
    mirrored_globals_.emplace_back(gv, a);
  }
}

void Program::writeback_globals() {
  for (const auto &kv : mirrored_globals_) {
    LLVMValueRef gv = kv.first;
    LLVMValueRef a = kv.second;
    LLVMTypeRef gt = LLVMGlobalGetValueType(gv);
    LLVMValueRef v = LLVMBuildLoad2(cur_fn().bd, gt, a, "g.wb");
    LLVMSetAlignment(v, 1);
    LLVMValueRef st = LLVMBuildStore(cur_fn().bd, v, gv);
    LLVMSetAlignment(st, 1);
  }
}

namespace {
/* Is any internal + alwaysinline function still left with a body after the
 * always-inline pass? If so the mirrored alloca (in tc_main's frame) is referenced
 * across functions, which is illegal IR; report a readable reason here instead of
 * letting the verifier throw an obscure dominance error. */
bool uninlined_alwaysinline(LLVMModuleRef m, std::string *which) {
  const unsigned kind = LLVMGetEnumAttributeKindForName("alwaysinline", 12);
  if (kind == 0)
    return false;
  for (LLVMValueRef f = LLVMGetFirstFunction(m); f != nullptr;
       f = LLVMGetNextFunction(f)) {
    if (LLVMCountBasicBlocks(f) == 0)
      continue; /* declaration only */
    if (LLVMGetLinkage(f) != LLVMInternalLinkage)
      continue; /* tc_main / external symbols */
    const unsigned n =
        LLVMGetAttributeCountAtIndex(f, LLVMAttributeFunctionIndex);
    if (n == 0)
      continue;
    std::vector<LLVMAttributeRef> attrs(n);
    LLVMGetAttributesAtIndex(f, LLVMAttributeFunctionIndex, attrs.data());
    for (unsigned i = 0; i < n; ++i) {
      if (LLVMGetEnumAttributeKind(attrs[i]) == kind) {
        size_t len = 0;
        const char *nm = LLVMGetValueName2(f, &len);
        *which = nm != nullptr ? std::string(nm, len) : std::string("?");
        return true;
      }
    }
  }
  return false;
}
} // namespace

void Program::build() {
  emit_main();
  /* Finalize must happen before verify (the first thing emit_object does):
     * LLVMDIBuilderFinalize closes subprogram/scope info, and verifying or emitting
     * code without it hands the backend unfinished debug info (lost line table at
     * best, assert at worst). It lives in build rather than emit_object because
     * build is where instruction emission ends; no DebugLoc is created afterwards. */
  if (dbg_ != nullptr)
    dbg_->finalize();
}

void Program::emit_main() {
  LLVMValueRef fnref = LLVMAddFunction(
      module(), "tc_main", LLVMFunctionType(void_ty_, nullptr, 0, 0));
  /* The program root has no decl_line (sema only fills it for funcs[]): use the
   * line of the root block's span. */
  FnCtx &f = begin_function(fnref, void_type(), hir_.main.body.span.line);
  f.name = "tc_main";
  /* Global mirroring must create the slots and emit the entry copies before
   * lower_block: then every global access in the program lands on the alloca from
   * the first statement on (globals_ has already been rewritten). */
  if (opts_.global_ssa)
    mirror_globals();
  f.is_top_def =
      false; /* the program root belongs to no def (nested defs own `closure`) */
  lower_block(hir_.main.body);
  /* Exit writeback happens only on the normal exit path (break run_sim ->
   * thread_exit). Killing the sim thread externally skips it, but the only state the
   * game can observe there is the settings memory (set_setting takes another path). */
  if (opts_.global_ssa)
    writeback_globals();
  /* Implicit thread_exit at the end of the program root. */
  LLVMValueRef ext = get_extern("thread_exit", void_type(), {});
  emit_call(ext, {});
  LLVMBuildRetVoid(cur_fn().bd);
  finish_function();
}

std::string Program::ir_text() const { return print_module(module()); }

/* Clone first, then run default<O2>: the module emit_object uses must not be
 * optimized twice (pass idempotence is a coincidence, not a guarantee), and a caller
 * may want both IR and the object. */
std::string Program::ir_text_optimized() const {
  std::string err;
  LLVMModuleRef copy = LLVMCloneModule(module());
  if (copy == nullptr)
    return ";; clone module failed\n";
  std::unique_ptr<TargetMachine> tm(TargetMachine::create(kTriple, &err));
  std::string out;
  if (!tm) {
    out = ";; create TargetMachine failed: " + err + "\n";
  } else if (needs_pre_inline() &&
             !tm->run_pipeline("always-inline", copy, &err)) {
    /* Same order as emit_object: with the switch on, the module before inlining is
         * illegal IR (cross-function reference to the mirrored alloca in tc_main's
         * frame), so running O2 directly yields a bogus, mostly deleted module. */
    out = ";; always-inline failed: " + err + "\n";
  } else if (needs_pre_inline() && uninlined_alwaysinline(copy, &err)) {
    out = ";; internal function not inlined: " + err + "\n";
  } else if (!tm->run_default_o2(copy, &err)) {
    out = ";; O2 failed: " + err + "\n";
  } else {
    out = print_module(copy);
  }
  LLVMDisposeModule(copy);
  return out;
}

std::vector<uint8_t> Program::emit_object(const CodegenContext *ctx,
                                          std::vector<diag::PassRun> *runs) {
  std::string err;
  std::unique_ptr<TargetMachine> tm(TargetMachine::create(kTriple, &err));
  if (!tm)
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, err};
  /* Global mirroring puts the alloca in tc_main's frame while the code accessing it
   * lives in other define bodies - before inlining that is illegal IR (verify
   * reports a cross-function alloca reference), so inline first, then verify. The
   * extra step only runs with the switch on, leaving other builds' pass order and
   * object bytes untouched. */
  if (needs_pre_inline()) {
    if (!tm->run_pipeline("always-inline", module(), &err)) {
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{}, err};
    }
    std::string bad;
    if (uninlined_alwaysinline(module(), &bad)) {
      throw diag::CompileError{
          diag::Responsibility::OurBug, diag::Stage::Codegen, diag::Span{},
          "internal function not inlined (" + bad +
              "), but the global-mirror alloca lives on tc_main's frame "
              "(illegal IR before inlining)"};
    }
  }
  if (!verify_module(module(), &err))
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, "IR verification failed: " + err};
  if (!tm->run_default_o2(module(), &err))
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, err};
  /* The IR pass pipeline runs after O2 (see passes/pass_manager.hh). Which passes run
     is decided by pass_manager plus [opt]; codegen itself knows no specific pass. When
     nothing matches, the module is left byte-for-byte untouched. */
  std::vector<diag::PassRun> local_runs;
  const CodegenContext empty_ctx;
  if (!run_ir_pipeline(module(), tm->get(), ctx != nullptr ? *ctx : empty_ctx,
                       runs != nullptr ? runs : &local_runs, &err))
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, "pass_manager: " + err};
  if (!verify_module(module(), &err))
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, "ir_pipeline: " + err};
  /* Host instruction-set features only affect instruction selection, so the TM is
     swapped at the very end: the IR pipeline above (verify / O2 / codegen passes) must
     stay host-independent, otherwise the same .si would take different optimization
     paths on different machines and its output could not be compared byte-wise. There
     is no switch for this (see host_features.hh): it is another encoding of the same
     semantics. */
  const char *features = host_target_features();
  if (*features != '\0') {
    std::unique_ptr<TargetMachine> host_tm(
        TargetMachine::create(kTriple, features, &err));
    if (!host_tm)
      throw diag::CompileError{diag::Responsibility::OurBug,
                               diag::Stage::Codegen, diag::Span{}, err};
    tm = std::move(host_tm);
  }
  std::vector<uint8_t> out;
  if (!tm->emit_object(module(), &out, &err))
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Codegen,
                             diag::Span{}, err};
  return out;
}

} // namespace codegen
} // namespace simplexc
