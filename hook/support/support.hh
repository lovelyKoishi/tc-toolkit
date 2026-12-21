/* support.hh - hook mechanism layer: module dir, real-impl loading, call ids,
 * captures, logging, sha256, cleanup; independent of compile logic. Platform
 * impls support_win.cc / support_mac.cc share this interface.
 * Hot path: log/tap callbacks must be fast, non-blocking, never throw; write
 * failures are silent and must not affect compilation. */
#pragma once

#include <cstddef>
#include <string>

namespace tc::support {} // namespace tc::support

/* Short alias: call sites write `support::log(...)`. */
namespace support = tc::support;

namespace tc::support {

/* Runtime directory table injected by init(); an empty field = that service is
 * off and its functions silently no-op. */
struct Paths {
  std::string dump_dir; /* captures (hook_src_NNN.si / hook_out_NNN.bin ...) */
  std::string log_dir;  /* hook.log */
};

/* Injects the table (deep copy); repeated calls overwrite. */
void init(const Paths &p);
/* Injected table; fields may be empty, callers must check (e.g. purge_captures). */
const Paths &paths();

/* This module's (dll/dylib, not the game exe) directory with a trailing
 * separator, resolved from an address inside this module (win
 * GetModuleHandleExA(FROM_ADDRESS) / mac dladdr), independent of host CWD.
 * Empty = unavailable. */
std::string module_dir();

/* Real impl (compile_real.dll / compile_real.dylib) lookup and loading.
 * The path must come from this module's own directory, not just the filename:
 * relative paths resolve against the host CWD and broke offline calls. The
 * stand-in sits next to this layer, so it works wherever deployed.
 * mac: the dlopen handle must stay alive (else the real impl unloads and later
 * rawDealloc breaks); the first name wins on purpose (one shell, one stand-in).
 * win: LoadLibraryA twice (own dir, then CWD fallback); duplicate loads are
 * harmless (+1 refcount). NULL on failure; Win32 last error stays for the
 * caller (126/193/127). */
void *load_real(const char *real_name);
/* Exported symbol from the handle; NULL if missing or bad args. */
void *module_symbol(void *handle, const char *name);
/* Combines the two above (used by the shell's `ensure_real`). */
inline void *real_symbol(const char *real_name, const char *name) {
  return module_symbol(load_real(real_name), name);
}

/* Call id: monotonic from 1, unique per process; hook_src_NNN.si,
 * hook_out_NNN.bin and the log line prefix share the same id. Thread-safe. */
long next_seq();

/* Restricts the current thread to P-cores (Windows hybrid only; no-op
 * elsewhere). Returns the remaining physical P-core count, 0 = untouched.
 * Idempotent. */
int pin_current_thread_to_pcores();

/* Writes bytes to `dump_dir/hook_<tag>_<seq><ext>` (creates the dir,
 * overwrites). 0 if n is out of range (<=0 or >64MB) or dump_dir is not set.
 * mac has no callers yet (mac captures use write_file/append_line) but keeps
 * the same contract. */
int dump(const char *tag, const char *ext, const void *p, long long n,
         long seq);

/* Writes `<dir>/<name>` whole (creates the dir). 0 = ok. */
int write_file(const char *dir, const char *name, const void *data, size_t len);
/* Whether `<dir>/<name>` exists (does not create the dir). 1 = missing/unreadable. */
int file_missing(const char *dir, const char *name);
/* Appends a line to `<dir>/<name>`, adding the newline. 0 = ok. */
int append_line(const char *dir, const char *name, const char *line);
/* Ensures `<dir>` exists (with parents). 0 = ok. IR dumps happen before
 * capture, when the dir may not exist yet, so writers need this first. */
int ensure_dir(const char *dir);

/* hook.log: `HH:MM:SS-<id>-<payload>` (<id> 3 digits) + CRLF; tabs in the
 * payload become spaces. Byte format is frozen: libs/hook_log.py parses it, so
 * change both together. Appends never overwrite; write failures never affect
 * the caller. log(seq, event, kv) wraps log_line, padding event to 4 columns
 * (left aligned `%-4s`; callers guarantee <=4 letters).
 * The id cannot be global: compile may run on a late JIT thread, so the C++
 * side passes a tc::Log value per run. */
using log_tap =
    void (*)(const char *line); /* panel tap: gets each line (CRLF stripped) */
void set_log_tap(log_tap tap);  /* NULL detaches; fast, no throw */
void log(long seq, const char *event, const char *kv);
void log_line(long seq, const char *payload);

/* Lowercase hex sha256 (`out` >= 65 bytes; win binds system CNG on demand, mac
 * uses CommonCrypto). On failure `out` is untouched (keeps the caller's "-"):
 * silent failure must not emit a plausible wrong fingerprint. Cross-checked
 * against Python hashlib, so both platforms use the standard implementation. */
void sha256_hex(const void *data, size_t len, char *out);

/* Cleanup at load time (shell calls it before the first compile; not in
 * DllMain). Ids restart at 1 per load, so stale files would collide with new
 * captures of the same id. Deletes only files in this directory, no subdirs.
 * Win FindFirstFile/DeleteFile is safe under the loader lock, but the timing
 * stays with the shell. */
void purge_captures(
    const char *dir); /* hook.log + .si/.bin/.tsv/.ll together */

} // namespace tc::support

namespace tc {

/* Log line writer carrying seq; compile may run on a late-bridge thread, so
 * the id travels with the instance. `line` is e.g. "dce halt=3". Write
 * failures are silent. */
class Log {
public:
  explicit Log(long seq) : seq_(seq) {}
  void write(std::string_view line) const {
    const std::string s(line);
    tc::support::log_line(seq_, s.c_str()); /* qualified: inside namespace tc */
  }

private:
  long seq_;
};

} // namespace tc
