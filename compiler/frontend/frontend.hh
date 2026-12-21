/* frontend.hh - file-level context: decl table plus per-def parsing.
 *
 * A def's token stream is sliced by the lo/hi range from decls.hh and parsed
 * into the syntax tree; parsing stops at the syntax level, types stay spelled
 * as written in source. Errors carry responsibility, stage and span from the
 * first layer: ReadError when the file cannot be read (not a source error, CLI
 * exit code 2), diag::CompileError{UserSource, Lex} when whole-file
 * tokenization fails (thrown while constructing Frontend, so a lex error inside
 * an unreachable def still fails), diag::CompileError{UserSource, Parse} for a
 * def's syntax error. The detail text matches the reference output byte for
 * byte; the shell uses the responsibility axis to decide on fallback and the
 * span for simplexc_last_error (the game process has no stderr).
 */
#pragma once

#include <functional>
#include <map>
#include <memory>
#include <set>
#include <string>
#include <utility>
#include <vector>

#include "ast.hh"
#include "decls.hh"
#include "lexer.hh"

namespace simplexc {

struct ReadError {
  std::string msg;
};

/* In-memory source. Wrapped instead of overloading Frontend(const
   std::string &text) because both a path and source text are std::string, so
   Frontend(s) would be ambiguous. */
struct SrcText {
  std::string text;
};

/* Reads the file, masks it, splits lines and scans declarations, without
   tokenizing. Kept separate because the decl-table path never tokenizes: the
   corpus stdlib prefix contains a '$' that breaks whole-file tokenization,
   yet files without lex errors must still yield a decl table. */
struct ScannedSource {
  std::vector<std::string> code_lines;
  std::vector<std::string> raw_lines;
  std::string masked_raw; /* for tokenizing: comments blanked, literals kept */
  ScanResult scan;
};

ScannedSource
load_and_scan(const std::string
                  &path); /* throws ReadError when the file cannot be read */

/* Type names seen in the source: type declarations plus the parameter and
   return spellings of every def header. */
std::set<std::string> declared_type_names(const std::vector<Decl> &decls);

/* Result of parsing one def (or a top-level run_sim: block); notes mirrors
   the reference Parser.notes. */
struct ParsedDef {
  std::unique_ptr<FunctionDef> fn;
  std::vector<std::string> notes;
};

/* Pre-order walk over every Node, descending into list fields in field order.
   TypeSyntax is the exception: the reference treats it as a node (it has a
   src_line and is listed in node_kinds), but ast.hh does not derive it from
   Node, so it gets its own callback and is descended separately. */
using NodeVisitor = std::function<void(const Node &)>;
using TypeSyntaxVisitor = std::function<void(const TypeSyntax &)>;
void walk_nodes(const Node *n, const NodeVisitor &on_node,
                const TypeSyntaxVisitor &on_type);

/* Source lines that produced nodes plus the closing '}' line of each block:
   this defines the coverage denominator. */
std::set<int> covered_lines(const FunctionDef &fd);

struct Stats {
  std::string def;
  int lo = 0;
  int hi = 0;
  int stmts = 0;
  int exprs = 0;
  int nested_defs = 0;
  int code_lines_own = 0;
  int code_lines_nested = 0;
  int code_lines_span = 0;
  int covered_own = 0;
  double covered_ratio = 1.0;
  std::vector<int> uncovered_own;
  std::vector<int> uncovered_span;
  std::vector<std::pair<std::string, int>>
      node_kinds; /* in first-appearance order, matching the reference dict insertion order */
  std::vector<std::string> warnings;
};

/* Placeholder src_path for source that came from memory. */
inline constexpr const char *kMemorySrcPath = "<memory>";

class Frontend {
public:
  /* Reads the file, masks, scans and tokenizes it. ReadError and lex
     diag::CompileError are thrown by the constructor. */
  explicit Frontend(const std::string &src_path);

  /* Same pipeline with source held in memory (the shell compiles inside the
     game process and has no temp file). src_path is set to kMemorySrcPath; it
     is only used in error text and the ast dump. */
  explicit Frontend(SrcText src);

  std::vector<int> candidates(const std::string &name) const;
  ParsedDef parse_def(int decl_idx) const;

  /* Code lines inside the span (blank and comment lines dropped), marking the
   lines owned by nested defs. */
  void code_line_numbers(const Decl &d, std::vector<int> &lines,
                         std::set<int> &nested) const;

  std::string src_path;
  std::vector<std::string> code_lines;
  std::vector<std::string> raw_lines;
  std::vector<Decl> decls;
  std::vector<std::string> decl_errors;
  std::vector<std::pair<int, std::string>> top_unsupported;
  std::vector<Tok> toks;
  std::set<std::string> type_names;
  std::map<std::string, std::vector<int>> by_name;
  std::set<std::string> live;
};

Stats stats_for(const Frontend &fe, const Decl &d, const FunctionDef &fd);

} // namespace simplexc
