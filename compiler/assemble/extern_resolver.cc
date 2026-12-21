/* extern_resolver.cc - shared three-step resolve skeleton (platform-independent).
 * Platform rules live in extern_resolver_{win,mac}.cc; keeping this out of the header
 * avoids per-platform #if wrappers and keeps the header platform-neutral.
 */
#include "assemble/extern_resolver.hh"

#include <cstdio>

namespace tc {

void ExternResolver::add(std::string_view name, uint64_t addr) {
  for (auto &e : host_) {
    if (e.first == name) {
      e.second = addr; /* last registration wins */
      return;
    }
  }
  host_.emplace_back(std::string(name), addr);
}

bool ExternResolver::resolve(std::string_view symbol, uint64_t &addr) {
  const std::string_view name = extern_detail::normalize(symbol);

  /* Host-reserved symbols first: no system module exports them. */
  for (const auto &e : host_) {
    if (e.first == name) {
      addr = e.second;
      if (verbose_)
        std::fprintf(stderr, "extern %.*s -> %#llx (self)\n",
                     static_cast<int>(symbol.size()), symbol.data(),
                     static_cast<unsigned long long>(addr));
      return true;
    }
  }

  std::string looked;
  if (extern_detail::lookup_system(name, addr, looked)) {
    if (verbose_)
      std::fprintf(stderr, "extern %.*s -> %#llx\n",
                   static_cast<int>(symbol.size()), symbol.data(),
                   static_cast<unsigned long long>(addr));
    return true;
  }

  /* Silent by default: the caller already reports the name via AsmResult::detail.
   * Verbose adds which modules were tried, the only way to tell a wrong name from an
   * unloaded module. */
  if (verbose_) {
    /* Print the original name (_foo / __imp_foo) so it matches the caller's
     * SymbolUndefined detail. */
    if (looked.empty())
      std::fprintf(stderr, "extern %.*s: unresolved\n",
                   static_cast<int>(symbol.size()), symbol.data());
    else
      std::fprintf(stderr, "extern %.*s: unresolved (tried %s)\n",
                   static_cast<int>(symbol.size()), symbol.data(),
                   looked.c_str());
  }
  return false;
}

} // namespace tc
