#include "parser.hh"

#include <array>
#include <cstdint>
#include <map>
#include <utility>

#include "diag/errors.hh"

namespace simplexc {

using diag::CompileError;
using diag::Responsibility;
using diag::Span;
using diag::Stage;

namespace {

const std::array<const char *, 4> &unary_ops() {
  static const std::array<const char *, 4> v = {"-", "+", "~", "!"};
  return v;
}

/* Measured against the reference output with 26 discriminators, not inferred
   from C/Nim: + - | ^ & share one level and same-level terms are all
   left-associative (6&3-1 = (6&3)-1, 5-1&3 = (5-1)&3, 3+2&1 = (3+2)&1), and
   << / >> sit at the level of * / / / %. The order of < versus + was not
   measured; + is kept tighter as in C. The numbering leaves gaps (5, 7-9);
   only the ordering of neighbours matters. */
const std::map<std::string, int> &prec() {
  static const std::map<std::string, int> v = {
      {"||", 1}, {"&&", 2}, {"==", 3}, {"!=", 3}, {"<", 4},   {"<=", 4},
      {">", 4},  {">=", 4}, {"+", 6},  {"-", 6},  {"|", 6},   {"^", 6},
      {"&", 6},  {"*", 10}, {"/", 10}, {"%", 10}, {"<<", 10}, {">>", 10}};
  return v;
}

const std::set<std::string> &stmt_words() {
  static const std::set<std::string> v = {
      "if",     "elif",  "else",     "while", "switch", "case",   "default",
      "return", "break", "let",      "var",   "const",  "def",    "for",
      "loop",   "type",  "continue", "when",  "try",    "discard"};
  return v;
}

const std::set<std::string> &unsupported_stmt_words() {
  static const std::set<std::string> v = {"for",  "loop", "type",   "continue",
                                          "when", "try",  "discard"};
  return v;
}

const std::set<std::string> &type_builtin() {
  static const std::set<std::string> v = {"Int",  "Bool", "Str",  "None",
                                          "Time", "Ptr",  "Seed", "Void",
                                          "Uint", "Sint", "Arr"};
  return v;
}

/* the reference's TYPE_PAT = ^[US]\d+$ */
bool is_sized_type_spelling(const std::string &name) {
  if (name.size() < 2)
    return false;
  if (name[0] != 'U' && name[0] != 'S')
    return false;
  for (std::size_t i = 1; i < name.size(); ++i) {
    if (name[i] < '0' || name[i] > '9')
      return false;
  }
  return true;
}

bool is_assign_op(const std::string &text) {
  static const std::set<std::string> v = {
      "=", "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<=", ">>="};
  return v.count(text) != 0;
}

bool is_unary_op(const std::string &text) {
  for (const char *op : unary_ops()) {
    if (text == op)
      return true;
  }
  return false;
}

/* the reference's int(t.text.replace('_',''), 0): corpus literals are all
   valid; base prefixes are honoured, everything else is decimal. */
int64_t parse_int_literal(const std::string &text) {
  std::string s;
  for (char c : text) {
    if (c != '_')
      s.push_back(c);
  }
  std::size_t i = 0;
  int base = 10;
  if (s.size() > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
    base = 16;
    i = 2;
  } else if (s.size() > 2 && s[0] == '0' && (s[1] == 'b' || s[1] == 'B')) {
    base = 2;
    i = 2;
  }
  uint64_t v = 0;
  for (; i < s.size(); ++i) {
    const char c = s[i];
    int d = 0;
    if (c >= '0' && c <= '9') {
      d = c - '0';
    } else if (c >= 'a' && c <= 'f') {
      d = c - 'a' + 10;
    } else if (c >= 'A' && c <= 'F') {
      d = c - 'A' + 10;
    }
    if (d >= base)
      break;
    v = v * static_cast<uint64_t>(base) + static_cast<uint64_t>(d);
  }
  return static_cast<int64_t>(v);
}

/* The only construction point for syntax errors (err_tok / err_line):
 * responsibility is always UserSource and stage always Parse. A token position
 * carries a column; a line-only position leaves col 0, per diag::Span. */
diag::CompileError err_tok(const Tok &t, std::string msg) {
  return diag::CompileError{diag::Responsibility::UserSource,
                            diag::Stage::Parse, diag::Span{t.line, t.col},
                            std::move(msg)};
}
diag::CompileError err_line(int line, std::string msg) {
  return diag::CompileError{diag::Responsibility::UserSource,
                            diag::Stage::Parse, diag::Span{line, 0},
                            std::move(msg)};
}

/* `asm <arch> [<os>] { ... }`: the block holds raw instruction lines, not
   expressions, so only the shape is checked here and the block is consumed by
   brace balancing; the lines go to sema as source lines and are split into
   mnemonic plus operands there.

   Why rebuild lines from tokens instead of slicing the source text: the lexer
   has already blanked comments and each token's line is its source line;
   slicing the source again would strip comments a second time and the two
   behaviours would drift. The cost is that inline whitespace collapses to one
   space, which is harmless because the reference re-tokenizes instruction text
   as well.
   A sigil must be restored: `$result` is a dollar token with text `result`,
   and dropping the `$` would lose the fact that this is a variable slot; `#`
   is restored the same way.

   No syntax checking inside the block: blocks for a non-target architecture
   must not be touched at all (an aarch64 asm block still compiles on an x86
   target), so checks can only run after architecture filtering. */
std::unique_ptr<Stmt> parse_asm(Parser &p, const Tok &t) {
  p.next(); /* the 'asm' token */
  auto st = std::make_unique<AsmStmt>(t.line);
  st->arch =
      p.expect("ident", "", "asm block architecture (x86_64 / aarch64)").text;
  if (p.at("ident"))
    st->os = p.next().text;
  p.expect("op", "{", "asm block '{'");

  std::vector<Tok> body;
  int depth = 1;
  bool closed = false;
  while (!p.at_eof()) {
    Tok tk = p.next();
    if (tk.kind == "op" && tk.text == "{") {
      ++depth;
    } else if (tk.kind == "op" && tk.text == "}") {
      --depth;
      if (depth == 0) {
        closed = true;
        break;
      }
    }
    body.push_back(std::move(tk));
  }
  if (!closed) {
    throw err_tok(t, "line " + std::to_string(t.line) +
                         ": 'asm' block has no '}'");
  }

  for (std::size_t i = 0; i < body.size();) {
    AsmSrcLine ln;
    ln.line = body[i].line;
    std::size_t j = i;
    while (j < body.size() && body[j].line == ln.line) {
      const Tok &tk = body[j];
      if (!ln.text.empty())
        ln.text.push_back(' ');
      if (tk.kind == "dollar") {
        ln.text += "$";
      } else if (tk.kind == "hash") {
        ln.text += "#";
      }
      ln.text += tk.text;
      ++j;
    }
    st->lines.push_back(std::move(ln));
    i = j;
  }
  return st;
}

} // namespace

std::string_view node_py_name(NK kind) {
  switch (kind) {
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
  case NK::Def:
    return "DefStmt";
  case NK::BlockStmt:
    return "BlockStmt";
  case NK::Asm:
    return "AsmStmt";
  case NK::Function:
    return "FunctionDef";
  case NK::IfCase:
    return "IfCase";
  case NK::SwitchCase:
    return "SwitchCase";
  }
  return "Node";
}

bool is_expr_kind(NK kind) {
  switch (kind) {
  case NK::Literal:
  case NK::Ident:
  case NK::Cast:
  case NK::Unary:
  case NK::Binary:
  case NK::Cond:
  case NK::Call:
  case NK::Member:
  case NK::Index:
  case NK::ArrayLit:
  case NK::CompositeLit:
  case NK::Template:
    return true;
  default:
    return false;
  }
}

bool is_stmt_kind(NK kind) {
  switch (kind) {
  case NK::VarDecl:
  case NK::Assign:
  case NK::ExprStmt:
  case NK::If:
  case NK::PpIf:
  case NK::While:
  case NK::Switch:
  case NK::Return:
  case NK::Break:
  case NK::Def:
  case NK::BlockStmt:
  case NK::Asm:
    return true;
  default:
    return false;
  }
}

std::string_view Parser::kind_name(const Expr &e) {
  return node_py_name(e.kind);
}

// token operations

Parser::Parser(std::vector<Tok> toks, std::set<std::string> type_names)
    : toks_(std::move(toks)), type_names_(std::move(type_names)) {}

Tok Parser::peek(int k) const {
  const int j = i_ + k;
  if (j >= 0 && j < static_cast<int>(toks_.size()))
    return toks_[static_cast<std::size_t>(j)];
  return toks_.back();
}

Tok Parser::next() {
  const Tok t = peek();
  if (i_ < static_cast<int>(toks_.size()))
    ++i_;
  return t;
}

bool Parser::at(const std::string &kind, const std::string &text, int k) const {
  const Tok t = peek(k);
  return t.kind == kind && (text.empty() || t.text == text);
}

bool Parser::at_eof() const { return peek().kind == "eof"; }

Tok Parser::expect(const std::string &kind, const std::string &text,
                   const std::string &what) {
  const Tok t = peek();
  if (!at(kind, text))
    throw err_tok(t, "want " + what + ", got " + describe(t));
  return next();
}

/* Closing delimiter: the error names which '(' was left unmatched, since a
   bare line number is not enough. */
Tok Parser::close_tok(const std::string &text, const Tok &open_tok) {
  if (at("op", text))
    return next();
  const Tok t = peek();
  throw err_tok(t, "want '" + text + "' (matching '" + open_tok.text +
                       "' from line " + std::to_string(open_tok.line) +
                       "), got " + describe(t));
}

bool Parser::is_type_name(const std::string &name) const {
  return type_names_.count(name) != 0 || type_builtin().count(name) != 0 ||
         is_sized_type_spelling(name);
}

// types

TypeSyntaxPtr Parser::parse_type_syntax() {
  const Tok t = peek();
  if (t.kind != "ident" && t.kind != "at") {
    throw err_tok(t, "want type name, got " + describe(t));
  }
  next();
  return type_syntax_after(t);
}

TypeSyntaxPtr Parser::type_syntax_after(const Tok &t) {
  auto tr = std::make_unique<TypeSyntax>();
  tr->src_line = t.line;
  tr->name = t.text;
  tr->at = (t.kind == "at");
  /* '[' only forms an element type when adjacent (Arr[U8]): with whitespace it
     belongs to a bracket cast (`return Str [input]` - Str is the cast target
     and [input] a one-element array literal). */
  if (at("op", "[") && !peek().gap) {
    next();
    tr->elem = parse_type_syntax();
    expect("op", "]", "']'");
  }
  return tr;
}

// def head / params

void Parser::parse_def_head(std::string &name,
                            std::vector<std::unique_ptr<Param>> &params,
                            TypeSyntaxPtr &ret) {
  name = expect("ident", "", "function name").text;
  params = parse_params();
  ret = nullptr;
  if (!at("op", "{"))
    ret = parse_type_syntax();
}

std::vector<std::unique_ptr<Param>> Parser::parse_params() {
  expect("op", "(", "'('");
  std::vector<std::unique_ptr<Param>> params;
  if (at("op", ")")) {
    next();
    return params;
  }
  while (true) {
    /* `$name: T` is a by-reference parameter (call sites must pass an lvalue and
       writes inside are written back). Following the earlier `#` convention the
       sigil is folded into the name instead of adding an AST field: an extra key
       the frozen reference lacks would break deep equality of the whole tree for
       a difference of one character in the name. */
    const Tok n = (peek().kind == "dollar")
                      ? next()
                      : expect("ident", "", "parameter name");
    if (at("op", "="))
      throw err_tok(peek(), "parameter default value unsupported");
    if (!at("op", ":"))
      throw err_tok(peek(),
                    "parameter '" + n.text + "' missing type annotation");
    next();
    auto p = std::make_unique<Param>(n.line);
    p->name = (n.kind == "dollar" ? "$" : "") + n.text;
    p->typ = parse_type_syntax();
    params.push_back(std::move(p));
    if (at("op", ",")) {
      next();
      continue;
    }
    expect("op", ")", "')'");
    return params;
  }
}

// statements

std::unique_ptr<Block> Parser::parse_block() {
  const Tok t = peek();
  if (!at("op", "{")) {
    const std::string hint =
        at("op", "=") ? " ('=' is assignment; comparison is '==')" : "";
    throw err_tok(t, "want '{' (block start), got " + describe(t) + hint);
  }
  const Tok open_tok = next();
  auto blk = std::make_unique<Block>(open_tok.line);
  while (!at("op", "}")) {
    if (peek().kind == "eof") {
      throw err_tok(peek(), "hit end of input: '{' from line " +
                                std::to_string(open_tok.line) + " has no '}'");
    }
    blk->stmts.push_back(parse_statement());
  }
  const Tok close = next();
  blk->close_line = close.line;
  return blk;
}

std::unique_ptr<Stmt> Parser::parse_statement() {
  const Tok t = peek();
  if (t.kind == "hash" && t.text == "if")
    return parse_ppif();
  if (t.kind == "op" && t.text == "{") {
    auto bs = std::make_unique<BlockStmt>(t.line);
    bs->block = parse_block();
    return bs;
  }
  if (t.kind == "ident") {
    const std::string &w = t.text;
    if (w == "var" || w == "let" || w == "const")
      return parse_var(t);
    if (w == "if")
      return parse_if(t);
    if (w == "while")
      return parse_while(t, "");
    if (w == "switch")
      return parse_switch(t);
    if (w == "return")
      return parse_return(t);
    if (w == "break")
      return parse_break(t);
    if (w == "def") {
      next();
      std::string name;
      std::vector<std::unique_ptr<Param>> params;
      TypeSyntaxPtr ret;
      parse_def_head(name, params, ret);
      auto d = std::make_unique<DefStmt>(t.line);
      d->name = name;
      d->params = std::move(params);
      d->ret = std::move(ret);
      d->body = parse_block();
      return d;
    }
    if (w == "asm")
      return parse_asm(*this, t);
    if (w == "elif" || w == "else")
      throw err_tok(t, "want 'if' before '" + w + "'");
    if (w == "case" || w == "default")
      throw err_tok(t, "want 'switch' before '" + w + "'");
    if (unsupported_stmt_words().count(w))
      throw err_tok(t, "unsupported statement '" + w + "'");
    /* An unrecognized statement keyword must not fall through to expression
     * parsing: `foo x { ... }` (ident + another ident) in statement position is
     * neither an assignment, a call, nor an index/member, so cast_ahead() reads
     * it as a cast and ends up asking whether '=' was meant as '==', hiding the
     * real cause. The test is shape: the word is neither a known statement word
     * nor a declared type name, and the next token makes it look like keyword +
     * argument (ident/number/string, same rule as cast_ahead()). It is still a
     * user syntax error, but it must name the word. */
    if (!stmt_words().count(w) && !type_names_.count(w)) {
      const Tok n1 = peek(1);
      if ((n1.kind == "ident" || n1.kind == "number" || n1.kind == "string") &&
          n1.line == t.line) {
        throw err_tok(t, "unsupported statement '" + w + "'");
      }
    }
    const Tok n1 = peek(1), n2 = peek(2);
    if (n1.kind == "op" && n1.text == ":" && n1.line == t.line &&
        n2.kind == "ident" && n2.text == "while") {
      next();
      next();
      return parse_while(peek(), w);
    }
  }
  return parse_assign_or_expr();
}

std::unique_ptr<Stmt> Parser::parse_var(const Tok &t) {
  next();
  std::string name;
  if (t.text == "const") {
    const Tok n = expect("hash", "", "compile-time constant name '#NAME'");
    name = "#" + n.text;
  } else {
    name = expect("ident", "", "variable name").text;
  }
  expect("op", "=", "'='");
  auto v = std::make_unique<VarDeclStmt>(t.line);
  v->kw = t.text;
  v->name = name;
  v->init = parse_expr();
  return v;
}

std::unique_ptr<Stmt> Parser::parse_assign_or_expr() {
  ExprPtr e = parse_expr();
  const Tok t = peek();
  if (t.kind == "op" && is_assign_op(t.text)) {
    next();
    if (e->kind != NK::Ident && e->kind != NK::Index && e->kind != NK::Member) {
      throw err_tok(t, "assignment target is not a variable / index / field");
    }
    auto a = std::make_unique<AssignStmt>(e->src_line);
    a->op = t.text;
    a->value = parse_expr();
    a->target = std::move(e);
    return a;
  }
  if (e->kind != NK::Call) {
    throw err_line(e->src_line,
                   "expression with no side effect in statement position (" +
                       std::string(kind_name(*e)) + "); did you mean '=='?");
  }
  auto s = std::make_unique<ExprStmt>(e->src_line);
  s->expr = std::move(e);
  return s;
}

std::unique_ptr<Stmt> Parser::parse_if(const Tok &t) {
  next();
  auto st = std::make_unique<IfStmt>(t.line);
  auto c0 = std::make_unique<IfCase>(t.line);
  c0->cond = parse_expr();
  c0->block = parse_block();
  st->cases.push_back(std::move(c0));
  while (at("ident", "elif")) {
    const Tok et = next();
    auto c = std::make_unique<IfCase>(et.line);
    c->cond = parse_expr();
    c->block = parse_block();
    st->cases.push_back(std::move(c));
  }
  if (at("ident", "else")) {
    next();
    if (!at("op", "{")) {
      throw err_tok(peek(), "want '{' after 'else' (`else if` is 'elif')");
    }
    st->else_block = parse_block();
  }
  return st;
}

/* `#if <const-expr> { ... }`: `else`/`elif` may be bare (both spellings occur
   in the corpus). One binding rule: `else`/`elif` must directly follow the `}`
   of the `#if` block (the very next token), so the `else` here is never stolen:
   `if a { #if in_scope("b") {..} } else {..}`. */
std::unique_ptr<Stmt> Parser::parse_ppif() {
  const Tok t = next();
  auto st = std::make_unique<PpIfStmt>(t.line);
  auto c0 = std::make_unique<IfCase>(t.line);
  c0->cond = parse_expr();
  c0->block = parse_block();
  st->cases.push_back(std::move(c0));
  while (at("hash", "elif") || at("ident", "elif")) {
    const Tok et = next();
    auto c = std::make_unique<IfCase>(et.line);
    c->cond = parse_expr();
    c->block = parse_block();
    st->cases.push_back(std::move(c));
  }
  if (at("hash", "else") || at("ident", "else")) {
    next();
    st->else_block = parse_block();
  }
  return st;
}

std::unique_ptr<Stmt> Parser::parse_while(const Tok &t,
                                          const std::string &label) {
  next();
  auto w = std::make_unique<WhileStmt>(t.line);
  w->cond = parse_expr();
  w->block = parse_block();
  w->label = label;
  return w;
}

std::unique_ptr<Stmt> Parser::parse_switch(const Tok &t) {
  next();
  auto sw = std::make_unique<SwitchStmt>(t.line);
  sw->subject = parse_expr();
  while (true) {
    const Tok c = peek();
    if (c.kind == "ident" && c.text == "case") {
      next();
      auto sc = std::make_unique<SwitchCase>(c.line);
      sc->value = parse_expr();
      sc->block = parse_block();
      sw->cases.push_back(std::move(sc));
    } else if (c.kind == "ident" && c.text == "default") {
      next();
      auto sc = std::make_unique<SwitchCase>(c.line);
      sc->block = parse_block();
      sw->cases.push_back(std::move(sc));
    } else {
      break;
    }
  }
  return sw;
}

std::unique_ptr<Stmt> Parser::parse_return(const Tok &t) {
  next();
  const Tok nxt = peek();
  if (nxt.kind == "eof" || at("op", "}") || nxt.line > t.line) {
    return std::make_unique<ReturnStmt>(t.line);
  }
  auto r = std::make_unique<ReturnStmt>(t.line);
  r->value = parse_expr();
  /* The reference compiler silently swallows an extra ')' after `return <expr>`
     (output identical to deleting it), but the same shape in statement position
     is fatal ("Missing open paren"). So only `return` is lenient; the statement
     path still reports from parse_primary. */
  if (at("op", ")"))
    next();
  return r;
}

std::unique_ptr<Stmt> Parser::parse_break(const Tok &t) {
  next();
  std::string label;
  const Tok nxt = peek();
  if (nxt.kind == "ident" && nxt.line == t.line &&
      !stmt_words().count(nxt.text)) {
    label = next().text;
  }
  auto b = std::make_unique<BreakStmt>(t.line);
  b->label = label;
  return b;
}

// expressions

std::unique_ptr<Expr> Parser::parse_expr() {
  ExprPtr e = parse_binary(1);
  if (at("op", "?")) {
    next();
    ExprPtr then_e = parse_expr();
    expect("op", ":", "':' (ternary)");
    auto c = std::make_unique<CondExpr>(e->src_line);
    c->then_ = std::move(then_e);
    c->else_ = parse_expr();
    c->cond = std::move(e);
    return c;
  }
  return e;
}

std::unique_ptr<Expr> Parser::parse_binary(int min_prec) {
  ExprPtr left = parse_unary();
  while (true) {
    const Tok t = peek();
    if (t.kind != "op")
      return left;
    auto it = prec().find(t.text);
    if (it == prec().end() || it->second < min_prec)
      return left;
    next();
    ExprPtr right = parse_binary(it->second + 1);
    auto b = std::make_unique<BinaryExpr>(left->src_line);
    b->op = t.text;
    b->right = std::move(right);
    b->left = std::move(left);
    left = std::move(b);
  }
}

std::unique_ptr<Expr> Parser::parse_unary() {
  const Tok t = peek();
  if (t.kind == "op" && is_unary_op(t.text)) {
    next();
    auto u = std::make_unique<UnaryExpr>(t.line);
    u->op = t.text;
    u->expr = parse_unary();
    return u;
  }
  if (cast_ahead()) {
    const Tok name_tok = next();
    auto c = std::make_unique<CastExpr>(name_tok.line);
    c->target = type_syntax_after(name_tok);
    c->expr = parse_unary();
    return c;
  }
  return parse_postfix();
}

/* `T (expr)` / `T ident` / `T 0` are casts, `f(x)` is a call. Three rules:
   1. juxtaposition (TestResult max(...)) can only be a cast -> cast;
   2. `name (` is disambiguated by whitespace plus the type-name table:
      adjacent is a call (in Nim syntax `f (x)` is not a call), a gap with a
      type name is a cast;
   3. `T ~x` / `T !x` can only be a cast; `T -x` / `T +x` rely on the type-name
      table (measured: the corpus has no "type name + binary +-", while a
      negative literal after a type name must be read as a cast).
   Juxtaposition across lines is two statements, not a cast. */
bool Parser::cast_ahead() {
  const Tok t = peek();
  if (t.kind != "ident" && t.kind != "at")
    return false;
  const Tok nxt = peek(1);
  if (nxt.line != t.line)
    return false;
  const bool is_type = is_type_name(t.text);
  if (nxt.kind == "op" && nxt.text == "(") {
    if (is_type) {
      if (!nxt.gap) {
        notes.push_back(
            "line " + std::to_string(t.line) + ": `" + t.text +
            "(...)` has no gap; parsed as a cast (rename if it is a call)");
      }
      return true;
    }
    return false;
  }
  if (nxt.kind == "ident" || nxt.kind == "number" || nxt.kind == "string" ||
      nxt.kind == "template" || nxt.kind == "hash" || nxt.kind == "at") {
    return !(nxt.kind == "ident" && stmt_words().count(nxt.text));
  }
  if (nxt.kind == "op" && (nxt.text == "~" || nxt.text == "!"))
    return true;
  if (nxt.kind == "op" && (nxt.text == "+" || nxt.text == "-"))
    return is_type;
  if (nxt.kind == "op" && nxt.text == "[")
    return is_type; /* `Arr[U8] []`; `x [0]` stays an index */
  return false;
}

std::unique_ptr<Expr> Parser::parse_postfix() {
  ExprPtr e = parse_primary();
  while (true) {
    const Tok t = peek();
    if (t.kind == "op" && t.text == "(") {
      next();
      std::vector<TypeSyntaxPtr> type_args;
      std::vector<ExprPtr> args;
      parse_args(t, type_args, args);
      auto c = std::make_unique<CallExpr>(e->src_line);
      c->args = std::move(args);
      c->type_args = std::move(type_args);
      c->callee = std::move(e);
      e = std::move(c);
    } else if (t.kind == "op" && t.text == "[") {
      next();
      ExprPtr idx = parse_expr();
      expect("op", "]", "']'");
      auto ix = std::make_unique<IndexExpr>(e->src_line);
      ix->index = std::move(idx);
      ix->obj = std::move(e);
      e = std::move(ix);
    } else if (t.kind == "op" && t.text == ".") {
      next();
      /* `kernel32.'ExitProcess'(code)`: extern member names are not valid
         identifiers (`_write`, `ExitProcess`), so source quotes them. The quotes
         are only spelling; the member name is stored as written. */
      const Tok n = (peek().kind == "string")
                        ? next()
                        : expect("ident", "", "member name");
      auto m = std::make_unique<MemberExpr>(e->src_line);
      m->name = n.text;
      m->obj = std::move(e);
      e = std::move(m);
    } else {
      return e;
    }
  }
}

/* `(` is already consumed at the call site. A `<T>` type argument may appear
   anywhere in the argument list (`load(<U8>, p)` and
   `get_ram_value("Program", Int counter, <U8>)` both occur); trailing commas
   are accepted too. */
void Parser::parse_args(const Tok &open_tok,
                        std::vector<TypeSyntaxPtr> &type_args,
                        std::vector<ExprPtr> &args) {
  while (true) {
    if (at("op", "<")) {
      const int save = i_;
      std::vector<TypeSyntaxPtr> cand;
      try {
        cand = parse_type_arg_list();
      } catch (const diag::CompileError &) {
        cand.clear(); /* not a type-argument list -> treat as a comparison and rewind (notes are not
            rolled back, same as the reference) */
      }
      /* a type-argument list must be followed by ',' or ')', else it is a comparison */
      if (!cand.empty() && (at("op", ",") || at("op", ")"))) {
        for (TypeSyntaxPtr &t : cand)
          type_args.push_back(std::move(t));
        if (at("op", ",")) {
          next();
          continue;
        }
        next();
        return;
      }
      i_ = save;
    }
    if (at("op", ")")) {
      next();
      return;
    }
    args.push_back(parse_expr());
    if (at("op", ",")) {
      next();
      continue;
    }
    if (at("op", ")")) {
      next();
      return;
    }
    const Tok t = peek();
    throw err_tok(t, "want ',' or ')' (matching '(' from line " +
                         std::to_string(open_tok.line) + "), got " +
                         describe(t));
  }
}

std::vector<TypeSyntaxPtr> Parser::parse_type_arg_list() {
  expect("op", "<", "'<'");
  std::vector<TypeSyntaxPtr> types;
  types.push_back(parse_type_syntax());
  while (at("op", ",")) {
    next();
    types.push_back(parse_type_syntax());
  }
  expect("op", ">", "'>'");
  return types;
}

std::unique_ptr<Expr> Parser::parse_primary() {
  const Tok t = peek();
  if (t.kind == "number") {
    next();
    auto l = std::make_unique<LiteralExpr>(t.line);
    l->lit_kind = "int";
    l->text = t.text;
    l->has_value = true;
    l->value = parse_int_literal(t.text);
    return l;
  }
  if (t.kind == "string") {
    next();
    auto l = std::make_unique<LiteralExpr>(t.line);
    l->lit_kind = "str";
    l->text = t.text;
    l->quote = t.quote;
    return l;
  }
  if (t.kind == "template") {
    next();
    if (t.interp)
      return parse_template(t);
    auto l = std::make_unique<LiteralExpr>(t.line);
    l->lit_kind = "template";
    l->text = t.text;
    l->quote = t.quote;
    return l;
  }
  if (t.kind == "hash") {
    next();
    auto id = std::make_unique<IdentExpr>(t.line);
    id->name = "#" + t.text;
    return id;
  }
  if (t.kind == "at") {
    throw err_tok(t, "'@" + t.text + "' only allowed in type position");
  }
  /* `$x` takes a reference to `x` (by-reference parameter / global), realized
     in lowering; the frontend only records the sigil. */
  if (t.kind == "dollar") {
    next();
    auto id = std::make_unique<IdentExpr>(t.line);
    id->name = "$" + t.text;
    return id;
  }
  if (t.kind == "op" && t.text == "(") {
    next();
    ExprPtr e = parse_expr();
    close_tok(")", t);
    return e;
  }
  if (t.kind == "op" && t.text == "[") {
    return bracket_cast_ahead() ? parse_bracket_cast() : parse_array_literal();
  }
  if (t.kind == "ident") {
    const Tok nxt = peek(1);
    if (nxt.kind == "op" && nxt.text == "{" && nxt.line == t.line &&
        is_type_name(t.text)) {
      return parse_composite(t);
    }
    next();
    auto id = std::make_unique<IdentExpr>(t.line);
    id->name = t.text;
    return id;
  }
  throw err_tok(t, "unexpected " + describe(t) + " in expression");
}

std::unique_ptr<Expr> Parser::parse_template(const Tok &t) {
  /* A template token's text is the raw text between backticks (the lexer does
     not split `{...}`), so split it here: literal segments go to `texts` and
     code in `{...}` goes to a sub-Parser (the lexer is reused as is). A
     template cannot span lines (scan_quoted fails on a newline), so sub-tokens
     only need a column shift: source column = template start column + 1 (the
     backtick itself) + code points before the part. */
  auto te = std::make_unique<TemplateExpr>(t.line);
  const std::string &text = t.text;
  std::size_t i = 0;
  while (true) {
    const std::size_t open = text.find('{', i);
    if (open == std::string::npos) {
      te->texts.push_back(text.substr(i));
      return te;
    }
    te->texts.push_back(text.substr(i, open - i));
    /* find the matching `}`: count nested `{`, ignore braces inside quotes
       (`{'}'}`) */
    std::size_t j = open + 1;
    int depth = 1;
    while (j < text.size() && depth > 0) {
      const char c = text[j];
      if (c == '{') {
        ++depth;
      } else if (c == '}') {
        --depth;
      } else if (c == '\'' || c == '"') {
        const std::size_t end = scan_quoted_at(text, j);
        if (end == std::string::npos)
          break;
        j = end;
        continue;
      }
      ++j;
    }
    if (depth > 0) {
      throw diag::CompileError{
          diag::Responsibility::UserSource, diag::Stage::Parse,
          diag::Span{t.line, t.col + 1 + code_points_between(text, 0, open)},
          "template literal '{' has no '}'"};
    }
    const std::size_t close = j - 1; /* points at the '}' */
    te->parts.push_back(parse_template_part(t, open + 1, close));
    i = close + 1;
  }
}

std::unique_ptr<Expr>
Parser::parse_template_part(const Tok &t, std::size_t begin, std::size_t end) {
  std::vector<Tok> sub =
      tokenize(std::string_view(t.text).substr(begin, end - begin));
  const int shift = t.col + code_points_between(t.text, 0, begin);
  for (Tok &s : sub) {
    s.line = t.line;
    s.col += shift;
  }
  Parser p(std::move(sub), type_names_);
  std::unique_ptr<Expr> e = p.parse_expr();
  if (!p.at_eof()) {
    const Tok extra = p.peek();
    throw err_tok(extra,
                  "extra " + describe(extra) + " in template interpolation");
  }
  return e;
}

/* `[T]`'s T is syntactically an unnamed array type and semantically the same
   as `Arr[T]` (the prefix indexes it and feeds it to grow), so store it spelled
   `Arr` to spare lowering from knowing two spellings. */
bool Parser::bracket_cast_ahead() const {
  const Tok t1 = peek(1);
  if (t1.kind != "at" && !(t1.kind == "ident" && is_type_name(t1.text)))
    return false;
  if (!(peek(2).kind == "op" && peek(2).text == "]"))
    return false;
  const Tok t3 = peek(3);
  if (t3.kind == "ident" || t3.kind == "number" || t3.kind == "string" ||
      t3.kind == "template" || t3.kind == "hash" || t3.kind == "at" ||
      t3.kind == "dollar") {
    return true;
  }
  if (t3.kind != "op")
    return false;
  return t3.text == "(" || t3.text == "[" || t3.text == "-" || t3.text == "+" ||
         t3.text == "~" || t3.text == "!";
}

std::unique_ptr<Expr> Parser::parse_bracket_cast() {
  const Tok open = next(); /* the '[' token */
  auto c = std::make_unique<CastExpr>(open.line);
  auto tr = std::make_unique<TypeSyntax>();
  tr->src_line = peek().line;
  tr->name = "Arr";
  tr->elem = parse_type_syntax();
  expect("op", "]", "']'");
  c->target = std::move(tr);
  c->expr = parse_unary();
  return c;
}

std::unique_ptr<Expr> Parser::parse_array_literal() {
  const Tok t = next(); /* the '[' token */
  auto lit = std::make_unique<ArrayLitExpr>(t.line);
  while (true) {
    if (at("op", "]")) { /* empty literal or trailing comma */
      lit->close_line = next().line;
      return lit;
    }
    lit->items.push_back(parse_expr());
    if (at("op", ",")) {
      next();
      continue;
    }
    const Tok close = expect("op", "]", "']'");
    lit->close_line = close.line;
    return lit;
  }
}

std::unique_ptr<Expr> Parser::parse_composite(const Tok &t) {
  auto lit = std::make_unique<CompositeLitExpr>(t.line);
  lit->typ = type_syntax_after(next());
  expect("op", "{", "'{'");
  while (true) {
    if (at("op", "}")) { /* empty literal or trailing comma */
      lit->close_line = next().line;
      return lit;
    }
    const Tok n = expect("ident", "", "field name");
    expect("op", ":", "':'");
    auto f = std::make_unique<FieldInit>(n.line);
    f->name = n.text;
    f->value = parse_expr();
    lit->fields.push_back(std::move(f));
    if (at("op", ",")) {
      next();
      continue;
    }
    const Tok close = expect("op", "}", "'}'");
    lit->close_line = close.line;
    return lit;
  }
}

} // namespace simplexc
