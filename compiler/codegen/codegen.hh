/* codegen/codegen.hh - typed HIR -> LLVM IR (final codegen entry).
 *
 * Input is only `sema::Hir`: no frontend includes, no type inference, no const
 * folding, no overload resolution - each expression node carries its own `ty`
 * and casts are explicit `Cast` nodes. Narrow ints stay i64 bit patterns with
 * explicit masks; all type knowledge comes from the HIR node.
 * Bodies are emitted on demand (first `Call` to `Hir.funcs[i]`), so emission
 * order is the textual call order. Symbol names (`tc_main`,
 * `name[#L<lo>][$sig][$c<n>]`, `owner$name#L<line>`) are derived here because
 * the choice depends on emission-time facts; sema only gives a logical name
 * and `cap_index`.
 */
#pragma once

#include "../sema/hir.hh"
#include "../sema/types.hh"
#include "codegen_ctx.hh"
#include "diag/errors.hh"
#include "llvm_ffi.hh"
#include "passes/pass_manager.hh"

#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <map>
#include <memory>
#include <optional>
#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace codegen {

using diag::CompileError;
using diag::Responsibility;
using diag::Span;
using diag::Stage;
using sema::types::bool_type;
using sema::types::i64_type;
using sema::types::is_int;
using sema::types::kind_name;
using sema::types::kMask64;
using sema::types::make_array;
using sema::types::make_int;
using sema::types::mask_of;
using sema::types::ptr_type;
using sema::types::shift_mask;
using sema::types::storage_bytes;
using sema::types::str_type;
using sema::types::time_type;
using sema::types::Type;
using sema::types::TypeKind;
using sema::types::TypeRef;
using sema::types::void_type;

/* Codegen options. */
struct CodegenOptions {
  bool debug_info =
      false; /* adds only per-instruction DebugLoc lines: never changes machine code */
  std::string source_path; /* DWARF file name; inert unless debug_info */
  /* Mirror top-level scalar globals into a `tc_main` entry alloca (read once on
   * entry, written back on exit), so mem2reg/SROA turns them into phis after
   * inlining. Entry reads the current global value, so re-entering `tc_main`
   * stays bit-identical to using the global directly. Only first-class scalars
   * (Int / Ptr / Enum / Str): arrays and Structs on the stack would blow the
   * JIT thread stack. Switch `[opt] gsa` (`TC_OPT_GSA` overrides). */
  bool global_ssa = false;
  /* IR pass switches are read in `passes/pass_manager.cc`; codegen only calls
   * the pipeline after O2 and knows no concrete pass. */
};

/* Codegen. */
class Codegen {
public:
  explicit Codegen(const sema::Hir &hir,
                   const CodegenOptions &opts = CodegenOptions{});
  virtual ~Codegen();

  /* Must inline before verify when mirrored-global allocas live in the `tc_main`
   * frame: another `define` referencing them is invalid IR. */
  bool needs_pre_inline() const { return opts_.global_ssa; }

  const std::vector<std::string> &warnings() const { return warnings_; }
  int function_count() const {
    return fn_seen_ + 1;
  } /* includes the program root */

protected:
  void open_module(const char *name);
  LLVMContextRef ctx() const { return ctx_ ? ctx_->get() : nullptr; }
  LLVMModuleRef module() const { return mod_ ? mod_->get() : nullptr; }

  /* LLVM types and constants. */
  LLVMTypeRef val_ll(const Type &ty);
  LLVMTypeRef ll_type(const Type &ty);
  LLVMTypeRef storage_ll(const Type &ty);
  LLVMValueRef const_int(uint64_t v) const;
  LLVMValueRef const_ptr(uint64_t addr) const;
  /* Bit pattern -> storage-form constant (globals and aggregate fields). */
  LLVMValueRef const_for_storage(const V &v, diag::Span span);
  LLVMValueRef const_for_bits(const TypeRef &ty, uint64_t bits);
  LLVMValueRef field_storage_value(const V &v, const TypeRef &ty, int line);

  /* Current function context stack: `back()` is the function being emitted. */
  FnCtx &cur_fn() { return *fn_ctxs_.back(); }
  const FnCtx &cur_fn() const { return *fn_ctxs_.back(); }
  std::vector<std::unique_ptr<FnCtx>> fn_ctxs_;

  void mark_no_builtin(LLVMValueRef fnref);
  /* `decl_line < 1` reuses the call-site line (helpers and prefix functions have no declaration line). */
  FnCtx &begin_function(LLVMValueRef fnref, const TypeRef &ret_ty,
                        int decl_line = 0);
  /* Sets the current debug location to `line` inside `cur_fn()`'s subprogram scope;
   * a no-op with debug info off, so callers need no `opts_.debug_info` guard. */
  void set_loc(int line);
  void finish_function();
  LLVMBasicBlockRef new_block(const char *name);
  LLVMBasicBlockRef br_new_block(const char *name);
  LLVMValueRef alloca_in_entry(LLVMTypeRef ty, const std::string &name);
  LLVMValueRef alloca_slot(const TypeRef &ty, const std::string &name);

  /* Hot-loop annotation (`HNode::hot_cycle`, set by `opt/hot_cycle`): `s_While`
   * tags every instruction in the loop's new blocks with
   * `!annotation !{!"tc.hotcycle"}`. Best-effort only: later O2 folding may drop
   * it, and `field_dispatch` falls back when none is found. */
  LLVMValueRef hot_cycle_metadata();
  void mark_hot_blocks(LLVMBasicBlockRef after);
  LLVMValueRef hot_cycle_meta_ = nullptr;

  /* Scopes. */
  void bind(const std::string &name, Binding b);
  void bind_root_scope(const std::string &name, Binding b);
  const Binding *lookup(const std::string &name) const;

  /* Value helpers. */
  LLVMValueRef llv(const V &v);
  std::optional<uint64_t> pat_const(const V &v);
  LLVMValueRef pattern_of(const V &v);
  LLVMValueRef mask_ll(LLVMValueRef ll, int bits);
  /* Value -> target-type bit pattern. Every site that converts calls this, even
   * when the value already has the target type: the mask `and` is always
   * emitted, so skipping it changes the IR instruction stream. */
  V convert(const V &v, const TypeRef &target, int line);
  LLVMValueRef to_ptr(const V &v);
  /* Anchor pointer for the 4 KB bucket holding `page`, built lazily at the top of
   * the entry block: the in-bucket offset stays below 4096 and folds into the
   * `ldr/str` immediate, and BasicAA can still disambiguate constant offsets. */
  LLVMValueRef anchor_for(uint64_t page);
  V load_addr(LLVMValueRef p, const TypeRef &ty);
  void store_addr(LLVMValueRef p, const V &v, const TypeRef &ty, int line);
  std::pair<LLVMValueRef, TypeRef> lvalue(const sema::HNode &node);
  std::pair<LLVMValueRef, TypeRef> global_slot(int global_id, int line);
  /* Creates a global (initial value = `HirGlobal.init_bits`, written at full
   * `ty` width). Top-level globals are pre-built in `Program::make_globals`;
   * prefix globals are created on first reference. */
  std::pair<LLVMValueRef, TypeRef> add_global(const sema::HirGlobal &g);

  void lower_block(const sema::HNode &block);
  void lower_stmt(const sema::HNode &st);
  /* `if` / `elif` / `else` chain: all branches converge on one `ifend` block. */
  void lower_if_runtime(const std::vector<const sema::HNode *> &conds,
                        const std::vector<const sema::HNode *> &blocks,
                        const sema::HNode *else_block);
  void s_VarDecl(const sema::HNode &st);
  void s_Assign(const sema::HNode &st);
  void s_ExprStmt(const sema::HNode &st);
  void s_If(const sema::HNode &st);
  void s_While(const sema::HNode &st);
  void s_Break(const sema::HNode &st);
  void s_Return(const sema::HNode &st);
  void s_Switch(const sema::HNode &st);
  /* Inline asm: each instruction is encoded to bytes by `asm_x64::encode` and
   * re-emitted through one inline asm call. Operands that read or write
   * variables (register moves around the block) use operand constraints, not
   * bytes. */
  void s_Asm(const sema::HNode &st);
  /* mac `asm aarch64`: only mrs / brk are implemented, the rest reports unsupported. */
  void s_asm_aarch64(const sema::HNode &st);

  V e(const sema::HNode &node);
  V e_const(const sema::HNode &node);
  V e_strlit(const sema::HNode &node);
  V e_local(const sema::HNode &node);
  V e_global(const sema::HNode &node);
  V e_capture(const sema::HNode &node);
  V e_unary(const sema::HNode &node);
  V e_binary(const sema::HNode &node);
  V e_cond(const sema::HNode &node);
  V e_call(const sema::HNode &node);
  V e_member(const sema::HNode &node);
  V e_index(const sema::HNode &node);
  V e_cast(const sema::HNode &node);
  /* `Cast` is lowered separately: `e_cast` = `apply_cast(node, e(kid))`; a binary
   * op strips a top-level `Cast` off its operands, evaluates both sides, then
   * applies the casts - that evaluation order is observable. */
  V apply_cast(const sema::HNode &node, V v);
  std::pair<const sema::HNode *, V> eval_deferred(const sema::HNode &kid);
  V settle(const std::pair<const sema::HNode *, V> &d);
  V e_array_lit(const sema::HNode &node);
  V e_composite_lit(const sema::HNode &node);
  V e_template(const sema::HNode &node);

  /* Strings and template interpolation (length-prefixed payload, see `len_of`). */
  V string_literal(int string_id, int line);
  V template_expr(const sema::HNode &node);
  V str_concat(const V &a, const V &b, int line);
  LLVMValueRef render_part(LLVMValueRef cur, const V &v, int line);
  uint64_t part_capacity(const V &v, int line);
  LLVMValueRef write_literal(LLVMValueRef cur, const std::string &text,
                             int line);
  LLVMValueRef len_of(const V &obj, int line);
  /* Helpers emitted into the object with internal linkage: no external symbols. */
  LLVMValueRef ensure_dec_fn();
  LLVMValueRef ensure_copy_fn();
  LLVMValueRef ensure_streq_fn();
  LLVMValueRef ensure_clz_fn();
  LLVMValueRef ensure_ctz_fn();

  /* Operators: all types are read from the HIR node, never re-derived. */
  LLVMValueRef as_cond(const V &v, diag::Span span);
  V compare(const sema::HNode &node);
  V str_compare(const V &a, const V &b, int line, bool ne);
  V logical(const sema::HNode &node);
  V binop(const sema::HNode &node);
  LLVMValueRef sext64(LLVMValueRef ll, int bits);
  LLVMValueRef div(const std::string &op, LLVMValueRef x, LLVMValueRef y,
                   const Type &ty);

  /* Calls and on-demand emission. */
  LLVMValueRef emit_call(LLVMValueRef fnref,
                         const std::vector<LLVMValueRef> &args);
  /* Product-level symbol names; see the definitions for how they differ from
   * logical names (top-level names also need sema's `decl_line` / `line_suffix`). */
  std::string nested_owner() const;
  std::string symbol_of(const sema::HirFunc &f) const;
  std::string logical_name_of(const sema::HirFunc &f) const;
  LLVMValueRef ensure_func(int index);
  V call_func(const sema::HNode &node);
  V call_builtin(const sema::HNode &node);
  /* `kernel32.'Name'(...)`: call to an undefined symbol; the assembler emits a
   * 12-byte code stub for it. */
  V call_extern(const sema::HNode &node);
  /* Argument -> host LLVM parameter type (narrow ints truncate, `Ptr` uses inttoptr). */
  LLVMValueRef extern_arg(const V &v, const TypeRef &param_ty);
  V builtin_load(const sema::HNode &node);
  V builtin_store(const sema::HNode &node);
  V builtin_raw_cast(const sema::HNode &node);
  V builtin_asr(const sema::HNode &node);
  V builtin_clz(const sema::HNode &node);
  V builtin_ctz(const sema::HNode &node);
  V builtin_mods_mmio_write(const sema::HNode &node);
  V builtin_mods_mmio_read(const sema::HNode &node);
  /* `rol` / `ror` share one body: `left` only picks the direction of the two shift arms. */
  V builtin_rot(const sema::HNode &node, bool left);
  V builtin_minmax(const sema::HNode &node, bool is_min);
  V builtin_array(const sema::HNode &node);
  V builtin_random(const sema::HNode &node);
  V builtin_len(const sema::HNode &node);
  V builtin_ms(const sema::HNode &node);
  /* `heap_array` = `tc_array_alloc(n, 1)`; `set_array_len` backfills the `p[-8]`
   * header from the actual write cursor. */
  LLVMValueRef heap_array(LLVMValueRef count, int line);
  void set_array_len(LLVMValueRef payload, LLVMValueRef end, int line);
  /* Five optimized prefix functions: with `HirFunc.pre_body != None` the body is
   * not compiled at all. */
  V call_prefix(const sema::HirFunc &f, const sema::HNode &node);
  LLVMValueRef get_extern(const std::string &name, const TypeRef &ret_ty,
                          const std::vector<TypeRef> &param_tys);
  LLVMValueRef ensure_prefix_fn(const std::string &name, const TypeRef &ret_ty,
                                const std::vector<TypeRef> &param_tys,
                                diag::Span span);
  void body_get_time();
  void body_sleep();
  void body_memory_clear();
  void body_memory_copy();
  LLVMValueRef byte_loop_prologue(unsigned n_param, LLVMBasicBlockRef *head_out,
                                  LLVMValueRef *n_out);

  /* Aggregates. */
  V array_literal(const sema::HNode &node);
  V empty_array(const TypeRef &arr_ty, int line);
  V composite_literal(const sema::HNode &node);

  /* State from `Hir`; HIR has already computed everything, only LLVM handles live here. */
  const sema::Hir &hir_;
  std::map<std::string, LLVMTypeRef> struct_ll_;
  std::map<std::string, std::pair<LLVMValueRef, TypeRef>>
      globals_;               /* global name -> (global, type) */
  std::map<int, V> str_pool_; /* `Hir.strings` index -> constant value */
  /* `Hir.consts` index (non-int constants) -> emitted constant. Referenced N times
   * still yields one global, so the object never carries duplicate globals. */
  std::map<int, V> const_pool_;
  int array_serial_ = 0;
  std::map<std::string, LLVMValueRef> helpers_;
  /* Prefix function / external symbol cache (keys like `prefix:get_time` /
   * `extern:Sleep`): each symbol is declared once. */
  std::map<std::string, LLVMValueRef> fns_;
  std::vector<LLVMValueRef>
      fnrefs_; /* `Hir.funcs` index -> emitted function (top-level instance) */
  /* Nested def instances, keyed by (owner, `Hir.funcs` index). Each distinct outer
   * caller emits its own copy, so merging would shrink the object. */
  std::map<std::pair<std::string, int>, LLVMValueRef> nested_fnrefs_;

  std::unique_ptr<Context> ctx_;
  std::unique_ptr<Module> mod_;
  /* Declared after `mod_`: destruction is reversed, and `DebugInfo` must die
   * before the module and context (it holds a DIBuilder pointing back at the module). */
  std::unique_ptr<DebugInfo> dbg_;
  CodegenOptions opts_;
  LLVMTypeRef i64_ = nullptr;
  LLVMTypeRef ptr_ = nullptr;
  LLVMTypeRef void_ty_ = nullptr;
  std::map<unsigned, LLVMTypeRef> int_types_;
  /* Section anchors (`to_ptr`): constant addresses are bucketed by 4 KB, one i64
   * global holding the page base per bucket, loaded volatile inside the function.
   * The in-bucket offset stays below 4096 and folds into the `ldr/str` immediate,
   * and BasicAA can still prove constant offsets disjoint. */
  std::map<uint64_t, LLVMValueRef> anchor_slots_;
  int fn_seen_ = 0;
  std::vector<std::string> warnings_;
};

/* Program. */
class Program : public Codegen {
public:
  explicit Program(const sema::Hir &hir,
                   const CodegenOptions &opts = CodegenOptions{});

  /* Builds the module: program root -> `tc_main`, other instances emitted on demand. */
  void build();
  std::string ir_text() const;

  /* IR text after O2 (`ir_text()` is pre-optimization). Clones the module and runs
   * `default<O2>` on the clone, leaving `emit_object()`'s module untouched. */
  std::string ir_text_optimized() const;

  /* Number of scalar globals taken over by global mirroring (the `gsa` line of
   * `hook.log`). 0 = off or nothing matched. */
  long global_ssa_count() const {
    return static_cast<long>(mirrored_globals_.size());
  }

  /* `ctx` gives IR passes the task_id / dump dir; `runs` collects per-pass stats.
   * Both may be null: null context = no dump, null runs = stats dropped. */
  std::vector<uint8_t> emit_object(const CodegenContext *ctx = nullptr,
                                   std::vector<diag::PassRun> *runs = nullptr);

private:
  void make_types();
  void make_globals();
  void emit_main();
  /* Global mirroring (`opts_.global_ssa`): allocate alloca and copy on entry;
   * write back on exit. */
  void mirror_globals();
  void writeback_globals();
  std::vector<std::pair<LLVMValueRef, LLVMValueRef>>
      mirrored_globals_; /* (global, mirror alloca) */
};

} // namespace codegen
} // namespace simplexc
