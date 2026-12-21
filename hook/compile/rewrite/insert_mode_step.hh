/* insert_mode_step.hh - clone `mode_run` into `mode_step` so single-step and post-pause
 * ticks still write the UI/line-value stores that name-based DCE passes remove.
 *
 * The clone goes at EOF (existing line numbers stay put) and drops the outer loop's
 * `get_command(ctl_command_id) == last_command_id &&` guard, otherwise it never runs
 * while paused.
 */
#pragma once

#include "pass.hh"

namespace tc::rewrite {

class InsertModeStep final : public Pass {
public:
  std::string_view name() const override { return "insert_mode_step"; }
  bool run(std::string &text, const Log &log) const override;
};

} // namespace tc::rewrite