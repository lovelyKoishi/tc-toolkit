/* cond_merge.hh - merge two adjacent else-less `if`s guarded by the same condition.
 *
 * The generator emits one guard per ALU output while several outputs share one enable
 * signal; once LCM sinks the chains into the arms they become adjacent, large-armed
 * and equally guarded. LLVM does not merge serial same-condition ifs (it only CSEs
 * the condition into one icmp), so this has to happen in HIR.
 *
 * Five conditions, all required: adjacent and else-less; structurally equal
 * conditions; condition side-effect free with no mutable read; `writes(A)` and `reads(c)` are disjoint; A before B in order. The fourth is easiest to drop and would
 * miscompile a circuit whose arm writes a global the condition reads.
 *
 * Runs at the pipeline tail (lcm2 -> condfold -> condmerge): sinking has already
 * pulled the chains into the arms, so the ifs are naturally adjacent and only one
 * O(arm) check remains. Switches on `[opt] lcm` to keep `lcm=0` as the old-behaviour
 * control group.
 */
#pragma once

#include "../sema/hir.hh"
#include "pass_manager.hh" /* HirPass / diag::PassStats */

namespace simplexc {
namespace opt {
using namespace sema;

class CondMergePass : public HirPass {
public:
  const char *name() const override { return "condmerge"; }
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
