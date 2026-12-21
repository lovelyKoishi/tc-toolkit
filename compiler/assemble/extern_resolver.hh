/* extern_resolver.hh - assembly-time host symbol resolution: undefined symbols in the
 * artifact -> addresses in this process.
 *
 * Platform differences are confined behind this header: name normalization (win strips
 * __imp_, mac strips a leading _) and where to look (win queries kernel32 -> ucrtbase ->
 * msvcrt, mac uses dlsym(RTLD_DEFAULT)). Both are implemented in
 * extern_resolver_{win,mac}.cc; this header and extern_resolver.cc stay platform-neutral.
 *
 * Do not merge the normalize rules: ucrtbase really exports _write / _read, so stripping
 * a leading underscore on win would break them.
 *
 * Resolve order is fixed: 1) normalize, 2) host-registered symbols (registered via add();
 * they never exist in system modules), 3) system module lookup.
 *
 * A subclass may override resolve() entirely for a different strategy (e.g. deterministic
 * fake addresses for offline checks).
 */
#pragma once

#include <cstdint>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace tc {

class ExternResolver {
public:
  /* verbose: log successful lookups and, on failure, which modules were tried. Must be
   * off on the product path: the game's stderr goes to hook.log and one line per symbol
   * floods it. Only CLI and manual debugging turn it on. */
  explicit ExternResolver(bool verbose = false) : verbose_(verbose) {}
  virtual ~ExternResolver() = default;

  ExternResolver(const ExternResolver &) = delete;
  ExternResolver &operator=(const ExternResolver &) = delete;

  /* Register a host-reserved symbol by its normalized name (no __imp_ / leading _) so
   * the same registration works on both platforms. Must be called before assemble(); a
   * duplicate name overrides the earlier entry. */
  void add(std::string_view name, uint64_t addr);

  /* Resolve an undefined symbol. Returns false and leaves addr untouched on failure. */
  virtual bool resolve(std::string_view symbol, uint64_t &addr);

protected:
  bool verbose_ = false;

private:
  std::vector<std::pair<std::string, uint64_t>> host_;
};

namespace extern_detail {

/* Platform hooks (extern_resolver_{win,mac}.cc), used only by extern_resolver.cc. */

/* Artifact symbol name -> name to look up in host modules. */
std::string_view normalize(std::string_view symbol);

/* Query system modules; looked collects the modules tried for verbose failure output
 * (empty on mac, which does not search per module). */
bool lookup_system(std::string_view name, uint64_t &addr, std::string &looked);

} // namespace extern_detail

} // namespace tc
