/* sema/test/hir_dump.hh - stable one-line-per-node text dump of HIR (tests only, not on the
 * product path). Fixed field order, nested indent, no pointers, addresses or capacities, so the
 * same tree always dumps to the same bytes and goldens can be diffed byte-exact. */
#pragma once

#include <string>

#include "../hir.hh"

namespace simplexc {
namespace sema {

/* Whole-tree text form: one node per line, trailing newline. Field shape: see `hir_dump.cc`. */
std::string dump(const Hir &hir);

} // namespace sema
} // namespace simplexc
