/* module_build.hh - glues frontend output (declaration table + parsed defs) into `ModuleAst`;
 * shared by the shell and the CLI.
 *
 * `lower::Program` expects an already-parsed `ModuleAst`, so the declaration scanning step (the
 * reference's `_scan_decls` / `_scan_type` / `parse_decl_stmt`) lives here in a single
 * implementation that neither lower nor frontend wants to own.
 */
#pragma once

#include <memory>
#include <string>
#include <vector>

#include "../frontend/ast.hh"
#include "../frontend/frontend.hh"
#include "diag/errors.hh"
#include "module_ast.hh"

namespace simplexc {
namespace lower {

/* Failure types come from `compiler/diag/errors.hh`; imported so callers keep writing
 * `lw::Unsupported` / `lw::CompileFail`. */
using diag::CompileError;
using diag::CompileFail;
using diag::Responsibility;
using diag::Span;
using diag::Stage;
using diag::Unsupported;

/* `ModuleAst` only holds raw pointers, so the whole tree is owned here. Non-copyable (unique_ptr
 * members), movable: moving the unique_ptrs and vectors leaves node addresses unchanged, so the
 * pointers inside `ast` stay valid. */
struct OwnedModule {
  ModuleAst ast;
  std::vector<std::unique_ptr<FunctionDef>> fns;
  std::vector<std::unique_ptr<VarDeclStmt>> vars;
  std::vector<std::unique_ptr<TypeSyntax>> refs;

  /* Behaviour-neutral observations collected during compilation, one sentence each (who, where,
   * why it was skipped). This is the single place where `ParsedDef::notes` and the unreachable-def
   * notes converge; the shell forwards them to `hook.log` and they must not become errors. */
  std::vector<std::string> notes;

  OwnedModule() = default;
  OwnedModule(OwnedModule &&) = default;
  OwnedModule &operator=(OwnedModule &&) = default;
  OwnedModule(const OwnedModule &) = delete;
  OwnedModule &operator=(const OwnedModule &) = delete;

  FunctionDef *keep(std::unique_ptr<FunctionDef> fn);
  const TypeSyntax *keep_type(std::unique_ptr<TypeSyntax> t);
};

/* Builds `ModuleAst` from `fe.decls`, parsing only reachable defs: unreachable defs may contain
 * syntax errors and the reference does not parse them either (`Frontend` already computed `live`).
 * `source_name` only appears in error messages.
 * Throws `lower::Unsupported` / `lower::CompileFail` / the frontend's `ParseError`. */
OwnedModule build_module(const Frontend &fe, std::string source_name);

/* Source text splicing shared by the shell and the CLI: the stdlib prefix is always prepended
 * before user source, so the first user source line becomes spliced line `line_offset + 1`.
 * Error lines, `--elements-out` ranges and `.debug_line` all depend on that number, so it is
 * computed in one place.
 *
 * The splice is `insert(0, prefix)` with no added newline. When the prefix does not end with a
 * newline, the first user line shares a physical line with the prefix, but the mapping still holds
 * (the prefix contributes one line per '\n'). */
struct SplicedSource {
  std::string text;
  int line_offset =
      0; /* newlines in the prefix = spliced line of the first user line minus 1 */
};

SplicedSource splice_prefix(const std::string &prefix, std::string src);

/* Reads a whole file into a string (shell stdlib cache and CLI `--stdlib`/`--src`); false if
 * unreadable. */
bool read_source_file(const std::string &path, std::string *out);

} // namespace lower
} // namespace simplexc
