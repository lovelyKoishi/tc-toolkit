/* decls.hh - top-level declaration scan: lexical masking, decl table, brace
 * balancing, name-level reachability.
 *
 * List order (errors, warnings, unsupported) is compared line by line, so keep
 * it stable. This layer answers only four things: which top-level declarations
 * exist and on which lines; whether each def body is brace-balanced (bodies are
 * never parsed); which defs are reachable by name from the top level; and
 * which top-level constructs are unrecognized (nothing guessed, nothing thrown).
 * Identifiers are matched as ASCII word chars, which is enough for the corpus.
 */
#pragma once

#include <map>
#include <set>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace simplexc {

/* Two equal-length texts from one scan; newlines are untouched so line
   numbers still match the source. */
struct Masked {
  std::string
      raw; /* comments blanked, literals kept (tells whether a line is comment-only) */
  std::string
      code; /* comments and literal text blanked (structure, names and braces read this) */
};

Masked mask_source(std::string_view text);

/* Splits on '\n' dropping trailing '\r'; a trailing newline adds no line. */
std::vector<std::string> split_lines(std::string_view text);

struct Decl {
  std::string kind; /* type | const | var | def | label | pp_if */
  std::string name;
  int lo = 0;
  int hi = 0;
  int depth =
      0; /* brace depth where the declaration starts (0 = file top level) */
  std::string enclosing = "-";
  std::string params = "-";
  std::string ret = "-";
  std::string body = "none"; /* none | empty | braced */
  std::string note = "-";
  std::string reachable = "-";
  int parent = -1;
  std::vector<int> children;
};

struct ScanResult {
  std::vector<Decl> decls;
  std::vector<std::string>
      errors; /* unbalanced braces / stray parens in order of appearance */
  std::vector<std::pair<int, std::string>>
      unsupported; /* (line number, stripped raw line) */
};

ScanResult scan(const std::vector<std::string> &code_lines,
                const std::vector<std::string> &raw_lines);

/* Post-scan checks: empty-body detection and paren-balance warnings; rewrites
   body/note in place and returns the warnings in a stable order. */
std::vector<std::string>
inspect_defs(std::vector<Decl> &decls,
             const std::vector<std::string> &code_lines);

bool body_is_empty(const std::vector<std::string> &code_lines, const Decl &d);

using LineSet = std::set<int>;

/* Drops lines of nested declarations by default (a nested def body is not a
   call made by the outer one). */
LineSet span_lines(const Decl &d, const std::vector<Decl> &decls,
                   bool include_nested = false);
LineSet own_lines(const Decl &d, const std::vector<Decl> &decls);

/* Name-level match, no overload resolution: missing a call marks live code
   dead (unsafe), an extra name only keeps dead code alive (safe). */
std::set<std::string> calls_in(const LineSet &lines,
                               const std::vector<std::string> &code_lines,
                               bool skip_def_header = true);

/* True roots: top-level statements (label blocks, top-level var inits,
   top-level #if) plus tc_main. */
LineSet strict_root_lines(const std::vector<Decl> &decls,
                          const LineSet &extra_root_lines);
/* Lenient variant: any line outside a def body counts as top level (the hi
   line is excluded). */
LineSet lenient_root_lines(const std::vector<Decl> &decls, int n_lines);

struct Closure {
  std::map<std::string, std::vector<int>>
      by_name; /* def name -> declaration indices (a list, since names may overload) */
  std::set<std::string> live;
  std::set<std::string> roots;
};

Closure closure(const std::vector<Decl> &decls,
                const std::vector<std::string> &code_lines,
                const LineSet &root_lines, bool lenient = false);

struct Summary {
  int lines_total = 0;
  int decls_total = 0;
  std::vector<std::pair<std::string, int>>
      kinds; /* in declaration appearance order */
  int covered = 0;
  double covered_ratio = 0.0;
  int code_lines_total = 0;
  int code_lines_covered = 0;
  std::vector<int> uncovered_blank;
  std::vector<int> uncovered_comment;
  std::vector<int> uncovered_other;
  int def_decls = 0;
  int def_names = 0;
  std::vector<std::string> reachable_names;
  std::vector<std::string> unreachable_names;
  int reachable_decls = 0;
  int unreachable_decls = 0;
  int reachable_code_lines = 0;
  int unreachable_code_lines = 0;
  std::vector<std::string> roots;
  std::vector<std::string> reachable_names_lenient;
  std::vector<std::string> unreachable_names_lenient;
  std::vector<std::pair<int, std::string>> unsupported;
  std::vector<std::string> warnings;
  std::string
      roots_mode; /* filled in after summarize, so it stays last in the JSON output */
};

Summary summarize(const std::vector<Decl> &decls,
                  const std::vector<std::string> &code_lines,
                  const std::vector<std::string> &raw_lines,
                  const std::map<std::string, std::vector<int>> &by_name,
                  const std::set<std::string> &live,
                  const std::vector<std::string> &roots_sorted,
                  const std::set<std::string> &lenient_live,
                  const std::vector<std::pair<int, std::string>> &unsupported,
                  const std::vector<std::string> &warnings);

std::string render_tsv(const std::vector<Decl> &decls);

} // namespace simplexc
