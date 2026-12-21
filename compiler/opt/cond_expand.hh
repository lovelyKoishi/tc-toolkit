/* cond_expand.hh - expand a statement-rhs `Cond` (ternary) into `if/else`.
 *
 * One layer, single pass: freshly created arms are not revisited and `Cond` in
 * conditions, arguments or loop conditions is left alone (those need evaluation
 * order linearization first). The generator's mux shape is
 *   var x = c ? a : b  ->  var x; if c { x = a } else { x = b }
 *   x = c ? a : b      ->  if c { x = a } else { x = b }  (x declared outside)
 *
 * Expansion is a pure shape rewrite with no profit check; LCM decides that with
 * full information when sinking. Only correctness guards apply: rhs must be a
 * `Cond`, an `Assign` lhs must be a plain Local/Global, and self-referencing
 * `var x = c ? x : ...` is not expanded.
 *
 * Modes, chosen by the pipeline: `Round` expands only the ternaries no other
 * ternary consumes, leaving the sinking chance to the LCM in between; `Full`
 * expands everything as the tail fallback. `Round` only changes the order. Scope
 * matches LCM: the default opt func, and only the cycle loop body when one is
 * recognized. Switches on `[opt] lcm`.
 */
#pragma once

#include "../sema/hir.hh"
#include "pass_manager.hh" /* HirPass / diag::PassStats */

namespace simplexc {
namespace opt {
using namespace sema;

/* `var x = ...` expands to an uninitialized declaration; both arms assign and all
 * uses come after the if, so no undefined value is read. */
class CondExpandPass : public HirPass {
public:
  enum class Mode {
    Round, /* expand only the ternaries selected this round */
    Full,  /* expand all of them */
  };

  /* `event` is the hook.log event column; a static literal, since diag::PassRun
   * stores the pointer. */
  explicit CondExpandPass(Mode mode = Mode::Full, const char *event = "cond")
      : mode_(mode), event_(event) {}

  const char *name() const override { return event_; }
  bool run(Hir &hir, diag::PassStats *stats) override;

private:
  Mode mode_;
  const char *event_;
};

} // namespace opt
} // namespace simplexc
