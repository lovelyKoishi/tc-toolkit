/* source_gate.hh - pre-compile routing: only the sandbox circuit goes to our
 * compiler.
 *
 * Rules, with compiler = on and [core] sandbox_only = on:
 *   1. no `def mode_run(`                           -> ref  reason=no_mode_run
 *   2. mode_run's cycle loop matches the level shell -> ref  reason=level
 *   3. anything else                                -> ours reason=ok
 * With sandbox_only = off (the default) choose_backend ignores the source.
 *
 * Level-test shell (fixed shape emitted by the game generator):
 *   - the loop body's first statement is
 *     `if in_scope("get_input") { level_input = get_input(cycle+1) }`;
 *   - before the last `cycle += 1` there is
 *     `if in_scope("check_output") { ... check_output(...) ...
 *      handle_test_result(result) }`.
 * The switched variant has `in_scope("get_input_switched")` /
 * `in_scope("check_output_switched")` guards in the loop plus a non-empty
 * matching `def`.
 *
 * Judging is text structure only: no file IO, no logs, no platform APIs;
 * switches come from Config. The UI's "was the last job sent back to ref" flag
 * lives here too (single definition, compile thread writes, render thread reads,
 * std::atomic, no lock).
 */
#pragma once

#include <string_view>

namespace tc::source {

struct SourceFacts {
  bool has_mode_run = false;
  bool has_cycle_loop = false; /* mode_run contains a cycle loop */
  bool has_level_prologue =
      false; /* first loop statement is an in_scope("get_input") block */
  bool has_level_epilogue =
      false; /* an in_scope("check_output") block before cycle += 1 */
  bool has_switched_level =
      false; /* switched guards with non-empty providers */
};

SourceFacts inspect_source(std::string_view src);

/* Routing reason (ASCII, for logs/panel). */
struct GateDecision {
  bool use_ours = false;
  const char *reason = "no_mode_run";
};

GateDecision gate_source(std::string_view src);

struct BackendChoice {
  bool use_ours = false;    /* whether this job goes to our compiler */
  bool gated = false;       /* gate was active and sent this job back to ref */
  bool gate_active = false; /* compiler_on && sandbox_only */
  const char *reason = "off";
};

/* The single routing entry: reads [core] sandbox_only and decides from
 * compiler_on and the source. It writes no logs and no panel state - the shell
 * calls note_gate_decision() and logs where it actually compiles. */
BackendChoice choose_backend(std::string_view src, bool compiler_on);

/* UI state channel (written now, not yet read; the log window is the current
 * output): compile thread writes, render thread reads. */
void note_gate_decision(bool forced_ref);
bool last_gate_forced_ref();

} // namespace tc::source