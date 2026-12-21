/* codegen/module_source.hh - field copy from `ModuleAst` to `sema::ModuleSource` (a transitional
 * bridge).
 *
 * Both carriers have the same fields; only the type names and namespaces differ (`sema/` must not
 * include this directory). No source text is read: type declarations were already sliced by
 * `module_build.cc`, so both sides see the same `TypeSyntax` / `FunctionDef` nodes. AST nodes stay
 * owned by the caller (`OwnedModule`), which must outlive analyze and codegen.
 *
 * Both `cli/` and `shell/` need it, and both this bridge and `module_ast.hh` are transitional: once
 * the frontend emits `ModuleSource` directly, they go away together.
 */
#pragma once

#include "../sema/analyze.hh"
#include "module_ast.hh"

namespace simplexc {
namespace codegen {

inline sema::ModuleSource module_source_of(const lower::ModuleAst &ast) {
  sema::ModuleSource out;
  out.label = ast.label;
  out.defs = ast.defs;
  out.dot_units = ast.dot_units;
  out.top_vars = ast.top_vars;
  out.extern_libs = ast.extern_libs;
  out.source_name = ast.source_name;
  for (const lower::EnumDecl &e : ast.enums) {
    out.enums.push_back(sema::EnumSource{e.name, e.members});
  }
  for (const lower::StructDecl &s : ast.structs) {
    out.structs.push_back(sema::StructSource{s.name, s.fields});
  }
  for (const lower::AliasDecl &a : ast.aliases) {
    out.aliases.push_back(sema::AliasSource{a.name, a.target});
  }
  return out;
}

} // namespace codegen
} // namespace simplexc
