/* state_var.hh - state-slot promotion: `load/store(#SIMULATION_STATE + N)` in the
 * cycle loop becomes a local, initialized before the loop and written back once at
 * loop exit (the renderer reads memory every frame). Conservative: only
 * `opt.funcs`, only inside the cycle loop, only constant offsets (a dynamic index
 * drops the range it may touch), one type per offset, no-op when the region cannot
 * be located. Switch `[opt] gsa`, hook.log event `stv`.
 */
#pragma once

#include <string>
#include <vector>

#include "../sema/hir.hh"
#include "pass_manager.hh" /* HirPass / diag::PassStats */

namespace simplexc {
namespace opt {
using namespace sema;

struct StateVarOptions {
  /* Functions to process (exact `HirFunc::name` match; empty = none). */
  std::vector<std::string> funcs{"mode_run"};
  /* Appends a diagnostic line when non-null (`mode_run stv_slots=12;`). */
  std::string *report = nullptr;
  /* Writes the number of slots written back at loop exit. */
  long *writes = nullptr;
};

/* Returns the number of promoted slots (0 = no change); mutates `hir` in place. */
long promote_state_slots(Hir &hir, const StateVarOptions &opt);

/* HIR pass; the switch is read in `run` (`get_bool("opt","gsa")`). */
class StateVarPass : public HirPass {
public:
  const char *name() const override { return "stv"; }
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
