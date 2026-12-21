/* sema/analyze.cc - parsed module -> HIR (skeleton, types, const folding, exprs, stmts, layout).
 *
 * Value carrier is HNode: a compile-time constant is a Const node (integer value in const_bits,
 * non-integer identity in const_id), a runtime value is the node itself. Invariants:
 *   - in_scope(...) is decided and pruned here: false blocks vanish entirely, true blocks are
 *     inlined as a Block keeping their scope; HIR never holds in_scope nor folds it into Const,
 *     so codegen still sees real constant conditions such as `if 1`.
 *   - if/elif/else chains are nested (If has only cond/then/else slots).
 *   - widening is zext-only, so HCastKind::Sext never appears here.
 *   - a const initializer produces no node; its uses point at the Const directly.
 *   - type comparison uses same_val_ty, never pointer identity (types are not interned).
 *   - unsupported constructs raise diag::CompileError{Unimplemented, Sema, ...} with a line
 *     instead of silently guessing.
 */
#include "analyze.hh"

#include "builtins.hh"
#include "const_eval.hh"
#include "diag/errors.hh"
#include "layout.hh"

#include "../frontend/ast.hh"

#include <cstddef>
#include <cstdint>
#include <functional>
#include <map>
#include <optional>
#include <set>
#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace sema {
namespace {

/* Error text uses the prototype's `type(node).__name__` spelling. */
const char *ast_kind_name(NK k) {
  switch (k) {
  case NK::Literal:
    return "LiteralExpr";
  case NK::Ident:
    return "IdentExpr";
  case NK::Cast:
    return "CastExpr";
  case NK::Unary:
    return "UnaryExpr";
  case NK::Binary:
    return "BinaryExpr";
  case NK::Cond:
    return "CondExpr";
  case NK::Call:
    return "CallExpr";
  case NK::Member:
    return "MemberExpr";
  case NK::Index:
    return "IndexExpr";
  case NK::ArrayLit:
    return "ArrayLitExpr";
  case NK::CompositeLit:
    return "CompositeLitExpr";
  case NK::Template:
    return "TemplateExpr";
  case NK::FieldInit:
    return "FieldInit";
  case NK::Block:
    return "Block";
  case NK::BlockStmt:
    return "BlockStmt";
  case NK::Param:
    return "Param";
  case NK::VarDecl:
    return "VarDeclStmt";
  case NK::Assign:
    return "AssignStmt";
  case NK::ExprStmt:
    return "ExprStmt";
  case NK::If:
    return "IfStmt";
  case NK::PpIf:
    return "PpIfStmt";
  case NK::While:
    return "WhileStmt";
  case NK::Switch:
    return "SwitchStmt";
  case NK::Return:
    return "ReturnStmt";
  case NK::Break:
    return "BreakStmt";
  case NK::Asm:
    return "AsmStmt";
  case NK::Def:
    return "DefStmt";
  case NK::Function:
    return "FunctionDef";
  case NK::IfCase:
    return "IfCase";
  case NK::SwitchCase:
    return "SwitchCase";
  }
  return "?";
}

bool is_arith(const std::string &op) {
  static const std::set<std::string> kOps{"+", "-", "*", "/",  "%",
                                          "&", "|", "^", "<<", ">>"};
  return kOps.count(op) != 0;
}

bool is_cmp(const std::string &op) {
  return op == "==" || op == "!=" || op == "<" || op == "<=" || op == ">" ||
         op == ">=";
}

HBinOp cmp_bin_op(const std::string &op) {
  if (op == "==")
    return HBinOp::Eq;
  if (op == "!=")
    return HBinOp::Ne;
  if (op == "<")
    return HBinOp::Lt;
  if (op == "<=")
    return HBinOp::Le;
  if (op == ">")
    return HBinOp::Gt;
  return HBinOp::Ge;
}

HBinOp arith_bin_op(const std::string &op) {
  if (op == "+")
    return HBinOp::Add;
  if (op == "-")
    return HBinOp::Sub;
  if (op == "*")
    return HBinOp::Mul;
  if (op == "/")
    return HBinOp::Div;
  if (op == "%")
    return HBinOp::Rem;
  if (op == "&")
    return HBinOp::BitAnd;
  if (op == "|")
    return HBinOp::BitOr;
  if (op == "^")
    return HBinOp::BitXor;
  if (op == "<<")
    return HBinOp::Shl;
  return HBinOp::Shr;
}

/* Compound assignment operator -> underlying binary operator. */
const std::map<std::string, std::string> &assign_binop() {
  static const std::map<std::string, std::string> m{
      {"+=", "+"}, {"-=", "-"}, {"*=", "*"}, {"/=", "/"},   {"%=", "%"},
      {"&=", "&"}, {"|=", "|"}, {"^=", "^"}, {"<<=", "<<"}, {">>=", ">>"}};
  return m;
}

/* Globals declared by the stdlib prefix and usable as already-existing; `global_seed` is the
 * only one. Created on first use, so its index follows the top-level globals. */
struct PrefixGlobal {
  types::TypeRef ty;
  uint64_t init = 0;
};

const std::map<std::string, PrefixGlobal> &prefix_globals() {
  static const std::map<std::string, PrefixGlobal> m{
      {"global_seed", {types::seed_type(), 1}}};
  return m;
}

/* Prefix function names; used by the in_scope name table. */
bool is_prefix_func(const std::string &n) {
  return n == "get_time" || n == "sleep" || n == "memory_clear" ||
         n == "memory_copy" || n == "thread_exit";
}

/* Compile-time constants used directly in source without any declaration. */
struct HashConst {
  uint64_t value = 0;
  types::TypeRef ty;
};

const std::map<std::string, HashConst> &hash_consts() {
  static const std::map<std::string, HashConst> m{
      {"#U64_HIGH", {types::kMask64, types::make_int(64, false)}}};
  return m;
}

/* A type parameter occupying the whole parameter type slot (`x: @Type`). Its binding comes from
 * a type argument (`g(a, <U8>)`) or the argument's static type. Nested spellings such as
 * `Arr[@Any]` are not this case, see ref_has_type_param. */
bool is_type_param(const TypeSyntax &ref) {
  return ref.at &&
         (ref.name == "Type" || ref.name == "Size" || ref.name == "Any");
}

/* A type parameter anywhere in the spelling: whole slot, or nested like `Arr[@Any]`. A nested
 * one can only be inferred, and binds to the element type of the argument array. */
bool ref_has_type_param(const TypeSyntax &ref) {
  if (ref.at)
    return true;
  return ref.elem != nullptr && ref_has_type_param(*ref.elem);
}

bool has_type_params(const std::vector<std::unique_ptr<Param>> &params) {
  for (const auto &p : params) {
    if (p->typ != nullptr && ref_has_type_param(*p->typ))
      return true;
  }
  return false;
}

/* `$` is not part of the name in `$name` / `$g`: on a parameter it means the body may assign it,
 * at a call site or global it means storage rather than a value. All three denote the same scope
 * binding, so strip it before a lookup by name. */
std::string bare_name(const std::string &name) {
  return !name.empty() && name[0] == '$' ? name.substr(1) : name;
}

/* `$x: T` is a by-reference parameter. Both readers of the parameter name (the bare name used
 * for binding, the HParam.by_ref flag) must use the same test. */
std::string param_name(const Param &p) { return bare_name(p.name); }
bool param_by_ref(const Param &p) {
  return !p.name.empty() && p.name[0] == '$';
}

/* Pre-order walk of a node's children in ast.hh declaration order (list fields descend too).
 * Only the capture table uses it, and that order defines the capture slot index in the closure
 * environment; changing it changes the output, not just the traversal. */
template <class F> void for_each_child(const Node &n, F &&f) {
  switch (n.kind) {
  case NK::Cast:
    f(*static_cast<const CastExpr &>(n).expr);
    break;
  case NK::Unary:
    f(*static_cast<const UnaryExpr &>(n).expr);
    break;
  case NK::Binary: {
    const auto &x = static_cast<const BinaryExpr &>(n);
    f(*x.left);
    f(*x.right);
    break;
  }
  case NK::Cond: {
    const auto &x = static_cast<const CondExpr &>(n);
    f(*x.cond);
    f(*x.then_);
    f(*x.else_);
    break;
  }
  case NK::Call: {
    const auto &x = static_cast<const CallExpr &>(n);
    f(*x.callee);
    for (const auto &a : x.args)
      f(*a);
    break;
  }
  case NK::Member:
    f(*static_cast<const MemberExpr &>(n).obj);
    break;
  case NK::Index: {
    const auto &x = static_cast<const IndexExpr &>(n);
    f(*x.obj);
    f(*x.index);
    break;
  }
  case NK::ArrayLit:
    for (const auto &it : static_cast<const ArrayLitExpr &>(n).items)
      f(*it);
    break;
  case NK::CompositeLit:
    for (const auto &fi : static_cast<const CompositeLitExpr &>(n).fields)
      f(*fi);
    break;
  case NK::Template:
    for (const auto &p : static_cast<const TemplateExpr &>(n).parts)
      f(*p);
    break;
  case NK::FieldInit:
    f(*static_cast<const FieldInit &>(n).value);
    break;
  case NK::Block:
    for (const auto &s : static_cast<const Block &>(n).stmts)
      f(*s);
    break;
  /* A bare block's body hangs off BlockStmt itself, not NK::Block; missing it hides the block's
   * free variables from the capture table. */
  case NK::BlockStmt:
    f(*static_cast<const BlockStmt &>(n).block);
    break;
  case NK::VarDecl:
    f(*static_cast<const VarDeclStmt &>(n).init);
    break;
  case NK::Assign: {
    const auto &x = static_cast<const AssignStmt &>(n);
    f(*x.target);
    f(*x.value);
    break;
  }
  case NK::ExprStmt:
    f(*static_cast<const ExprStmt &>(n).expr);
    break;
  case NK::IfCase: {
    const auto &x = static_cast<const IfCase &>(n);
    f(*x.cond);
    f(*x.block);
    break;
  }
  case NK::If: {
    const auto &x = static_cast<const IfStmt &>(n);
    for (const auto &c : x.cases)
      f(*c);
    if (x.else_block != nullptr)
      f(*x.else_block);
    break;
  }
  case NK::PpIf: {
    const auto &x = static_cast<const PpIfStmt &>(n);
    for (const auto &c : x.cases)
      f(*c);
    if (x.else_block != nullptr)
      f(*x.else_block);
    break;
  }
  case NK::While: {
    const auto &x = static_cast<const WhileStmt &>(n);
    f(*x.cond);
    f(*x.block);
    break;
  }
  case NK::SwitchCase: {
    const auto &x = static_cast<const SwitchCase &>(n);
    f(*x.block);
    if (x.value != nullptr)
      f(*x.value);
    break;
  }
  case NK::Switch: {
    const auto &x = static_cast<const SwitchStmt &>(n);
    f(*x.subject);
    for (const auto &c : x.cases)
      f(*c);
    break;
  }
  case NK::Return:
    if (static_cast<const ReturnStmt &>(n).value != nullptr) {
      f(*static_cast<const ReturnStmt &>(n).value);
    }
    break;
  case NK::Def: {
    const auto &x = static_cast<const DefStmt &>(n);
    for (const auto &p : x.params)
      f(*p);
    f(*x.body);
    break;
  }
  case NK::Function: {
    const auto &x = static_cast<const FunctionDef &>(n);
    for (const auto &p : x.params)
      f(*p);
    f(*x.body);
    break;
  }
  default:
    break; /* leaf nodes and Param (type spelling only) */
  }
}

/* Capture signature: comma-separated `name:type-key`. Do not sort or deduplicate: it both
 * separates closure shapes in the instance key and drives the `$c<n>` numbering. */
std::string capture_sig(const std::vector<HCapture> &caps) {
  std::string out;
  for (std::size_t j = 0; j < caps.size(); ++j) {
    if (j != 0)
      out += ',';
    out += caps[j].name;
    out += ':';
    out += types::key(*caps[j].ty);
  }
  return out;
}

/* Coarse overload check: same kind; any int matches any int; enum/struct compare by name. */
bool compatible(const types::TypeRef &arg, const types::TypeRef &param) {
  if (!arg || arg->kind != param->kind)
    return false;
  if (arg->kind == types::TypeKind::Int)
    return true;
  if (arg->kind == types::TypeKind::Enum ||
      arg->kind == types::TypeKind::Struct) {
    return arg->name == param->name;
  }
  return true;
}

diag::Span span_at(int line) {
  diag::Span s;
  s.line = line;
  return s;
}

HNode expr_node(HKind kind, types::TypeRef ty, int line) {
  HNode n;
  n.kind = kind;
  n.ty = std::move(ty);
  n.span = span_at(line);
  return n;
}

HNode stmt_node(HKind kind, int line) {
  HNode n;
  n.kind = kind;
  n.span = span_at(line);
  return n;
}

/* A Const bit pattern is always truncated to its type; re-masking here protects new paths that
 * forget to, and never changes a value that was already correct. */
HNode const_node(const types::TypeRef &ty, uint64_t bits, int line) {
  HNode n = expr_node(HKind::Const, ty, line);
  n.const_bits = types::is_int(*ty) ? (bits & types::mask_of(ty->bits))
                                    : (bits & types::kMask64);
  return n;
}

/* A constant use site: integer constants carry a bit pattern, others (string/array/aggregate)
 * carry a const_id (index into Hir.consts). The span is the use site, so the same constant shows
 * a different line per use but keeps the same const_id. */
HNode const_ref(const types::TypeRef &ty, uint64_t bits, int const_id,
                int line) {
  HNode n = const_node(ty, bits, line);
  n.const_id = const_id;
  return n;
}

HNode local_node(const std::string &name, types::TypeRef ty, int line) {
  HNode n = expr_node(HKind::Local, std::move(ty), line);
  n.name = name;
  return n;
}

/* One node covers both reading and writing a capture: capture_index is the slot in HirFunc.caps.
 * The name is not kept on the node; codegen looks it up via caps[index]. */
HNode capture_node(types::TypeRef ty, int index, int line) {
  HNode n = expr_node(HKind::Capture, std::move(ty), line);
  n.capture_index = index;
  return n;
}

HNode global_node(int id, types::TypeRef ty, int line) {
  HNode n = expr_node(HKind::Global, std::move(ty), line);
  n.global_id = id;
  return n;
}

HNode cast_node(HCastKind kind, HNode v, const types::TypeRef &target,
                int line) {
  HNode n = expr_node(HKind::Cast, target, line);
  n.cast_kind = kind;
  n.kids.push_back(std::move(v));
  return n;
}

/* Sign-extended 64-bit content of a constant, per the signedness of its source type. Returns
 * nullopt for a non-Const node (sign-aware widening only holds for constants) and for a Const
 * with const_id (a string/array/aggregate has no bit pattern; folding it as 0 would be wrong). */
std::optional<uint64_t> pat_const(const HNode &n) {
  if (n.kind != HKind::Const)
    return std::nullopt;
  if (n.const_id >= 0)
    return std::nullopt;
  if (!types::is_int(*n.ty))
    return n.const_bits & types::kMask64;
  uint64_t v = n.const_bits & types::mask_of(n.ty->bits);
  if (n.ty->is_signed && n.ty->bits < 64 &&
      ((v >> (n.ty->bits - 1)) & 1) != 0) {
    v |= ~types::mask_of(n.ty->bits) & types::kMask64;
  }
  return v & types::kMask64;
}

/* True when neither the bit pattern nor the type tag has to change; only then does convert emit
 * nothing. Compares width/signedness/is_bool for ints, kind and name otherwise. Arr[...] is
 * always false: array types are never interned and array equality is undefined, so convert
 * still emits a Raw cast. */
bool same_val_ty(const types::TypeRef &a, const types::TypeRef &b) {
  if (a == b)
    return true;
  if (a->kind != b->kind)
    return false;
  if (a->kind == types::TypeKind::Int) {
    return a->bits == b->bits && a->is_signed == b->is_signed &&
           a->is_bool == b->is_bool;
  }
  if (a->kind == types::TypeKind::Array)
    return false;
  return a->name == b->name;
}

/* Same type spelling (types::key is canonical, so this compares structure). By-reference type
 * checks must use this, not same_val_ty, which is always false for Arr[...] even though an
 * `Arr[Int]` parameter and an `Arr[Int]` argument are the same type. */
bool same_ref_ty(const types::TypeRef &a, const types::TypeRef &b) {
  return a != nullptr && b != nullptr && types::key(*a) == types::key(*b);
}

/* Specificity of one candidate for overload resolution: 3 = parameter and argument static types
 * are identical; 2 = both ints with the same is_bool (same family, different width);
 * 1 = kinds match only. Needed because compatible() flattens all ints, which would let
 * `str(U3 0)` pick `str(Bool)` over `str(Uint)` on declaration order alone. */
int match_rank(const types::TypeRef &arg, const types::TypeRef &param) {
  if (same_val_ty(arg, param))
    return 3;
  if (arg->kind == types::TypeKind::Int &&
      param->kind == types::TypeKind::Int) {
    return arg->is_bool == param->is_bool ? 2 : 1;
  }
  return 1;
}

/* Match a parameter spelling against an argument's static type and collect the bindings of
 * nested type parameters: `Arr[@Any]` binds @Any to the argument array's element type. A
 * whole-slot `@Type` is bound in resolve_inst instead. When the same parameter appears twice
 * (`binary ==(a: Arr[@Any], b: Arr[@Any])`), both must infer the same type; otherwise the
 * candidate does not match and the throw makes the caller skip it. */
void bind_ref(const TypeSyntax &ref, const types::TypeRef &arg,
              std::map<std::string, types::TypeRef> &binds, int line) {
  if (ref.at) {
    auto hit = binds.find(ref.name);
    if (hit == binds.end()) {
      binds[ref.name] = arg;
      return;
    }
    if (!same_val_ty(hit->second, arg)) {
      throw diag::CompileError{
          diag::Responsibility::UserSource, diag::Stage::Sema, diag::Span{line},
          "type param @" + ref.name + " cannot unify (" +
              types::key(*hit->second) + " with " + types::key(*arg) + ")"};
    }
    return;
  }
  if (ref.elem == nullptr)
    return; /* no type parameter here, nothing to bind */
  if (arg == nullptr || arg->kind != types::TypeKind::Array) {
    throw diag::CompileError{
        diag::Responsibility::UserSource, diag::Stage::Sema, diag::Span{line},
        "param " + ref.name + "[...] wants an array, got " +
            (arg ? types::key(*arg) : std::string("no type"))};
  }
  bind_ref(*ref.elem, arg->elem, binds, line);
}

/* "Must be a constant" assertion inside constant evaluation: an internal failure, not a user
 * error. */
uint64_t need_const(const HNode &n, int line) {
  if (n.kind != HKind::Const || n.const_id >= 0) {
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                             diag::Span{line},
                             "(internal) const-eval got non-const"};
  }
  return n.const_bits;
}

/* Bit pattern of a top-level global initializer (HirGlobal.init_bits holds a single u64). The
 * only non-int/non-pointer top-level initializer is an all-zero aggregate (`Input {}` /
 * `Output {}`), whose pattern is 0 and which codegen emits as a full-width zeroinitializer.
 * Other aggregate constants have no bit representation and are reported as unimplemented rather
 * than being silently folded to one field. */
uint64_t global_init_bits(const HNode &v, int line) {
  /* A Const with const_id is a string/array/aggregate constant: it has no 64-bit pattern, so
   * using const_bits (0) as the initializer would silently be wrong. */
  if (v.kind == HKind::Const && v.const_id < 0)
    return v.const_bits;
  if (v.kind == HKind::CompositeLit) {
    for (const HNode &field : v.kids) {
      if (field.kind != HKind::Const || field.const_bits != 0) {
        throw diag::CompileError{
            diag::Responsibility::Unimplemented, diag::Stage::Sema,
            diag::Span{line},
            "top-level var composite literal init not all-zero"};
      }
    }
    return 0;
  }
  /* A string/array initializer folds to a StrLit / ArrayLit node (pool id / payload), while
   * init_bits can only hold a bit pattern. Report instead of substituting 0, which would be a
   * silent null pointer or empty array. */
  throw diag::CompileError{
      diag::Responsibility::Unimplemented, diag::Stage::Sema, diag::Span{line},
      "top-level var init not a bit pattern (string/array init unwired)"};
}

/* Thin wrappers so each throw site names its failure kind. Responsibility: an unsupported
 * source construct is Unimplemented, a syntax/type error is UserSource, an internal
 * inconsistency is OurBug. */
[[noreturn]] void unimplemented(const std::string &detail, int line) {
  throw diag::CompileError(diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, span_at(line), detail);
}

[[noreturn]] void user_error(const std::string &detail, int line) {
  throw diag::CompileError(diag::Responsibility::UserSource, diag::Stage::Sema,
                           span_at(line), detail);
}

[[noreturn]] void our_bug(const std::string &detail, int line) {
  throw diag::CompileError(diag::Responsibility::OurBug, diag::Stage::Sema,
                           span_at(line), detail);
}

/* Declarations in the program root statement tree. Two consequences depend on it:
 *   - a root-tree `const #X` is visible module-wide (its uses may precede it or sit in any block);
 *   - nested `def` names there feed the in_scope name table.
 * Descends into While/If/#if/Switch, but never into a bare block or a def body. */
void collect_root_decls(const Block &block, std::vector<const DefStmt *> &defs,
                        std::vector<const VarDeclStmt *> &consts) {
  for (const StmtPtr &st : block.stmts) {
    if (const auto *d = as<DefStmt>(st.get())) {
      defs.push_back(d);
    } else if (const auto *v = as<VarDeclStmt>(st.get())) {
      if (v->kw == "const" && !v->name.empty() && v->name[0] == '#')
        consts.push_back(v);
    } else if (const auto *w = as<WhileStmt>(st.get())) {
      collect_root_decls(*w->block, defs, consts);
    } else if (const auto *i = as<IfStmt>(st.get())) {
      for (const auto &c : i->cases)
        collect_root_decls(*c->block, defs, consts);
      if (i->else_block != nullptr)
        collect_root_decls(*i->else_block, defs, consts);
    } else if (const auto *p = as<PpIfStmt>(st.get())) {
      for (const auto &c : p->cases)
        collect_root_decls(*c->block, defs, consts);
      if (p->else_block != nullptr)
        collect_root_decls(*p->else_block, defs, consts);
    } else if (const auto *s = as<SwitchStmt>(st.get())) {
      for (const auto &c : s->cases)
        collect_root_decls(*c->block, defs, consts);
    }
  }
}

struct GlobalRef {
  int id = -1;
  types::TypeRef ty;
};

/* Instantiation decision for one def: generic bindings, runtime parameters, canonical signature.
 * The rt_* arrays are index-aligned: rt_params[i] is the i-th runtime parameter, rt_types[i] its
 * type, rt_arg[i] its position in the call-site argument list. Type parameters take no runtime
 * slot (`g(a, <U8>)`), so the indices can diverge from declaration order; matching by
 * declaration position would pair a name with the wrong type.
 * sig is the part after `$` in the instance key (empty for a non-generic def, which then has no
 * `$` in its key or function name). */
struct Inst {
  std::vector<const Param *> rt_params;
  std::vector<types::TypeRef> rt_types;
  std::vector<std::size_t> rt_arg;
  std::map<std::string, types::TypeRef> binds;
  std::vector<types::TypeRef> bind_order;
  std::string sig;
};

/* Argument list of one call (call-site expressions only). A method call `obj.f(...)` passes
 * "receiver + source arguments", so a `dot` unit reuses call_user instead of needing a second
 * parameter binding / conversion / instance-closure path. */
using ArgList = std::vector<const Expr *>;

ArgList arg_list(const std::vector<ExprPtr> &args) {
  ArgList out;
  out.reserve(args.size());
  for (const ExprPtr &a : args)
    out.push_back(a.get());
  return out;
}

/* Capture surface of one def: caps are ordered by first encounter, and that order is both the
 * closure slot index (HCapture.index) and the n in `$c<n>`, so never sort or deduplicate.
 * defs are flattened sibling defs whose captures must be forwarded through the caller. */
struct Closure {
  std::vector<HCapture> caps;
  /* Flattened sibling defs plus their lexical owner string (`owner|name@line`). The owner must
   * be carried along: a sibling is declared in an outer body but bound into scope inside the
   * inner instance, and using the current instance's key would grow the key on every mutual
   * call (ping/pong never converges). */
  std::vector<std::pair<const DefStmt *, std::string>> defs;
};

/* Lexical key of a def: `owner + "|" + name + "@" + declaration line`, decided by the
 * declaration site only. */
std::string lex_of(const std::string &owner, const DefStmt &st) {
  return owner + "|" + st.name + "@" + std::to_string(st.src_line);
}

/* Module-level shared context: one per analysis, read and written by all function instances.
 * Analyzer is split into module + per-function layers because instance closure is recursive (a
 * def body may discover a new instance and must finish that body on the spot); recursing creates
 * a child Analyzer instead of save/restoring a pile of members. */
struct Module {
  Module(Hir &h, const ModuleSource &s) : hir(h), src(s) {}

  Hir &hir;
  const ModuleSource &src;
  /* Top-level defs: several under one name means overloads, in declaration order. */
  std::map<std::string, std::vector<const FunctionDef *>> defs;
  /* `dot <name>(...)` method units, in declaration order. Kept apart from defs: they cannot be
   * called as free functions, only through method syntax. */
  std::map<std::string, std::vector<const FunctionDef *>> dot_units;
  /* Nested defs in the program root body: module-wide and forward visible. */
  std::map<std::string, const DefStmt *> root_defs;
  std::map<std::string, GlobalRef> globals;
  /* Top-level `const #`: name -> reference node (bit pattern for ints, const_id otherwise). */
  std::map<std::string, HNode> consts;
  std::map<std::string, const VarDeclStmt *>
      root_consts; /* root-body `const #` */
  /* const # declaration -> already folded reference node, keyed by the declaration node so a
   * declaration folds once and a non-integer constant takes a single Hir.consts entry. */
  std::map<const VarDeclStmt *, HNode> const_by_decl;
  std::map<std::string, types::TypeRef> enums; /* enum name -> type */
  std::map<std::string, std::pair<std::string, int>>
      enum_member;                             /* member -> (enum, ordinal) */
  std::map<std::string, StructLayout> structs; /* struct name -> layout */
  /* `type X <spelling>` aliases, name -> right-hand spelling. Only recorded here: the right-hand
   * side may name a type declared later, so it resolves on demand and the result is cached in
   * alias_ty. */
  std::map<std::string, const TypeSyntax *> aliases;
  std::map<std::string, types::TypeRef> alias_ty;
  std::map<std::pair<std::string, bool>, int>
      string_ids; /* (bytes, cstring) -> string pool index */
  /* Module-wide pre-scan of names for in_scope. Must be built before any pruning and only from
   * the unpruned AST. */
  std::set<std::string> in_scope_names;
  /* Instance closure tables: instance is the single map from canonical instance key to
   * hir.funcs index; cap_instances counts capture instances per (def, lo), which feeds the n in
   * `$c<n>` and the 64 cap. */
  std::map<std::string, int> instance;
  std::map<std::pair<std::string, int>, int> cap_instances;
  /* Library names registered by `extern <conv> <lib>`. In `kernel32.'Name'(...)` the leading name
   * is not a variable; only this set tells it apart from ordinary dot member access. */
  std::set<std::string> extern_libs;
  /* Source-level extern name -> hir.externs index (each name registered once). */
  std::map<std::string, int> extern_index;
};

class Analyzer {
public:
  explicit Analyzer(Module &m) : mod_(&m) {}
  /* Program root: build the module tables, then the root body. The run_*_def members below are
   * child-context entries that analyze one function body recursively. */
  void run(const ModuleSource &src);

private:
  struct Binding {
    enum class Kind { Local, Capture, Const, Def };
    Kind kind = Kind::Local;
    types::TypeRef ty; /* Local / Capture */
    uint64_t bits = 0; /* Const: bit pattern, already truncated to ty */
    int const_id =
        -1; /* Const: identity of a non-integer constant (Hir.consts index) */
    int index = -1;               /* Capture: slot in the closure environment */
    const DefStmt *def = nullptr; /* Def */
    std::string owner_lex;        /* Def: lexical key of the declaring layer */
  };

  void make_types(const ModuleSource &src);
  void scan_scope_names(const ModuleSource &src);
  void make_top_level(const std::vector<const VarDeclStmt *> &top_vars);
  void scan_root_consts(const Block &body);
  HNode const_decl_value(const VarDeclStmt &decl);
  GlobalRef prefix_global(const std::string &name, int line);
  int intern_string(const std::string &bytes);

  /* depth is used only for alias right-hand sides: mutual aliases such as `type A B` /
   * `type B A` stop on it. */
  types::TypeRef ty_of_name(const std::string &name, int line, int depth = 0);
  types::TypeRef ty_of_ref(const TypeSyntax &ref, int line, int depth = 0);
  /* Same, with a type environment: type parameters present in binds (`Arr[@Any]`'s @Any) are
   * replaced by their bound concrete type. */
  types::TypeRef
  ty_of_ref_binds(const TypeSyntax &ref,
                  const std::map<std::string, types::TypeRef> &binds, int line,
                  int depth = 0);
  types::TypeRef unify(const types::TypeRef &a, const types::TypeRef &b,
                       int line);
  types::TypeRef arith_ty(const HNode &a, const HNode &b, int line);

  HNode e(const Expr &node);
  HNode e_literal(const LiteralExpr &node);
  HNode e_ident(const IdentExpr &node);
  HNode e_cast(const CastExpr &node);
  HNode e_unary(const UnaryExpr &node);
  HNode e_binary(const BinaryExpr &node);
  HNode e_cond(const CondExpr &node);
  HNode string_literal(const std::string &text, int line);
  HNode array_lit_node(const ArrayLitExpr &node);
  HNode composite_lit_node(const CompositeLitExpr &node,
                           bool const_ctx = false);
  HNode template_expr(const TemplateExpr &node);
  HNode convert(HNode v, const types::TypeRef &target, int line);
  HNode binop(const std::string &op, const HNode &a, const HNode &b, int line);
  HNode compare(const std::string &op, const HNode &a, const HNode &b,
                int line);
  HNode logical(const std::string &op, const HNode &a, const HNode &b,
                int line);
  HNode as_cond(const HNode &v, int line);

  /* Constant evaluation: accepts constant expressions only, returns nullopt or throws. */
  std::optional<HNode> const_value(const Node &node);
  HNode cv(const Node &node);

  /* Instance closure is depth-first and registers as it goes: instantiate_* records the instance
   * key in mod_->instance and hir.funcs before analyzing the body, which is how self and mutual
   * recursion converge (a repeated key reuses the index).
   * Enumeration order must not be changed: the n in `$c<n>` and the hir.funcs index both follow
   * first-encounter order, which is the output name sequence. The callee is ensured (its body
   * fully analyzed) before the arguments are evaluated, so call_user / call_nested instantiate
   * first and then evaluate arguments; statements and expressions walk in source order.
   * Evaluating arguments first, or going breadth-first, swaps `$c0` / `$c1` in the output. */
  HNode e_call(const CallExpr &node);
  HNode call_named(const std::string &name, const CallExpr &node);
  HNode call_user(const FunctionDef &d, const ArgList &args,
                  const std::vector<TypeSyntaxPtr> &type_args, int line);
  HNode call_nested(const DefStmt &st, const CallExpr &node,
                    const std::string &owner_lex);
  HNode call_load(const CallExpr &node);
  HNode call_store(const CallExpr &node);
  HNode call_raw_cast(const CallExpr &node);
  HNode call_asr(const CallExpr &node);
  HNode call_clz(const CallExpr &node);
  HNode call_ctz(const CallExpr &node);
  HNode call_mods_mmio_write(const CallExpr &node);
  HNode call_mods_mmio_read(const CallExpr &node);
  HNode call_rot(HBuiltin id, const CallExpr &node);
  HNode call_minmax(HBuiltin id, const CallExpr &node);
  HNode call_array(const CallExpr &node);
  HNode call_random(const CallExpr &node);
  HNode call_method(const MemberExpr &callee, const CallExpr &node);
  HNode call_extern(const MemberExpr &callee, const CallExpr &node);
  /* `macos_syscall(n, a1..a6)` lowers to the runtime's `__tc_syscall` (arm64 moves the number
   * into x16, then svc). */
  HNode call_syscall(const CallExpr &node);
  HNode call_size(const CallExpr &node);
  HNode call_prefix(const std::string &name, const CallExpr &node);
  HNode builtin_node(HBuiltin id, types::TypeRef ty, std::vector<HNode> kids,
                     int line);
  void def_stmt(HNode &parent, const DefStmt &st);

  const FunctionDef *pick_def(const std::string &name, const ArgList &args,
                              const std::vector<TypeSyntaxPtr> &type_args,
                              int line);
  /* `dot` unit dispatch by the receiver's static type: first an exact receiver-type match (later
   * declaration wins), then generic or compatible candidates. Returns nullptr when unsure, and
   * the caller reports accordingly. */
  const FunctionDef *pick_unit(const std::vector<const FunctionDef *> &cands,
                               const ArgList &args);
  Inst resolve_inst(const std::vector<std::unique_ptr<Param>> &params,
                    const ArgList &args,
                    const std::vector<TypeSyntaxPtr> &type_args, int line);
  std::optional<std::vector<types::TypeRef>>
  decl_param_types(const FunctionDef &d);
  std::string inst_sig(const FunctionDef &d, const Inst &inst);
  types::TypeRef inst_ret_type(const TypeSyntax *ret, const Inst &inst,
                               int line);
  types::TypeRef defstmt_ret(const DefStmt &st);
  /* Parameter types; nested type parameters (`Arr[@Any]`) are inferred from argument static
   * types and collected into binds, which the instance body needs. */
  std::vector<types::TypeRef>
  defstmt_params(const DefStmt &st, const ArgList &args,
                 std::map<std::string, types::TypeRef> &binds);
  types::TypeRef static_type(const Node &node);
  types::TypeRef type_value_of(const Expr &node, int line);
  types::TypeRef operand_type(const Expr &node, int line);

  /* Register an instance and return its hir.funcs index; the body is built by a child context. */
  int instantiate_top(const FunctionDef &d, const Inst &inst,
                      const Closure &cl);
  int instantiate_nested(const DefStmt &st,
                         const std::vector<types::TypeRef> &param_tys,
                         const Closure &cl, const std::string &owner_lex,
                         const std::map<std::string, types::TypeRef> &binds);
  void run_top_def(const FunctionDef &d, const Inst &inst,
                   const std::vector<HCapture> &caps, int index);
  void run_nested_def(const DefStmt &st,
                      const std::vector<types::TypeRef> &param_tys,
                      const Closure &cl, const std::string &lex, int index,
                      const std::map<std::string, types::TypeRef> &binds);
  Closure captures_of(const DefStmt &st, const std::string &owner_lex);
  Closure def_captures(const FunctionDef &d);
  void collect_captures(const Block &body,
                        const std::vector<std::string> &params,
                        bool into_own_defs, Closure &out,
                        std::set<const DefStmt *> &visiting,
                        const std::string &owner_lex);

  HNode block(const Block &b);
  void statement(HNode &parent, const Stmt &st);
  void var_decl_stmt(HNode &parent, const VarDeclStmt &st);
  void assign_stmt(HNode &parent, const AssignStmt &st);
  void if_stmt(HNode &parent, const IfStmt &st);
  HNode if_node(const std::vector<const IfCase *> &cases, std::size_t at,
                const Block *else_block);
  void ppif_stmt(HNode &parent, const PpIfStmt &st);
  void switch_stmt(HNode &parent, const SwitchStmt &st);
  void while_stmt(HNode &parent, const WhileStmt &st);
  void break_stmt(HNode &parent, const BreakStmt &st);
  void asm_stmt(HNode &parent, const AsmStmt &st);
  HNode return_stmt(const ReturnStmt &st);
  HNode lvalue(const Expr &node);
  HNode lvalue_ident(const IdentExpr &id);
  HNode index_place(const IndexExpr &ix);
  HNode member_place(const MemberExpr &mem);
  HNode str_compare(const std::string &op, const HNode &a, const HNode &b,
                    int line);

  /* in_scope(...) decision: nullopt means the condition is not of that form (treat as runtime).
   * The `#if` and bare `if` forms share this one decision. */
  std::optional<bool> in_scope_const(const Expr &cond);

  void push_scope() { scopes_.emplace_back(); }
  void pop_scope() { scopes_.pop_back(); }
  void bind_local(const std::string &name, types::TypeRef ty);
  void bind_const(const std::string &name, HNode value);
  void bind_capture(const std::string &name, types::TypeRef ty, int index);
  void bind_def(const std::string &name, const DefStmt *def,
                const std::string &owner_lex);
  const Binding *lookup(const std::string &name) const;

  Module *mod_;
  types::TypeRef
      ret_; /* return type of the current function (None for the root) */
  std::vector<std::map<std::string, Binding>> scopes_;
  /* break label stack: an empty label means the nearest loop, a non-empty one finds the first
   * matching outer loop inward and errors when there is none.
   * switch is not on this stack: each case becomes an independent if, so break always reaches
   * the enclosing loop. */
  std::vector<std::string> breaks_;
  /* Generic bindings of the current instance: a type argument takes no runtime slot, so this is
   * the only source for name -> concrete type. */
  std::map<std::string, types::TypeRef> ty_binds_;
  /* Lexical key of the current instance: `main`, a top-level def name, or a nested def's
   * `owner|name@line` chain. It depends on the declaration site only, with no instance index and
   * no capture surface, which is what makes recursive nested defs converge (using the instance
   * key as owner grows it on every self-recursion, unboundedly). */
  std::string cur_key_;
};

void Analyzer::run(const ModuleSource &src) {
  mod_->hir.main.key =
      "main"; /* logical name of the root; codegen derives the `tc_main` symbol */
  mod_->hir.main.name = "main";
  mod_->hir.main.ret = types::void_type();
  ret_ = types::void_type();
  cur_key_ = "main"; /* nested defs in the root body take it as owner */

  make_types(src);
  /* `extern <conv> <lib>` records only the library name; signatures come from the explicit
   * extern_sigs() table, and a name outside it is reported as an unsupported extern symbol. */
  for (const std::string &lib : src.extern_libs)
    mod_->extern_libs.insert(lib);
  scan_scope_names(
      src); /* registers top-level defs (overloads) and root nested defs into Module */
  make_top_level(src.top_vars);
  if (src.label == nullptr)
    throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                             diag::Span{}, "no top-level block (program root)"};
  scan_root_consts(*src.label->body);
  HNode body = block(*src.label->body);
  mod_->hir.main.body = std::move(body);
}

/* `type` declarations: enums first (struct fields may reference them), then struct layouts and
 * widths from layout_struct. A bad struct throws instead of being recorded as a diagnostic and
 * skipped, so the result is compile or fail rather than half-compiled. */
void Analyzer::make_types(const ModuleSource &src) {
  for (const EnumSource &d : src.enums) {
    mod_->enums[d.name] = layout_enum(d.name, d.members.size());
    for (std::size_t i = 0; i < d.members.size(); ++i) {
      const auto ins = mod_->enum_member.insert(std::make_pair(
          d.members[i], std::make_pair(d.name, static_cast<int>(i))));
      if (!ins.second) {
        user_error("enum member " + d.members[i] + " duplicate (enum " +
                       d.name + ")",
                   0);
      }
    }
  }
  for (const StructSource &d : src.structs) {
    std::vector<std::pair<std::string, types::TypeRef>> fields;
    fields.reserve(d.fields.size());
    /* An unrecognized field type (`@T`, generic, misspelled) is reported on the field's own
     * line, taken from TypeSyntax::src_line. */
    for (const auto &f : d.fields)
      fields.emplace_back(f.first, ty_of_ref(*f.second, f.second->src_line));
    StructLayout lay = layout_struct(d.name, fields);
    mod_->hir.structs.push_back(HirStruct{d.name, lay.ty->bits, lay.fields});
    mod_->structs[d.name] = std::move(lay);
  }
  /* Aliases only record name -> right-hand spelling: the target may be a later struct or enum,
   * so resolution happens at the use site. */
  for (const AliasSource &d : src.aliases)
    mod_->aliases[d.name] = d.target;
}

/* Module-wide pre-scan for the in_scope name table. The table is built from the unpruned AST
 * (a def inside a block guarded by itself, or inside a dropped block, still counts), so a single
 * pass suffices and no fixpoint is needed.
 * It collects def / type (including enum names and members) / top-level `const #X` / nested defs
 * and `const #` anywhere in the root statement tree. `var` is not included: its visibility
 * follows declaration order. */
void Analyzer::scan_scope_names(const ModuleSource &src) {
  for (const FunctionDef *d : src.defs) {
    mod_->in_scope_names.insert(d->name);
    /* Several under one name means overloads, in declaration order. */
    mod_->defs[d->name].push_back(d);
  }
  /* dot units go only into the method dispatch table, never into defs: they are not free
   * functions. */
  for (const FunctionDef *d : src.dot_units) {
    mod_->dot_units[d->name].push_back(d);
  }
  for (const EnumSource &d : src.enums) {
    mod_->in_scope_names.insert(d.name);
    for (const std::string &member : d.members)
      mod_->in_scope_names.insert(member);
  }
  for (const StructSource &d : src.structs)
    mod_->in_scope_names.insert(d.name);
  for (const VarDeclStmt *st : src.top_vars) {
    if (st->kw == "const" && !st->name.empty() && st->name[0] == '#') {
      mod_->in_scope_names.insert(st->name);
    }
  }
  if (src.label == nullptr)
    return;
  std::vector<const DefStmt *> defs;
  std::vector<const VarDeclStmt *> consts;
  collect_root_decls(*src.label->body, defs, consts);
  for (const DefStmt *d : defs) {
    mod_->in_scope_names.insert(d->name);
    /* A root nested def is module-wide and forward visible (both call_named and
     * collect_captures consult this table); a later declaration wins on a name clash. */
    mod_->root_defs[d->name] = d;
  }
  for (const VarDeclStmt *v : consts)
    mod_->in_scope_names.insert(v->name);
}

/* Top-level declarations: `const #X` goes into consts (no instructions); everything else needs a
 * compile-time constant initializer and becomes a global with init_bits. Evaluated in source
 * order, so a reference only sees constants declared before it. */
void Analyzer::make_top_level(
    const std::vector<const VarDeclStmt *> &top_vars) {
  for (const VarDeclStmt *st : top_vars) {
    if (st->kw == "const" && !st->name.empty() && st->name[0] == '#') {
      const HNode ref = const_decl_value(*st);
      if (ref.const_id < 0) {
        /* Integer constant: one named entry (for dumps and diagnostics), value in bits. */
        HirConst c;
        c.name = st->name;
        c.ty = ref.ty;
        c.bits = ref.const_bits;
        mod_->hir.consts.push_back(c);
      }
      /* A non-integer constant's entry was already built by const_decl_value (value in the pool,
       * the reference holds const_id). */
      mod_->consts[st->name] = ref;
      continue;
    }
    auto v = const_value(*st->init);
    if (!v) {
      throw diag::CompileError{
          diag::Responsibility::Unimplemented, diag::Stage::Sema,
          diag::Span{st->src_line},
          "top-level var " + st->name +
              " init not compile-time constant (runtime init unwired)"};
    }
    HirGlobal g;
    g.name = st->name;
    g.ty = v->ty;
    g.init_bits = global_init_bits(*v, st->src_line);
    mod_->globals[g.name] =
        GlobalRef{static_cast<int>(mod_->hir.globals.size()), g.ty};
    mod_->hir.globals.push_back(std::move(g));
  }
}

/* A root-body `const #` is module-wide visible (its uses may precede the declaration). The
 * traversal must match collect_root_decls exactly: recurse into while/if/#if/switch blocks, never
 * into a bare block or a def body. */
void Analyzer::scan_root_consts(const Block &body) {
  std::vector<const DefStmt *> defs;
  std::vector<const VarDeclStmt *> consts;
  collect_root_decls(body, defs, consts);
  for (const VarDeclStmt *v : consts)
    mod_->root_consts[v->name] = v; /* name clash: later declaration wins */
}

/* A prefix global is created on first use, so its index follows the top-level globals (which are
 * all built before any prefix name is referenced). */
GlobalRef Analyzer::prefix_global(const std::string &name, int line) {
  auto hit = mod_->globals.find(name);
  if (hit != mod_->globals.end())
    return hit->second;
  auto it = prefix_globals().find(name);
  if (it == prefix_globals().end())
    unimplemented("prefix global " + name, line);
  HirGlobal g;
  g.name = name;
  g.ty = it->second.ty;
  g.init_bits = it->second.init;
  GlobalRef ref{static_cast<int>(mod_->hir.globals.size()), g.ty};
  mod_->globals[name] = ref;
  mod_->hir.globals.push_back(std::move(g));
  return ref;
}

/* String pool: identical literals share one slot (a Hir.strings index). The cstring flag is part
 * of the key: same bytes with a different zero-padding form are different strings. */
int Analyzer::intern_string(const std::string &bytes) {
  const std::pair<std::string, bool> key{bytes, false};
  auto hit = mod_->string_ids.find(key);
  if (hit != mod_->string_ids.end())
    return hit->second;
  const int id = static_cast<int>(mod_->hir.strings.size());
  mod_->hir.strings.push_back(HirString{bytes, false});
  mod_->string_ids[key] = id;
  return id;
}

HNode Analyzer::const_decl_value(const VarDeclStmt &decl) {
  auto hit = mod_->const_by_decl.find(&decl);
  if (hit != mod_->const_by_decl.end())
    return hit->second;
  auto v = const_value(*decl.init);
  if (!v)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{decl.src_line},
                             "const " + decl.name + " init not constant"};
  HNode ref = *v;
  if (v->kind != HKind::Const) {
    HirConst c;
    c.name = decl.name;
    c.ty = v->ty;
    c.value = *v;
    mod_->hir.consts.push_back(std::move(c));
    ref = const_node(v->ty, 0, decl.src_line);
    ref.const_id = static_cast<int>(mod_->hir.consts.size()) - 1;
  }
  mod_->const_by_decl[&decl] = ref;
  return ref;
}

/* enums / structs are looked up before the width spellings so names cannot be confused.
 * Aliases are consulted after the builtins: a builtin name (Str/Ptr/Time/Seed/...) must keep its
 * nominal type -- Str is types::TypeKind::Str rather than Arr[Char], Ptr is TypeKind::Ptr rather
 * than U64 -- the stdlib declares aliases overlapping those names. */
types::TypeRef Analyzer::ty_of_name(const std::string &name, int line,
                                    int depth) {
  if (!name.empty() && name[0] == '@')
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "compile-time type param " + name};
  if (name == "Int")
    return types::i64_type();
  if (name == "Uint" || name == "Sint")
    return types::i64_type(); /* overload-family constraint */
  if (name == "Bool")
    return types::bool_type();
  if (name == "Ptr")
    return types::ptr_type();
  if (name == "Str")
    return types::str_type();
  if (name == "Time")
    return types::time_type();
  if (name == "Seed")
    return types::seed_type();
  if (name == "None" || name == "Void")
    return types::void_type();
  const auto al = mod_->aliases.find(name);
  if (al != mod_->aliases.end()) {
    const auto memo = mod_->alias_ty.find(name);
    if (memo != mod_->alias_ty.end())
      return memo->second;
    if (depth >= 64) {
      throw diag::CompileError{
          diag::Responsibility::UserSource, diag::Stage::Sema, diag::Span{line},
          "type alias " + name +
              " self-referential or nested too deep (>64 levels)"};
    }
    const types::TypeRef t = ty_of_ref(*al->second, line, depth + 1);
    mod_->alias_ty[name] = t;
    return t;
  }
  if (mod_->enums.count(name) != 0)
    return mod_->enums.at(name);
  if (mod_->structs.count(name) != 0)
    return mod_->structs.at(name).ty;
  if ((name[0] == 'U' || name[0] == 'S') && name.size() > 1) {
    bool digits = true;
    for (std::size_t i = 1; i < name.size(); ++i) {
      digits = digits && name[i] >= '0' && name[i] <= '9';
    }
    if (digits) {
      const int bits = std::stoi(name.substr(1));
      if (bits < 1 || bits > 64)
        throw diag::CompileError{diag::Responsibility::UserSource,
                                 diag::Stage::Sema, diag::Span{line},
                                 "width " + name};
      return types::make_int(bits, name[0] == 'S');
    }
  }
  /* Unknown spelling: cannot tell a user typo from a real type we have not wired up, so report it
   * as unimplemented rather than blaming the user. */
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{line}, "type " + name};
}

types::TypeRef Analyzer::ty_of_ref(const TypeSyntax &ref, int line, int depth) {
  static const std::map<std::string, types::TypeRef>
      none; /* no type environment: any type parameter reports unimplemented */
  return ty_of_ref_binds(ref, none, line, depth);
}

types::TypeRef
Analyzer::ty_of_ref_binds(const TypeSyntax &ref,
                          const std::map<std::string, types::TypeRef> &binds,
                          int line, int depth) {
  if (ref.at) {
    auto hit = binds.find(ref.name);
    if (hit != binds.end())
      return hit->second;
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "compile-time type param " + ref.name};
  }
  if (ref.elem != nullptr) {
    if (ref.name != "Arr")
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "generic type " + ref.name + "[...]"};
    return types::make_array(ty_of_ref_binds(*ref.elem, binds, line, depth));
  }
  return ty_of_name(ref.name, line, depth);
}

/* Common type of two operands; error texts match the reference compiler verbatim. */
types::TypeRef Analyzer::unify(const types::TypeRef &a, const types::TypeRef &b,
                               int line) {
  if (a->kind == types::TypeKind::Ptr || b->kind == types::TypeKind::Ptr) {
    if ((a->kind == types::TypeKind::Ptr || a->kind == types::TypeKind::Int) &&
        (b->kind == types::TypeKind::Ptr || b->kind == types::TypeKind::Int)) {
      return types::ptr_type();
    }
    throw diag::CompileError{
        diag::Responsibility::UserSource, diag::Stage::Sema, diag::Span{line},
        "pointer mixed with " +
            std::string(types::kind_name(
                a->kind == types::TypeKind::Ptr ? b->kind : a->kind))};
  }
  if (a->kind == types::TypeKind::Struct ||
      b->kind == types::TypeKind::Struct) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "struct in arithmetic"};
  }
  if (a->kind == types::TypeKind::Array || b->kind == types::TypeKind::Array) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "Arr in arithmetic"};
  }
  if (a->kind == types::TypeKind::Str || b->kind == types::TypeKind::Str) {
    if (a->kind == types::TypeKind::Str && b->kind == types::TypeKind::Str)
      return types::str_type();
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "Str mixed with integer"};
  }
  if (a->kind == types::TypeKind::Enum && b->kind == types::TypeKind::Enum) {
    if (a->name != b->name) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{line},
                               "enum " + a->name + " mixed with " + b->name};
    }
    return a;
  }
  if (a->kind == types::TypeKind::Enum)
    return b;
  if (b->kind == types::TypeKind::Enum)
    return a;
  if (types::is_int(*a) && types::is_int(*b)) {
    if (a->bits == b->bits)
      return a; /* same width, differing signedness: the left operand wins */
    return a->bits > b->bits ? a : b;
  }
  throw diag::CompileError{diag::Responsibility::UserSource, diag::Stage::Sema,
                           diag::Span{line},
                           "type " + std::string(types::kind_name(a->kind)) +
                               " mixed with " + types::kind_name(b->kind)};
}

/* Arithmetic result type: an integer literal takes the narrower side's width (literal
 * polymorphism). The rule is not per-operator: `U32 x >> 32`, `U32 x << 32` and `U32 x * 65537`
 * all yield U32, not Int(64) -- the shift amount wraps at W=32 and the product truncates to 32
 * bits. */
types::TypeRef Analyzer::arith_ty(const HNode &a, const HNode &b, int line) {
  if (types::is_int(*a.ty) && types::is_int(*b.ty) &&
      a.ty->bits != b.ty->bits) {
    const bool narrow_is_a = a.ty->bits < b.ty->bits;
    const types::TypeRef &narrow = narrow_is_a ? a.ty : b.ty;
    const HNode &literal = narrow_is_a ? b : a;
    if (narrow->bits < 64 && pat_const(literal).has_value())
      return narrow;
  }
  return unify(a.ty, b.ty, line);
}

HNode Analyzer::e(const Expr &node) {
  switch (node.kind) {
  case NK::Literal:
    return e_literal(static_cast<const LiteralExpr &>(node));
  case NK::Ident:
    return e_ident(static_cast<const IdentExpr &>(node));
  case NK::Cast:
    return e_cast(static_cast<const CastExpr &>(node));
  case NK::Unary:
    return e_unary(static_cast<const UnaryExpr &>(node));
  case NK::Binary:
    return e_binary(static_cast<const BinaryExpr &>(node));
  case NK::Cond:
    return e_cond(static_cast<const CondExpr &>(node));
  /* Reading a value and taking a place are the same HIR node for Member / Index: the enclosing
   * node decides (Member/Index is the place itself; ExprStmt / Assign / VarDecl decides whether
   * to load). So read and write share the lvalue path. */
  case NK::Member:
  case NK::Index:
    return lvalue(node);
  case NK::ArrayLit:
    return array_lit_node(static_cast<const ArrayLitExpr &>(node));
  case NK::CompositeLit:
    return composite_lit_node(static_cast<const CompositeLitExpr &>(node));
  case NK::Template:
    return template_expr(static_cast<const TemplateExpr &>(node));
  case NK::Call:
    return e_call(static_cast<const CallExpr &>(node));
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "expression form " +
                                 std::string(ast_kind_name(node.kind))};
  }
}

HNode Analyzer::e_literal(const LiteralExpr &node) {
  if (node.lit_kind == "int") {
    return const_node(types::i64_type(),
                      static_cast<uint64_t>(node.value) & types::kMask64,
                      node.src_line);
  }
  /* `str` and interpolation-free `template` share the same string_literal path. */
  if (node.lit_kind == "str" || node.lit_kind == "template") {
    return string_literal(node.text, node.src_line);
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "literal " + node.lit_kind};
}

/* Escape table: `\0 \a \f \v \e \n \r` are standard, but `\t` maps to 0x08 (not 0x09, per the
 * reference table). `\b`, `\x42` and `\"` are not recognized and keep the backslash verbatim;
 * `\\` is rejected. Decoding happens once here, so the string pool holds decoded bytes. */
std::string unescape(const std::string &text, int line) {
  if (text.find('\\') == std::string::npos)
    return text;
  std::string out;
  out.reserve(text.size());
  for (std::size_t i = 0; i < text.size(); ++i) {
    if (text[i] != '\\' || i + 1 == text.size()) {
      out.push_back(
          text[i]); /* a lone trailing backslash can only be the last source byte */
      continue;
    }
    switch (text[i + 1]) {
    case '0':
      out.push_back('\0');
      break;
    case 'a':
      out.push_back('\a');
      break;
    case 'f':
      out.push_back('\f');
      break;
    case 'v':
      out.push_back('\v');
      break;
    case 'e':
      out.push_back('\x1b');
      break;
    case 'n':
      out.push_back('\n');
      break;
    case 'r':
      out.push_back('\r');
      break;
    case 't':
      out.push_back('\x08');
      break;
    case '\\':
      unimplemented("`\\\\` escape unsupported (the reference parser rejects "
                    "it too)",
                    line);
    default:
      out.push_back('\\');
      out.push_back(text[i + 1]);
      break;
    }
    ++i;
  }
  return out;
}

/* String literal -> one StrLit (bytes into the string pool).
 *   - escapes are decoded by unescape; `\\` is reported.
 *   - the trailing NUL and `len << 16` header are string-table layout, a codegen detail, so
 *     HirString.cstring is always false here.
 *   - identical byte sequences share one slot. */
HNode Analyzer::string_literal(const std::string &text, int line) {
  HNode n = expr_node(HKind::StrLit, types::str_type(), line);
  n.string_id = intern_string(unescape(text, line));
  return n;
}

HNode Analyzer::e_ident(const IdentExpr &node) {
  /* `$name` and `name` are the same binding (`$` only marks storage), so local, capture, global
   * and const lookups all use the bare name. */
  const std::string name = bare_name(node.name);
  if (name == "true" || name == "false") {
    return const_node(types::bool_type(), name == "true" ? 1u : 0u,
                      node.src_line);
  }
  if (const Binding *b = lookup(name)) {
    if (b->kind == Binding::Kind::Local)
      return local_node(name, b->ty, node.src_line);
    if (b->kind == Binding::Kind::Capture) {
      return capture_node(b->ty, b->index, node.src_line);
    }
    if (b->kind == Binding::Kind::Const)
      return const_ref(b->ty, b->bits, b->const_id, node.src_line);
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "def name " + name + " used as value"};
  }
  auto g = mod_->globals.find(name);
  if (g != mod_->globals.end())
    return global_node(g->second.id, g->second.ty, node.src_line);
  if (prefix_globals().count(name) != 0) {
    const GlobalRef pg = prefix_global(name, node.src_line);
    return global_node(pg.id, pg.ty, node.src_line);
  }
  /* An enum member is an integer constant (ordinal from 0) of the enum's own type. Looked up
   * before mod_->consts. */
  auto em = mod_->enum_member.find(name);
  if (em != mod_->enum_member.end()) {
    return const_node(mod_->enums.at(em->second.first),
                      static_cast<uint64_t>(em->second.second), node.src_line);
  }
  auto c = mod_->consts.find(name);
  if (c != mod_->consts.end()) {
    return const_ref(c->second.ty, c->second.const_bits, c->second.const_id,
                     node.src_line);
  }
  auto hc = hash_consts().find(name);
  if (hc != hash_consts().end()) {
    return const_node(hc->second.ty, hc->second.value, node.src_line);
  }
  auto rc = mod_->root_consts.find(name);
  if (rc != mod_->root_consts.end())
    return const_decl_value(*rc->second);
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "undefined name " + name};
}

HNode Analyzer::e_cast(const CastExpr &node) {
  const types::TypeRef target = ty_of_ref(*node.target, node.src_line);
  /* `Arr[T] []`: an empty array literal carries no element type (ArrayLitExpr only stores items),
   * so the type exists only on this enclosing cast and is caught here. The HIR is an ArrayLit
   * with no kids: codegen emits the static 8-byte header plus an empty payload. */
  if (target->kind == types::TypeKind::Array) {
    const auto *lit = as<ArrayLitExpr>(node.expr.get());
    if (lit != nullptr && lit->items.empty()) {
      return expr_node(HKind::ArrayLit, target, node.src_line);
    }
  }
  HNode inner = e(*node.expr);
  /* An explicit cast masks unconditionally, even when target equals source type (one extra `and`
   * changes the blob length). The same_val_ty early-out belongs to implicit conversion only, so
   * emit Trunc here (same width -> a single mask).
   * A constant operand emits nothing: the constant path is already zero instructions. */
  if (types::is_int(*target) && same_val_ty(inner.ty, target) &&
      !pat_const(inner)) {
    return cast_node(HCastKind::Trunc, std::move(inner), target, node.src_line);
  }
  return convert(std::move(inner), target, node.src_line);
}

HNode Analyzer::e_unary(const UnaryExpr &node) {
  /* `+x` is the identity and vanishes here (HUnOp therefore has only three forms). */
  if (node.op == "+")
    return e(*node.expr);
  if (node.op == "!") {
    const HNode v = e(*node.expr);
    auto c = pat_const(v);
    if (c)
      return const_node(types::bool_type(), *c == 0 ? 1u : 0u, node.src_line);
    HNode n = expr_node(HKind::Unary, types::bool_type(), node.src_line);
    n.un_op = HUnOp::Not;
    n.kids.push_back(v);
    return n;
  }
  const HNode v = e(*node.expr);
  if (!types::is_int(*v.ty)) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "unary " + node.op + " applied to " +
                                 types::kind_name(v.ty->kind)};
  }
  auto c = pat_const(v);
  if (c)
    return const_node(
        v.ty, const_eval::unary(node.op, *c, *v.ty, span_at(node.src_line)),
        node.src_line);
  HNode n = expr_node(HKind::Unary, v.ty, node.src_line);
  if (node.op == "-") {
    n.un_op = HUnOp::Neg;
  } else if (node.op == "~") {
    n.un_op = HUnOp::BitNot;
  } else {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "unary operator " + node.op};
  }
  n.kids.push_back(v);
  return n;
}

HNode Analyzer::e_binary(const BinaryExpr &node) {
  const HNode a = e(*node.left);
  const HNode b = e(*node.right);
  if (node.op == "&&" || node.op == "||")
    return logical(node.op, a, b, node.src_line);
  if (is_cmp(node.op))
    return compare(node.op, a, b, node.src_line);
  return binop(node.op, a, b, node.src_line);
}

/* Short-circuit `&&`/`||`: both sides go through as_cond (no convert), so operand
 * types may differ; only the Bool result type is constrained. */
HNode Analyzer::logical(const std::string &op, const HNode &a, const HNode &b,
                        int line) {
  as_cond(a, line);
  as_cond(b, line);
  HNode n = expr_node(HKind::Binary, types::bool_type(), line);
  n.bin_op = op == "&&" ? HBinOp::LogAnd : HBinOp::LogOr;
  n.kids.push_back(a);
  n.kids.push_back(b);
  return n;
}

/* compare: unify -> convert both sides -> const_eval::cmp when both are constant. */
HNode Analyzer::compare(const std::string &op, const HNode &a, const HNode &b,
                        int line) {
  const types::TypeRef ty = unify(a.ty, b.ty, line);
  if (ty->kind == types::TypeKind::Str)
    return str_compare(op, a, b, line);
  const HNode av = convert(a, ty, line);
  const HNode bv = convert(b, ty, line);
  auto ca = pat_const(av);
  auto cb = pat_const(bv);
  if (ca && cb)
    return const_node(types::bool_type(),
                      const_eval::cmp(op, *ca, *cb, *ty, span_at(line)), line);
  HNode n = expr_node(HKind::Binary, types::bool_type(), line);
  n.bin_op = cmp_bin_op(op);
  n.kids.push_back(av);
  n.kids.push_back(bv);
  return n;
}

/* Str comparison compares content only (StrEq/StrNe): distinct strings differ in length
 * and address, so a bitwise compare is meaningless. Not folded; `<`/`>` is unsupported. */
HNode Analyzer::str_compare(const std::string &op, const HNode &a,
                            const HNode &b, int line) {
  if (op != "==" && op != "!=")
    unimplemented("Str comparison (" + op + ")", line);
  HNode n = expr_node(HKind::Binary, types::bool_type(), line);
  n.bin_op = op == "==" ? HBinOp::StrEq : HBinOp::StrNe;
  n.kids.push_back(a);
  n.kids.push_back(b);
  return n;
}

/* binop: arith_ty -> convert both sides -> const_eval::arith when both are constant
 * (the result is truncated). */
HNode Analyzer::binop(const std::string &op, const HNode &a, const HNode &b,
                      int line) {
  if (!is_arith(op))
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "operator " + op};
  const types::TypeRef ty = arith_ty(a, b, line);
  const HNode av = convert(a, ty, line);
  const HNode bv = convert(b, ty, line);
  if (ty->kind == types::TypeKind::Str) {
    if (op != "+")
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "Str " + op};
    /* Str + Str becomes a single Binary{Add, ty=Str}; codegen emits the concat (stack buffer +
     * __simplexc_copy). Not folded: a string const carries a pool id and the result length is
     * runtime-only. */
    HNode n = expr_node(HKind::Binary, ty, line);
    n.bin_op = HBinOp::Add;
    n.kids.push_back(av);
    n.kids.push_back(bv);
    return n;
  }
  if (ty->kind == types::TypeKind::Ptr) {
    if (op != "+" && op != "-")
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "Ptr " + op};
    auto ca = pat_const(av);
    auto cb = pat_const(bv);
    if (ca && cb) {
      const uint64_t r = op == "+" ? *ca + *cb : *ca - *cb;
      return const_node(types::ptr_type(), r & types::kMask64, line);
    }
    HNode n = expr_node(HKind::Binary, ty, line);
    n.bin_op = arith_bin_op(op);
    n.kids.push_back(av);
    n.kids.push_back(bv);
    return n;
  }
  auto ca = pat_const(av);
  auto cb = pat_const(bv);
  if (ca && cb)
    return const_node(ty, const_eval::arith(op, *ca, *cb, *ty, span_at(line)),
                      line);
  HNode n = expr_node(HKind::Binary, ty, line);
  n.bin_op = arith_bin_op(op);
  n.kids.push_back(av);
  n.kids.push_back(bv);
  return n;
}

/* CondExpr: the condition goes through as_cond (no convert); both arms are unified and
 * then converted. */
HNode Analyzer::e_cond(const CondExpr &node) {
  const HNode c = e(*node.cond);
  as_cond(c, node.src_line);
  const HNode t = e(*node.then_);
  const HNode f = e(*node.else_);
  if (t.ty->kind == types::TypeKind::Void ||
      f.ty->kind == types::TypeKind::Void) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "one arm of the conditional has no value"};
  }
  const types::TypeRef ty = unify(t.ty, f.ty, node.src_line);
  HNode n = expr_node(HKind::Cond, ty, node.src_line);
  n.kids.push_back(c);
  n.kids.push_back(convert(t, ty, node.src_line));
  n.kids.push_back(convert(f, ty, node.src_line));
  return n;
}

HNode Analyzer::as_cond(const HNode &v, int line) {
  if (v.ty->kind == types::TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "None value as condition"};
  return v;
}

/* Arrays, composite literals and templates. */

/* Array literal: elements come from constant evaluation (cv), the element type is the
 * first element's type, and later elements are not converted (truncated to their own width
 * on write). The 8-byte array header (`p[-8] = len << 16`) is part of the value
 * representation and belongs to codegen. An empty literal is an error here; `Arr[U8] []`
 * takes another path (see e_cast). */
HNode Analyzer::array_lit_node(const ArrayLitExpr &node) {
  std::vector<HNode> items;
  items.reserve(node.items.size());
  for (const ExprPtr &item : node.items) {
    std::optional<HNode> v = const_value(*item);
    if (!v.has_value()) {
      unimplemented("array literal element not compile-time constant",
                    item->src_line);
    }
    items.push_back(std::move(*v));
  }
  if (items.empty())
    unimplemented(
        "empty array literal (`Arr[T] []` needs an explicit conversion)",
        node.src_line);
  HNode n =
      expr_node(HKind::ArrayLit, types::make_array(items[0].ty), node.src_line);
  n.kids = std::move(items);
  return n;
}

/* Composite literal: field values evaluate in source order, but HIR kids are ordered by
 * declaration, so kids[i] always matches ty->fields[i] and missing fields become zero
 * Consts. Fields match by name; `const_ctx` allows constant field values only.
 *
 * Codegen rebuilds written order by stably sorting kids on span.line, so fields on the same
 * line fall back to declaration order; only wrong when a same-line pair is written in
 * reversed declaration order, which is rejected below. */
HNode Analyzer::composite_lit_node(const CompositeLitExpr &node,
                                   bool const_ctx) {
  const types::TypeRef ty = ty_of_ref(*node.typ, node.src_line);
  if (ty->kind != types::TypeKind::Struct) {
    unimplemented("composite literal type " +
                      std::string(types::kind_name(ty->kind)),
                  node.src_line);
  }
  std::vector<std::pair<int, std::size_t>>
      written; /* (line, declaration index) in written order */
  written.reserve(node.fields.size());
  for (const auto &init : node.fields) {
    std::size_t idx = ty->fields.size();
    for (std::size_t i = 0; i < ty->fields.size(); ++i) {
      if (ty->fields[i].first == init->name) {
        idx = i;
        break;
      }
    }
    if (idx == ty->fields.size()) {
      unimplemented("struct " + ty->name + " has no field " + init->name,
                    init->src_line);
    }
    for (const auto &prev : written) {
      if (prev.first != init->src_line || prev.second < idx)
        continue;
      unimplemented("composite literal field " + init->name +
                        " declared out of order vs an earlier same-line field: "
                        "evaluation order"
                        " unrecoverable from line numbers",
                    init->src_line);
    }
    written.emplace_back(init->src_line, idx);
  }
  std::vector<HNode> kids;
  kids.reserve(ty->fields.size());
  for (const auto &f : ty->fields)
    kids.push_back(const_node(f.second, 0, node.src_line));
  for (const auto &init : node.fields) {
    std::size_t idx = ty->fields.size();
    for (std::size_t i = 0; i < ty->fields.size(); ++i) {
      if (ty->fields[i].first == init->name) {
        idx = i;
        break;
      }
    }
    if (idx == ty->fields.size()) {
      unimplemented("struct " + ty->name + " has no field " + init->name,
                    init->src_line);
    }
    if (const_ctx) {
      std::optional<HNode> raw = const_value(*init->value);
      if (!raw.has_value()) {
        unimplemented("composite literal field " + init->name +
                          " not compile-time constant",
                      init->src_line);
      }
      kids[idx] =
          convert(std::move(*raw), ty->fields[idx].second, init->src_line);
      continue;
    }
    HNode v = e(*init->value);
    kids[idx] = convert(std::move(v), ty->fields[idx].second, init->src_line);
  }
  HNode n = expr_node(HKind::CompositeLit, ty, node.src_line);
  n.kids = std::move(kids);
  return n;
}

/* Template structure: text segments alternate with parts, starting and ending with text, so
 * kid count is 2 * parts + 1. Interpolated parts must be renderable (Str / Ptr / Int,
 * including Bool). Rendering and buffer sizing belong to codegen. */
HNode Analyzer::template_expr(const TemplateExpr &node) {
  if (node.texts.size() != node.parts.size() + 1) {
    our_bug("template literal segments should be interpolations + 1 (" +
                std::to_string(node.texts.size()) + " vs " +
                std::to_string(node.parts.size()) + ")",
            node.src_line);
  }
  HNode n = expr_node(HKind::Template, types::str_type(), node.src_line);
  for (std::size_t i = 0; i < node.texts.size(); ++i) {
    n.kids.push_back(string_literal(node.texts[i], node.src_line));
    if (i >= node.parts.size())
      break;
    HNode v = e(*node.parts[i]);
    const types::TypeKind k = v.ty->kind;
    if (k != types::TypeKind::Str && k != types::TypeKind::Ptr &&
        k != types::TypeKind::Int) {
      unimplemented("template interpolation got " +
                        std::string(types::kind_name(k)),
                    node.parts[i]->src_line);
    }
    n.kids.push_back(std::move(v));
  }
  return n;
}

/* convert: the single place implicit conversions are materialized.
 *   Int target:     real pointer -> PtrToInt; constant -> Const; else Trunc/Zext/Raw by width.
 *   Str/Arr target: real pointer -> Raw (relabel); constant -> Const; else IntToPtr.
 *   Other (Ptr/enum): constant -> Const; runtime -> Raw (relabel only).
 * Widening is zext-only: a runtime narrow value is already a zext(trunc_W) 64-bit pattern, so
 * only a mask is added; sign extension belongs to compile-time constants, folded above. */
HNode Analyzer::convert(HNode v, const types::TypeRef &target, int line) {
  if (target->kind == types::TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "convert to None"};
  if (v.ty->kind == types::TypeKind::Struct ||
      target->kind == types::TypeKind::Struct) {
    if (v.ty->kind == types::TypeKind::Struct &&
        target->kind == types::TypeKind::Struct && v.ty->name == target->name) {
      return v;
    }
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "convert " +
                                 std::string(types::kind_name(v.ty->kind)) +
                                 " -> " + types::kind_name(target->kind)};
  }
  auto c = pat_const(v);
  if (target->kind == types::TypeKind::Int) {
    if (v.ty->kind == types::TypeKind::Str ||
        v.ty->kind == types::TypeKind::Array) { /* real pointer -> integer */
      return cast_node(HCastKind::PtrToInt, std::move(v), target, line);
    }
    if (c)
      return const_node(target, *c & types::mask_of(target->bits), line);
    /* Same type still emits Raw (a mask): codegen no longer converts, so returning early
     * here would drop an `and`. */
    if (target->bits < v.ty->bits)
      return cast_node(HCastKind::Trunc, std::move(v), target, line);
    if (target->bits > v.ty->bits)
      return cast_node(HCastKind::Zext, std::move(v), target, line);
    return cast_node(
        HCastKind::Raw, std::move(v), target,
        line); /* same width: signedness/nominal bits change only */
  }
  if (target->kind == types::TypeKind::Str ||
      target->kind ==
          types::TypeKind::Array) { /* integer address -> real pointer */
    if (v.ty->kind == types::TypeKind::Str ||
        v.ty->kind == types::TypeKind::Array) {
      return cast_node(HCastKind::Raw, std::move(v), target, line);
    }
    if (c)
      return const_node(target, *c & types::kMask64, line);
    return cast_node(HCastKind::IntToPtr, std::move(v), target, line);
  }
  /* Ptr / enum: reinterpret the i64 bits, relabel only. */
  if (c)
    return const_node(target, *c & types::kMask64, line);
  if (same_val_ty(v.ty, target))
    return v;
  return cast_node(HCastKind::Raw, std::move(v), target, line);
}

/* Calls and instance closure. */

HNode Analyzer::e_call(const CallExpr &node) {
  if (const auto *callee = as<IdentExpr>(node.callee.get()))
    return call_named(callee->name, node);
  if (const auto *mem = as<MemberExpr>(node.callee.get())) {
    /* `kernel32.'Sleep'(...)` is an extern call only when `obj` is a declared extern lib
     * name; both forms parse as MemberExpr. */
    const auto *lib = as<IdentExpr>(mem->obj.get());
    if (lib != nullptr && mod_->extern_libs.count(lib->name) != 0) {
      return call_extern(*mem, node);
    }
    return call_method(*mem, node);
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "callee form " +
                               std::string(ast_kind_name(node.callee->kind))};
}

/* Name lookup order (it decides whether a variable or a def wins): top-level def
 * (overloads) -> nested def in lexical scope -> nested def in the program root (visible
 * module-wide and forward) -> builtins -> prefix functions -> error. */
HNode Analyzer::call_named(const std::string &name, const CallExpr &node) {
  const ArgList args = arg_list(node.args);
  if (const FunctionDef *d =
          pick_def(name, args, node.type_args, node.src_line)) {
    return call_user(*d, args, node.type_args, node.src_line);
  }
  if (const Binding *b = lookup(name)) {
    if (b->kind == Binding::Kind::Def)
      return call_nested(*b->def, node, b->owner_lex);
  }
  auto rd = mod_->root_defs.find(name);
  if (rd != mod_->root_defs.end())
    return call_nested(*rd->second, node, "main");
  if (name == "load")
    return call_load(node);
  if (name == "store")
    return call_store(node);
  /* mac syscall primitives: pseudo functions declared with `call_conv` in the stdlib. */
  if (name == "__macos_syscall__" || name == "macos_syscall")
    return call_syscall(node);
  if (name == "raw_cast")
    return call_raw_cast(node);
  if (name == "asr")
    return call_asr(node);
  if (name == "clz")
    return call_clz(node);
  if (name == "ctz")
    return call_ctz(node);
  if (name == "builtin_handle_mods_mmio_write")
    return call_mods_mmio_write(node);
  if (name == "builtin_handle_mods_mmio_read")
    return call_mods_mmio_read(node);
  if (name == "ror")
    return call_rot(HBuiltin::Ror, node);
  if (name == "rol")
    return call_rot(HBuiltin::Rol, node);
  if (name == "min")
    return call_minmax(HBuiltin::Min, node);
  if (name == "max")
    return call_minmax(HBuiltin::Max, node);
  if (name == "array")
    return call_array(node);
  if (name == "random")
    return call_random(node);
  if (name == "size")
    return call_size(node);
  if (name == "in_scope" || name == "type_of") {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             name + "() compile-time forms only"};
  }
  if (is_prefix_func(name))
    return call_prefix(name, node);
  if (mod_->defs.count(name) != 0) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             name +
                                 "() overload resolution got no param types"};
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "undefined function " + name};
}

/* The step order matters: instantiate (with generic binds) -> compute captures at the call
 * site -> analyze the callee body -> finally evaluate arguments. Changing it shifts the
 * `$c<n>` numbering and the funcs[] order.
 *
 * Arguments split by parameter spelling:
 *   - plain param: evaluate + convert to the param type;
 *   - `$x` param (param_by_ref): not evaluated, emits an lvalue node so codegen passes the
 *     address (aliasing, not copy-in/copy-out); types must already match. */
HNode Analyzer::call_user(const FunctionDef &d, const ArgList &args,
                          const std::vector<TypeSyntaxPtr> &type_args,
                          int line) {
  const Inst inst = resolve_inst(d.params, args, type_args, d.lo);
  const types::TypeRef ret_ty = inst_ret_type(d.ret.get(), inst, d.lo);
  /* Captures are computed at the call site, where free names are resolved; declared
     params are only part of it. */
  const Closure cl = def_captures(d);
  const int index = instantiate_top(d, inst, cl);
  HNode n = expr_node(HKind::Call, ret_ty, line);
  n.callee.kind = HCalleeKind::Func;
  n.callee.index = index;
  for (std::size_t i = 0; i < inst.rt_types.size(); ++i) {
    const Expr &arg = *args[inst.rt_arg[i]];
    if (param_by_ref(*inst.rt_params[i])) {
      HNode place = lvalue(arg);
      if (!same_ref_ty(place.ty, inst.rt_types[i])) {
        throw diag::CompileError{
            diag::Responsibility::Unimplemented, diag::Stage::Sema,
            diag::Span{line},
            "by-ref param $" + param_name(*inst.rt_params[i]) + " arg type " +
                types::key(*place.ty) + " mismatch"};
      }
      n.kids.push_back(std::move(place));
      continue;
    }
    n.kids.push_back(convert(e(arg), inst.rt_types[i], line));
  }
  return n;
}

/* Same steps as call_user. `owner_lex` is the callee's lexical owner: self-recursion
 * (found via root_defs) uses `main`, a def found through a scope binding uses that level's
 * key. */
HNode Analyzer::call_nested(const DefStmt &st, const CallExpr &node,
                            const std::string &owner_lex) {
  const Closure cl = captures_of(st, owner_lex);
  const types::TypeRef ret_ty = defstmt_ret(st);
  if (st.params.size() != node.args.size()) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             st.name + "() arg count mismatch"};
  }
  std::map<std::string, types::TypeRef>
      binds; /* nested type params (`Arr[@Any]`) are inferred from the arguments */
  const std::vector<types::TypeRef> param_tys =
      defstmt_params(st, arg_list(node.args), binds);
  const int index = instantiate_nested(st, param_tys, cl, owner_lex, binds);
  HNode n = expr_node(HKind::Call, ret_ty, node.src_line);
  n.callee.kind = HCalleeKind::Func;
  n.callee.index = index;
  for (std::size_t i = 0; i < node.args.size(); ++i) {
    if (param_by_ref(*st.params[i])) {
      HNode place = lvalue(*node.args[i]);
      if (!same_ref_ty(place.ty, param_tys[i])) {
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Sema, diag::Span{node.src_line},
                                 "by-ref param $" + param_name(*st.params[i]) +
                                     " arg type " + types::key(*place.ty) +
                                     " mismatch"};
      }
      n.kids.push_back(std::move(place));
      continue;
    }
    n.kids.push_back(convert(e(*node.args[i]), param_tys[i], node.src_line));
  }
  return n;
}

HNode Analyzer::builtin_node(HBuiltin id, types::TypeRef ty,
                             std::vector<HNode> kids, int line) {
  HNode n = expr_node(HKind::Call, std::move(ty), line);
  n.callee.kind = HCalleeKind::Builtin;
  n.callee.index = static_cast<int>(id);
  n.kids = std::move(kids);
  return n;
}

/* Two forms: `load(<T>, p)` (one arg, type in type_args) and `load(type_of(x), p)`
 * (two args, the type argument written as a type value expression). */
HNode Analyzer::call_load(const CallExpr &node) {
  if (!node.type_args.empty() && node.args.size() == 1) {
    const types::TypeRef ty = ty_of_ref(*node.type_args[0], node.src_line);
    return builtin_node(HBuiltin::Load, ty, {e(*node.args[0])}, node.src_line);
  }
  if (node.type_args.empty() && node.args.size() == 2) {
    const types::TypeRef ty = type_value_of(*node.args[0], node.src_line);
    return builtin_node(HBuiltin::Load, ty, {e(*node.args[1])}, node.src_line);
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "load(<T>, p) form"};
}

/* store: result type is None (used as an ExprStmt). */
HNode Analyzer::call_store(const CallExpr &node) {
  if (node.args.size() != 2)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "store(p, v) form"};
  std::vector<HNode> kids;
  kids.push_back(e(*node.args[0]));
  HNode val = e(*node.args[1]);
  if (val.ty->kind == types::TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "store value is None"};
  kids.push_back(std::move(val));
  return builtin_node(HBuiltin::Store, types::void_type(), std::move(kids),
                      node.src_line);
}

/* raw_cast only relabels the type, so it becomes Cast{Raw} (no instruction to emit);
 * constants fold to Const. */
HNode Analyzer::call_raw_cast(const CallExpr &node) {
  if (node.type_args.empty() || node.args.size() != 1) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "raw_cast(<T>, v) form"};
  }
  const types::TypeRef ty = ty_of_ref(*node.type_args[0], node.src_line);
  HNode v = e(*node.args[0]);
  auto c = pat_const(v);
  if (c)
    return const_node(ty, *c & types::kMask64, node.src_line);
  return cast_node(HCastKind::Raw, std::move(v), ty, node.src_line);
}

/* Builtins: foldable constants are folded here, the rest emit Call{Builtin}; operand shapes
 * follow builtins.hh. Details left as-is: min/max narrow-side rule, clz counting the declared
 * width, ror's two paths differing, array allocating a private global per call site, and
 * random's sequential recurrence. */

/* asr: arithmetic shift right by the sign bit of the W-bit width; unlike `>>` it saturates
 * to W-1 when n >= W (`>>` takes n mod W). Folds via pat_const. */
HNode Analyzer::call_asr(const CallExpr &node) {
  if (node.args.size() != 2)
    unimplemented("asr(x, n) form", node.src_line);
  const HNode x = e(*node.args[0]);
  const HNode n = e(*node.args[1]);
  if (!types::is_int(*x.ty)) {
    unimplemented(std::string("asr applied to ") + types::kind_name(x.ty->kind),
                  node.src_line);
  }
  const int bits = x.ty->bits;
  const auto cx = pat_const(x);
  const auto cn = pat_const(n);
  if (cx && cn) {
    const int64_t amt =
        bits == 64
            ? static_cast<int64_t>(*cn & 63)
            : static_cast<int64_t>(std::min<uint64_t>(*cn, uint64_t(bits - 1)));
    const uint64_t r =
        static_cast<uint64_t>(const_eval::as_signed(*cx, bits) >> amt) &
        types::mask_of(bits);
    return const_node(x.ty, r, node.src_line);
  }
  /* The shift amount is converted to the operand type; masking and the saturating select
     belong to codegen. */
  return builtin_node(HBuiltin::Asr, x.ty, {x, convert(n, x.ty, node.src_line)},
                      node.src_line);
}

/* clz counts leading zeros within the declared operand width (`clz(U8)` counts 8 bits) and
 * is not folded here, so it stays an instruction instead of a number. */
/* MMIO write stub: propagates the four args as i64 bit patterns (base is a Ptr const, addr
 * and value are U32 patterns) for the host to interpret; returns None. Side-effecting. */
/* MMIO read: returns U32 (same shape as `load(<U32>, ...)` so conditional arms match).
 * May touch peripherals, so it is impure. */
HNode Analyzer::call_mods_mmio_read(const CallExpr &node) {
  if (node.args.size() != 3)
    unimplemented("builtin_handle_mods_mmio_read(base, size, addr) form",
                  node.src_line);
  std::vector<HNode> kids;
  kids.reserve(3);
  for (const auto &a : node.args)
    kids.push_back(e(*a));
  return builtin_node(HBuiltin::ModsMmioRead, types::make_int(32, false),
                      std::move(kids), node.src_line);
}

HNode Analyzer::call_mods_mmio_write(const CallExpr &node) {
  if (node.args.size() != 4)
    unimplemented("builtin_handle_mods_mmio_write(a, b, c, d) form",
                  node.src_line);
  std::vector<HNode> kids;
  kids.reserve(4);
  for (const auto &a : node.args)
    kids.push_back(e(*a));
  return builtin_node(HBuiltin::ModsMmioWrite, types::void_type(),
                      std::move(kids), node.src_line);
}

HNode Analyzer::call_clz(const CallExpr &node) {
  if (node.args.size() != 1)
    unimplemented("clz(x) form", node.src_line);
  const HNode x = e(*node.args[0]);
  if (!types::is_int(*x.ty)) {
    unimplemented(std::string("clz applied to ") + types::kind_name(x.ty->kind),
                  node.src_line);
  }
  return builtin_node(HBuiltin::Clz, x.ty, {x}, node.src_line);
}

/* ctz is symmetric to clz: trailing zeros within the declared width, and an input of 0
 * yields the width itself (`ctz(U8 0) = 8`, `ctz(U64 0) = 64`). Not folded here. */
HNode Analyzer::call_ctz(const CallExpr &node) {
  if (node.args.size() != 1)
    unimplemented("ctz(x) form", node.src_line);
  const HNode x = e(*node.args[0]);
  if (!types::is_int(*x.ty)) {
    unimplemented(std::string("ctz applied to ") + types::kind_name(x.ty->kind),
                  node.src_line);
  }
  return builtin_node(HBuiltin::Ctz, x.ty, {x}, node.src_line);
}

/* ror/rol: standard rotate semantics over the declared width W, count `n mod W` (not barrel
 * shift's `n >= W -> 0`). Constants and runtime share one rule; this deliberately diverges
 * from the reference's constant folding (which rotates the sign-extended 64-bit value and
 * truncates), though its runtime path is also `n mod W`.
 * The rotate amount is not converted: counted mod W on the unsigned bit pattern. */
HNode Analyzer::call_rot(HBuiltin id, const CallExpr &node) {
  const std::string name = hbuiltin_name(id);
  if (node.args.size() != 2)
    unimplemented(name + "(x, n) form", node.src_line);
  const HNode x = e(*node.args[0]);
  const HNode n = e(*node.args[1]);
  if (!types::is_int(*x.ty)) {
    unimplemented(name + " applied to " + types::kind_name(x.ty->kind),
                  node.src_line);
  }
  if (!types::is_int(*n.ty)) {
    unimplemented(name + " rotate amount is " + types::kind_name(n.ty->kind),
                  node.src_line);
  }
  const int bits = x.ty->bits;
  const auto cx = pat_const(x);
  const auto cn = pat_const(n);
  if (cx && cn) {
    /* Standard W-bit rotate: truncate the operand to W bits (pat_const holds the
     * sign-extended 64-bit value) and take the count mod W. */
    const uint64_t w = uint64_t(bits);
    const uint64_t amt = *cn % w;
    const uint64_t back = (w - amt) % w;
    const uint64_t xv = *cx & types::mask_of(bits);
    const uint64_t r = id == HBuiltin::Ror ? ((xv >> amt) | (xv << back))
                                           : ((xv << amt) | (xv >> back));
    return const_node(x.ty, r & types::mask_of(bits), node.src_line);
  }
  return builtin_node(id, x.ty, {x, n}, node.src_line);
}

/* Result type comes from unifying the static types (I64 when unknown) and both sides are
 * converted to it; constant comparison follows the target signedness, runtime is codegen's
 * select. */
HNode Analyzer::call_minmax(HBuiltin id, const CallExpr &node) {
  const bool is_min = id == HBuiltin::Min;
  const std::string name = hbuiltin_name(id);
  if (node.args.size() != 2)
    unimplemented(name + "(a, b) form", node.src_line);
  const types::TypeRef ta = static_type(*node.args[0]);
  const types::TypeRef tb = static_type(*node.args[1]);
  const types::TypeRef ty = unify(ta ? ta : types::i64_type(),
                                  tb ? tb : types::i64_type(), node.src_line);
  const HNode a = convert(e(*node.args[0]), ty, node.src_line);
  const HNode b = convert(e(*node.args[1]), ty, node.src_line);
  const auto ca = pat_const(a);
  const auto cb = pat_const(b);
  if (ca && cb) {
    const int64_t x = ty->is_signed ? const_eval::as_signed(*ca, ty->bits)
                                    : static_cast<int64_t>(*ca);
    const int64_t y = ty->is_signed ? const_eval::as_signed(*cb, ty->bits)
                                    : static_cast<int64_t>(*cb);
    const int64_t pick = is_min ? std::min(x, y) : std::max(x, y);
    return const_node(ty,
                      static_cast<uint64_t>(pick) & types::mask_of(ty->bits),
                      node.src_line);
  }
  return builtin_node(id, ty, {a, b}, node.src_line);
}

/* `array(<T>, n)` evaluates to a pointer to the payload, which is preceded by an 8-byte
 * `n << 16` header and zero-initialized, all owned by codegen. sema only supplies the
 * element type and length: ty = Arr[T], kids = [length] (a Const when constant, else an i64
 * expression). The length need not be constant (the prefix writes `array(<U64>, a.len())`),
 * and the element type may also be written as a type value. */
HNode Analyzer::call_array(const CallExpr &node) {
  types::TypeRef elem;
  const Expr *len = nullptr;
  if (node.type_args.size() == 1 && node.args.size() == 1) {
    elem = ty_of_ref(*node.type_args[0], node.src_line);
    len = node.args[0].get();
  } else if (node.type_args.empty() && node.args.size() == 2) {
    elem = type_value_of(*node.args[0], node.src_line);
    len = node.args[1].get();
  } else {
    unimplemented("array(<T>, n) form", node.src_line);
  }
  const std::optional<HNode> n = const_value(*len);
  if (n.has_value() && n->kind == HKind::Const) {
    if (n->const_bits > (uint64_t{1} << 32)) {
      unimplemented("array length " + std::to_string(n->const_bits) +
                        " too large",
                    node.src_line);
    }
    return builtin_node(
        HBuiltin::Array, types::make_array(elem),
        {const_node(types::i64_type(), n->const_bits, node.src_line)},
        node.src_line);
  }
  return builtin_node(HBuiltin::Array, types::make_array(elem),
                      {convert(e(*len), types::i64_type(), node.src_line)},
                      node.src_line);
}

/* The state is the prefix's `var global_seed = Seed 1` (programs also assign it, so both
 * sides must use the same global); the recurrence is four sequential assignments in codegen.
 * The seed global is created on demand here and passed as the first operand, since HIR
 * references are resolved indices. */
HNode Analyzer::call_random(const CallExpr &node) {
  if (node.args.size() > 1)
    unimplemented("random arg count", node.src_line);
  const GlobalRef seed = prefix_global("global_seed", node.src_line);
  std::vector<HNode> kids;
  kids.push_back(global_node(seed.id, seed.ty, node.src_line));
  if (!node.args.empty()) {
    /* `random(n) = U64(state) % U64(n)`, modulo semantics as in div; all in codegen. */
    kids.push_back(convert(e(*node.args[0]), seed.ty, node.src_line));
  }
  return builtin_node(HBuiltin::Random, seed.ty, std::move(kids),
                      node.src_line);
}

/* Method sugar is resolved here; HIR keeps no method names. Only `.len()` and `.ms()` are
 * known, everything else stays unimplemented. Both lower to dedicated builtins rather than
 * existing nodes: expanding `.len()` would replace `gep -8` with inttoptr/ptrtoint
 * arithmetic and change the IR shape. The receiver is evaluated first, then dispatch is by
 * name; arguments are not inspected. */
HNode Analyzer::call_method(const MemberExpr &callee, const CallExpr &node) {
  const HNode obj = e(*callee.obj);
  if (callee.name == "len") {
    if (obj.ty->kind != types::TypeKind::Str &&
        obj.ty->kind != types::TypeKind::Array) {
      unimplemented(".len() applied to " +
                        std::string(types::kind_name(obj.ty->kind)),
                    node.src_line);
    }
    return builtin_node(HBuiltin::Len, types::i64_type(), {obj}, node.src_line);
  }
  if (callee.name == "ms") {
    if (!types::is_int(*obj.ty)) {
      unimplemented(".ms() applied to " +
                        std::string(types::kind_name(obj.ty->kind)),
                    node.src_line);
    }
    /* Constant folding belongs to codegen (it folds the sign-extended 64-bit pat_const
     * value), so there is only one place doing it. */
    return builtin_node(HBuiltin::Ms, types::time_type(), {obj}, node.src_line);
  }
  /* `dot <name>(...)` units dispatch on the receiver's static type and become a plain call
   * (the receiver is the first argument). They come after `.len()`/`.ms()` because the
   * prefix also defines `dot len(input: Str)` whose body calls `.len()`, which would
   * recurse forever. Builtins first is the only divergence from the reference, which
   * treats dot units as authoritative. */
  auto units = mod_->dot_units.find(callee.name);
  if (units != mod_->dot_units.end()) {
    ArgList args;
    args.push_back(callee.obj.get());
    for (const ExprPtr &a : node.args)
      args.push_back(a.get());
    if (const FunctionDef *d = pick_unit(units->second, args)) {
      return call_user(*d, args, node.type_args, node.src_line);
    }
  }
  unimplemented("method ." + callee.name + "()", node.src_line);
}

/* Fixed signatures for the prefix functions; param names follow the stdlib `def`s because
 * HIR params must be named for dumps. Bodies are left alone: codegen expands them
 * (`body_get_time` etc.) and their order and extern symbols are measured behavior. */
struct PrefixFunc {
  HPreBody tag = HPreBody::None;
  types::TypeRef ret;
  std::vector<std::pair<std::string, types::TypeRef>> params;
};

const std::map<std::string, PrefixFunc> &prefix_funcs() {
  static const std::map<std::string, PrefixFunc> m{
      {"get_time", {HPreBody::GetTime, types::time_type(), {}}},
      {"sleep",
       {HPreBody::Sleep,
        types::void_type(),
        {{"duration", types::time_type()}}}},
      {"memory_clear",
       {HPreBody::MemoryClear,
        types::void_type(),
        {{"source", types::ptr_type()}, {"length", types::i64_type()}}}},
      {"memory_copy",
       {HPreBody::MemoryCopy,
        types::void_type(),
        {{"source", types::ptr_type()},
         {"destination", types::ptr_type()},
         {"length", types::i64_type()}}}},
      {"thread_exit", {HPreBody::ThreadExit, types::void_type(), {}}},
  };
  return m;
}

/* The five prefix names use fixed signatures and arguments are converted to the declared
 * param types here. Unlike builtins this is a plain Call{FnId} whose instance carries
 * `pre_body` with an empty Block body (codegen skips the body when it is not None).
 * Instances are cached by name, so each prefix function is emitted once. */
HNode Analyzer::call_prefix(const std::string &name, const CallExpr &node) {
  const auto sig = prefix_funcs().find(name);
  if (sig == prefix_funcs().end())
    unimplemented("prefix function " + name, node.src_line);
  const PrefixFunc &fn_sig = sig->second;
  if (node.args.size() != fn_sig.params.size()) {
    unimplemented(name + "(...) arg count", node.src_line);
  }
  /* Arguments are evaluated in source order and converted. */
  std::vector<HNode> args;
  for (std::size_t i = 0; i < fn_sig.params.size(); ++i) {
    args.push_back(
        convert(e(*node.args[i]), fn_sig.params[i].second, node.src_line));
  }
  int index = -1;
  const auto hit = mod_->instance.find(name);
  if (hit != mod_->instance.end()) {
    index = hit->second;
  } else {
    HirFunc fn;
    fn.key = name;
    fn.name = name;
    fn.pre_body = fn_sig.tag;
    fn.ret = fn_sig.ret;
    for (const auto &p : fn_sig.params)
      fn.params.push_back(HParam{p.first, p.second});
    /* Empty block: carries a span but no statements; codegen never reaches it. */
    fn.body = stmt_node(HKind::Block, node.src_line);
    index = static_cast<int>(mod_->hir.funcs.size());
    mod_->hir.funcs.push_back(std::move(fn));
    mod_->instance[name] = index;
  }
  HNode n = expr_node(HKind::Call, fn_sig.ret, node.src_line);
  n.callee.kind = HCalleeKind::Func;
  n.callee.index = index;
  n.kids = std::move(args);
  return n;
}

/* macos_syscall(n, a1..a6) is a pseudo function declared in the stdlib with
 * `call_conv aarch64 macos_syscall (...)`. It lowers to the runtime's
 * __tc_syscall(n, a0..a5), which moves the number into x16 and runs `svc #0x80`. No inline asm
 * is generated here: a plain extern call reaches the runtime object through the linker.
 * Missing arguments are padded with 0 (source calls it as needed); more than 7 is rejected. */
HNode Analyzer::call_syscall(const CallExpr &node) {
  if (node.args.empty() || node.args.size() > 7) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "macos_syscall arg count must be 1..7"};
  }
  std::vector<types::TypeRef> params(7, types::i64_type());
  std::vector<HNode> args;
  for (std::size_t i = 0; i < 7; ++i) {
    args.push_back(
        i < node.args.size()
            ? convert(e(*node.args[i]), types::i64_type(), node.src_line)
            : const_node(types::i64_type(), 0, node.src_line));
  }
  const std::string name = "__tc_syscall";
  int index;
  const auto hit = mod_->extern_index.find(name);
  if (hit != mod_->extern_index.end()) {
    index = hit->second;
  } else {
    index = static_cast<int>(mod_->hir.externs.size());
    mod_->hir.externs.push_back(
        HirExtern{name, types::i64_type(), params, HExternShape::Direct});
    mod_->extern_index[name] = index;
  }
  HNode n = expr_node(HKind::Call, types::i64_type(), node.src_line);
  n.callee.kind = HCalleeKind::Extern;
  n.callee.index = index;
  n.kids = std::move(args);
  return n;
}

/* `kernel32.'Name'(...)` maps to a host symbol plus a source-side signature.
 *
 * A table rather than a normalization rule: 4 of the 9 names in stdlib_prefix_win.si are not
 * kernel32 exports at all (`_write` lives in ucrtbase, three others are in no explicit
 * library), so names outside the table are reported as unsupported instead of being guessed
 * by stripping underscores or ignoring case.
 *
 * Param types follow the host prototype (DWORD/UINT are 32-bit, SIZE_T is 64-bit); width
 * differences are truncated by convert at the call site. `_write` is the only one called with
 * 2 args in source: the reference's `_write(const void*, unsigned)` is not the CRT
 * `_write(int, const void*, unsigned)`, so the original name is kept and the host reports a
 * missing symbol when resolving kernel32. */
struct ExternSig {
  const char *symbol;
  types::TypeRef ret;
  std::vector<types::TypeRef> params;
  HExternShape shape = HExternShape::Direct;
};

const std::map<std::string, ExternSig> &extern_sigs() {
  static const std::map<std::string, ExternSig> m{
      {"ExitProcess",
       {"ExitProcess", types::void_type(), {types::make_int(32, false)}}},
      {"ExitThread",
       {"ExitThread", types::void_type(), {types::make_int(32, false)}}},
      {"Sleep", {"Sleep", types::void_type(), {types::make_int(32, false)}}},
      {"_virtual_alloc",
       {"VirtualAlloc",
        types::ptr_type(),
        {types::ptr_type(), types::i64_type(), types::make_int(32, false),
         types::make_int(32, false)}}},
      {"_virtual_free",
       {"VirtualFree",
        types::void_type(),
        {types::ptr_type(), types::i64_type(), types::make_int(32, false)}}},
      {"_write",
       {"_write",
        types::void_type(),
        {types::str_type(), types::make_int(32, false)}}},
      {"_get_system_time_precise_as_file_time",
       {"GetSystemTimePreciseAsFileTime",
        types::i64_type(),
        {},
        HExternShape::OutParam64}},

      /* macOS (`extern apple_aarch64 lib_system` in stdlib_prefix_mac.si): the three names are
       * registered the way source calls them, not by C prototype -- the reference spreads arguments
       * straight into x0.. (call_conv aarch64 apple_aarch64) and does not box pointers.
       * `_clock_gettime()` takes no arguments and returns i64: the reference bakes in
       * `_wrap_clock_gettime` and `_wrap_nanosleep` (two integer arguments assembled into a
       * timespec), so the host must provide shims of the same shape
       * (hook/compile/product_host_mac.cc). Calling libc directly makes sleep spin and get_time()
       * return 0. */
      {"_nanosleep",
       {"nanosleep",
        types::void_type(),
        {types::i64_type(), types::i64_type()}}},
      {"_pthread_exit", {"pthread_exit", types::void_type(), {}}},
      {"_clock_gettime", {"clock_gettime", types::i64_type(), {}}},
  };
  return m;
}

/* `kernel32.'Name'(...)` becomes Call{Extern, index} with arguments converted to the host
 * param types. The library name (callee.obj) only confirms this is a library; it is not
 * emitted into the product. */
HNode Analyzer::call_extern(const MemberExpr &callee, const CallExpr &node) {
  const auto sig = extern_sigs().find(callee.name);
  if (sig == extern_sigs().end()) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "unsupported extern symbol " + callee.name};
  }
  const ExternSig &fn_sig = sig->second;
  if (node.args.size() != fn_sig.params.size()) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "extern symbol " + callee.name +
                                 " arg count (host prototype takes " +
                                 std::to_string(fn_sig.params.size()) + ")"};
  }
  std::vector<HNode> args;
  for (std::size_t i = 0; i < fn_sig.params.size(); ++i) {
    args.push_back(convert(e(*node.args[i]), fn_sig.params[i], node.src_line));
  }
  int index = -1;
  const auto hit = mod_->extern_index.find(callee.name);
  if (hit != mod_->extern_index.end()) {
    index = hit->second;
  } else {
    index = static_cast<int>(mod_->hir.externs.size());
    mod_->hir.externs.push_back(
        HirExtern{fn_sig.symbol, fn_sig.ret, fn_sig.params, fn_sig.shape});
    mod_->extern_index[callee.name] = index;
  }
  HNode n = expr_node(HKind::Call, fn_sig.ret, node.src_line);
  n.callee.kind = HCalleeKind::Extern;
  n.callee.index = index;
  n.kids = std::move(args);
  return n;
}

/* size(x) is the bit width of the operand's declared type, a compile-time constant. */
HNode Analyzer::call_size(const CallExpr &node) {
  if (node.args.size() != 1)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "size(x) form"};
  const types::TypeRef ty = operand_type(*node.args[0], node.src_line);
  return const_node(
      types::i64_type(),
      static_cast<uint64_t>(types::size_bits(*ty, span_at(node.src_line))),
      node.src_line);
}

/* Nested defs in a body are only registered, not generated: they are emitted once called.
 * HIR has no node for a def declaration; it is sugar and has been projected away. */
void Analyzer::def_stmt(HNode & /*parent*/, const DefStmt &st) {
  bind_def(st.name, &st, cur_key_);
}

/* Overload pick: candidates are scored by the summed concreteness of param vs static
 * argument type (match_rank), ties go to declaration order, and generic candidates are only
 * tried after all non-generic ones (`random(128)` picks `random(max: Int)`, not the generic
 * `random(@Type)`). Not "first compatible candidate": `compatible` flattens Int widths and
 * is_bool, so an earlier coarse candidate (`str(Bool)`) would steal calls meant for
 * `str(Uint)` (`str(U3 0)` -> "false"). */
const FunctionDef *
Analyzer::pick_def(const std::string &name, const ArgList &args,
                   const std::vector<TypeSyntaxPtr> &type_args, int line) {
  const auto it = mod_->defs.find(name);
  if (it == mod_->defs.end())
    return nullptr;
  const FunctionDef *best = nullptr;
  int best_score = -1;
  /* Candidates whose param types cannot be resolved (`Arr[@Type]` nested generic spellings
   * make ty_of_ref throw): skip them but keep the error -- if nothing is picked, rethrow the
   * first, so single-candidate call sites still get the same diagnostic. */
  std::optional<diag::CompileError> unresolvable;
  for (const FunctionDef *d : it->second) {
    if (has_type_params(d->params))
      continue;
    std::optional<std::vector<types::TypeRef>> types;
    try {
      types = decl_param_types(*d);
    } catch (const diag::CompileError &e) {
      if (e.resp == diag::Responsibility::OurBug)
        throw;
      if (!unresolvable.has_value())
        unresolvable = e;
      continue;
    }
    if (!types || types->size() != args.size())
      continue;
    int score = 0;
    bool ok = true;
    for (std::size_t i = 0; i < types->size(); ++i) {
      const types::TypeRef arg_ty = static_type(*args[i]);
      if (!compatible(arg_ty, (*types)[i])) {
        ok = false;
        break;
      }
      score += match_rank(arg_ty, (*types)[i]);
    }
    if (!ok)
      continue;
    if (score > best_score) { /* on a tie keep the earlier declaration */
      best = d;
      best_score = score;
    }
  }
  if (best != nullptr)
    return best;
  for (const FunctionDef *d : it->second) {
    if (!has_type_params(d->params))
      continue;
    /* Generic candidate: fix the instantiation (explicit type args or inference) first, then
     * compare only the runtime params. If it cannot be fixed, skip the candidate -- the error
     * must not escape, or other overloads of the same name become unreachable. */
    Inst inst;
    try {
      inst = resolve_inst(d->params, args, type_args, d->lo);
    } catch (const diag::CompileError &e) {
      if (e.resp == diag::Responsibility::OurBug)
        throw;
      continue;
    }
    bool ok = true;
    for (std::size_t i = 0; i < inst.rt_types.size(); ++i) {
      if (!compatible(static_type(*args[inst.rt_arg[i]]), inst.rt_types[i])) {
        ok = false;
        break;
      }
    }
    if (ok)
      return d;
  }
  if (unresolvable.has_value())
    throw *unresolvable;
  return nullptr;
}
/* Dot unit dispatch: the receiver's static type decides (Str receivers and Arr[@Any] units
 * coexist, and both declaration orders pick the Str version, so match by exact type first);
 * within the same tier the later declaration wins, as with operator units. nullptr if none
 * match. */
const FunctionDef *
Analyzer::pick_unit(const std::vector<const FunctionDef *> &cands,
                    const ArgList &args) {
  const types::TypeRef recv = args.empty() ? nullptr : static_type(*args[0]);
  const FunctionDef *best = nullptr;
  if (recv) {
    for (const FunctionDef *d : cands) {
      if (d->params.size() != args.size() || has_type_params(d->params))
        continue;
      const auto types = decl_param_types(*d);
      if (!types || types->empty())
        continue;
      if (same_val_ty((*types)[0], recv))
        best = d; /* later declaration wins */
    }
    if (best != nullptr)
      return best;
  }
  const std::vector<TypeSyntaxPtr> none;
  for (const FunctionDef *d : cands) {
    if (d->params.size() != args.size() || !has_type_params(d->params))
      continue;
    Inst inst;
    try {
      inst = resolve_inst(d->params, args, none, d->lo);
    } catch (const diag::CompileError &e) {
      if (e.resp == diag::Responsibility::OurBug)
        throw;
      continue;
    }
    if (inst.rt_types.empty())
      continue;
    if (recv && !compatible(recv, inst.rt_types[0]))
      continue;
    best = d;
  }
  return best;
}

/* resolve_inst: `<U8>` type arguments take no runtime slot and the signature key carries
 * the `#v` suffix. Differences: param types are read from params[i]->typ and a missing type
 * is reported instead of dereferencing null; type params nested in a spelling (`Arr[@Any]`)
 * are inferred from the arguments' static types (bind_ref) and can only be resolved once all
 * binds are fixed, so they are filled in after the loop. */
Inst Analyzer::resolve_inst(const std::vector<std::unique_ptr<Param>> &params,
                            const ArgList &args,
                            const std::vector<TypeSyntaxPtr> &type_args,
                            int line) {
  Inst out;
  std::vector<std::size_t>
      tp; /* positions of whole-slot type params, in declaration order */
  bool nested =
      false; /* a type param is nested inside a spelling (`Arr[@Any]`) */
  for (std::size_t i = 0; i < params.size(); ++i) {
    if (params[i]->typ == nullptr)
      continue;
    if (is_type_param(*params[i]->typ)) {
      tp.push_back(i);
    } else if (ref_has_type_param(*params[i]->typ)) {
      nested = true;
    }
  }
  if (tp.empty() && !nested) {
    if (args.size() != params.size() || !type_args.empty()) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{line},
                               "arg count mismatch"};
    }
    for (std::size_t i = 0; i < params.size(); ++i) {
      if (params[i]->typ == nullptr) {
        throw diag::CompileError{diag::Responsibility::UserSource,
                                 diag::Stage::Sema, diag::Span{line},
                                 "param " + params[i]->name + " missing type"};
      }
      out.rt_params.push_back(params[i].get());
      out.rt_types.push_back(ty_of_ref(*params[i]->typ, line));
      out.rt_arg.push_back(i);
    }
    return out;
  }

  /* Form one (type arguments, no runtime slot): `g(a, <U8>)` -- arg count is declared
   * params minus type params. Form two (value argument, inferred): `g(load(<U8>, p))` -- arg
   * count equals declared params. */
  const bool by_value = args.size() == params.size();
  if (!by_value && args.size() + tp.size() != params.size()) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "generic arg count mismatch"};
  }
  if (type_args.size() > tp.size())
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "type arg count exceeds type params"};
  if (tp.size() > 1 && !type_args.empty() && type_args.size() != tp.size()) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{line},
                             "type arg count fewer than type params"};
  }
  if (nested && !by_value) {
    /* nested type params have no type-argument form (only whole-slot ones can be filled as
     * `f(<U8>, ...)`); they are only inferred from arguments. */
    throw diag::CompileError{
        diag::Responsibility::Unimplemented, diag::Stage::Sema,
        diag::Span{line},
        "nested type param (`Arr[@Type]`) only inferred from value args"};
  }

  std::size_t ti =
      0; /* next type param whose type is still open, in declaration order */
  for (std::size_t i = 0; i < params.size(); ++i) {
    const bool is_tp =
        params[i]->typ != nullptr && is_type_param(*params[i]->typ);
    if (!is_tp) {
      if (params[i]->typ == nullptr) {
        /* Generic instantiation path: this param's type comes from a type argument or inference;
         * if it cannot be fixed, the feature is unimplemented. */
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Sema, diag::Span{line},
                                 "generic instantiation param " +
                                     params[i]->name + " missing type"};
      }
      out.rt_params.push_back(params[i].get());
      out.rt_types.push_back(
          nullptr); /* resolved after all binds are fixed (see below the loop) */
      out.rt_arg.push_back(by_value ? i
                                    : i - (ti > tp.size() ? tp.size() : ti));
      if (ref_has_type_param(*params[i]->typ)) {
        const types::TypeRef arg_ty = static_type(*args[i]);
        if (!arg_ty)
          throw diag::CompileError{diag::Responsibility::Unimplemented,
                                   diag::Stage::Sema, diag::Span{line},
                                   "cannot infer type " + params[i]->name};
        bind_ref(*params[i]->typ, arg_ty, out.binds, line);
      }
      continue;
    }
    types::TypeRef bound = nullptr;
    if (ti < type_args.size()) {
      bound = ty_of_ref(*type_args[ti], line);
    } else if (by_value) {
      bound = static_type(*args[i]);
      if (!bound)
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Sema, diag::Span{line},
                                 "cannot infer type " + params[i]->name};
    } else {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{line},
                               "type arg not given for " + params[i]->name};
    }
    out.bind_order.push_back(bound);
    out.binds[params[i]->name] = bound;
    ++ti;
    if (by_value) {
      out.rt_params.push_back(params[i].get());
      out.rt_types.push_back(bound);
      out.rt_arg.push_back(i);
    }
  }
  /* All binds are fixed, so resolve the non-type params now (an `@Type` inside `Arr[@Type]`
   * may be declared later). */
  for (std::size_t i = 0; i < out.rt_types.size(); ++i) {
    if (!out.rt_types[i])
      out.rt_types[i] =
          ty_of_ref_binds(*out.rt_params[i]->typ, out.binds, line);
  }
  /* The instantiation key for one (function, arguments) pair; the cache key and the
   * function-name `$` suffix share this string. */
  for (std::size_t i = 0; i < params.size(); ++i) {
    if (i != 0)
      out.sig += ",";
    if (params[i]->typ == nullptr) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "generic instantiation param " +
                                   params[i]->name + " missing type"};
    }
    if (is_type_param(*params[i]->typ)) {
      out.sig += "@" + types::key(*out.binds.at(params[i]->name));
    } else {
      out.sig += types::key(*ty_of_ref_binds(*params[i]->typ, out.binds, line));
    }
  }
  if (by_value)
    out.sig += "#v";
  return out;
}

std::optional<std::vector<types::TypeRef>>
Analyzer::decl_param_types(const FunctionDef &d) {
  std::vector<types::TypeRef> out;
  for (const auto &p : d.params) {
    if (p->typ == nullptr)
      return std::
          nullopt; /* overload resolution skips the candidate on this error */
    if (is_type_param(*p->typ))
      return std::nullopt; /* generics go through resolve_inst */
    out.push_back(ty_of_ref(*p->typ, d.lo));
  }
  return out;
}

/* When the return type is a type param (`@Size` / `@Type`), take the first type param's
 * binding. */
types::TypeRef Analyzer::inst_ret_type(const TypeSyntax *ret, const Inst &inst,
                                       int line) {
  if (ret == nullptr)
    return types::void_type();
  if (!is_type_param(*ret))
    return ty_of_ref_binds(*ret, inst.binds, line);
  /* A whole-slot `@Type` return takes the first bound type param; bindings that only
   * appear inside a spelling (`Arr[@Any]`) never enter bind_order (they take no runtime slot
   * and have no "first type param"), so those are looked up by name. */
  if (inst.bind_order.empty()) {
    auto hit = inst.binds.find(ret->name);
    if (hit == inst.binds.end()) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "return type " + ret->name + " has no binding"};
    }
    return hit->second;
  }
  return inst.bind_order.front();
}

types::TypeRef Analyzer::defstmt_ret(const DefStmt &st) {
  return st.ret != nullptr ? ty_of_ref(*st.ret, st.src_line)
                           : types::void_type();
}

std::vector<types::TypeRef>
Analyzer::defstmt_params(const DefStmt &st, const ArgList &args,
                         std::map<std::string, types::TypeRef> &binds) {
  /* Nested def calls have no `<T>` type arguments (call_nested only sees the argument
   * list), so type params can only be inferred. */
  for (std::size_t i = 0; i < st.params.size(); ++i) {
    const Param &p = *st.params[i];
    if (p.typ == nullptr)
      continue; /* the shared missing-type error below */
    if (!ref_has_type_param(*p.typ))
      continue;
    const types::TypeRef arg_ty = static_type(*args[i]);
    if (!arg_ty) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{p.src_line},
                               "cannot infer type " + p.name};
    }
    bind_ref(*p.typ, arg_ty, binds, p.src_line);
  }
  std::vector<types::TypeRef> out;
  for (const auto &p : st.params) {
    if (p->typ == nullptr)
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{p->src_line},
                               "param " + p->name + " missing type"};
    out.push_back(ty_of_ref_binds(*p->typ, binds, p->src_line));
  }
  return out;
}

/* static_type is used only for overload ranking and inference; it returns nullptr when it
 * cannot tell (no guessing). CompileError also counts as "cannot tell", except OurBug, which
 * must not be disguised as "type not inferrable". */
types::TypeRef Analyzer::static_type(const Node &node) {
  try {
    switch (node.kind) {
    case NK::Literal: {
      const auto &n = static_cast<const LiteralExpr &>(node);
      if (n.lit_kind == "int")
        return types::i64_type();
      if (n.lit_kind == "str" || n.lit_kind == "template")
        return types::str_type();
      return nullptr;
    }
    case NK::Ident: {
      const auto &n = static_cast<const IdentExpr &>(node);
      const std::string name = bare_name(n.name);
      /* `true`/`false` are not bindings (special-cased in e_ident); without these two lines an
       * argument like `ui_set_hidden("x", false)` has no Bool in ranking and leaves no candidate. */
      if (name == "true" || name == "false")
        return types::bool_type();
      if (const Binding *b = lookup(name)) {
        if (b->kind == Binding::Kind::Local ||
            b->kind == Binding::Kind::Capture) {
          return b->ty;
        }
        if (b->kind == Binding::Kind::Const)
          return b->ty;
        return nullptr;
      }
      auto g = mod_->globals.find(name);
      if (g != mod_->globals.end())
        return g->second.ty;
      auto pg = prefix_globals().find(name);
      if (pg != prefix_globals().end())
        return pg->second.ty;
      auto em = mod_->enum_member.find(name);
      if (em != mod_->enum_member.end())
        return mod_->enums.at(em->second.first);
      auto cst = mod_->consts.find(name);
      if (cst != mod_->consts.end())
        return cst->second.ty;
      auto hc = hash_consts().find(name);
      if (hc != hash_consts().end())
        return hc->second.ty;
      /* `const #` in the program root body only enters root_consts (visible module-wide, see
       * e_ident). Without this tier, an argument like `#MOV | instruction` cannot be typed and even
       * a single-candidate overload reports a missing param type. */
      auto rc = mod_->root_consts.find(name);
      if (rc != mod_->root_consts.end())
        return const_decl_value(*rc->second).ty;
      return nullptr;
    }
    case NK::Cast: {
      const auto &n = static_cast<const CastExpr &>(node);
      return ty_of_ref(*n.target, n.src_line);
    }
    case NK::Unary: {
      const auto &n = static_cast<const UnaryExpr &>(node);
      return n.op == "!" ? types::bool_type() : static_type(*n.expr);
    }
    case NK::Binary: {
      const auto &n = static_cast<const BinaryExpr &>(node);
      if (is_cmp(n.op) || n.op == "&&" || n.op == "||")
        return types::bool_type();
      const types::TypeRef a = static_type(*n.left);
      const types::TypeRef b = static_type(*n.right);
      if (a && b)
        return unify(a, b, n.src_line);
      return nullptr;
    }
    case NK::Call: {
      const auto &n = static_cast<const CallExpr &>(node);
      if (const auto *mem = as<MemberExpr>(n.callee.get())) {
        if (mem->name == "len")
          return types::i64_type();
        if (mem->name == "ms")
          return types::time_type();
        return nullptr;
      }
      const auto *id = as<IdentExpr>(n.callee.get());
      if (id == nullptr)
        return nullptr;
      const std::string &name = id->name;
      if ((name == "load" || name == "raw_cast") && !n.type_args.empty()) {
        return ty_of_ref(*n.type_args[0], n.src_line);
      }
      /* `load(type_of(x), p)`: type_args is empty when the type argument is written as a type
       * value expression. */
      if (name == "load" && n.type_args.empty() && n.args.size() == 2) {
        try {
          return type_value_of(*n.args[0], n.src_line);
        } catch (const diag::CompileError &e) {
          if (e.resp == diag::Responsibility::OurBug)
            throw;
          return nullptr;
        }
      }
      /* `array(<T>, n)`: the static type of `var a = array(<U8>, 16)` decides a[i]'s stride; the
       * two-argument form uses a type value (`array(type_of_element(a), n)`), see call_array. */
      if (name == "array" && !n.type_args.empty()) {
        return types::make_array(ty_of_ref(*n.type_args[0], n.src_line));
      }
      if (name == "array" && n.type_args.empty() && n.args.size() == 2) {
        return types::make_array(type_value_of(*n.args[0], n.src_line));
      }
      if ((name == "min" || name == "max" || name == "asr" || name == "clz" ||
           name == "ctz" || name == "ror" || name == "rol") &&
          !n.args.empty()) {
        return static_type(*n.args[0]);
      }
      if (name == "sleep" || name == "memory_clear" || name == "memory_copy" ||
          name == "thread_exit") {
        return types::void_type();
      }
      if (name == "get_time")
        return types::time_type();
      if (name == "size")
        return types::i64_type();
      /* `random()` returns the seed's own type (Seed), matching call_random: without this entry
       * an argument like `f(random(256))` cannot be typed and even a single-candidate overload
       * reports a missing param type. This hand-written table must stay aligned with e_call. */
      if (name == "random")
        return prefix_global("global_seed", n.src_line).ty;
      if (const FunctionDef *d =
              pick_def(name, arg_list(n.args), n.type_args, n.src_line)) {
        const Inst inst =
            resolve_inst(d->params, arg_list(n.args), n.type_args, d->lo);
        return inst_ret_type(d->ret.get(), inst, d->lo);
      }
      if (const Binding *b = lookup(name)) {
        if (b->kind == Binding::Kind::Def)
          return defstmt_ret(*b->def);
      }
      auto rd = mod_->root_defs.find(name);
      if (rd != mod_->root_defs.end())
        return defstmt_ret(*rd->second);
      return nullptr;
    }
    case NK::Member: {
      const auto &n = static_cast<const MemberExpr &>(node);
      const types::TypeRef obj = static_type(*n.obj);
      if (obj && obj->kind == types::TypeKind::Struct) {
        auto st = mod_->structs.find(obj->name);
        if (st != mod_->structs.end()) {
          for (const HirField &f : st->second.fields) {
            if (f.name == n.name)
              return f.ty;
          }
        }
      }
      return nullptr;
    }
    case NK::Index: {
      const auto &n = static_cast<const IndexExpr &>(node);
      const types::TypeRef obj = static_type(*n.obj);
      if (obj && (obj->kind == types::TypeKind::Array ||
                  obj->kind == types::TypeKind::Str))
        return obj->elem;
      return nullptr;
    }
    case NK::CompositeLit: {
      const auto &n = static_cast<const CompositeLitExpr &>(node);
      return ty_of_ref(*n.typ, n.src_line);
    }
    case NK::Template:
      return types::str_type();
    default:
      return nullptr;
    }
  } catch (const diag::CompileError &e) {
    if (e.resp == diag::Responsibility::OurBug)
      throw;
    return nullptr;
  }
}

/* Type values only appear in type-argument position, in two forms: `type_of(x)` and
 * `type_of_element(x)` (the latter is x's element type, fixed at compile time). */
types::TypeRef Analyzer::type_value_of(const Expr &node, int line) {
  const auto *call = as<CallExpr>(&node);
  if (call == nullptr)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "type value form"};
  const auto *id = as<IdentExpr>(call->callee.get());
  if (id == nullptr || call->args.size() != 1) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "type value form"};
  }
  if (id->name == "type_of_element") {
    const types::TypeRef ty = operand_type(*call->args[0], line);
    if (ty->kind != types::TypeKind::Array) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{line},
                               "type_of_element applied to " +
                                   std::string(types::kind_name(ty->kind))};
    }
    return ty->elem;
  }
  if (id->name != "type_of") {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line},
                             "type value form"};
  }
  return operand_type(*call->args[0], line);
}

/* Type params take no runtime slot (`g(a, <U8>)`), so they have no variable binding in
 * scope: name -> concrete type only comes from this instance's type environment
 * (ty_binds_). */
types::TypeRef Analyzer::operand_type(const Expr &node, int line) {
  const auto *id = as<IdentExpr>(&node);
  if (id != nullptr) {
    auto it = ty_binds_.find(id->name);
    if (it != ty_binds_.end())
      return it->second;
  }
  const types::TypeRef ty = static_type(node);
  if (!ty)
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{line}, "no type"};
  return ty;
}

/* The part after `$` in the instance key. Generic defs use the signature computed by
 * resolve_inst; a non-generic def's inst.sig is always empty (resolve_inst returns early when
 * there are no type params), so keying on name alone would collapse same-named overloads into
 * one instance (e.g. `get_component_count()` vs `get_component_count(t)`). The declared param
 * types are therefore included: the key format stays `<name>$<arg string>` and the picked
 * overload's param types are the argument types. Two same-named defs with identical param
 * types still collapse -- static resolution would only ever pick the first. */
std::string Analyzer::inst_sig(const FunctionDef &d, const Inst &inst) {
  if (!inst.sig.empty())
    return inst.sig;
  const auto set = mod_->defs.find(d.name);
  if (set == mod_->defs.end() || set->second.size() < 2)
    return std::string();
  std::string out;
  for (std::size_t i = 0; i < d.params.size(); ++i) {
    if (i != 0)
      out += ",";
    if (d.params[i]->typ == nullptr) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{d.lo},
                               "param " + d.params[i]->name + " missing type"};
    }
    out += types::key(*ty_of_ref(*d.params[i]->typ, d.lo));
  }
  return out;
}

int Analyzer::instantiate_top(const FunctionDef &d, const Inst &inst,
                              const Closure &cl) {
  const std::string cap_sig = capture_sig(cl.caps);
  const std::string sig = inst_sig(d, inst);
  std::string key = d.name;
  if (!sig.empty())
    key += "$" + sig;
  if (!cap_sig.empty())
    key += "|" + cap_sig;
  auto hit = mod_->instance.find(key);
  if (hit != mod_->instance.end())
    return hit->second;

  int cap_index = -1;
  if (!cap_sig.empty()) {
    int &seen = mod_->cap_instances[{d.name, d.lo}];
    /* Cap as before: mutual calls emit one instance per capture signature, finite but possibly
     * expensive. Failing over to the reference product beats unbounded emission.
     * Note it also catches non-divergent cases: capture signatures distinguish (name, type), so
     * one def called on 65 same-named locals of different types hits this too. */
    if (seen >= 64) {
      throw diag::CompileError(
          diag::Responsibility::Unimplemented, diag::Stage::Sema, span_at(d.lo),
          d.name + " closure instances do not converge (" + cap_sig + ")");
    }
    cap_index = seen++;
  }

  HirFunc fn;
  fn.key = key;
  /* `name` gets only the bare def name: `$<sig>`, `$c<n>`, `#L<line>` and `tc_main` are
   * codegen-derived symbol names; sema only hands over the facts needed to build them
   * (inst_sig / cap_index / decl_line / line_suffix). */
  fn.name = d.name;
  fn.inst_sig = inst.sig;
  fn.cap_index = cap_index;
  fn.decl_line = d.lo;
  /* Product naming: with more than one same-named top-level def the name carries `#L<line>`,
   * otherwise it is the bare name. */
  const auto same = mod_->defs.find(d.name);
  fn.line_suffix = same != mod_->defs.end() && same->second.size() > 1;
  fn.ret = inst_ret_type(d.ret.get(), inst, d.lo);
  for (std::size_t i = 0; i < inst.rt_types.size(); ++i) {
    fn.params.push_back(HParam{param_name(*inst.rt_params[i]), inst.rt_types[i],
                               param_by_ref(*inst.rt_params[i])});
  }
  fn.caps = cl.caps;
  const int index = static_cast<int>(mod_->hir.funcs.size());
  mod_->hir.funcs.push_back(std::move(fn));
  /* Register before analyzing the body: a self or mutual reference to this key reuses the
   * index directly (only chains whose capture signature keeps changing fail to converge, and
   * the cap above bounds those). */
  mod_->instance[key] = index;
  Analyzer child(*mod_);
  child.run_top_def(d, inst, cl.caps, index);
  return index;
}

int Analyzer::instantiate_nested(
    const DefStmt &st, const std::vector<types::TypeRef> &param_tys,
    const Closure &cl, const std::string &owner_lex,
    const std::map<std::string, types::TypeRef> &binds) {
  /* A nested def's key = lexical owner + def name + source line + capture signature. The
   * first three depend only on the declaration site: keying on the caller's instance would grow
   * the key on every recursive round with unbounded instances, while the lexical key converges
   * for recursion and mutual calls. The capture signature rides along: the same nested def
   * called from sites with different capture sets gets separate instances (reusing the first
   * would pass the wrong number of pointers). */
  const std::string lex = lex_of(owner_lex, st);
  const std::string cap_sig = capture_sig(cl.caps);
  std::string key = lex;
  if (!cap_sig.empty())
    key += "|" + cap_sig;
  /* Type params (`Arr[@Any]`) are inferred from arguments, so the same nested def must be a
   * different instance per element type. Without this in the key the second call reuses the
   * first (a U64 array silently bound to an Arr[U8] param). With no type params `binds` is
   * empty and the key is unchanged. */
  for (const auto &b : binds)
    key += "@" + b.first + "=" + types::key(*b.second);
  auto hit = mod_->instance.find(key);
  if (hit != mod_->instance.end())
    return hit->second;
  /* Same cap as top-level instances: the lexical key already converges legitimate recursion,
   * so only chains with a changing capture signature can hit this. */
  if (!cap_sig.empty() && mod_->cap_instances[{st.name, st.src_line}] >= 64) {
    throw diag::CompileError(diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, span_at(st.src_line),
                             st.name + " closure instances do not converge (" +
                                 cap_sig + ")");
  }

  HirFunc fn;
  fn.key = key;
  /* `name` gets only the def's own name: `owner + "$" + name + "#L<line>"` is the symbol name
   * codegen derives (owner also depends on the call site), so building it here would double the
   * owner prefix. */
  fn.name = st.name;
  fn.decl_line = st.src_line;
  fn.ret = defstmt_ret(st);
  for (std::size_t i = 0; i < st.params.size() && i < param_tys.size(); ++i) {
    fn.params.push_back(HParam{param_name(*st.params[i]), param_tys[i],
                               param_by_ref(*st.params[i])});
  }
  fn.caps = cl.caps;
  const int index = static_cast<int>(mod_->hir.funcs.size());
  mod_->hir.funcs.push_back(std::move(fn));
  mod_->instance[key] = index;
  if (!cap_sig.empty())
    ++mod_->cap_instances[{st.name, st.src_line}];
  Analyzer child(*mod_);
  child.run_nested_def(st, param_tys, cl, lex, index, binds);
  return index;
}

/* Child context for a top-level def instance body. Scope = params then captures (params of
 * the same name are not captured); type environment = this instance's generic binds. Matches
 * ensure_def_fn step for step. */
void Analyzer::run_top_def(const FunctionDef &d, const Inst &inst,
                           const std::vector<HCapture> &caps, int index) {
  ret_ = inst_ret_type(d.ret.get(), inst, d.lo);
  /* The lexical key is just the def name (no overload or instance index): nested defs in the
   * body are located by this plus name@line, so different instances of one def must give the
   * same prefix. */
  cur_key_ = d.name;
  ty_binds_ = inst.binds;
  push_scope();
  for (std::size_t i = 0; i < inst.rt_types.size(); ++i) {
    bind_local(param_name(*inst.rt_params[i]), inst.rt_types[i]);
  }
  for (const HCapture &c : caps) {
    bool is_param = false;
    for (const auto &p : d.params)
      is_param = is_param || param_name(*p) == c.name;
    if (is_param)
      continue;
    bind_capture(c.name, c.ty, c.index);
  }
  HNode body = block(*d.body);
  pop_scope();
  mod_->hir.funcs[static_cast<std::size_t>(index)].body = std::move(body);
}

/* Child context for a nested def instance body. Flattened sibling defs are bound first,
 * then params and captures -- variables win on a name clash (calls still find the def, since
 * call_named also looks in root_defs). */
void Analyzer::run_nested_def(
    const DefStmt &st, const std::vector<types::TypeRef> &param_tys,
    const Closure &cl, const std::string &lex, int index,
    const std::map<std::string, types::TypeRef> &binds) {
  ret_ = defstmt_ret(st);
  cur_key_ = lex;
  ty_binds_ = binds;
  push_scope();
  for (const auto &d : cl.defs)
    bind_def(d.first->name, d.first, d.second);
  for (std::size_t i = 0; i < st.params.size() && i < param_tys.size(); ++i) {
    bind_local(param_name(*st.params[i]), param_tys[i]);
  }
  for (const HCapture &c : cl.caps) {
    bool is_param = false;
    for (const auto &p : st.params)
      is_param = is_param || param_name(*p) == c.name;
    if (is_param)
      continue;
    bind_capture(c.name, c.ty, c.index);
  }
  HNode body = block(*st.body);
  pop_scope();
  mod_->hir.funcs[static_cast<std::size_t>(index)].body = std::move(body);
}

Closure Analyzer::captures_of(const DefStmt &st, const std::string &owner_lex) {
  Closure out;
  std::set<const DefStmt *> visiting;
  visiting.insert(&st); /* sibling defs can call back, so register first */
  std::vector<std::string> params;
  for (const auto &p : st.params)
    params.push_back(param_name(*p));
  collect_captures(*st.body, params, false, out, visiting,
                   lex_of(owner_lex, st));
  return out;
}

/* Capture surface of a top-level def: the names it (plus sibling defs it calls by name)
 * actually uses while the call site binds them to stack slots or captures. When all free names
 * are module-level (globals / consts / enums / prefix / other defs) the result is empty, so
 * the signature and applied surface stay unchanged. `into_own_defs` also flattens nested defs
 * declared in the body itself. */
Closure Analyzer::def_captures(const FunctionDef &d) {
  Closure out;
  std::set<const DefStmt *> visiting;
  std::vector<std::string> params;
  for (const auto &p : d.params)
    params.push_back(param_name(*p));
  /* the owner segment is the def name; run_top_def's cur_key_ must be the same string */
  collect_captures(*d.body, params, true, out, visiting, d.name);
  return out;
}

/* Which outer locals a nested def body references (captured by reference). Its own params,
 * vars/lets and inner defs count as its own and shadow outer names; inner DefStmt bodies are
 * not entered -- an inner def computes its own captures when called, when this function's
 * params/locals/captures are in scope.
 * Sibling defs (nested defs defined outside but called by name in this body) must be
 * flattened here: the reference resolves free variables at the outermost call site, while we
 * emit a real function whose captures can only be passed in by the caller's level.
 *
 * The lookup used is this analyzer's: it sees the call site's scope, which is exactly the
 * reference behavior of resolving nested-def free variables at the call site. So call it on
 * the call-site analyzer, never on the callee's context. */
void Analyzer::collect_captures(const Block &body,
                                const std::vector<std::string> &params,
                                bool into_own_defs, Closure &out,
                                std::set<const DefStmt *> &visiting,
                                const std::string &owner_lex) {
  std::set<std::string> own(params.begin(), params.end());
  std::map<std::string, const DefStmt *> own_defs;

  std::function<void(const Node &)> collect = [&](const Node &n) {
    if (n.kind == NK::VarDecl)
      own.insert(static_cast<const VarDeclStmt &>(n).name);
    if (n.kind == NK::Def) {
      const auto &d = static_cast<const DefStmt &>(n);
      own.insert(d.name);
      if (into_own_defs)
        own_defs.emplace(d.name, &d);
    }
    for_each_child(n, collect);
  };
  collect(body);

  std::function<void(const Node &)> rec = [&](const Node &n) {
    if (n.kind == NK::Def)
      return; /* inner defs have their own scope */
    if (n.kind == NK::Ident) {
      const auto &id = static_cast<const IdentExpr &>(n);
      /* `$s` and `s` are the same name (the declaration-side `$` is stripped in the param list);
       * not stripping it would count a param's own bare spelling as a capture. */
      const std::string name = bare_name(id.name);
      const DefStmt *target = nullptr;
      std::string target_owner;
      if (own.count(name) == 0) {
        if (const Binding *b = lookup(name)) {
          if (b->kind == Binding::Kind::Local ||
              b->kind == Binding::Kind::Capture) {
            bool known = false;
            for (const auto &c : out.caps)
              known = known || c.name == name;
            if (!known) {
              out.caps.push_back(
                  HCapture{name, b->ty, static_cast<int>(out.caps.size())});
            }
            return;
          }
          if (b->kind == Binding::Kind::Def) {
            target = b->def;
            target_owner = b->owner_lex;
          }
        } else {
          /* Nested defs in the program root statement tree are not in lexical scope (call_named
           * reaches them via root_defs); the same table is used here so their captures of outer
           * variables are passed in. */
          auto rd = mod_->root_defs.find(name);
          if (rd != mod_->root_defs.end()) {
            target = rd->second;
            target_owner = "main";
          }
        }
      }
      if (target == nullptr && into_own_defs) {
        /* nested defs declared in this body belong to this level */
        auto od = own_defs.find(name);
        if (od != own_defs.end()) {
          target = od->second;
          target_owner = owner_lex;
        }
      }
      if (target != nullptr && visiting.insert(target).second) {
        bool known = false;
        for (const auto &d : out.defs)
          known = known || d.first == target;
        if (!known)
          out.defs.emplace_back(target, target_owner);
        std::vector<std::string> inner_params;
        for (const auto &p : target->params)
          inner_params.push_back(p->name);
        collect_captures(*target->body, inner_params, into_own_defs, out,
                         visiting, lex_of(target_owner, *target));
      }
    }
    for_each_child(n, rec);
  };
  rec(body);
}

/* Constant evaluation. */

/* A failed constant evaluation means "this initializer is not constant", not an error.
 * CompileError is swallowed, but OurBug is not: an internal inconsistency must not be
 * disguised as "not constant". */
std::optional<HNode> Analyzer::const_value(const Node &node) {
  try {
    return cv(node);
  } catch (const diag::CompileError &e) {
    if (e.resp == diag::Responsibility::OurBug)
      throw;
    return std::nullopt;
  }
}

/* cv differs from e() the same way the reference does: unify instead of arith_ty (no narrow
 * side winning), no `&&`/`||`, and only foldable calls such as raw_cast. */
HNode Analyzer::cv(const Node &node) {
  switch (node.kind) {
  case NK::Literal: {
    const auto &n = static_cast<const LiteralExpr &>(node);
    if (n.lit_kind == "int") {
      return const_node(types::i64_type(),
                        static_cast<uint64_t>(n.value) & types::kMask64,
                        n.src_line);
    }
    /* A string literal is constant in a constant context as well: Switch with a Str subject
     * dispatches on `case "..."` constant values. */
    if (n.lit_kind == "str" || n.lit_kind == "template") {
      return string_literal(n.text, n.src_line);
    }
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{n.src_line},
                             "literal " + n.lit_kind};
  }
  case NK::Ident: {
    const auto &n = static_cast<const IdentExpr &>(node);
    const std::string name = bare_name(n.name);
    if (name == "true" || name == "false") {
      return const_node(types::bool_type(), name == "true" ? 1u : 0u,
                        n.src_line);
    }
    /* A local const lives only in scope (e_ident checks lookup first too); without this check
     * an in-function `const #N = #A | #B` is rejected as "initializer not constant". */
    if (const Binding *b = lookup(name)) {
      if (b->kind == Binding::Kind::Const) {
        return const_ref(b->ty, b->bits, b->const_id, n.src_line);
      }
    }
    auto c = mod_->consts.find(name);
    if (c != mod_->consts.end()) {
      return const_ref(c->second.ty, c->second.const_bits, c->second.const_id,
                       n.src_line);
    }
    auto em = mod_->enum_member.find(name);
    if (em != mod_->enum_member.end()) {
      return const_node(mod_->enums.at(em->second.first),
                        static_cast<uint64_t>(em->second.second), n.src_line);
    }
    auto hc = hash_consts().find(n.name);
    if (hc != hash_consts().end()) {
      return const_node(hc->second.ty, hc->second.value, n.src_line);
    }
    auto rc = mod_->root_consts.find(n.name);
    if (rc != mod_->root_consts.end())
      return const_decl_value(*rc->second);
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{n.src_line},
                             "name " + n.name};
  }
  case NK::Cast: {
    const auto &n = static_cast<const CastExpr &>(node);
    const types::TypeRef target = ty_of_ref(*n.target, n.src_line);
    if (target->kind == types::TypeKind::Array) {
      const auto *lit = as<ArrayLitExpr>(n.expr.get());
      if (lit != nullptr && lit->items.empty()) {
        return expr_node(HKind::ArrayLit, target, n.src_line);
      }
    }
    return convert(cv(*n.expr), target, n.src_line);
  }
  case NK::Unary: {
    const auto &n = static_cast<const UnaryExpr &>(node);
    const HNode inner = cv(*n.expr);
    if (n.op == "+")
      return inner;
    if (!types::is_int(*inner.ty)) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{n.src_line},
                               std::string("unary ") + n.op + " applied to " +
                                   types::kind_name(inner.ty->kind)};
    }
    return const_node(inner.ty,
                      const_eval::unary(n.op, need_const(inner, n.src_line),
                                        *inner.ty, span_at(n.src_line)),
                      n.src_line);
  }
  case NK::ArrayLit:
    return array_lit_node(static_cast<const ArrayLitExpr &>(node));
  case NK::CompositeLit:
    /* Top-level `var level_input = Input {}`: the constant form of an aggregate (cv turns it
     * into composite_literal too, branching on in_function there). */
    return composite_lit_node(static_cast<const CompositeLitExpr &>(node),
                              true);
  case NK::Call: {
    /* A top-level var initializer is `raw_cast(<Arr[U64]>, <constant address>)` in the corpus,
     * a compile-time constant, so constant evaluation recognizes this one call form. Do not read
     * it as runtime initialization: that would change HirGlobal semantics and affect codegen's
     * make_globals. */
    const auto &n = static_cast<const CallExpr &>(node);
    const auto *id = as<IdentExpr>(n.callee.get());
    if (id != nullptr && id->name == "raw_cast" && !n.type_args.empty() &&
        n.args.size() == 1) {
      const types::TypeRef ty = ty_of_ref(*n.type_args[0], n.src_line);
      return const_node(ty,
                        pat_const(cv(*n.args[0])).value_or(0) & types::kMask64,
                        n.src_line);
    }
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{n.src_line},
                             "const eval hit a function call"};
  }
  case NK::Binary: {
    const auto &n = static_cast<const BinaryExpr &>(node);
    if (n.op == "&&" || n.op == "||")
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{n.src_line},
                               "const logical op"};
    const HNode l = cv(*n.left);
    const HNode r = cv(*n.right);
    const types::TypeRef ty = unify(l.ty, r.ty, n.src_line);
    const HNode a = convert(l, ty, n.src_line);
    const HNode b = convert(r, ty, n.src_line);
    if (is_cmp(n.op)) {
      return const_node(types::bool_type(),
                        const_eval::cmp(n.op, need_const(a, n.src_line),
                                        need_const(b, n.src_line), *ty,
                                        span_at(n.src_line)),
                        n.src_line);
    }
    if (!is_arith(n.op))
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{n.src_line},
                               "operator " + n.op};
    if (ty->kind == types::TypeKind::Ptr) {
      if (n.op != "+" && n.op != "-")
        throw diag::CompileError{diag::Responsibility::Unimplemented,
                                 diag::Stage::Sema, diag::Span{n.src_line},
                                 "Ptr " + n.op};
      auto ca = pat_const(a);
      auto cb = pat_const(b);
      if (!ca || !cb)
        throw diag::CompileError{diag::Responsibility::UserSource,
                                 diag::Stage::Sema, diag::Span{n.src_line},
                                 "pointer arithmetic operands not constant"};
      const uint64_t sum = n.op == "+" ? *ca + *cb : *ca - *cb;
      return const_node(types::ptr_type(), sum & types::kMask64, n.src_line);
    }
    return const_node(ty,
                      const_eval::arith(n.op, need_const(a, n.src_line),
                                        need_const(b, n.src_line), *ty,
                                        span_at(n.src_line)),
                      n.src_line);
  }
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{node.src_line},
                             "const eval hit " +
                                 std::string(ast_kind_name(node.kind))};
  }
}

/* Statements. */

HNode Analyzer::block(const Block &b) {
  HNode out = stmt_node(HKind::Block, b.src_line);
  push_scope();
  for (const StmtPtr &st : b.stmts)
    statement(out, *st);
  pop_scope();
  return out;
}

void Analyzer::statement(HNode &parent, const Stmt &st) {
  switch (st.kind) {
  case NK::VarDecl:
    var_decl_stmt(parent, static_cast<const VarDeclStmt &>(st));
    return;
  case NK::Assign:
    assign_stmt(parent, static_cast<const AssignStmt &>(st));
    return;
  case NK::ExprStmt: {
    HNode n = stmt_node(HKind::ExprStmt, st.src_line);
    n.kids.push_back(e(*static_cast<const ExprStmt &>(st).expr));
    parent.kids.push_back(std::move(n));
    return;
  }
  case NK::Return:
    parent.kids.push_back(return_stmt(static_cast<const ReturnStmt &>(st)));
    return;
  case NK::BlockStmt:
    /* A bare block is one scope level. */
    parent.kids.push_back(block(*static_cast<const BlockStmt &>(st).block));
    return;
  case NK::If:
    if_stmt(parent, static_cast<const IfStmt &>(st));
    return;
  case NK::PpIf:
    ppif_stmt(parent, static_cast<const PpIfStmt &>(st));
    return;
  case NK::Switch:
    switch_stmt(parent, static_cast<const SwitchStmt &>(st));
    return;
  case NK::While:
    while_stmt(parent, static_cast<const WhileStmt &>(st));
    return;
  case NK::Break:
    break_stmt(parent, static_cast<const BreakStmt &>(st));
    return;
  case NK::Asm:
    asm_stmt(parent, static_cast<const AsmStmt &>(st));
    return;
  case NK::Def:
    def_stmt(parent, static_cast<const DefStmt &>(st));
    return;
  default:
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{st.src_line},
                             "stmt form " +
                                 std::string(ast_kind_name(st.kind))};
  }
}

/* Where each keyword goes:
 *   `const #X`              -> compile-time constant, zero instructions (scope only / consts at top)
 *   `let` / `const` + const -> the constant itself, references are Const, zero instructions
 *   the rest (incl. `var`)  -> one VarDecl (codegen alloca + store) */
void Analyzer::var_decl_stmt(HNode &parent, const VarDeclStmt &st) {
  if (st.kw == "const" && !st.name.empty() && st.name[0] == '#') {
    /* The value is folded once (const_decl_value memoizes per declaration node);
     * non-integer constants enter the Hir.consts pool and references get a Const with const_id, so
     * N references still share one constant. */
    const HNode ref = const_decl_value(st);
    bind_const(st.name, ref);
    /* A non-integer constant is one private global in codegen, and when it is emitted is part
     * of the product: the old path folded it at the declaration, so the global is ordered there
     * rather than at the first use. HIR has no node for `const #`, so a zero-instruction
     * placeholder ExprStmt pins that position -- s_ExprStmt only calls e() once and a Const emits
     * nothing, so the only side effect is emitting the private global. Integer constants have no
     * global and get no placeholder. */
    if (ref.const_id >= 0) {
      HNode n = stmt_node(HKind::ExprStmt, st.src_line);
      n.kids.push_back(ref);
      parent.kids.push_back(std::move(n));
    }
    return;
  }
  HNode init = e(*st.init);
  if (init.ty->kind == types::TypeKind::Void) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{st.src_line},
                             st.name + " init has no value"};
  }
  if ((st.kw == "let" || st.kw == "const") && init.kind == HKind::Const) {
    bind_const(st.name, init);
    return;
  }
  HNode n = stmt_node(HKind::VarDecl, st.src_line);
  n.ty = init.ty;
  n.name = st.name;
  n.kids.push_back(std::move(init));
  const types::TypeRef ty =
      n.ty; /* visible only after the declaration (`var x = x` takes the outer x) */
  parent.kids.push_back(std::move(n));
  bind_local(st.name, ty);
}

/* AssignStmt: take the lvalue first, then evaluate the right side. No implicit conversion
 * is emitted here: codegen's store chain still converts (two masks), and inserting a Cast
 * would make three. A type prefix written in source (`x = U8 (y)`) is emitted by e_cast and is
 * a different cast, so the two stay distinguishable in HIR. */
void Analyzer::assign_stmt(HNode &parent, const AssignStmt &st) {
  HNode target = lvalue(*st.target);
  HNode val;
  if (st.op == "=") {
    val = e(*st.value);
  } else {
    auto it = assign_binop().find(st.op);
    if (it == assign_binop().end())
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{st.src_line},
                               "compound assignment operator " + st.op};
    const HNode cur = target; /* A Local/Global node in HIR is one read */
    val = binop(it->second, cur, e(*st.value), st.src_line);
  }
  HNode n = stmt_node(HKind::Assign, st.src_line);
  n.kids.push_back(std::move(target));
  n.kids.push_back(std::move(val));
  parent.kids.push_back(std::move(n));
}

/* if / #if / switch share one premise: `in_scope("name")` is a compile-time predicate, and
 * not only inside `#if`. A false block is dropped entirely (its names are not even resolved);
 * a true block is inlined as a Block statement keeping its scope. HIR never holds `in_scope`
 * and never folds it into a Const -- codegen must keep seeing real constant conditions such
 * as `if 1`, which is not the same thing. */

/* in_scope_const decides in three tiers:
 *   1. the module-wide prescanned name table (mod_->in_scope_names, independent of the
 *      reference position and of blocks pruned here);
 *   2. the lexical scope (params / locals / nested defs of the same body) -- lookup only here;
 *   3. prefix (stdlib) names -- defs and globals, but not builtins.
 * A compile-time constant name counts with or without `#`, so both spellings are queried. */
std::optional<bool> Analyzer::in_scope_const(const Expr &cond) {
  const auto *call = as<CallExpr>(&cond);
  if (call == nullptr)
    return std::nullopt;
  const auto *id = as<IdentExpr>(call->callee.get());
  if (id == nullptr || id->name != "in_scope" || call->args.size() != 1)
    return std::nullopt;
  const auto *arg = as<LiteralExpr>(call->args[0].get());
  if (arg == nullptr ||
      (arg->lit_kind != "str" && arg->lit_kind != "template")) {
    user_error("in_scope() arg not a string literal", cond.src_line);
  }
  const std::string &t = arg->text;
  if (mod_->in_scope_names.count(t) != 0)
    return true;
  if (t.empty() || t[0] != '#') {
    if (mod_->in_scope_names.count('#' + t) != 0)
      return true;
  } else if (mod_->in_scope_names.count(t.substr(1)) != 0) {
    return true;
  }
  if (lookup(t) != nullptr)
    return true;
  return is_prefix_func(t) || prefix_globals().count(t) != 0;
}

/* Cases are tested in order: a true `in_scope` case emits its block immediately and drops
 * the remaining cases and else; a false one is skipped; what is left is a runtime
 * if/elif/else. */
void Analyzer::if_stmt(HNode &parent, const IfStmt &st) {
  std::vector<const IfCase *> cases;
  for (const auto &case_ : st.cases) {
    const std::optional<bool> decided = in_scope_const(*case_->cond);
    if (decided.has_value()) {
      if (*decided) {
        parent.kids.push_back(block(*case_->block));
        return;
      }
      continue;
    }
    cases.push_back(case_.get());
  }
  if (cases.empty()) {
    if (st.else_block != nullptr)
      parent.kids.push_back(block(*st.else_block));
    return;
  }
  parent.kids.push_back(if_node(cases, 0, st.else_block.get()));
}

/* The if/elif/else chain becomes nested Ifs. If has only three slots (cond / then / else),
 * so an elif arm must be wrapped in a synthetic Block holding only the inner If, matching the
 * reference where each case gets its own block. */
HNode Analyzer::if_node(const std::vector<const IfCase *> &cases,
                        std::size_t at, const Block *else_block) {
  const IfCase &case_ = *cases[at];
  HNode n = stmt_node(HKind::If, case_.src_line);
  const HNode cond = e(*case_.cond);
  as_cond(cond, case_.src_line);
  n.kids.push_back(cond);
  n.kids.push_back(block(*case_.block));
  if (at + 1 < cases.size()) {
    HNode rest = stmt_node(HKind::Block, cases[at + 1]->src_line);
    rest.kids.push_back(if_node(cases, at + 1, else_block));
    n.kids.push_back(std::move(rest));
  } else if (else_block != nullptr) {
    n.kids.push_back(block(*else_block));
  }
  return n;
}

/* Every case condition must be `in_scope(...)` (otherwise an error, not a fallback to
 * runtime); if none matches, the else runs. A taken block keeps its own scope level. */
void Analyzer::ppif_stmt(HNode &parent, const PpIfStmt &st) {
  for (const auto &case_ : st.cases) {
    const std::optional<bool> decided = in_scope_const(*case_->cond);
    if (!decided.has_value()) {
      unimplemented("#if condition is not in_scope(\"name\")",
                    case_->cond->src_line);
    }
    if (*decided) {
      parent.kids.push_back(block(*case_->block));
      return;
    }
  }
  if (st.else_block != nullptr)
    parent.kids.push_back(block(*st.else_block));
}

/* Switch has no fallthrough: the subject is evaluated once, each `case value:` is an
 * independent condition, and the matching block runs alone. `default` runs only when no case
 * matches and is placed after all cases, which fixes the HIR kid order. Case values must be
 * constants -- a Str constant compared by content for a Str subject, otherwise the pat_const
 * bit pattern. `break` does not enter the switch's label stack (see breaks_). */
void Analyzer::switch_stmt(HNode &parent, const SwitchStmt &st) {
  HNode n = stmt_node(HKind::Switch, st.src_line);
  const HNode subj = e(*st.subject);
  const bool str_subj = subj.ty->kind == types::TypeKind::Str;
  n.kids.push_back(subj);
  std::vector<const SwitchCase *> plain;
  std::vector<const SwitchCase *> defaults;
  for (const auto &c : st.cases) {
    (c->value != nullptr ? plain : defaults).push_back(c.get());
  }
  for (const SwitchCase *case_ : plain) {
    const std::optional<HNode> cvv = const_value(*case_->value);
    if (str_subj) {
      if (!cvv.has_value() || cvv->ty->kind != types::TypeKind::Str) {
        unimplemented("Str switch case value not a Str constant",
                      case_->src_line);
      }
      n.kids.push_back(*cvv);
    } else {
      if (!cvv.has_value())
        unimplemented("switch case value not constant", case_->src_line);
      n.kids.push_back(
          const_node(cvv->ty, pat_const(*cvv).value_or(0), case_->src_line));
    }
    n.kids.push_back(block(*case_->block));
  }
  if (!defaults.empty())
    n.kids.push_back(block(*defaults[0]->block));
  parent.kids.push_back(std::move(n));
}

/* While: the condition goes through as_cond (non-zero is true, no convert) and the body is
 * one scope level. `label` is only the name `break <label>` matches, but it belongs to the
 * While node. */
void Analyzer::while_stmt(HNode &parent, const WhileStmt &st) {
  const HNode cond = e(*st.cond);
  as_cond(cond, st.src_line);
  HNode n = stmt_node(HKind::While, st.src_line);
  n.label = st.label;
  breaks_.push_back(st.label);
  HNode body = block(*st.block);
  breaks_.pop_back();
  n.kids.push_back(cond);
  n.kids.push_back(std::move(body));
  parent.kids.push_back(std::move(n));
}

/* Walk outwards for the first enclosing loop with a matching label (an empty label means
 * the innermost). Not finding one is an error: falling through to an outer loop would
 * silently change control flow. */
void Analyzer::break_stmt(HNode &parent, const BreakStmt &st) {
  bool found = false;
  for (auto it = breaks_.rbegin(); it != breaks_.rend() && !found; ++it) {
    found = st.label.empty() || st.label == *it;
  }
  if (!found)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{st.src_line},
                             "break " + st.label};
  HNode n = stmt_node(HKind::Break, st.src_line);
  n.label = st.label;
  parent.kids.push_back(std::move(n));
}

/* asm blocks
 *
 * Line splitting follows the reference instruction table: one mnemonic plus comma-separated
 * operands; `rep movsb` / `rep stosb` are single entries there, so two words form one mnemonic.
 * Splitting lives here rather than in the front end because "which words are mnemonics" is
 * semantics, while the front end only stores lines verbatim.
 *
 * Anything else (inline labels, `define` aliases) is rejected as unimplemented; they only
 * ever appeared in commented-out dead code in the prefix. */
/* Shared by both targets: x86 goes through s_Asm, mac aarch64 through s_asm_aarch64. */
std::string asm_trim(const std::string &s) {
  std::size_t b = 0, e = s.size();
  while (b < e && (s[b] == ' ' || s[b] == '\t' || s[b] == '\r'))
    ++b;
  while (e > b && (s[e - 1] == ' ' || s[e - 1] == '\t' || s[e - 1] == '\r'))
    --e;
  return s.substr(b, e - b);
}

HAsmInst split_asm_inst(const AsmSrcLine &ln) {
  HAsmInst out;
  out.line = ln.line;
  const std::string text = asm_trim(ln.text);
  if (text.empty())
    return out;
  if (text.find(':') != std::string::npos) {
#if defined(__APPLE__)
    /* mac aarch64 blocks use labels (`loop:` / `skip:`). They are kept verbatim as one line and
     * handed to LLVM's assembler by codegen; no label parsing happens here. */
    if (!text.empty() && text.back() == ':') {
      HAsmInst label;
      label.line = ln.line;
      label.mnemonic = text;
      return label;
    }
#endif
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{ln.line},
                             "label in asm block: " + text};
  }
  const std::size_t sp = text.find(' ');
  std::string head = sp == std::string::npos ? text : text.substr(0, sp);
  std::string rest =
      sp == std::string::npos ? std::string() : asm_trim(text.substr(sp + 1));
  if (head == "rep") {
    const std::size_t sp2 = rest.find(' ');
    const std::string tail =
        sp2 == std::string::npos ? rest : rest.substr(0, sp2);
    if (tail.empty()) {
      throw diag::CompileError{diag::Responsibility::Unimplemented,
                               diag::Stage::Sema, diag::Span{ln.line},
                               "'rep' in asm has no instruction"};
    }
    head += " " + tail;
    rest = sp2 == std::string::npos ? std::string()
                                    : asm_trim(rest.substr(sp2 + 1));
  }
  if (head == "define") {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, diag::Span{ln.line},
                             "define alias in asm block (only user is "
                             "commented-out dead code in the prefix)"};
  }
  out.mnemonic = head;
  /* Split on top-level commas only: a comma inside `[ ... ]` belongs to the same operand. */
  std::string cur;
  int depth = 0;
  for (char c : rest) {
    if (c == '[') {
      ++depth;
    } else if (c == ']') {
      --depth;
    }
    if (c == ',' && depth == 0) {
      out.ops.push_back(asm_trim(cur));
      cur.clear();
      continue;
    }
    cur.push_back(c);
  }
  const std::string last = asm_trim(cur);
  if (!last.empty() || !out.ops.empty())
    out.ops.push_back(last);
  return out;
}

/* Blocks for a non-target architecture are dropped without validating their contents: an
 * `asm aarch64 { frobnicate x0 }` block compiles on an x86_64 target and the product is byte
 * identical to having no block at all. No nodes are produced, not even line splitting.
 *
 * The block counts as side-effecting (it can write memory and registers) and takes part in no
 * purity check; sema does no statement-level DCE, so the node is passed through to codegen. */
void Analyzer::asm_stmt(HNode &parent, const AsmStmt &st) {
#if defined(__APPLE__)
  /* On mac the target architecture is aarch64, so its blocks are real code and must not be
   * dropped. They are not implemented yet (that needs an AArch64 assembler: mov/sub/strb/udiv/
   * msub/cset/cbnz/svc plus labels and `$var` substitution), so this reports an error --
   * silently dropping them yields code that runs but computes wrong values, such as
   * get_cycle_count() always returning its initial 0. x86 blocks are still dropped on mac. */
  if (st.arch != "aarch64")
    return;
  HNode n = stmt_node(HKind::Asm, st.src_line);
  for (const AsmSrcLine &ln : st.lines) {
    HAsmInst inst = split_asm_inst(ln);
    if (!inst.mnemonic.empty())
      n.asm_insts.push_back(std::move(inst));
  }
  parent.kids.push_back(std::move(n));
  return;
#else
  if (st.arch != "x86_64")
    return;
  HNode n = stmt_node(HKind::Asm, st.src_line);
  for (const AsmSrcLine &ln : st.lines) {
    HAsmInst inst = split_asm_inst(ln);
    if (!inst.mnemonic.empty())
      n.asm_insts.push_back(std::move(inst));
  }
  parent.kids.push_back(std::move(n));
#endif
}

HNode Analyzer::return_stmt(const ReturnStmt &st) {
  HNode n = stmt_node(HKind::Return, st.src_line);
  if (st.value == nullptr) {
    if (ret_->kind != types::TypeKind::Void)
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{st.src_line},
                               "bare return in non-None function"};
    return n;
  }
  if (ret_->kind == types::TypeKind::Void)
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Sema, diag::Span{st.src_line},
                             "return value in None function"};
  n.kids.push_back(convert(e(*st.value), ret_, st.src_line));
  return n;
}

/* An lvalue is a location expression, one of four forms: identifier, index, member (this
 * step). The latter two also serve as value reads in e() -- reads and writes are the same HIR
 * node. One function per form keeps the error model uniform. */
HNode Analyzer::lvalue(const Expr &node) {
  if (const auto *id = as<IdentExpr>(&node))
    return lvalue_ident(*id);
  if (const auto *ix = as<IndexExpr>(&node))
    return index_place(*ix);
  if (const auto *mem = as<MemberExpr>(&node))
    return member_place(*mem);
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{node.src_line},
                           "lvalue form " +
                               std::string(ast_kind_name(node.kind))};
}

HNode Analyzer::lvalue_ident(const IdentExpr &id) {
  /* Same as e_ident: `$name` and `name` are one binding (writing `$y` at the call site
   * passes that lvalue out). */
  const std::string name = bare_name(id.name);
  if (const Binding *b = lookup(name)) {
    if (b->kind == Binding::Kind::Const)
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{id.src_line},
                               "assign to const " + name};
    if (b->kind == Binding::Kind::Def)
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Sema, diag::Span{id.src_line},
                               "assign to def name " + name};
    if (b->kind == Binding::Kind::Capture)
      return capture_node(b->ty, b->index, id.src_line);
    return local_node(name, b->ty, id.src_line);
  }
  auto g = mod_->globals.find(name);
  if (g != mod_->globals.end())
    return global_node(g->second.id, g->second.ty, id.src_line);
  if (prefix_globals().count(name) != 0) {
    const GlobalRef pg = prefix_global(name, id.src_line);
    return global_node(pg.id, pg.ty, id.src_line);
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, diag::Span{id.src_line},
                           "undefined name " + name};
}

/* Index lvalue: the base must be Arr or Str and the index is converted to I64 (unsigned
 * zero extension). The stride is the element's byte width (addresses are byte addresses) and
 * does not enter HIR: Index.ty is already the element type and codegen multiplies by
 * types::storage_bytes(elem). */
HNode Analyzer::index_place(const IndexExpr &ix) {
  const HNode base = e(*ix.obj);
  if (base.ty->kind != types::TypeKind::Array &&
      base.ty->kind != types::TypeKind::Str) {
    unimplemented("index applied to " +
                      std::string(types::kind_name(base.ty->kind)),
                  ix.src_line);
  }
  HNode n = expr_node(HKind::Index, base.ty->elem, ix.src_line);
  n.kids.push_back(base);
  n.kids.push_back(convert(e(*ix.index), types::i64_type(), ix.src_line));
  return n;
}

/* Member lvalue: the base must be a struct and the field is looked up by name in the
 * layout table (index and byte offset are both in Hir.structs, codegen does not recompute
 * them). A field at offset 0 still produces Member: HIR does not skip it as an optimization. */
HNode Analyzer::member_place(const MemberExpr &mem) {
  const HNode base = lvalue(*mem.obj);
  if (base.ty->kind != types::TypeKind::Struct) {
    unimplemented("field access applied to " +
                      std::string(types::kind_name(base.ty->kind)),
                  mem.src_line);
  }
  auto st = mod_->structs.find(base.ty->name);
  if (st == mod_->structs.end())
    our_bug("struct " + base.ty->name + " has no layout", mem.src_line);
  for (std::size_t i = 0; i < st->second.fields.size(); ++i) {
    const HirField &f = st->second.fields[i];
    if (f.name != mem.name)
      continue;
    HNode n = expr_node(HKind::Member, f.ty, mem.src_line);
    n.field_index = static_cast<int>(i);
    n.offset = f.offset;
    n.kids.push_back(base);
    return n;
  }
  unimplemented("struct " + base.ty->name + " has no field " + mem.name,
                mem.src_line);
}

/* Scopes. */

void Analyzer::bind_local(const std::string &name, types::TypeRef ty) {
  Binding b;
  b.kind = Binding::Kind::Local;
  b.ty = std::move(ty);
  scopes_.back()[name] = std::move(b);
}

void Analyzer::bind_const(const std::string &name, HNode value) {
  Binding b;
  b.kind = Binding::Kind::Const;
  b.ty = value.ty;
  b.bits = value.const_bits;
  b.const_id = value.const_id;
  scopes_.back()[name] = std::move(b);
}

void Analyzer::bind_capture(const std::string &name, types::TypeRef ty,
                            int index) {
  Binding b;
  b.kind = Binding::Kind::Capture;
  b.ty = std::move(ty);
  b.index = index;
  scopes_.back()[name] = std::move(b);
}

void Analyzer::bind_def(const std::string &name, const DefStmt *def,
                        const std::string &owner_lex) {
  Binding b;
  b.kind = Binding::Kind::Def;
  b.def = def;
  b.owner_lex = owner_lex;
  scopes_.back()[name] = std::move(b);
}

const Analyzer::Binding *Analyzer::lookup(const std::string &name) const {
  for (auto it = scopes_.rbegin(); it != scopes_.rend(); ++it) {
    auto f = it->find(name);
    if (f != it->end())
      return &f->second;
  }
  return nullptr;
}

} // namespace

Hir analyze(const ModuleSource &src) {
  Hir hir;
  Module mod(hir, src);
  Analyzer a(mod);
  a.run(src);
  /* HIR optimization passes (LCM etc.) are not run here: HIR construction and HIR rewriting
   * are separate layers (`opt/`), and the order is decided by the pipeline after `analyze`. */
  return hir;
}

} // namespace sema
} // namespace simplexc
