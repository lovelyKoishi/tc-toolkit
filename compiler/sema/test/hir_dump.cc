/* sema/test/hir_dump.cc - one-line-per-node text dump of HIR (tests only, not on the product
 * path). Invariants live in `check_invariants.hh`; both use the same tree path spelling.
 *
 * Golden contract: fixed field order, one node per line as `Kind field... span=line:col`,
 * 2-space indent per level, subtrees right after their parent, no pointers, addresses or
 * capacities, so the dump changes only when semantics change.
 * Type spellings (`U32`/`Bool`/`Arr[U8]`/`Struct.Name`/`Enum.Name/bits`) are dump-only, not the
 * instance-key normalization; the enum `/bits` is the storage width, not the machine word. */
#include "hir_dump.hh"
#include "hir_test_util.hh"

#include <cstddef>
#include <cstdio>
#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace sema {

using test::hkind_name;
using test::quoted;

namespace {

const char *hprebody_name(HPreBody k) {
  switch (k) {
  case HPreBody::None:
    return "none";
  case HPreBody::GetTime:
    return "get_time";
  case HPreBody::Sleep:
    return "sleep";
  case HPreBody::MemoryClear:
    return "memory_clear";
  case HPreBody::MemoryCopy:
    return "memory_copy";
  case HPreBody::ThreadExit:
    return "thread_exit";
  }
  return "?";
}

const char *hunop_name(HUnOp op) {
  switch (op) {
  case HUnOp::Neg:
    return "neg";
  case HUnOp::Not:
    return "not";
  case HUnOp::BitNot:
    return "bitnot";
  }
  return "?";
}

const char *hbinop_name(HBinOp op) {
  switch (op) {
  case HBinOp::Add:
    return "add";
  case HBinOp::Sub:
    return "sub";
  case HBinOp::Mul:
    return "mul";
  case HBinOp::Div:
    return "div";
  case HBinOp::Rem:
    return "rem";
  case HBinOp::BitAnd:
    return "bitand";
  case HBinOp::BitOr:
    return "bitor";
  case HBinOp::BitXor:
    return "bitxor";
  case HBinOp::Shl:
    return "shl";
  case HBinOp::Shr:
    return "shr";
  case HBinOp::Eq:
    return "eq";
  case HBinOp::Ne:
    return "ne";
  case HBinOp::Lt:
    return "lt";
  case HBinOp::Le:
    return "le";
  case HBinOp::Gt:
    return "gt";
  case HBinOp::Ge:
    return "ge";
  case HBinOp::StrEq:
    return "streq";
  case HBinOp::StrNe:
    return "strne";
  case HBinOp::LogAnd:
    return "logand";
  case HBinOp::LogOr:
    return "logor";
  }
  return "?";
}

const char *hcast_name(HCastKind k) {
  switch (k) {
  case HCastKind::Trunc:
    return "trunc";
  case HCastKind::Sext:
    return "sext";
  case HCastKind::Zext:
    return "zext";
  case HCastKind::PtrToInt:
    return "ptrtoint";
  case HCastKind::IntToPtr:
    return "inttoptr";
  case HCastKind::Raw:
    return "raw";
  }
  return "?";
}

std::string indent_of(int depth) {
  return std::string(static_cast<std::size_t>(depth) * 2, ' ');
}

std::string hex64(uint64_t v) {
  char buf[32];
  std::snprintf(buf, sizeof buf, "0x%llx", static_cast<unsigned long long>(v));
  return std::string(buf);
}

std::string ty_text(const types::TypeRef &ty) {
  if (ty == nullptr)
    return "?";
  switch (ty->kind) {
  case types::TypeKind::Void:
    return "Void";
  case types::TypeKind::Int:
    if (ty->is_bool)
      return "Bool";
    return std::string(ty->is_signed ? "S" : "U") + std::to_string(ty->bits);
  case types::TypeKind::Ptr:
    return "Ptr";
  case types::TypeKind::Str:
    return "Str";
  case types::TypeKind::Enum:
    return "Enum." + ty->name + "/" + std::to_string(ty->bits);
  case types::TypeKind::Struct:
    return "Struct." + ty->name;
  case types::TypeKind::Array:
    return "Arr[" + ty_text(ty->elem) + "]";
  }
  return "?";
}

void dump_node(std::string &out, const HNode &n, int depth) {
  out += indent_of(depth);
  out += hkind_name(n.kind);
  switch (n.kind) {
  case HKind::Const:
    out += " ty=" + ty_text(n.ty);
    /* Non-integer constants print their identity: every reference to `const #` carries the same id. */
    if (n.const_id >= 0) {
      out += " const_id=" + std::to_string(n.const_id);
    } else {
      out += " const=" + hex64(n.const_bits);
    }
    break;
  case HKind::StrLit:
    out += " ty=" + ty_text(n.ty) + " string=" + std::to_string(n.string_id);
    break;
  case HKind::Local:
  case HKind::VarDecl:
    out += " ty=" + ty_text(n.ty) + " name=" + quoted(n.name);
    break;
  case HKind::Global:
    out += " ty=" + ty_text(n.ty) + " global=" + std::to_string(n.global_id);
    break;
  case HKind::Capture:
    out +=
        " ty=" + ty_text(n.ty) + " capture=" + std::to_string(n.capture_index);
    break;
  case HKind::Unary:
    out += " ty=" + ty_text(n.ty) + " op=" + hunop_name(n.un_op);
    break;
  case HKind::Binary:
    out += " ty=" + ty_text(n.ty) + " op=" + hbinop_name(n.bin_op);
    break;
  case HKind::Cond:
  case HKind::Index:
  case HKind::ArrayLit:
  case HKind::CompositeLit:
  case HKind::Template:
    out += " ty=" + ty_text(n.ty);
    break;
  case HKind::Call:
    out += " ty=" + ty_text(n.ty) + " callee=";
    switch (n.callee.kind) {
    case HCalleeKind::Func:
      out += "func:";
      break;
    case HCalleeKind::Builtin:
      out += "builtin:";
      break;
    case HCalleeKind::Extern:
      out += "extern:";
      break;
    }
    out += std::to_string(n.callee.index);
    break;
  case HKind::Member:
    out += " ty=" + ty_text(n.ty) + " field=" + std::to_string(n.field_index) +
           " offset=" + std::to_string(n.offset);
    break;
  case HKind::Cast:
    out += " ty=" + ty_text(n.ty) + " cast=" + hcast_name(n.cast_kind);
    break;
  case HKind::While:
  case HKind::Break:
    out += " label=" + quoted(n.label);
    break;
  case HKind::Block:
  case HKind::Assign:
  case HKind::ExprStmt:
  case HKind::If:
  case HKind::Switch:
  case HKind::Return:
    break;
  /* Instructions print inline as `line:mnemonic operands` - the only projection of block contents. */
  case HKind::Asm:
    for (const HAsmInst &in : n.asm_insts) {
      out += " [" + std::to_string(in.line) + ":" + in.mnemonic;
      for (const std::string &op : in.ops)
        out += " " + op;
      out += "]";
    }
    break;
  }
  out += " span=" + std::to_string(n.span.line) + ":" +
         std::to_string(n.span.col) + "\n";
  for (const HNode &kid : n.kids)
    dump_node(out, kid, depth + 1);
}

void dump_func(std::string &out, const char *tag, const HirFunc &fn,
               int depth) {
  out += indent_of(depth) + tag + " key=" + quoted(fn.key) +
         " name=" + quoted(fn.name) + " inst_sig=" + quoted(fn.inst_sig) +
         " pre_body=" + hprebody_name(fn.pre_body) +
         " cap_index=" + std::to_string(fn.cap_index) +
         " decl_line=" + std::to_string(fn.decl_line) +
         " line_suffix=" + (fn.line_suffix ? "1" : "0") +
         " ret=" + ty_text(fn.ret) +
         " params=" + std::to_string(fn.params.size()) +
         " caps=" + std::to_string(fn.caps.size()) + "\n";
  for (std::size_t i = 0; i < fn.params.size(); ++i) {
    out += indent_of(depth + 1) + "param[" + std::to_string(i) +
           "] name=" + quoted(fn.params[i].name) +
           " ty=" + ty_text(fn.params[i].ty) + "\n";
  }
  for (std::size_t i = 0; i < fn.caps.size(); ++i) {
    out += indent_of(depth + 1) + "capture[" + std::to_string(i) +
           "] name=" + quoted(fn.caps[i].name) +
           " ty=" + ty_text(fn.caps[i].ty) +
           " index=" + std::to_string(fn.caps[i].index) + "\n";
  }
  dump_node(out, fn.body, depth + 1);
}

} // namespace

std::string dump(const Hir &hir) {
  std::string out;
  out += "Hir funcs=" + std::to_string(hir.funcs.size()) +
         " globals=" + std::to_string(hir.globals.size()) +
         " externs=" + std::to_string(hir.externs.size()) +
         " consts=" + std::to_string(hir.consts.size()) +
         " strings=" + std::to_string(hir.strings.size()) +
         " structs=" + std::to_string(hir.structs.size()) + "\n";
  for (std::size_t i = 0; i < hir.strings.size(); ++i) {
    out += indent_of(1) + "string[" + std::to_string(i) +
           "] bytes=" + quoted(hir.strings[i].bytes) +
           " cstring=" + (hir.strings[i].cstring ? "true" : "false") + "\n";
  }
  for (std::size_t i = 0; i < hir.globals.size(); ++i) {
    out += indent_of(1) + "global[" + std::to_string(i) +
           "] name=" + quoted(hir.globals[i].name) +
           " ty=" + ty_text(hir.globals[i].ty) + "\n";
  }
  for (std::size_t i = 0; i < hir.externs.size(); ++i) {
    const HirExtern &ext = hir.externs[i];
    out += indent_of(1) + "extern[" + std::to_string(i) +
           "] name=" + quoted(ext.name) + " ty=" + ty_text(ext.ty) + " shape=" +
           (ext.shape == HExternShape::OutParam64 ? "outparam64" : "direct") +
           " params=";
    for (std::size_t j = 0; j < ext.params.size(); ++j) {
      if (j != 0)
        out += ",";
      out += ty_text(ext.params[j]);
    }
    out += "\n";
  }
  for (std::size_t i = 0; i < hir.consts.size(); ++i) {
    const HirConst &c = hir.consts[i];
    out += indent_of(1) + "const[" + std::to_string(i) +
           "] name=" + quoted(c.name) + " ty=" + ty_text(c.ty);
    /* Empty `value.ty` means an integer constant (value in `bits`); otherwise the folded value
     * prints in full, since references only carry `const_id`. */
    if (c.value.ty == nullptr) {
      out += " value=" + hex64(c.bits);
    } else {
      out += " value=" + std::string(hkind_name(c.value.kind));
    }
    out += "\n";
    if (c.value.ty != nullptr)
      dump_node(out, c.value, 2);
  }
  for (std::size_t i = 0; i < hir.structs.size(); ++i) {
    const HirStruct &st = hir.structs[i];
    out += indent_of(1) + "struct[" + std::to_string(i) +
           "] name=" + quoted(st.name) + " bits=" + std::to_string(st.bits) +
           "\n";
    for (std::size_t j = 0; j < st.fields.size(); ++j) {
      out += indent_of(2) + "field[" + std::to_string(j) +
             "] name=" + quoted(st.fields[j].name) +
             " ty=" + ty_text(st.fields[j].ty) +
             " offset=" + std::to_string(st.fields[j].offset) + "\n";
    }
  }
  dump_func(out, "main", hir.main, 1);
  for (std::size_t i = 0; i < hir.funcs.size(); ++i) {
    dump_func(out, ("func[" + std::to_string(i) + "]").c_str(), hir.funcs[i],
              1);
  }
  return out;
}

} // namespace sema
} // namespace simplexc
