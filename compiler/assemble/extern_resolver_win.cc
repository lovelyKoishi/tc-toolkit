/* extern_resolver_win.cc - win platform rules: name normalization + system module lookup.
 *
 * The DLL named in an extern declaration is neither validated nor embedded, and many
 * symbols live in other modules (_write and memcpy in CRT), so binding goes by name.
 * Order is fixed here: kernel32 -> ucrtbase -> msvcrt. kernel32 first keeps existing
 * resolutions stable; ucrtbase before msvcrt because modern CRT lives in ucrtbase while
 * msvcrt.dll is a legacy shim. Changing the order changes artifact bytes.
 *
 * GetModuleHandle only, no LoadLibrary: assembly must not load modules into the host. A
 * missing module is simply absent, so failure output lists every module tried with
 * missing ones marked "(not loaded)".
 */
#include "assemble/extern_resolver.hh"

/* clang-format off */
#include <windows.h>
/* clang-format on */

#include <string>

namespace tc::extern_detail {

/* mingw spells dllimport references as __imp_X: the assembler makes an 8-byte data slot,
 * and the name to look up is still X. Do not strip more: _write is the real CRT name. */
std::string_view normalize(std::string_view symbol) {
  constexpr std::string_view kImp = "__imp_";
  return symbol.rfind(kImp, 0) == 0 ? symbol.substr(kImp.size()) : symbol;
}

bool lookup_system(std::string_view name, uint64_t &addr, std::string &looked) {
  const std::string fn(name);
  looked.clear();
  for (const char *mod : {"kernel32.dll", "ucrtbase.dll", "msvcrt.dll"}) {
    std::string mod_name(mod);
    mod_name.resize(mod_name.size() -
                    4); /* drop ".dll": short names read better */
    if (!looked.empty())
      looked += ", ";
    const HMODULE h = ::GetModuleHandleA(mod);
    if (h == nullptr) {
      looked += mod_name + "(not loaded)";
      continue;
    }
    looked += mod_name;
    if (const FARPROC p = ::GetProcAddress(h, fn.c_str())) {
      addr = reinterpret_cast<uint64_t>(p);
      return true;
    }
  }
  return false;
}

} // namespace tc::extern_detail
