/* opt/cast_fold.hh - collapse nested same-type Cast nodes, keeping the innermost.
 *
 * `Cast{ty=T, kid.ty=T}` is a no-op in the language layer but codegen lowers it to
 * `mask_T(e)`, so the innermost layer stays: `U1(U1(U1(x)))` becomes `U1(x)` by
 * mask idempotence `mask_T(mask_T(x)) == mask_T(x)`. That holds whether or not `x`
 * is normalized, so it also covers Div/Rem (codegen does not truncate) and extern
 * return values (not masked), which keep this single mask point.
 * Only structurally identical types fold: Int by bits/sign/bool, Enum and Struct
 * by name and layout, Array recursively; `Ptr` vs `U64`, `Enum` vs `U8` and
 * `Bool` vs `U1` differ and stay as they are.
 */
#pragma once

#include "pass_manager.hh"

namespace simplexc {
namespace opt {
using namespace sema;

class CastFoldPass : public HirPass {
public:
  const char *name() const override { return "cast_fold"; }

  /* Returns true if changed; writes `folded=<layers removed>` to stats when non-zero. */
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
