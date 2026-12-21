/* lazy_code_motion.hh - conditional sinking (LCM guard sink): move a pure statement
 * whose only use is inside a same-block `if` arm into that arm, then re-analyze so
 * upstream address computations cascade in; `sink_into_guards` /
 * `GuardSinkOptions` keep the legacy guard-sink names.
 *
 * Conservative: only `opt.funcs`, only same-Block single-arm ifs, only pure values;
 * reads may not cross a store, a write to their inputs, or asm / break / return; a
 * global write needs every module read in that arm. Moved nodes keep diag::Span.
 * `min_sink_ops` gates only still-trivial arms (<= 1 statement) so O2 can still fold
 * the if into a select; non-trivial arms always sink so cascades are not cut off.
 */
#pragma once

#include <string>
#include <vector>

#include "../sema/hir.hh"
#include "cycle_loop.hh" /* kOptFunc: shared optimization scope function name */
#include "pass_manager.hh" /* HirPass / diag::PassStats */

namespace simplexc {
namespace opt {
using namespace sema;

/* Algorithm knobs only; switches are read in `LazyCodeMotionPass::run`. */
struct GuardSinkOptions {
  /* Functions to process (exact `HirFunc::name` match; empty = none). */
  std::vector<std::string> funcs{kOptFunc};
  /* Appends a diagnostic line when non-null (`mode_run sunk=2;`). */
  std::string *report = nullptr;
  /* Appends the chosen loop line when non-null; kept separate from `report` because
   * existing consumers only accept the `sunk=` shape. */
  std::string *loop_report = nullptr;
  /* Writes how many sunk statements read memory (answers "is this sink worth it"). */
  long *loads = nullptr;
  /* Profit gate: a still-trivial arm skips the group unless its ops reach this.
   * 0 = off; key `[opt] lcm_sink_min_ops`, read in `run`. */
  long min_sink_ops = 0;
  /* Writes how many candidates the gate dropped (approximate: re-judged each round). */
  long *cheap_skipped = nullptr;
};

/* Iterates to a fixpoint and returns the number of sunk statements (0 = no change);
 * mutates `hir` in place. Direct calls get single-pass diagnostics without reading
 * any switch; the product pipeline goes through `PassManager`. */
long sink_into_guards(Hir &hir, const GuardSinkOptions &opt);

/* HIR pass; the switch is read in `run` (`get_bool("opt","lcm")`: ini `[opt] lcm` /
 * env `TC_OPT_LCM` / explicit set). Callers needing another policy write config via
 * `set_bool` instead of passing options. `name()` is the hook.log event. */
class LazyCodeMotionPass : public HirPass {
public:
  /* `event` names the hook.log event and may vary per call site; it must outlive the
   * pass. A non-null `extra_switch` requires that config key to be true as well
   * (still read in `run`; missing key = off). */
  explicit LazyCodeMotionPass(const char *event = "lcm",
                              const char *extra_switch = nullptr)
      : event_(event), extra_switch_(extra_switch) {}

  const char *name() const override { return event_; }

  /* Returns false when the switch is off or nothing sank (`sunk == 0`) - for the
   * caller both mean "tree unchanged, nothing to report". Otherwise records
   * `("sunk","N")` in stats and returns true. */
  bool run(Hir &hir, diag::PassStats *stats) override;

private:
  const char *event_;
  const char *extra_switch_ = nullptr;
};

} // namespace opt
} // namespace simplexc
