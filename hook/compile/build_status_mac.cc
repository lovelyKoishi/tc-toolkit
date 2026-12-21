/* build_status_mac.cc - atomic lazy-compile status, macOS (contract in
 * build_status.hh).
 *
 * Same function-by-function shape as the Windows version, different
 * primitives: C11 <stdatomic.h> store/load instead of InterlockedExchange and
 * InterlockedCompareExchange, clock_gettime(CLOCK_MONOTONIC) instead of
 * GetTickCount64. The header is plain C with no windows.h types, so both
 * implementations share it.
 */
#include <atomic>
#include <time.h>

#include "build_status.hh"

static std::atomic<int> g_state{TC_BUILD_IDLE};
static std::atomic<unsigned long long> g_start_ns{0};
static std::atomic<int> g_overlay_ready{0};

/* Failure summary: single writer (compile thread) + single reader (render
   thread). The text is written first, then FAILED is published, so a reader
   that sees FAILED sees the complete text (atomic_store defaults to seq_cst). */
static char g_fail_text[512];

/* Flatten to one line: newline/tab become space, overlong input truncated
   (the modal has room for one line only). */
static void fail_text_set(const char *detail) {
  size_t n = 0;
  while (detail != NULL && detail[n] != 0 && n + 1 < sizeof g_fail_text) {
    const char c = detail[n];
    g_fail_text[n] = (c == '\n' || c == '\r' || c == '\t') ? ' ' : c;
    ++n;
  }
  g_fail_text[n] = 0;
}

/* Monotonic clock in ns; not CLOCK_REALTIME, whose steps can make elapsed time
   negative. */
static unsigned long long now_ns(void) {
  struct timespec ts;
  if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0)
    return 0;
  return (unsigned long long)ts.tv_sec * 1000000000ull +
         (unsigned long long)ts.tv_nsec;
}

void tc_build_status_begin(void) {
  g_fail_text[0] = 0;         /* new run: drop the previous summary */
  g_start_ns.store(now_ns()); /* write the start time before RUNNING */
  g_state.store(TC_BUILD_RUNNING);
}

void tc_build_status_success(void) {
  g_fail_text[0] = 0;
  g_state.store(TC_BUILD_IDLE);
}

/* Publishes FAILED only and leaves the summary alone: the lazy bridge calls
   this again after a callback failure, so the text the callback wrote must
   survive. */
void tc_build_status_fail(void) { g_state.store(TC_BUILD_FAILED); }

/* Failure with a one-line summary (the immediate path's concrete error): the
   text is written first, then FAILED is published. */
void tc_build_status_fail_detail(const char *detail) {
  fail_text_set(detail);
  g_state.store(TC_BUILD_FAILED);
}

const char *tc_build_status_failure_text(void) { return g_fail_text; }

void tc_build_status_clear(void) {
  g_state.store(TC_BUILD_IDLE);
  g_fail_text[0] = 0;
}

tc_build_state tc_build_status_get(unsigned long long *elapsed_ms) {
  /* seq_cst load: same semantics as the InterlockedCompareExchange atomic read
     on Windows. */
  const tc_build_state st = (tc_build_state)g_state.load();
  if (elapsed_ms) {
    if (st == TC_BUILD_RUNNING) {
      *elapsed_ms = (now_ns() - g_start_ns.load()) / 1000000ull;
    } else {
      *elapsed_ms = 0;
    }
  }
  return st;
}

void tc_build_status_set_overlay(int ready) {
  g_overlay_ready.store(ready ? 1 : 0);
}

int tc_build_status_overlay_ready(void) { return (int)g_overlay_ready.load(); }