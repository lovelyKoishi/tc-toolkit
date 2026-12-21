/* sema/analyze.hh - parsed module -> Hir (sema entry point).
 *
 * The carrier is sema's own minimal mirror of the module type in `lower.hh`,
 * which sema must not include. Nodes are not owned here: the caller keeps them
 * alive for the duration of `analyze()`. Enum, struct and alias fields still carry
 * source spellings (`TypeSyntax`), resolved in `make_types`; aliases resolve at
 * the use site, so declaration order does not matter.
 */
#pragma once

#include <string>
#include <vector>

#include "hir.hh"

namespace simplexc {

/* Frontend AST nodes (`frontend/ast.hh`), forward-declared so that sema headers
 * other than the AST-consuming implementation files stay off it. */
struct FunctionDef;
struct VarDeclStmt;
struct TypeSyntax;

namespace sema {

/* One struct declaration: field names + type spellings in declaration order. */
struct StructSource {
  std::string name;
  std::vector<std::pair<std::string, const TypeSyntax *>> fields;
};

/* One enum declaration: member names in declaration order (= ordinal). */
struct EnumSource {
  std::string name;
  std::vector<std::string> members;
};

/* A `type X <spelling>` alias: the target is a source spelling resolved at the
 * use site (so declaration order does not matter). */
struct AliasSource {
  std::string name;
  const TypeSyntax *target;
};

struct ModuleSource {
  const FunctionDef *label =
      nullptr; /* program root (`run_sim:`); empty -> CompileError{OurBug} */
  std::vector<const FunctionDef *> defs;
  /* `dot <name>($recv: T, ...) R { ... }` method units in source order. Such a
     * header is not a `def`, so frontend declaration scanning misses it; it is
     * sliced from source lines and parsed in def shape. Method dispatch is built
     * on this table. */
  std::vector<const FunctionDef *> dot_units;
  std::vector<const VarDeclStmt *>
      top_vars; /* top-level var / const, source order */
  std::vector<EnumSource> enums;
  std::vector<StructSource> structs;
  std::vector<AliasSource> aliases;
  /* Library names from `extern windows_x64 kernel32` (just "this is a library", no
   * signature). */
  std::vector<std::string> extern_libs;
  std::string source_name; /* error text only */
};

/* Throws `diag::CompileError` (responsibility / stage / span; every throw site in
 * sema uses it).
 *
 * Covers the program root, top-level var/const, `type` decls, all expressions and
 * statements, `in_scope()` pruning, instance closure (def calls, overloads, both
 * generic argument spellings, nested defs and captures, recursion; a 64 instance
 * cap reports non-convergence) and `Str` concatenation. Unimplemented features
 * (builtin and prefix bodies, method calls, `$` params, `asm`) error out instead
 * of guessing.
 *
 * HIR optimization passes are not called from here; the pipeline runs them after
 * `analyze`. */
Hir analyze(const ModuleSource &src);

} // namespace sema
} // namespace simplexc
