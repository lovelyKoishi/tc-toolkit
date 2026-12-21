/* simplexc_core.hh - the only boundary between the compiler core and its callers.
 *
 * Exceptions never cross it: `compile()` catches everything and returns nullopt.
 * Callers build a `CompileContext` on the stack for one call: `id` is opaque and echoed
 * back to `log`; `dump` allows passes to write into `tc::config::dump_dir()`; `log`
 * receives events (null = silent); err/warn/kind are written by the compiler, and
 * `kind` is only meaningful when `compile()` returned nullopt.
 */
#pragma once

#include <cstddef>
#include <cstdlib>
#include <memory>
#include <optional>
#include <string>
#include <string_view>

namespace simplexc {

/* Error classification. The value set is frozen (already in logs and reports) and the
 * strings come from `kind_string()` only. Members are PascalCase like `AsmStatus`; the
 * type is not named `ErrKind` because the frontend already uses that name. */
enum class CompileKind : unsigned char {
  Internal,
  UserError,
  UnsupportedConstruct,
  BlobTooLarge,
  RelocUnsupported,
  SymbolUndefined,
};

inline constexpr std::string_view kind_string(CompileKind k) {
  /* The view points at a string literal, so `data()` is NUL-terminated and safe to pass
   * to printf-family `%s`. */
  switch (k) {
  case CompileKind::Internal:
    return "InternalError";
  case CompileKind::UserError:
    return "UserError";
  case CompileKind::UnsupportedConstruct:
    return "UnsupportedConstruct";
  case CompileKind::BlobTooLarge:
    return "BlobTooLarge";
  case CompileKind::RelocUnsupported:
    return "RelocUnsupported";
  case CompileKind::SymbolUndefined:
    return "SymbolUndefined";
  }
  return "InternalError";
}

/* malloc'ed product buffer owned by a unique_ptr; the game requires this shape:
 *   - `[8-byte header][machine code]`, with bit62 set in the header word so the game
 *     does not free it with its own allocator;
 *   - `len` = total length incl. header; `len + 8` is actually allocated because the
 *     game reads 8 bytes past the end;
 *   - `entry` = anchor relative to the start of machine code (buf.data() + 8).
 * Freeing needs no hook: the unique_ptr does it on scope exit. */
struct product_deleter {
  void operator()(void *p) const noexcept {
    if (p)
      std::free(p);
  }
};

struct Product {
  std::unique_ptr<void, product_deleter> buf;
  std::size_t len = 0;   /* total length incl. the 8-byte header */
  std::size_t entry = 0; /* anchor offset relative to the machine code start */

  void *data() const noexcept { return buf.get(); }
  explicit operator bool() const noexcept { return buf != nullptr; }
};

class CompileContext {
public:
  /* `event` / `kv` map to the hook.log columns (`"lcm"` / `"sunk=3"`): event is the
     * pass name, kv is assembled by the pipeline; the compiler never formats a line. */
  using LogFn = void (*)(const CompileContext &, const char *event,
                         const char *kv);

  void set_id(long long v) { id_ = v; }
  long long id() const { return id_; }

  /* Whether passes may write dumps into `tc::config::dump_dir()`: on in the product
   * hook, off for offline harness runs and selftests. */
  void set_dump(bool v) { dump_ = v; }
  bool dump() const { return dump_; }

  void set_log(LogFn fn) { log_ = fn; }
  void log(const char *event, const char *kv) const {
    if (log_ != nullptr)
      log_(*this, event, kv);
  }

  /* Failure diagnostic (overwrite). `fmt` is printf-style; pass `c_str()` for `%s`. */
  void set_err(const char *fmt, ...) __attribute__((format(printf, 2, 3)));

  /* Non-fatal notes: `set_warn` overwrites, `append_warn` accumulates with '; '. */
  void set_warn(std::string text);
  void append_warn(const std::string &note);

  /* Failure kind (overwrite), default Internal; only meaningful after `compile()`
     returns nullopt. */
  void set_kind(CompileKind k) noexcept { kind_ = k; }
  CompileKind kind() const noexcept { return kind_; }

  const std::string &err() const { return err_; }
  const std::string &warn() const { return warn_; }

  /* Reset between compilations when the same context is reused. */
  void clear() {
    err_.clear();
    warn_.clear();
    kind_ = CompileKind::Internal;
  }

private:
  long long id_ = 0;
  bool dump_ = false;
  LogFn log_ = nullptr;
  std::string err_, warn_;
  CompileKind kind_ = CompileKind::Internal;
};

/* Compile in-memory source (no disk IO); always prepends the build-time embedded
 * stdlib prefix.
 *
 * Success: `Product`, ownership moves with it; `ctx.warn()` may carry notes.
 * Failure: nullopt, with both `ctx.kind()` and `ctx.err()` always set.
 * Exceptions: anything thrown becomes nullopt with kind=Internal.
 */
std::optional<Product> compile(std::string_view src, CompileContext &ctx);

} // namespace simplexc
