/* embedded_objs_mac.hh - embedded object files for the macOS dylib shell.
 * Definitions are generated into build/<preset>/shell/embedded_objs_mac.cc.
 */
#pragma once

#include <cstddef>

namespace simplexc {
namespace shell {

extern const unsigned char kEntryShimMacObj[];
extern const std::size_t kEntryShimMacObjSize;
extern const unsigned char kRtMinMacObj[];
extern const std::size_t kRtMinMacObjSize;
extern const unsigned char kRtSyscallMacObj[];
extern const std::size_t kRtSyscallMacObjSize;

} // namespace shell
} // namespace simplexc
