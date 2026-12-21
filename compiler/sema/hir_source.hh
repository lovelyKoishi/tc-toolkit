/* sema/hir_source.hh - HIR text view shaped like Simplex source, for analysis
 * only: it does not round-trip back to HIR. `hir_dump.hh` is the stable
 * one-node-per-line form; this is the layout meant for humans.
 *
 * It cannot round-trip because the HIR is already desugared: generics are
 * monomorphized, casts explicit, constants folded, and enum member names, generic
 * source bodies, the `asm` arch header and extern library names are gone; an
 * initializer-less `VarDecl` is an HIR extension. Both views are read-only and off
 * the product path. */
#pragma once

#include <string>

#include "hir.hh"

namespace simplexc {
namespace sema {

struct SourceViewOptions {
  /* Analysis notes: instance keys, pool tables, sema-synthesized shapes, cast kinds. */
  bool annotate = true;
  /* Print `Call{Func}` as the plain def name (`HirFunc.name`) instead of its key. */
  bool use_def_names = false;
  /* Append `// L<line>` to statements, taken from `HNode.span`. */
  bool show_spans = false;
  /* Append `// ty=<type>` to `VarDecl` lines. */
  bool show_types = false;
};

/* Source-shaped text of the whole `Hir`, newline-terminated; the same tree always
 * yields the same bytes. */
std::string to_source(const Hir &hir,
                      const SourceViewOptions &opt = SourceViewOptions{});

} // namespace sema
} // namespace simplexc