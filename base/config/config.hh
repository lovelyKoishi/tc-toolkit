/* config.hh - process-wide config: sole reader of opt.ini and env vars.
 *
 * Singleton; reads ini on first instance(), then serves from memory. No default
 * table: missing key means off / empty. Precedence: set > env > ini > empty.
 * Env names are TC_<SECTION>_<KEY>, built at runtime. Thread-safe.
 */
#pragma once

#include <cstddef>
#include <map>
#include <mutex>
#include <string>
#include <string_view>

namespace tc::config {

class Config {
public:
  /* Process singleton; resolves and loads ini on first call. */
  static Config &instance();

  /* Bool accessors. */
  bool get_bool(std::string_view section, std::string_view key) const;
  void set_bool(std::string_view section, std::string_view key, bool v);

  /* String accessor; missing key -> empty view.
   * Returned view is valid until the next reload() or set_string() on the key. */
  std::string_view get_string(std::string_view section,
                              std::string_view key) const;
  void set_string(std::string_view section, std::string_view key,
                  std::string_view v);

  /* Compiler switch: [core] compiler; on = ours, off = original; default off.
   * Compile failure is fatal; no fallback. */
  bool compiler_on() const;
  void set_compiler_on(bool v);

  /* Actual ini path (diagnostics only; keys go through get_*). */
  const std::string &ini_path() const noexcept;

  /* Reload ini; explicit set overrides are kept. */
  void reload();

private:
  Config();
  Config(const Config &) = delete;
  Config &operator=(const Config &) = delete;

  void resolve_ini_path();
  void load_ini();

  mutable std::mutex mu_;
  std::string path_;
  std::map<std::string, std::string, std::less<>> ini_; /* section.key -> raw */
  std::map<std::string, std::string, std::less<>> set_str_; /* explicit override */
  std::map<std::string, bool, std::less<>> set_bool_;
};

} // namespace tc::config
