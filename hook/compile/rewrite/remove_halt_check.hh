/* remove_halt_check.hh - blank the 4-line switch conflict self-check that the generator emits
 * for every multi-input switch:
 *
 *     if vid513 > and_field_id513 {          // true only when inputs disagree
 *         halt()
 *     }
 *     let zid513 = vid513 >= and_field_id513 // unread boolean copy
 *
 * The condition is always false on a correct circuit but is recomputed every tick.
 *
 * Strict scope (leave the text untouched on any mismatch):
 *   - only inside `def mode_run(` up to the next column-0 `def`;
 *   - the 4 lines must be contiguous and name-consistent: same N in `vid<N>` /
 *     `and_field_id<N>` / `zid<N>`;
 *   - `zid<N>` must appear exactly once in the whole file, otherwise the block is kept.
 *
 * Known cost: a genuinely conflicting circuit no longer halts on that check and keeps running
 * with the merged switch value.
 *
 * Rewrites blank the lines in place (keeping \r\n), so length and line numbers are stable and
 * the caller's original text is untouched.
 */
#pragma once

#include "pass.hh"

namespace tc::rewrite {

class RemoveHaltCheck final : public Pass {
public:
  std::string_view name() const override { return "remove_halt_check"; }
  bool run(std::string &text, const Log &log) const override;
};

} // namespace tc::rewrite