/* pass_manager.hh - the only entry point the shell knows: `PassManager::instance().run`.
 *
 * The pass order lives in pass_manager.cc alone; each pass checks Config itself at its run
 * entry, so there is no shared enable table here.
 */
#pragma once

#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#include "pass.hh"

namespace tc {
class Log;
} // namespace tc

namespace tc::rewrite {

class PassManager {
public:
  static const PassManager &instance();

  /* Takes the source (never modified in place) and returns nullopt when nothing changed,
   * otherwise the rewritten text. Copies the input once up front, a few dozen to a few
   * thousand KB. */
  std::optional<std::string> run(std::string_view input, const Log &log) const;

private:
  PassManager();
  std::vector<std::unique_ptr<Pass>> passes_;
};

} // namespace tc::rewrite
