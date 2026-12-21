/* ast.hh - Simplex syntax tree: parser output, lowering input.
 *
 * Field layout is a contract shared with lowering; TypeSyntax keeps the source
 * spelling only and type resolution happens in lowering. Error types come from
 * compiler/diag/errors.hh only and the frontend throws them directly. Nodes use
 * inheritance plus an NK tag instead of std::variant because lowering
 * dispatches on node kind; kind is set by the constructor and checked by
 * as<T>().
 */
#pragma once

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "diag/span.hh"

namespace simplexc {

/* diag::Span is owned by sema (every HIR node carries it and sema/ must not
   include frontend/); re-exported here as simplexc::Span. */
using diag::Span;

// Error kinds raised by the parser.

enum class ErrKind {
  UnsupportedConstruct,
  InternalError,
  ParseError,
};

/* Type spelling as written in source (U33 / Ptr / @Size / Arr[U64]); name
   resolution, @Size binding and Arr element types are resolved in lowering,
   which has the scopes; this is not a resolved sema type. */
struct TypeSyntax;
using TypeSyntaxPtr = std::unique_ptr<TypeSyntax>;

struct TypeSyntax {
  int src_line = 0;
  std::string
      name; // "U64" / "Ptr" / "@Size" / "Arr" (Arr element type goes in elem)
  bool at = false;    // spelling carries '@'
  TypeSyntaxPtr elem; // element type of Arr[T]
};

enum class NK {
  // expressions
  Literal,
  Ident,
  Cast,
  Unary,
  Binary,
  Cond,
  Call,
  Member,
  Index,
  ArrayLit,
  CompositeLit,
  Template,
  // helpers (neither Expr nor Stmt)
  FieldInit,
  Block,
  Param,
  // statements
  VarDecl,
  Assign,
  ExprStmt,
  If,
  PpIf,
  While,
  Switch,
  Return,
  Break,
  Def,
  BlockStmt,
  Asm,
  // top-level function / label block
  Function,
  // container nodes need their own kind, else as<T>() reads IfStmt as IfCase
  IfCase,
  SwitchCase,
};

struct Node {
  const NK kind;
  const int src_line;
  Node(NK k, int line) : kind(k), src_line(line) {}
  virtual ~Node() = default;
};

using NodePtr = std::unique_ptr<Node>;

struct Expr : Node {
  Expr(NK k, int line) : Node(k, line) {}
};
struct Stmt : Node {
  Stmt(NK k, int line) : Node(k, line) {}
};

using ExprPtr = std::unique_ptr<Expr>;
using StmtPtr = std::unique_ptr<Stmt>;

// Each concrete node declares static constexpr NK k; as<T>() checks it and
// returns nullptr on mismatch.

struct LiteralExpr : Expr {
  static constexpr NK k = NK::Literal;
  explicit LiteralExpr(int line) : Expr(k, line) {}
  std::string lit_kind; // "int" | "str" | "template"
  std::string text;     // source text (int keeps 0x/0b prefix and underscores)
  std::string quote;    // string/template delimiter: '"' / '\'' / '`'
  bool has_value = false; // separates =0 from "no value"
  int64_t value = 0;
};

struct IdentExpr : Expr {
  static constexpr NK k = NK::Ident;
  explicit IdentExpr(int line) : Expr(k, line) {}
  std::string
      name; // compile-time constants carry a '#' prefix (#SIMULATION_STATE)
};

/* Template literal with {...} interpolation: texts holds the literal segments
   (count = interpolations + 1, may be empty), parts the interpolated
   expressions in source order. A template without interpolation stays a
   LiteralExpr, since the two shapes differ syntactically. */
struct TemplateExpr : Expr {
  static constexpr NK k = NK::Template;
  explicit TemplateExpr(int line) : Expr(k, line) {}
  std::vector<std::string> texts;
  std::vector<ExprPtr> parts;
};

// U32 (expr) / U64 expr / S32 0: explicit cast, operand parsed at unary level only.
struct CastExpr : Expr {
  static constexpr NK k = NK::Cast;
  explicit CastExpr(int line) : Expr(k, line) {}
  TypeSyntaxPtr target;
  ExprPtr expr;
};

struct UnaryExpr : Expr {
  static constexpr NK k = NK::Unary;
  explicit UnaryExpr(int line) : Expr(k, line) {}
  std::string op;
  ExprPtr expr;
};

struct BinaryExpr : Expr {
  static constexpr NK k = NK::Binary;
  explicit BinaryExpr(int line) : Expr(k, line) {}
  std::string op;
  ExprPtr left;
  ExprPtr right;
};

struct CondExpr : Expr {
  static constexpr NK k = NK::Cond;
  explicit CondExpr(int line) : Expr(k, line) {}
  ExprPtr cond;
  ExprPtr then_;
  ExprPtr else_;
};

struct CallExpr : Expr {
  static constexpr NK k = NK::Call;
  explicit CallExpr(int line) : Expr(k, line) {}
  ExprPtr callee;
  std::vector<ExprPtr> args;
  std::vector<TypeSyntaxPtr> type_args; // <U64> in load(<U64>, p)
};

struct MemberExpr : Expr {
  static constexpr NK k = NK::Member;
  explicit MemberExpr(int line) : Expr(k, line) {}
  ExprPtr obj;
  std::string name;
};

struct IndexExpr : Expr {
  static constexpr NK k = NK::Index;
  explicit IndexExpr(int line) : Expr(k, line) {}
  ExprPtr obj;
  ExprPtr index;
};

struct ArrayLitExpr : Expr {
  static constexpr NK k = NK::ArrayLit;
  explicit ArrayLitExpr(int line) : Expr(k, line) {}
  std::vector<ExprPtr> items;
  int close_line = 0;
};

struct FieldInit : Node {
  static constexpr NK k = NK::FieldInit;
  explicit FieldInit(int line) : Node(k, line) {}
  std::string name;
  ExprPtr value;
};

struct CompositeLitExpr : Expr {
  static constexpr NK k = NK::CompositeLit;
  explicit CompositeLitExpr(int line) : Expr(k, line) {}
  TypeSyntaxPtr typ;
  std::vector<std::unique_ptr<FieldInit>> fields;
  int close_line = 0;
};

struct Block : Node {
  static constexpr NK k = NK::Block;
  explicit Block(int line) : Node(k, line) {}
  std::vector<StmtPtr> stmts;
  int close_line = 0;
};

struct Param : Node {
  static constexpr NK k = NK::Param;
  explicit Param(int line) : Node(k, line) {}
  std::string name;
  TypeSyntaxPtr typ; // may be null (untyped shorthand param)
};

struct VarDeclStmt : Stmt {
  static constexpr NK k = NK::VarDecl;
  explicit VarDeclStmt(int line) : Stmt(k, line) {}
  std::string kw;   // var | let | const
  std::string name; // const carries a '#' prefix
  ExprPtr init;
};

struct AssignStmt : Stmt {
  static constexpr NK k = NK::Assign;
  explicit AssignStmt(int line) : Stmt(k, line) {}
  ExprPtr target;
  std::string op; // '=' / '+=' / '-=' / '&=' / ...
  ExprPtr value;
};

struct ExprStmt : Stmt {
  static constexpr NK k = NK::ExprStmt;
  explicit ExprStmt(int line) : Stmt(k, line) {}
  ExprPtr expr;
};

struct IfCase : Node {
  static constexpr NK k = NK::IfCase;
  explicit IfCase(int line) : Node(k, line) {}
  ExprPtr cond;
  std::unique_ptr<Block> block;
};

struct IfStmt : Stmt {
  static constexpr NK k = NK::If;
  explicit IfStmt(int line) : Stmt(k, line) {}
  std::vector<std::unique_ptr<IfCase>> cases;
  std::unique_ptr<Block> else_block; // may be null
};

// #if <const-expr> { ... } (the only form seen is #if in_scope("name")); the
// condition is evaluated in sema.
struct PpIfStmt : Stmt {
  static constexpr NK k = NK::PpIf;
  explicit PpIfStmt(int line) : Stmt(k, line) {}
  std::vector<std::unique_ptr<IfCase>> cases;
  std::unique_ptr<Block> else_block;
};

struct WhileStmt : Stmt {
  static constexpr NK k = NK::While;
  explicit WhileStmt(int line) : Stmt(k, line) {}
  ExprPtr cond;
  std::unique_ptr<Block> block;
  std::string label; // empty = unlabeled
};

struct SwitchCase : Node {
  static constexpr NK k = NK::SwitchCase;
  explicit SwitchCase(int line) : Node(k, line) {}
  std::unique_ptr<Block> block;
  ExprPtr value; // null = default
};

struct SwitchStmt : Stmt {
  static constexpr NK k = NK::Switch;
  explicit SwitchStmt(int line) : Stmt(k, line) {}
  ExprPtr subject;
  std::vector<std::unique_ptr<SwitchCase>> cases;
};

struct ReturnStmt : Stmt {
  static constexpr NK k = NK::Return;
  explicit ReturnStmt(int line) : Stmt(k, line) {}
  ExprPtr value; // may be null
};

struct BreakStmt : Stmt {
  static constexpr NK k = NK::Break;
  explicit BreakStmt(int line) : Stmt(k, line) {}
  std::string label; // empty = unlabeled
};

/* Bare block { ... } in statement position: introduces a scope only (zero
   instructions, inlined). Declarations do not escape it, shadowing is allowed,
   and break/return propagate to the enclosing loop/function. */
struct BlockStmt : Stmt {
  static constexpr NK k = NK::BlockStmt;
  explicit BlockStmt(int line) : Stmt(k, line) {}
  std::unique_ptr<Block> block;
};

/* One raw instruction line inside an asm <arch> [<os>] { ... } block. Kept as
   text: the reference compiler reassembles these lines itself (it reallocates
   registers and rejects nop), so the shape stays mnemonic + operands. */
struct AsmSrcLine {
  int line = 0;
  std::string text;
};

/* Inline assembly statement. arch/os keep the source spelling (x86_64 /
   aarch64, windows / linux / macos; os may be absent). Non-target blocks are
   dropped whole by sema without validating their contents. */
struct AsmStmt : Stmt {
  static constexpr NK k = NK::Asm;
  explicit AsmStmt(int line) : Stmt(k, line) {}
  std::string arch;
  std::string os; // empty = not written in source
  std::vector<AsmSrcLine> lines;
};

struct DefStmt : Stmt { // nested def inside a function body
  static constexpr NK k = NK::Def;
  explicit DefStmt(int line) : Stmt(k, line) {}
  std::string name;
  std::vector<std::unique_ptr<Param>> params;
  TypeSyntaxPtr ret;
  std::unique_ptr<Block> body;
};

struct FunctionDef : Node {
  static constexpr NK k = NK::Function;
  explicit FunctionDef(int line) : Node(k, line) {}
  std::string name;
  std::string form; // "def" | "label" (top-level run_sim: block)
  std::vector<std::unique_ptr<Param>> params;
  TypeSyntaxPtr ret;
  std::unique_ptr<Block> body;
  int lo = 0; // source line range (used for reachability)
  int hi = 0;
};

// Kind-safe downcast: returns nullptr when the kind differs.
template <class T> T *as(Node *n) {
  if (n != nullptr && n->kind == T::k)
    return static_cast<T *>(n);
  return nullptr;
}
template <class T> const T *as(const Node *n) {
  if (n != nullptr && n->kind == T::k)
    return static_cast<const T *>(n);
  return nullptr;
}

} // namespace simplexc
