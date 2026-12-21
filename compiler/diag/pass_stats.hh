/* diag/pass_stats.hh - stats receipt for one pass (shared by HIR and codegen).
 *
 * A pass only fills kv (ASCII key/value) and does not print; pipeline.cc formats one
 * line per pass name into ctx.log, so core needs no pass-specific fields.
 */
#pragma once

#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace diag {

struct PassStats {
  std::vector<std::pair<std::string, std::string>> kv;
};

struct PassRun {
  std::string name; /* event name in hook.log */
  PassStats stats;
};

} // namespace diag
} // namespace simplexc
