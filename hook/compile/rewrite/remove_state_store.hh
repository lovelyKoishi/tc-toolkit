/* remove_state_store.hh - blank "orphan" `#SIMULATION_STATE + const` stores inside mode_run.
 *
 * Scope: the per-tick main loop of mode_run (the `while cycle < burst_target_cycle` body,
 * located via source_parse::find_cycle_loop). A slot stored in that range but never loaded in
 * it is dropped; code outside the loop is out of scope. Stores in a `com_input_event` segment
 * are exempt: their consumers live outside the function and are invisible to this scan.
 * Indexed accesses (`+ N + Int(...)`) are skipped, and slots read within the loop are kept.
 *
 * Rewrites blank the line in place (keeping \r\n), so length and line numbers are stable and
 * the caller's original text is untouched.
 */
#pragma once

#include "pass.hh"

namespace tc::rewrite {

class RemoveStateStore final : public Pass {
public:
  std::string_view name() const override { return "remove_state_store"; }
  bool run(std::string &text, const Log &log) const override;
};

} // namespace tc::rewrite