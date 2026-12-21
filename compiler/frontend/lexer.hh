/* lexer.hh - tokenizer for Simplex source.
 *
 * Each token records whether whitespace preceded it: that is the only way to
 * tell a call f(x) from a cast T (x). Columns count code points, not bytes,
 * since the corpus has CJK identifiers and error messages must match exactly.
 */
#pragma once

#include <string>
#include <string_view>
#include <vector>

namespace simplexc {

struct Tok {
  std::string
      kind; /* ident | hash | at | dollar | number | string | template | op | eof */
  /* for hash / at / dollar, text holds only the name after the sigil (#X / @X / $x); the sigil itself is not part of text */
  std::string
      text; /* ident/number/op keep the raw text; string/template hold the content between delimiters */
  int line = 0;        /* 1-based */
  int col = 0;         /* 1-based, in code points */
  bool gap = true;     /* whitespace before this token */
  std::string quote;   /* delimiter of string/template: '"' / '\'' / '`' */
  bool interp = false; /* template contains {...} interpolation */
};

/* Lexer errors are thrown as diag::CompileError{UserSource, diag::Stage::Lex,
 * diag::Span{line, col}, detail} from compiler/diag/errors.hh.
 *
 * LexError is no longer thrown anywhere; cli/simplexc_cli.cc still catches it.
 * Do not use it in new code. */
struct LexError {
  int line = 0;
  int col = 0;
  std::string msg;
};

/* Appends a trailing eof token. Unterminated literals and unknown characters throw diag::CompileError{UserSource, Lex}. */
std::vector<Tok> tokenize(std::string_view text);

/* Lexer helpers exposed for the parser to split template interpolations:
   template token text stays raw (the lexer does not split {...}), so the parser
   needs the same quote scanning and code point counting. */
std::size_t scan_quoted_at(std::string_view text, std::size_t i);
int code_points_between(std::string_view text, std::size_t b, std::size_t e);

std::string describe(const Tok &t);

} // namespace simplexc
