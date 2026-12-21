/* module_ast.hh - frontend output consumed by sema/codegen: declaration table plus parsed defs
 * (`ModuleAst`). `ast.hh` has no top-level `type` declaration node, so EnumDecl/StructDecl are the
 * minimal carriers here and field types stay as `TypeSyntax` spellings. Filled by
 * `module_build.{hh,cc}` (shared by the shell and the CLI).
 *
 * AST nodes are not owned here: `ModuleAst` holds raw pointers that the caller must keep alive
 * (`OwnedModule` does).
 */
#pragma once

#include "../frontend/ast.hh"

#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace lower {

struct StructDecl {
  std::string name;
  std::vector<std::pair<std::string, const TypeSyntax *>> fields;
};

struct EnumDecl {
  std::string name;
  std::vector<std::string>
      members; /* declaration order = ordinal value (sema treats them as int constants) */
};

/* `type X <spelling>`: the right side is the source spelling (`U64` / `Arr[Char]`), resolved by
 * sema. */
struct AliasDecl {
  std::string name;
  const TypeSyntax *target;
};

struct ModuleAst {
  const FunctionDef *label =
      nullptr; /* program root (`form == "label"`); null -> diag::CompileFail */
  std::vector<const FunctionDef *> defs; /* top-level defs */
  /* `dot <name>($recv: T, ...) R { ... }` method units (`form == "dot"`). Such a head is not a
     `def`, so declaration scanning does not see it; module_build.cc slices it out of the source
     lines. */
  std::vector<const FunctionDef *> dot_units;
  std::vector<const VarDeclStmt *> top_vars; /* top-level var / const / let */
  std::vector<EnumDecl> enums;
  std::vector<StructDecl> structs;
  std::vector<AliasDecl> aliases;
  /* External library names declared by `extern windows_x64 kernel32`. The declaration only says
     the name is a library, not its signature, so the `kernel32` in `kernel32.'Sleep'(...)` resolves
     to a library instead of an undefined identifier. */
  std::vector<std::string> extern_libs;
  std::string source_name; /* error messages only */
};

} // namespace lower
} // namespace simplexc
