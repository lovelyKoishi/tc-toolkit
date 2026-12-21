/* switch_assign.hh - turn the switch accumulator `vidN |= E` into `vidN = E` and blank the
 * matching `and_field_idN` declaration and `&=` lines.
 *
 * Safe for the generator's shape: the circuit is validated before codegen, so at most one
 * switch driver is active per wire and `0 | v` equals `v`; the compiler cannot prove that
 * invariant, so it is encoded here.
 *
 * Strict scope (leave the text untouched on any mismatch): only inside `def mode_run(`; only
 * vids whose drivers are all `com_switch_bit` / `com_switch_word` (single-driver vids are
 * skipped); each `|=` follows an `if <cond> {` line and is followed by the same-suffix,
 * same-expression `and_field_idN &= E`; the vid has exactly one `var vidN = U* 0` and no plain
 * assignment; `and_field_idN` occurs nowhere else, which also proves remove_halt_check ran.
 *
 * Rewrites keep `|=` -> `= ` the same length, and blanked lines keep \r\n, so columns and
 * line numbers stay put. Logs `dce switch=<vids> or=<remaining-or lines>`. Must run after
 * remove_halt_check.
 */
#pragma once

#include "pass.hh"

namespace tc::rewrite {

class SwitchAssign final : public Pass {
public:
  std::string_view name() const override { return "switch_assign"; }
  bool run(std::string &text, const Log &log) const override;
};

} // namespace tc::rewrite