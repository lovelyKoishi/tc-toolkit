/* simplexc.cc - our backend (one source for both platforms): call the compiler
 * core and fill `backend_run`. Failures go to `ctx`, read by the shell via
 * `ctx.kind()` / `ctx.err()`.
 *
 * Product invariants: the buffer is malloc'd by the core with header word bit62
 * set, so the game never frees it through the Nim allocator; `blob_len` includes
 * the 8-byte header and `blob_len + 8` bytes are allocated; `g_ours_prev` holds
 * the previous product until the next compile releases it.
 */
#include "backend.hh"
#include "simplexc_core.hh" /* core C++ boundary (not pulled in by backend.hh) */

#include <cstddef>
#include <optional>
#include <string_view>
#include <utility>

namespace {

/* Last product handed to the game (bit62 set, so the game does not free it);
 * released when the next compile starts. */
simplexc::Product g_ours_prev;

} // namespace

/* Failures land in ctx (kind + err both set); on success the triple goes into r.
 * This path uses the decoded `src` and only passes the raw triple through. */
bool backend_simplexc_run(void *raw_out, void *raw_src, int raw_flags,
                          std::string_view src, simplexc::CompileContext &ctx,
                          backend_run &r) {
  (void)raw_out; /* the game Result is written by the shell from r */
  (void)raw_src; /* the raw NimStr is unused */
  (void)raw_flags;

  g_ours_prev = simplexc::Product{}; /* the previous product is released here */
  if (src.empty()) {
    ctx.set_err("no source to compile (src missing or empty)");
    /* kind already defaults to Internal; set both failure fields together. */
    ctx.set_kind(simplexc::CompileKind::Internal);
    return false;
  }

  std::optional<simplexc::Product> got = simplexc::compile(src, ctx);
  if (!got)
    return false; /* kind / err were already written by the core */

  /* The core validated its own result; check again so no invalid shape reaches
     the game. Testing `entry > len - 8` instead of `entry + 8 > len` avoids signed
     overflow (UB) when entry is near LLONG_MAX: this check distrusts the core's
     numbers, so it must not be UB itself. */
  if (got->data() == nullptr || got->len < 16 ||
      got->len > (std::size_t)(64LL << 20) || (long long)got->entry < 0 ||
      (long long)got->entry > (long long)got->len - 8) {
    ctx.set_err("product shape invalid: len=%llu entry=%llu",
                (unsigned long long)got->len, (unsigned long long)got->entry);
    ctx.set_kind(simplexc::CompileKind::Internal);
    return false; /* `got` leaves scope and frees the buffer */
  }

  g_ours_prev = std::move(*got);
  r.blob = g_ours_prev.data();
  r.blob_len = (long long)g_ours_prev.len;
  r.entry = (long long)g_ours_prev.entry;
  r.ret = nullptr; /* always NULL on this path (the game ignores the value) */
  r.attempted = 1;
  return true;
}
