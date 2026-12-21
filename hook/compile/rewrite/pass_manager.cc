/* pass_manager.cc - the construction order below is the pass order, defined only here.
 *
 * Ordering constraints:
 *   - insert_mode_step first: it clones the original mode_run, before any name-based
 *     rewrite, and later passes still find the clone under its own name;
 *   - remove_state_store before remove_halt_check, as in the previous call order;
 *   - switch_assign after remove_halt_check: it needs check/zid gone so that and_field has
 *     no readers and `|=` can become `=`;
 *   - insert_mods_mmio last, so the other passes see the original shapes.
 */
#include "pass_manager.hh"

#include <utility>

#include "insert_mode_step.hh"
#include "insert_mods_mmio.hh"
#include "remove_halt_check.hh"
#include "remove_state_store.hh"
#include "switch_assign.hh"

namespace tc::rewrite {

PassManager::PassManager() {
  /* Clones the unoptimized mode_run into mode_step and rewrites the root case run call;
   * must precede every name-based rewrite so the clone keeps the original shape. */
  passes_.push_back(std::make_unique<InsertModeStep>());
  passes_.push_back(std::make_unique<RemoveStateStore>());
  passes_.push_back(std::make_unique<RemoveHaltCheck>());
  /* Switch accumulators: multi-driven vid `|=` becomes `=`, and_field decls/`&=` are blanked.
   * Requires the previous pass to have removed check/zid. */
  passes_.push_back(std::make_unique<SwitchAssign>());
  /* Last: it wraps store statements, so the earlier passes still see the original shapes. */
  passes_.push_back(std::make_unique<InsertModsMmio>());
}

const PassManager &PassManager::instance() {
  static const PassManager instance;
  return instance;
}

std::optional<std::string> PassManager::run(std::string_view input,
                                            const Log &log) const {
  if (input.empty())
    return std::nullopt;

  std::string text(
      input); /* working copy; the caller's input is never written */
  bool changed = false;
  for (const std::unique_ptr<Pass> &p : passes_) {
    /* No short circuit: every pass runs (each checks its own switch); the return value only
       reports whether that pass changed anything. */
    changed |= p->run(text, log);
  }
  if (!changed)
    return std::nullopt;
  return std::optional<std::string>(std::move(text));
}

} // namespace tc::rewrite
