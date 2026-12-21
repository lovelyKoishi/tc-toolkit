/* opt/pass_manager.cc - the single source of the pass list and its order; the
 * contract is in pass_manager.hh. Switches are not the manager's business (each pass
 * reads config in `run`), but the pipeline shape (how many rounds) is part of the
 * list, so it lives here. */
#include "pass_manager.hh"

#include <cstdlib>
#include <memory>
#include <string>
#include <string_view>
#include <vector>

#include "cast_fold.hh"
#include "cond_expand.hh"
#include "cond_fold.hh"
#include "cond_merge.hh"
#include "cond_store_or.hh"
#include "config.hh"
#include "dump_source.hh"
#include "hot_cycle.hh"
#include "lazy_code_motion.hh"
#include "state_var.hh"

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

/* Per-round LCM event names: `LazyCodeMotionPass` takes a `const char*`, one entry
 * per round, so the count is the round limit. */
constexpr long kMaxRounds = 8;
const char *const kRoundLcmEvents[kMaxRounds] = {
    "lcmr2", "lcmr3", "lcmr4", "lcmr5", "lcmr6", "lcmr7", "lcmr8", "lcmr9"};

/* `[opt] lcm_expand_rounds`: rounds of selective expansion (0 = expand everything at
 * once). Defaults to 3; a bad parse falls back to it, negatives clamp to 0 and values
 * beyond the event-name count clamp to that count. */
long expand_rounds_from_config() {
  const std::string_view s =
      tc::config::Config::instance().get_string("opt", "lcm_expand_rounds");
  long v = 3;
  if (!s.empty()) {
    const std::string tmp(s);
    char *end = nullptr;
    const long parsed = std::strtol(tmp.c_str(), &end, 10);
    if (end != nullptr && *end == '\0')
      v = parsed;
  }
  if (v < 0)
    v = 0;
  if (v > kMaxRounds)
    v = kMaxRounds;
  return v;
}

} // namespace

HirPassStats PassManager::run(Hir &hir) { return run(hir, PassContext{}); }

HirPassStats PassManager::run(Hir &hir, const PassContext &ctx) {
  /* Pass list and order; the next HIR rewrite pass goes here. Callers must not
   * assemble their own list: CLI, checks and product share this one pipeline, and
   * config is the only channel that changes its behaviour.
   *
   *   cast_fold -> STV -> lcm -> [expand_round -> lcm] x N -> expand_full -> lcm2
   *       -> condfold -> condmerge -> lcmpost -> cast_fold -> cond_store_or
   *       -> hot_cycle -> dump(post)
   *
   * State slot promotion runs first, replacing `load/store(#SIMULATION_STATE + N)` with
   * variables so LCM no longer sees memory accesses. lcm1 sinks a whole `Cond` as a
   * pure candidate into the outer guard; then expansion and sinking alternate, since a
   * round only expands the ternaries no other ternary consumes (see cond_expand.cc)
   * and the LCM in between can still sink them - once a `Cond` is control flow, LCM
   * cannot move it. `expand_full` handles the rest, and if/else pairs that sank
   * nothing fold back into ternaries.
   */
  std::vector<std::unique_ptr<HirPass>> list;
  /* Cast folding goes first: generator output is full of `(U32 vidN)` chains whose
   * same-type layers are pure no-ops (codegen emits an identity mask). Folding them up
   * front means STV, LCM and expansion see fewer nodes (LCM rebuilds its tables every
   * round), and `expr_ops` is not inflated by no-ops. The copy at the tail stays in
   * case a later pass creates nested casts. */
  list.push_back(std::make_unique<CastFoldPass>());
  list.push_back(std::make_unique<StateVarPass>());
  list.push_back(std::make_unique<LazyCodeMotionPass>("lcm"));
  const long rounds = expand_rounds_from_config();
  for (long i = 0; i < rounds; ++i) {
    list.push_back(
        std::make_unique<CondExpandPass>(CondExpandPass::Mode::Round, "cond"));
    list.push_back(std::make_unique<LazyCodeMotionPass>(kRoundLcmEvents[i]));
  }
  list.push_back(
      std::make_unique<CondExpandPass>(CondExpandPass::Mode::Full, "condfull"));
  list.push_back(std::make_unique<LazyCodeMotionPass>("lcm2"));
  list.push_back(std::make_unique<CondFoldPass>());
  /* Same-condition if merging must follow the last LCM: only then has sinking pulled
   * the chains into the arms, making the two ifs adjacent. */
  list.push_back(std::make_unique<CondMergePass>());
  /* condfold and condmerge changed the tree, so the earlier LCMs' fixpoint is stale.
   * Measured offline: sinking before condfold gives sunk=0, after it sunk=35, because
   * condfold turns `var x;` plus if (neither an LCM candidate) into `var x = Cond`, a
   * pure candidate whose chain_ops carries downstream candidates over the threshold.
   * Hence `lcmpost`: corrective sinking after fold and merge. */
  list.push_back(std::make_unique<LazyCodeMotionPass>("lcmpost", "lcm_post"));
  list.push_back(std::make_unique<CastFoldPass>());
  list.push_back(std::make_unique<CondStoreOrPass>());
  /* The mark must follow every rewrite and precede the dump: earlier passes create or
   * move nodes and the annotation would not reach codegen. */
  list.push_back(std::make_unique<HotCyclePass>());
  list.push_back(std::make_unique<DumpSourcePass>("post", ctx));

  HirPassStats out;
  for (const auto &p : list) {
    diag::PassStats st;
    const bool changed = p->run(hir, &st);
    /* "Changed nothing but has something to say" is reported too: state slot promotion
     * reports `slots=0`, LCM reports `skipped_cheap>0`, otherwise the log cannot show
     * it ran or why nothing moved. A pass with no change and no kv entry is omitted. */
    if (!changed && st.kv.empty())
      continue;
    out.changed = out.changed || changed;
    out.runs.push_back(diag::PassRun{p->name(), std::move(st)});
  }
  return out;
}

} // namespace opt
} // namespace simplexc
