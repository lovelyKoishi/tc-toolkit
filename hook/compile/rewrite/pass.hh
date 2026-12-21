/* pass.hh - one .si source rewrite pass (cross-platform C++).
 *
 * A pass gets a writable source copy, checks its own switch, rewrites in place
 * (equal length preserves line numbers) or rebuilds the text, and logs its own
 * counters. Constraints:
 *   - no opt.ini reads, platform APIs, or spawning; read switches via Config;
 *   - on mismatch leave the text untouched and return false;
 *   - never mutate the caller's original text (PassManager passes a copy).
 */
#pragma once

#include <string>
#include <string_view>

namespace tc {

class Log;

} // namespace tc

namespace tc::rewrite {

class Pass {
public:
  virtual ~Pass() = default;

  /* Stable identifier: selftest case name and future per-pass opt.ini key. */
  virtual std::string_view name() const = 0;

  /* Rewrites text; returns true if changed. PassManager derives bytes from the
   * length delta; the pass logs its own counters. */
  virtual bool run(std::string &text, const Log &log) const = 0;
};

} // namespace tc::rewrite
