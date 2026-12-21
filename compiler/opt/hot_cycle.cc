/* opt/hot_cycle.cc - see hot_cycle.hh. */
#include "hot_cycle.hh"

#include "config.hh"
#include "cycle_loop.hh"

namespace simplexc {
namespace opt {

bool HotCyclePass::run(Hir &hir, diag::PassStats *stats) {
  /* The annotation's only consumer is codegen's field dispatch (log key `fdp`); with
   * the switch off nothing happens, so `fdp=off` output stays byte-identical to the
   * old path and the self-test sees no change. */
  if (!tc::config::Config::instance().get_bool("opt", "fdp"))
    return false;
  bool marked = false;
  for (HirFunc &f : hir.funcs) {
    if (f.name != kOptFunc)
      continue;
    /* `cycle_loop.hh` is the single recognition rule (`while cycle <
     * burst_target_cycle`); do not add a local "While referencing cycle" rule here,
     * since the outer burst loop references it too and the two would drift. */
    if (HNode *loop = find_cycle_loop(f.body, hir)) {
      if (!loop->hot_cycle) {
        loop->hot_cycle = true;
        marked = true;
      }
    }
  }
  if (!marked)
    return false;
  if (stats != nullptr)
    stats->kv = {{"marked", "1"}};
  return true;
}

} // namespace opt
} // namespace simplexc
