/* opt/hot_cycle.hh - mark the per-cycle loop of `mode_run` as hot.
 *
 * Annotation only, no shape change: codegen hangs `!annotation !{!"tc.hotcycle"}` on
 * the IR instructions of that subtree so field_dispatch can exclude non-hot code
 * inlined into the same function (typically the small fields of `mode_refresh`).
 */
#pragma once

#include "pass_manager.hh"

namespace simplexc {
namespace opt {
using namespace sema;

class HotCyclePass : public HirPass {
public:
  const char *name() const override { return "hot_cycle"; }

  /* Returns true when the flag was set; false if there is no `mode_run` or no While
   * referencing `cycle`. */
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
