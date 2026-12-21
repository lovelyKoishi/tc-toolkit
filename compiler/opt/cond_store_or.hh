/* opt/cond_store_or.hh - turn a U1 conditional store into an OR.
 *
 *   if (S64(U1(c)) != S64 0) { v = U1(c) }   ->   v = v | U1(c)
 *
 * Exact, since a U1 value is normalized to 0/1: c = 0 leaves v unchanged (v | 0) and
 * c = 1 stores 1 (v | 1).
 * Rewrite only when all hold: the If has no else and its body is one `v = x`; `v` is
 * a U1 Local (not Bool); the condition is `x != 0` or `0 != x` with `x` structurally
 * equal to the assigned rhs; and `x` is a pure value (Const/Local/Global/Capture/
 * Unary/Binary/Cast only, no Call/load/Member/Index), because the original evaluates
 * `x` twice while the OR evaluates it once.
 */
#pragma once

#include "pass_manager.hh"

namespace simplexc {
namespace opt {
using namespace sema;

class CondStoreOrPass : public HirPass {
public:
  const char *name() const override { return "cond_store_or"; }

  /* Returns true if changed; writes `or_store=<rewrites>` to stats when non-zero. */
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
