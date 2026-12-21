/* extern_resolver_mac.cc - mac platform rules: name normalization + dlsym.
 *
 * Normalization strips one leading underscore: Mach-O symbols carry it (assembler-added)
 * while dlsym wants the plain C name. Do not merge with win, which strips __imp_ and
 * keeps names like _write unchanged.
 *
 * A dlsym hit only proves the name exists, not the calling shape: e.g. _nanosleep and
 * _clock_gettime have different signatures from libc. Those need host-registered shims
 * via ExternResolver::add().
 */
#include "assemble/extern_resolver.hh"

#include <dlfcn.h>

#include <string>

namespace tc::extern_detail {

std::string_view normalize(std::string_view symbol) {
  return (!symbol.empty() && symbol.front() == '_') ? symbol.substr(1) : symbol;
}

bool lookup_system(std::string_view name, uint64_t &addr, std::string &looked) {
  (void)looked; /* not a per-module search, nothing to report */
  const std::string fn(name);
  void *p = dlsym(RTLD_DEFAULT, fn.c_str());
  if (p == nullptr)
    return false;
  addr = reinterpret_cast<uint64_t>(p);
  return true;
}

} // namespace tc::extern_detail
