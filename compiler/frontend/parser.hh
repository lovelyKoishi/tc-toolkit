/* parser.hh - statements and expressions -> AST.
 *
 * Outputs the node types from ast.hh; error detail text matches the reference
 * output and line/col go into diag::CompileError's span. Four fidelity rules
 * (not style): every node carries a 1-based src_line; U32 (expr) / U64 expr /
 * S32 0 all remain CastExpr nodes; nothing is folded while parsing (S32 0 -
 * S32 7 keeps its source shape); operators are never reordered or simplified.
 *
 * Deliberately not done here: types, scopes, overloads, constant evaluation,
 * in_scope truth, generic monomorphization, template interpolation and
 * unreachable defs (decls.hh only balances and skips them). Anything
 * unrecognized raises an error rather than guessing semantics.
 */
#pragma once

#include <memory>
#include <set>
#include <string>
#include <string_view>
#include <vector>

#include "ast.hh"
#include "lexer.hh"

namespace simplexc {

/* Syntax errors are thrown as diag::CompileError{UserSource,
 * diag::Stage::Parse, diag::Span, detail} from compiler/diag/errors.hh; err_tok
 * and err_line in parser.cc are the only two construction points.
 *
 * ParseError is no longer thrown anywhere; only cli/simplexc_cli.cc still
 * catches it. Do not use it in new code. The position is either a token
 * (line + col) or a line only, e.g. for "this statement has no effect". */
struct ParseError {
  int line = 0;
  int col = 0;
  std::string msg;
};

/* The reference builds error text from type(e).__name__, so the node name is
   part of the message and shares its table with the ast_dump JSON kind field. */
std::string_view node_py_name(NK kind);

/* Equivalents of isinstance(n, Expr) / isinstance(n, Stmt), for stats. */
bool is_expr_kind(NK kind);
bool is_stmt_kind(NK kind);

class Parser {
public:
  Parser(std::vector<Tok> toks, std::set<std::string> type_names);

  /* Parse-time notes (the reference Parser.notes; ends up in stats.warnings). */
  std::vector<std::string> notes;

  // token operations (public because Frontend also drives them)
  Tok peek(int k = 0) const;
  Tok next();
  bool at_eof() const;
  bool at(const std::string &kind, const std::string &text = std::string(),
          int k = 0) const;
  Tok expect(const std::string &kind, const std::string &text,
             const std::string &what);
  Tok close_tok(const std::string &text, const Tok &open_tok);

  // top level: label blocks use at/parse_statement, defs use expect('def') +
  // parse_def_head + parse_block
  std::unique_ptr<Block> parse_block();
  std::unique_ptr<Stmt> parse_statement();
  void parse_def_head(std::string &name,
                      std::vector<std::unique_ptr<Param>> &params,
                      TypeSyntaxPtr &ret);

private:
  std::vector<Tok> toks_;
  int i_ = 0;
  std::set<std::string> type_names_;

  bool is_type_name(const std::string &name) const;

  // types
  TypeSyntaxPtr parse_type_syntax();
  TypeSyntaxPtr type_syntax_after(const Tok &t);

  // params
  std::vector<std::unique_ptr<Param>> parse_params();

  // statements
  std::unique_ptr<Stmt> parse_var(const Tok &t);
  std::unique_ptr<Stmt> parse_assign_or_expr();
  std::unique_ptr<Stmt> parse_if(const Tok &t);
  std::unique_ptr<Stmt> parse_ppif();
  std::unique_ptr<Stmt> parse_while(const Tok &t, const std::string &label);
  std::unique_ptr<Stmt> parse_switch(const Tok &t);
  std::unique_ptr<Stmt> parse_return(const Tok &t);
  std::unique_ptr<Stmt> parse_break(const Tok &t);

  // expressions
  std::unique_ptr<Expr> parse_expr();
  std::unique_ptr<Expr> parse_binary(int min_prec);
  std::unique_ptr<Expr> parse_unary();
  bool cast_ahead();
  std::unique_ptr<Expr> parse_postfix();
  void parse_args(const Tok &open_tok, std::vector<TypeSyntaxPtr> &type_args,
                  std::vector<ExprPtr> &args);
  std::vector<TypeSyntaxPtr> parse_type_arg_list();
  std::unique_ptr<Expr> parse_primary();
  std::unique_ptr<Expr> parse_template(const Tok &t);
  std::unique_ptr<Expr> parse_template_part(const Tok &t, std::size_t begin,
                                            std::size_t end);
  std::unique_ptr<Expr> parse_array_literal();
  /* [T] expr (bracket cast) shares '[' with the array literal and is told apart
      by "type name + ']' + an expression following" ([a, b] and [x] satisfy
      neither). */
  bool bracket_cast_ahead() const;
  std::unique_ptr<Expr> parse_bracket_cast();
  std::unique_ptr<Expr> parse_composite(const Tok &t);

  /* expression node kind name, used in error text */
  static std::string_view kind_name(const Expr &e);
};

} // namespace simplexc
