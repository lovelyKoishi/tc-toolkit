/* base/config/paths.hh - module directory and dump directory (does not read opt.ini).
 *
 * Lives in base/config so hook shell, compiler core, and passes share one path source.
 * Separate from Config because dump_dir() must work inside DllMain (no ini IO under
 * the loader lock).
 *
 * Contract:
 *   - module_dir() returns this module's directory with a trailing separator.
 *   - dump_dir() defaults to module_dir() + "compile", no trailing separator.
 *   - set_dump_dir(dir) overrides it; empty string restores the default.
 */
#pragma once

#include <string>

namespace tc::config {

/* Directory of this module with trailing separator; empty on failure. */
std::string module_dir();

/* Diagnostics output directory; defaults to <module_dir>compile. */
std::string dump_dir();

/* Override dump directory (empty = default). Thread-safe; no ini access. */
void set_dump_dir(std::string dir);

} // namespace tc::config
