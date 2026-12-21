/* pipeline.hh - platform-independent compile pipeline: source text -> object bytes.
 *
 * Does no IO, writes no logs, does not know hook.log: events go to
 * CompileContext::log. Platform assembly (COFF/Mach-O, entry shim, runtime)
 * lives in the platform wrappers.
 */
#pragma once

#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

namespace simplexc {

class CompileContext;

namespace pipeline {

/* Compile source (always prepends the build-time embedded stdlib prefix) into
 * target object bytes; format follows the native target (win=COFF, mac=Mach-O).
 * Success: non-empty module bytes. Failure: nullopt with both kind and err set
 * on ctx. Never throws. */
std::optional<std::vector<uint8_t>> compile_source(std::string_view src,
                                                   CompileContext &ctx);

} // namespace pipeline
} // namespace simplexc