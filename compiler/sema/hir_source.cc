/* sema/hir_source.cc - HIR to source-shaped text view for analysis only; it does not
 * round-trip. HIR is desugared (functions are monomorphised, implicit conversions are
 * explicit `Cast`, constants are folded, enum member names, asm arch/os headers and
 * extern library names are gone), so re-parsing this text does not yield the same tree.
 *
 * Layout: strings, structs, enums, globals, consts, externs, main, then each instance.
 * Changing it means updating the `*_selftest` goldens.
 * Expressions get minimal parentheses per `expr_prec()`, which must stay in sync with
 * `prec()` in `frontend/parser.cc`; unknown shapes print `<?>` instead of aborting.
 * Comments use `//` only and never appear inside an expression: cast kinds are
 * collected at the end of the statement line. */
#include "hir_source.hh"

#include <cstddef>
#include <cstdint>
#include <set>
#include <string>
#include <utility>
#include <vector>

#include "builtins.hh"
#include "const_eval.hh" /* const_eval::as_signed */

namespace simplexc {
namespace sema {
namespace {

/* ---- small helpers */

std::string indent(int depth) {
  return std::string(static_cast<std::size_t>(depth) * 2, ' ');
}

/* `Enum.X/8` prints as `X` and `Struct.Point` as `Point`: the view spells type names
 * the way source does. */
std::string ty_src(const types::TypeRef &ty) {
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
  case types::TypeKind::Struct:
    return ty->name.empty() ? std::string("?") : ty->name;
  case types::TypeKind::Array:
    return "Arr[" + ty_src(ty->elem) + "]";
  }
  return "?";
}

const char *op_token(HBinOp op) {
  switch (op) {
  case HBinOp::Add:
    return "+";
  case HBinOp::Sub:
    return "-";
  case HBinOp::Mul:
    return "*";
  case HBinOp::Div:
    return "/";
  case HBinOp::Rem:
    return "%";
  case HBinOp::BitAnd:
    return "&";
  case HBinOp::BitOr:
    return "|";
  case HBinOp::BitXor:
    return "^";
  case HBinOp::Shl:
    return "<<";
  case HBinOp::Shr:
    return ">>";
  case HBinOp::Eq:
  case HBinOp::StrEq:
    return "==";
  case HBinOp::Ne:
  case HBinOp::StrNe:
    return "!=";
  case HBinOp::Lt:
    return "<";
  case HBinOp::Le:
    return "<=";
  case HBinOp::Gt:
    return ">";
  case HBinOp::Ge:
    return ">=";
  case HBinOp::LogAnd:
    return "&&";
  case HBinOp::LogOr:
    return "||";
  }
  return "?";
}

/* Must stay in sync with `prec()` in `frontend/parser.cc`: gaps between levels are
 * fine, relative order is not. Getting it wrong makes the re-parsed tree diverge from
 * the source HIR; the goldens catch it. */
int expr_prec(HBinOp op) {
  switch (op) {
  case HBinOp::LogOr:
    return 1;
  case HBinOp::LogAnd:
    return 2;
  case HBinOp::Eq:
  case HBinOp::Ne:
  case HBinOp::StrEq:
  case HBinOp::StrNe:
    return 3;
  case HBinOp::Lt:
  case HBinOp::Le:
  case HBinOp::Gt:
  case HBinOp::Ge:
    return 4;
  case HBinOp::Add:
  case HBinOp::Sub:
  case HBinOp::BitOr:
  case HBinOp::BitXor:
  case HBinOp::BitAnd:
    return 6;
  case HBinOp::Mul:
  case HBinOp::Div:
  case HBinOp::Rem:
  case HBinOp::Shl:
  case HBinOp::Shr:
    return 10;
  }
  return 0;
}

const char *un_op_token(HUnOp op) {
  switch (op) {
  case HUnOp::Neg:
    return "-";
  case HUnOp::Not:
    return "!";
  case HUnOp::BitNot:
    return "~";
  }
  return "?";
}

const char *cast_kind_text(HCastKind k) {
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

const char *pre_body_text(HPreBody k) {
  switch (k) {
  case HPreBody::None:
    return "none";
  case HPreBody::GetTime:
    return "GetTime";
  case HPreBody::Sleep:
    return "Sleep";
  case HPreBody::MemoryClear:
    return "MemoryClear";
  case HPreBody::MemoryCopy:
    return "MemoryCopy";
  case HPreBody::ThreadExit:
    return "ThreadExit";
  }
  return "?";
}

/* Source string literals are single-quoted (`c'...'` is the zero-terminated form).
 * HIR stores decoded bytes, so re-encode with the reference's narrow escape table:
 * `\n` is a newline, `\t` decodes to 0x08 (backspace, not tab), and every other byte is
 * emitted as is because the table keeps the backslash verbatim in all other escapes.
 * Viewing only: a string with real backslashes or quotes may not decode back the same. */
std::string quote_bytes(const std::string &s, bool cstring) {
  std::string out = cstring ? "c'" : "'";
  for (const char ch : s) {
    switch (ch) {
    case '\n':
      out += "\\n";
      break;
    case '\b':
      out += "\\t"; /* source `\t` decodes to 0x08 */
      break;
    case '\'':
      out += "\\'";
      break;
    default:
      out += ch;
      break;
    }
  }
  out += "'";
  return out;
}

/* Spelling of non-integer constants, matching the corpus: `raw_cast(<T>, value)`.
 * Aggregate and pointer initialisers are only a u64 bit pattern, and `<T> value` would
 * read as a conversion. */
std::string raw_cast_literal(const types::TypeRef &ty, uint64_t bits) {
  return "raw_cast(<" + ty_src(ty) + ">, " + std::to_string(bits) + ")";
}

/* Spelling of `Int` / `Bool` constants. `bits` is already truncated to the type (the
 * Const convention in hir.hh); signed types are reinterpreted as negative, matching the
 * corpus, which writes the type name followed by a negative value. */
std::string int_literal(const types::TypeRef &ty, uint64_t bits) {
  if (ty == nullptr)
    return std::to_string(bits);
  if (ty->kind == types::TypeKind::Int && ty->is_bool)
    return bits != 0 ? "true" : "false";
  if (ty->kind == types::TypeKind::Int && ty->is_signed) {
    const int64_t v = const_eval::as_signed(bits, ty->bits);
    return ty_src(ty) + " " + std::to_string(v);
  }
  return ty_src(ty) + " " + std::to_string(bits);
}

/* ---- printer */

class Printer {
public:
  Printer(const Hir &hir, const SourceViewOptions &opt)
      : hir_(hir), opt_(opt) {}

  std::string run();

private:
  const Hir &hir_;
  const SourceViewOptions &opt_;
  std::string out_;

  /* Function being printed; a `Capture` node only carries a slot index, so the name
   * is looked up here. */
  const HirFunc *cur_ = nullptr;

  void line(int depth, const std::string &s) {
    out_ += indent(depth) + s + "\n";
  }

  static const HNode *kid(const HNode &n, std::size_t i) {
    return i < n.kids.size() ? &n.kids[i] : nullptr;
  }

  std::string span_suffix(const HNode &n) const {
    return opt_.show_spans ? "  // L" + std::to_string(n.span.line) : "";
  }

  static std::string with_comment(const std::string &s,
                                  const std::string &comment) {
    return comment.empty() ? s : s + "  // " + comment;
  }

  static void merge_casts(std::string *comment,
                          const std::vector<std::string> &casts) {
    if (casts.empty())
      return;
    std::string list;
    std::set<std::string> seen;
    for (const std::string &c : casts) {
      if (!seen.insert(c).second)
        continue;
      if (!list.empty())
        list += ",";
      list += c;
    }
    if (list.empty())
      return;
    if (!comment->empty())
      *comment += "; ";
    *comment += "cast=" + list;
  }

  static std::string const_ref(const std::string &name) {
    if (name.empty())
      return "#?";
    /* `HirConst::name` already carries the `#` spelling; do not add another. */
    return name[0] == '#' ? name : "#" + name;
  }

  std::string const_text(const HNode &n) const {
    if (n.const_id >= 0 &&
        static_cast<std::size_t>(n.const_id) < hir_.consts.size()) {
      return const_ref(hir_.consts[static_cast<std::size_t>(n.const_id)].name);
    }
    if (n.ty != nullptr && n.ty->kind == types::TypeKind::Enum) {
      return (n.ty->name.empty() ? std::string("?") : n.ty->name) + " " +
             std::to_string(n.const_bits);
    }
    return int_literal(n.ty, n.const_bits);
  }

  /* Value of one pool constant (the right side of `const #X = ...`). Integer constants
   * only carry `bits`; folded aggregate, string and array values live in `value`. */
  std::string const_value_text(const HirConst &c) const {
    if (c.value.ty == nullptr) {
      if (c.ty != nullptr && c.ty->kind == types::TypeKind::Int)
        return int_literal(c.ty, c.bits);
      if (c.ty != nullptr && c.ty->kind == types::TypeKind::Enum) {
        return (c.ty->name.empty() ? std::string("?") : c.ty->name) + " " +
               std::to_string(c.bits);
      }
      return raw_cast_literal(c.ty, c.bits);
    }
    return expr(c.value, 0, nullptr);
  }

  std::string string_text(int id) const {
    if (id >= 0 && static_cast<std::size_t>(id) < hir_.strings.size()) {
      const HirString &s = hir_.strings[static_cast<std::size_t>(id)];
      return quote_bytes(s.bytes, s.cstring);
    }
    return "''";
  }

  std::string field_text(const HNode &n) const {
    const HNode *base = kid(n, 0);
    if (base != nullptr && base->ty != nullptr &&
        base->ty->kind == types::TypeKind::Struct) {
      if (n.field_index >= 0 &&
          static_cast<std::size_t>(n.field_index) < base->ty->fields.size()) {
        return base->ty->fields[static_cast<std::size_t>(n.field_index)].first;
      }
    }
    return n.field_index >= 0 ? "<#" + std::to_string(n.field_index) + ">"
                              : "<field?>";
  }

  std::string callee_text(const HCallee &c) const {
    switch (c.kind) {
    case HCalleeKind::Func:
      if (c.index >= 0 &&
          static_cast<std::size_t>(c.index) < hir_.funcs.size()) {
        const HirFunc &f = hir_.funcs[static_cast<std::size_t>(c.index)];
        return opt_.use_def_names ? f.name : f.key;
      }
      return "<func?>";
    case HCalleeKind::Builtin:
      return hbuiltin_name(static_cast<HBuiltin>(c.index));
    case HCalleeKind::Extern:
      if (c.index >= 0 &&
          static_cast<std::size_t>(c.index) < hir_.externs.size()) {
        return "kernel32.'" +
               hir_.externs[static_cast<std::size_t>(c.index)].name + "'";
      }
      return "<extern?>";
    }
    return "<?>";
  }

  std::string capture_name(int index) const {
    if (cur_ != nullptr && index >= 0 &&
        static_cast<std::size_t>(index) < cur_->caps.size()) {
      return cur_->caps[static_cast<std::size_t>(index)].name;
    }
    return "<capture" + std::to_string(index) + ">";
  }

  /* Expression. `min_prec` is the binding strength the caller requires (0 at the top);
   * when `casts` is non-null, cast kinds seen on the way are collected into it and
   * attached as one comment at the end of the statement line. */
  std::string expr(const HNode &n, int min_prec,
                   std::vector<std::string> *casts) const {
    switch (n.kind) {
    case HKind::Const:
      return const_text(n);
    case HKind::StrLit:
      return string_text(n.string_id);
    case HKind::Local:
      return n.name.empty() ? "<local>" : n.name;
    case HKind::Global:
      if (n.global_id >= 0 &&
          static_cast<std::size_t>(n.global_id) < hir_.globals.size()) {
        return hir_.globals[static_cast<std::size_t>(n.global_id)].name;
      }
      return "<global?>";
    case HKind::Capture:
      return capture_name(n.capture_index);
    case HKind::Unary: {
      const HNode *k = kid(n, 0);
      std::string s = std::string(un_op_token(n.un_op)) +
                      (k != nullptr ? expr(*k, 11, casts) : std::string("<?>"));
      return min_prec > 11 ? "(" + s + ")" : s;
    }
    case HKind::Binary: {
      const int p = expr_prec(n.bin_op);
      const HNode *l = kid(n, 0);
      const HNode *r = kid(n, 1);
      std::string s =
          (l != nullptr ? expr(*l, p, casts) : std::string("<?>")) + " " +
          op_token(n.bin_op) + " " +
          (r != nullptr ? expr(*r, p + 1, casts) : std::string("<?>"));
      return p < min_prec ? "(" + s + ")" : s;
    }
    case HKind::Cond: {
      const HNode *c = kid(n, 0);
      const HNode *a = kid(n, 1);
      const HNode *b = kid(n, 2);
      std::string s =
          (c != nullptr ? expr(*c, 0, casts) : std::string("<?>")) + " ? " +
          (a != nullptr ? expr(*a, 0, casts) : std::string("<?>")) + " : " +
          (b != nullptr ? expr(*b, 0, casts) : std::string("<?>"));
      return min_prec > 0 ? "(" + s + ")" : s;
    }
    case HKind::Call: {
      if (n.callee.kind == HCalleeKind::Builtin) {
        const HBuiltin b = static_cast<HBuiltin>(n.callee.index);
        /* These three builtins have a type argument in source that HIR keeps on the
         * call node's `ty`: `load(<T>, p)` / `raw_cast(<T>, v)` / `array(<T>, n)`. */
        if (b == HBuiltin::Load || b == HBuiltin::RawCast ||
            b == HBuiltin::Array) {
          std::string type_arg = ty_src(n.ty);
          if (b == HBuiltin::Array && n.ty != nullptr &&
              n.ty->kind == types::TypeKind::Array) {
            type_arg = ty_src(n.ty->elem);
          }
          std::string s = std::string(hbuiltin_name(b)) + "(<" + type_arg + ">";
          for (const HNode &k : n.kids)
            s += ", " + expr(k, 0, casts);
          s += ")";
          return s;
        }
        /* The prefix pass inserts `global_seed` as the first kid of `random`; source
         * does not spell it. */
        if (b == HBuiltin::Random) {
          std::size_t first = 0;
          if (!n.kids.empty() && n.kids[0].kind == HKind::Global &&
              n.kids[0].global_id >= 0 &&
              static_cast<std::size_t>(n.kids[0].global_id) <
                  hir_.globals.size() &&
              hir_.globals[static_cast<std::size_t>(n.kids[0].global_id)]
                      .name == "global_seed") {
            first = 1;
          }
          std::string s = "random(";
          for (std::size_t i = first; i < n.kids.size(); ++i) {
            if (i != first)
              s += ", ";
            s += expr(n.kids[i], 0, casts);
          }
          s += ")";
          return s;
        }
        /* Method sugar: source writes `x.len()` / `x.ms()`, HIR keeps a builtin call.
         * The receiver is always parenthesised: `S64 7.ms()` would parse as
         * `S64 (7.ms())`, not as "take 7, then .ms()". */
        if ((b == HBuiltin::Len || b == HBuiltin::Ms) && n.kids.size() == 1) {
          return "(" + expr(n.kids[0], 0, casts) + ")" +
                 (b == HBuiltin::Len ? ".len()" : ".ms()");
        }
      }
      std::string s = callee_text(n.callee) + "(";
      for (std::size_t i = 0; i < n.kids.size(); ++i) {
        if (i != 0)
          s += ", ";
        s += expr(n.kids[i], 0, casts);
      }
      s += ")";
      return s;
    }
    case HKind::Member: {
      const HNode *k = kid(n, 0);
      std::string s =
          (k != nullptr ? expr(*k, 12, casts) : std::string("<?>")) + "." +
          field_text(n);
      return min_prec > 12 ? "(" + s + ")" : s;
    }
    case HKind::Index: {
      const HNode *b = kid(n, 0);
      const HNode *i = kid(n, 1);
      std::string s =
          (b != nullptr ? expr(*b, 12, casts) : std::string("<?>")) + "[" +
          (i != nullptr ? expr(*i, 0, casts) : std::string("<?>")) + "]";
      return min_prec > 12 ? "(" + s + ")" : s;
    }
    case HKind::Cast: {
      const HNode *k = kid(n, 0);
      /* A same-type `Raw` is a bookkeeping node from unification with no source
       * spelling: printing it would parse back as an explicit cast and add a layer.
       * Swallowing it keeps the view closer to source. */
      if (n.cast_kind == HCastKind::Raw && k != nullptr && k->ty != nullptr &&
          n.ty != nullptr && ty_src(k->ty) == ty_src(n.ty)) {
        return expr(*k, min_prec, casts);
      }
      if (casts != nullptr) {
        /* Same-type casts also get a node: `e_cast` in analyze.cc emits `Trunc` when
         * `same_val_ty` matches. It is an identity mask and removed at O2, so print
         * `same` to keep a dump reader from taking it for a real narrowing. */
        const bool same_ty = k != nullptr && k->ty != nullptr &&
                             n.ty != nullptr && ty_src(k->ty) == ty_src(n.ty);
        casts->push_back(same_ty ? "same" : cast_kind_text(n.cast_kind));
      }
      std::string s = ty_src(n.ty) + " (" +
                      (k != nullptr ? expr(*k, 0, casts) : std::string("<?>")) +
                      ")";
      return min_prec > 11 ? "(" + s + ")" : s;
    }
    case HKind::ArrayLit: {
      if (n.kids.empty())
        return ty_src(n.ty) + " []";
      std::string s = "[";
      for (std::size_t i = 0; i < n.kids.size(); ++i) {
        if (i != 0)
          s += ", ";
        s += expr(n.kids[i], 0, casts);
      }
      s += "]";
      return s;
    }
    case HKind::CompositeLit: {
      const bool is_struct =
          n.ty != nullptr && n.ty->kind == types::TypeKind::Struct;
      std::string s = (is_struct ? n.ty->name : std::string("?")) + " {";
      for (std::size_t i = 0; i < n.kids.size(); ++i) {
        std::string fname = "<#" + std::to_string(i) + ">";
        if (is_struct && i < n.ty->fields.size())
          fname = n.ty->fields[i].first;
        if (i != 0)
          s += ", ";
        s += fname + ": " + expr(n.kids[i], 0, casts);
      }
      s += "}";
      return s;
    }
    case HKind::Template: {
      std::string s = "`";
      for (std::size_t i = 0; i < n.kids.size(); ++i) {
        const HNode &k = n.kids[i];
        if (i % 2 == 0) {
          if (k.string_id >= 0 &&
              static_cast<std::size_t>(k.string_id) < hir_.strings.size()) {
            s += hir_.strings[static_cast<std::size_t>(k.string_id)].bytes;
          }
        } else {
          s += "{" + expr(k, 0, casts) + "}";
        }
      }
      s += "`";
      return s;
    }
    case HKind::Block:
    case HKind::VarDecl:
    case HKind::Assign:
    case HKind::ExprStmt:
    case HKind::If:
    case HKind::While:
    case HKind::Switch:
    case HKind::Break:
    case HKind::Return:
    case HKind::Asm:
      return "<stmt>";
    }
    return "<?>";
  }

  /* Statements. */
  void stmt(const HNode &n, int depth) {
    switch (n.kind) {
    case HKind::Block: {
      line(depth, "{" + span_suffix(n));
      for (const HNode &k : n.kids)
        stmt(k, depth + 1);
      line(depth, "}");
      break;
    }
    case HKind::VarDecl: {
      std::vector<std::string> casts;
      std::string s =
          "var " + (n.name.empty() ? std::string("<unnamed>") : n.name);
      std::string comment;
      if (n.kids.empty()) {
        s += ": " + ty_src(n.ty);
        if (opt_.annotate)
          comment = "no-init (sema-synthesized)";
      } else {
        s += " = " + expr(n.kids[0], 0, opt_.annotate ? &casts : nullptr);
        if (opt_.show_types)
          comment = "ty=" + ty_src(n.ty);
      }
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      break;
    }
    case HKind::Assign: {
      std::vector<std::string> casts;
      const HNode *l = kid(n, 0);
      const HNode *r = kid(n, 1);
      std::string s =
          (l != nullptr ? expr(*l, 0, nullptr) : std::string("<?>")) + " = " +
          (r != nullptr ? expr(*r, 0, opt_.annotate ? &casts : nullptr)
                        : std::string("<?>"));
      std::string comment;
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      break;
    }
    case HKind::ExprStmt: {
      const HNode *k = kid(n, 0);
      /* A block-level `const #X = <aggregate>` is `ExprStmt(Const{const_id})` in HIR,
       * naming an entry in the pool. Printing it as a declaration keeps the view
       * readable and the re-parsed shape identical. */
      if (k != nullptr && k->kind == HKind::Const && k->const_id >= 0 &&
          static_cast<std::size_t>(k->const_id) < hir_.consts.size()) {
        const HirConst &c = hir_.consts[static_cast<std::size_t>(k->const_id)];
        line(depth, "const " + const_ref(c.name) + " = " + const_value_text(c) +
                        span_suffix(n));
        break;
      }
      std::vector<std::string> casts;
      std::string s = k != nullptr
                          ? expr(*k, 0, opt_.annotate ? &casts : nullptr)
                          : std::string("<?>");
      std::string comment;
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      break;
    }
    case HKind::If: {
      std::vector<std::string> casts;
      const HNode *c = kid(n, 0);
      std::string s =
          "if " +
          (c != nullptr ? expr(*c, 0, opt_.annotate ? &casts : nullptr)
                        : std::string("<?>")) +
          " {";
      std::string comment;
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      if (const HNode *body = kid(n, 1)) {
        for (const HNode &k : body->kids)
          stmt(k, depth + 1);
      }
      if (const HNode *els = kid(n, 2)) {
        line(depth, "} else {");
        for (const HNode &k : els->kids)
          stmt(k, depth + 1);
      }
      line(depth, "}");
      break;
    }
    case HKind::While: {
      std::vector<std::string> casts;
      const HNode *c = kid(n, 0);
      std::string s =
          (n.label.empty() ? std::string() : n.label + ": ") + "while " +
          (c != nullptr ? expr(*c, 0, opt_.annotate ? &casts : nullptr)
                        : std::string("<?>")) +
          " {";
      std::string comment;
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      if (const HNode *body = kid(n, 1)) {
        for (const HNode &k : body->kids)
          stmt(k, depth + 1);
      }
      line(depth, "}");
      break;
    }
    case HKind::Switch: {
      if (const HNode *subject = kid(n, 0)) {
        line(depth, "switch " + expr(*subject, 0, nullptr));
      } else {
        line(depth, "switch <?>");
      }
      std::size_t i = 1;
      while (i < n.kids.size()) {
        const HNode &head = n.kids[i];
        if (head.kind == HKind::Block) {
          line(depth, "default {");
          for (const HNode &k : head.kids)
            stmt(k, depth + 1);
          line(depth, "}");
          ++i;
          continue;
        }
        line(depth, "case " + expr(head, 0, nullptr) + " {");
        ++i;
        if (i < n.kids.size() && n.kids[i].kind == HKind::Block) {
          for (const HNode &k : n.kids[i].kids)
            stmt(k, depth + 1);
          ++i;
        }
        line(depth, "}");
      }
      break;
    }
    case HKind::Break:
      line(depth, n.label.empty() ? std::string("break") : "break " + n.label);
      break;
    case HKind::Return: {
      std::vector<std::string> casts;
      const HNode *v = kid(n, 0);
      std::string s = "return";
      if (v != nullptr)
        s += " " + expr(*v, 0, opt_.annotate ? &casts : nullptr);
      std::string comment;
      if (opt_.annotate)
        merge_casts(&comment, casts);
      line(depth, with_comment(s, comment) + span_suffix(n));
      break;
    }
    case HKind::Asm: {
      std::string open = "asm {";
      if (opt_.annotate)
        open += "  // arch/os header not retained";
      line(depth, open + span_suffix(n));
      for (const HAsmInst &in : n.asm_insts) {
        std::string s = in.mnemonic;
        for (const std::string &op : in.ops)
          s += " " + op;
        s += "  // L" + std::to_string(in.line);
        line(depth + 1, s);
      }
      line(depth, "}");
      break;
    }
    case HKind::Const:
    case HKind::StrLit:
    case HKind::Local:
    case HKind::Global:
    case HKind::Capture:
    case HKind::Unary:
    case HKind::Binary:
    case HKind::Cond:
    case HKind::Call:
    case HKind::Member:
    case HKind::Index:
    case HKind::Cast:
    case HKind::ArrayLit:
    case HKind::CompositeLit:
    case HKind::Template:
      /* An expression in statement position (should not happen): print it rather than
       * dropping it. */
      line(depth, expr(n, 0, nullptr));
      break;
    }
  }

  void func(const HirFunc &fn) {
    cur_ = &fn;
    if (opt_.annotate) {
      std::string h = "// key=" + fn.key + " name=" + fn.name +
                      " inst_sig=" + fn.inst_sig +
                      " cap_index=" + std::to_string(fn.cap_index) +
                      " decl_line=" + std::to_string(fn.decl_line);
      if (fn.line_suffix)
        h += " line_suffix=1";
      if (fn.pre_body != HPreBody::None)
        h += std::string(" pre_body=") + pre_body_text(fn.pre_body);
      out_ += h + "\n";
    }
    std::string head =
        "def " + (fn.name.empty() ? std::string("<anon>") : fn.name) + "(";
    for (std::size_t i = 0; i < fn.params.size(); ++i) {
      if (i != 0)
        head += ", ";
      head += (fn.params[i].by_ref ? "$" : "") + fn.params[i].name + ": " +
              ty_src(fn.params[i].ty);
    }
    head += ") " + ty_src(fn.ret) + " {";
    line(0, head);
    if (fn.pre_body != HPreBody::None) {
      line(1, "// pre_body: body not compiled (codegen uses the lowered body)");
    } else {
      for (const HNode &k : fn.body.kids)
        stmt(k, 1);
    }
    line(0, "}");
    out_ += "\n";
    cur_ = nullptr;
  }

  void collect_enums(const types::TypeRef &ty,
                     std::set<std::pair<std::string, int>> *out) const {
    if (ty == nullptr)
      return;
    switch (ty->kind) {
    case types::TypeKind::Enum:
      out->emplace(ty->name, ty->bits);
      break;
    case types::TypeKind::Array:
      collect_enums(ty->elem, out);
      break;
    case types::TypeKind::Struct:
      for (const auto &f : ty->fields)
        collect_enums(f.second, out);
      break;
    case types::TypeKind::Void:
    case types::TypeKind::Int:
    case types::TypeKind::Ptr:
    case types::TypeKind::Str:
      break;
    }
  }

  void collect_enums_node(const HNode &n,
                          std::set<std::pair<std::string, int>> *out) const {
    collect_enums(n.ty, out);
    for (const HNode &k : n.kids)
      collect_enums_node(k, out);
  }

  /* A block-level `const #X = ...` is `ExprStmt(Const{const_id})` in HIR. Those entries
   * are already printed inside the block, so skip them at top level or the pool would
   * read as two constants. */
  void collect_in_block_consts(const HNode &n, std::set<int> *out) const {
    if (n.kind == HKind::ExprStmt && !n.kids.empty() &&
        n.kids[0].kind == HKind::Const && n.kids[0].const_id >= 0) {
      out->insert(n.kids[0].const_id);
    }
    for (const HNode &k : n.kids)
      collect_in_block_consts(k, out);
  }

  void collect_enums_func(const HirFunc &fn,
                          std::set<std::pair<std::string, int>> *out) const {
    collect_enums(fn.ret, out);
    for (const HParam &p : fn.params)
      collect_enums(p.ty, out);
    for (const HCapture &c : fn.caps)
      collect_enums(c.ty, out);
    collect_enums_node(fn.body, out);
  }
};

/* ---- top level */

std::string Printer::run() {
  out_ += "// HIR si view -- sema output, not round-trippable\n";
  out_ += "// funcs=" + std::to_string(hir_.funcs.size()) +
          " globals=" + std::to_string(hir_.globals.size()) +
          " externs=" + std::to_string(hir_.externs.size()) +
          " consts=" + std::to_string(hir_.consts.size()) +
          " strings=" + std::to_string(hir_.strings.size()) +
          " structs=" + std::to_string(hir_.structs.size()) + "\n\n";

  if (opt_.annotate && !hir_.strings.empty()) {
    out_ += "// strings (pool; uses are inlined below)\n";
    for (std::size_t i = 0; i < hir_.strings.size(); ++i) {
      out_ += "// string[" + std::to_string(i) + "] = " +
              quote_bytes(hir_.strings[i].bytes, hir_.strings[i].cstring) +
              "\n";
    }
    out_ += "\n";
  }

  for (const HirStruct &st : hir_.structs) {
    std::string head = "type " + st.name + " Struct {";
    if (opt_.annotate)
      head += "  // bits=" + std::to_string(st.bits);
    line(0, head);
    for (const HirField &f : st.fields) {
      std::string s = f.name + ": " + ty_src(f.ty) + ",";
      if (opt_.annotate)
        s += "  // offset=" + std::to_string(f.offset);
      line(1, s);
    }
    line(0, "}");
    out_ += "\n";
  }

  std::set<std::pair<std::string, int>> enums;
  for (const HirGlobal &g : hir_.globals)
    collect_enums(g.ty, &enums);
  for (const HirConst &c : hir_.consts) {
    collect_enums(c.ty, &enums);
    collect_enums_node(c.value, &enums);
  }
  for (const HirStruct &st : hir_.structs)
    for (const HirField &f : st.fields)
      collect_enums(f.ty, &enums);
  collect_enums_func(hir_.main, &enums);
  for (const HirFunc &fn : hir_.funcs)
    collect_enums_func(fn, &enums);

  if (opt_.annotate && !enums.empty()) {
    out_ +=
        "// enums (member names are folded away; the value is the ordinal)\n";
    for (const auto &e : enums) {
      out_ +=
          "// enum " + e.first + ": " + std::to_string(e.second) + " bits\n";
    }
    out_ += "\n";
  }

  for (const HirGlobal &g : hir_.globals) {
    std::string s = "var " + g.name + " = ";
    if (g.init_bits.has_value()) {
      if (g.ty != nullptr && g.ty->kind == types::TypeKind::Int) {
        s += int_literal(g.ty, *g.init_bits);
      } else if (g.ty != nullptr && g.ty->kind == types::TypeKind::Enum) {
        s += (g.ty->name.empty() ? std::string("?") : g.ty->name) + " " +
             std::to_string(*g.init_bits);
      } else {
        s += raw_cast_literal(g.ty, *g.init_bits);
      }
    } else {
      s += ty_src(g.ty);
      if (opt_.annotate)
        s += "  // no initializer";
    }
    line(0, s);
  }
  if (!hir_.globals.empty())
    out_ += "\n";

  std::set<int> in_block_consts;
  collect_in_block_consts(hir_.main.body, &in_block_consts);
  for (const HirFunc &fn : hir_.funcs)
    collect_in_block_consts(fn.body, &in_block_consts);

  for (std::size_t i = 0; i < hir_.consts.size(); ++i) {
    if (in_block_consts.count(static_cast<int>(i)) != 0)
      continue; /* declared in a block and already printed there */
    const HirConst &c = hir_.consts[i];
    line(0, "const " + const_ref(c.name) + " = " + const_value_text(c));
  }
  if (!hir_.consts.empty())
    out_ += "\n";

  if (opt_.annotate && !hir_.externs.empty()) {
    out_ += "// externs (library name / alias are not retained in HIR)\n";
    for (const HirExtern &e : hir_.externs) {
      std::string s = "// extern kernel32.'" + e.name + "'(";
      for (std::size_t i = 0; i < e.params.size(); ++i) {
        if (i != 0)
          s += ", ";
        s += ty_src(e.params[i]);
      }
      s += ") -> " + ty_src(e.ty);
      if (e.shape == HExternShape::OutParam64)
        s += "  [outparam64]";
      out_ += s + "\n";
    }
    out_ += "\n";
  }

  cur_ = &hir_.main;
  if (opt_.annotate)
    out_ += "// main (program root)\n";
  for (const HNode &k : hir_.main.body.kids)
    stmt(k, 0);
  out_ += "\n";
  cur_ = nullptr;

  for (const HirFunc &fn : hir_.funcs)
    func(fn);

  return out_;
}

} // namespace

std::string to_source(const Hir &hir, const SourceViewOptions &opt) {
  return Printer(hir, opt).run();
}

} // namespace sema
} // namespace simplexc