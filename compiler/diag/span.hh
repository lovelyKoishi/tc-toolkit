/* compiler/diag/span.hh - source location (line-level; shared by AST, HIR, diagnostics). */
#pragma once

namespace simplexc {
namespace diag {

struct Span {
  int line = 0;
  int col =
      0; /* always 0: the frontend records lines only; use line >= 1 as "has span" */
};

} // namespace diag
} // namespace simplexc
