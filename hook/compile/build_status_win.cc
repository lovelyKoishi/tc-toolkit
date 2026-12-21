/* build_status_win.cc - atomic lazy-compile status, Windows (contract in
 * build_status.hh). */
/* clang-format off */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
/* clang-format on */

#include "build_status.hh"

static volatile LONG g_state = TC_BUILD_IDLE;
static volatile ULONGLONG g_start_ms = 0;
static volatile LONG g_overlay_ready = 0;

/* Failure summary: single writer (compile thread) + single reader (render
   thread). The text is written first, then FAILED is published, so a reader
   that sees FAILED sees the complete text (InterlockedExchange is a full
   barrier). */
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

void tc_build_status_begin(void) {
  g_fail_text[0] = 0;            /* new run: drop the previous summary */
  g_start_ms = GetTickCount64(); /* write the start time before RUNNING */
  InterlockedExchange(&g_state, TC_BUILD_RUNNING);
}

void tc_build_status_success(void) {
  g_fail_text[0] = 0;
  InterlockedExchange(&g_state, TC_BUILD_IDLE);
}

/* Publishes FAILED only and leaves the summary alone: the lazy bridge calls
   this again after a callback failure, so the text the callback wrote must
   survive. */
void tc_build_status_fail(void) {
  InterlockedExchange(&g_state, TC_BUILD_FAILED);
}

/* Failure with a one-line summary (the immediate path's concrete error): the
   text is written first, then FAILED is published. */
void tc_build_status_fail_detail(const char *detail) {
  fail_text_set(detail);
  InterlockedExchange(&g_state, TC_BUILD_FAILED);
}

const char *tc_build_status_failure_text(void) { return g_fail_text; }

void tc_build_status_clear(void) {
  InterlockedExchange(&g_state, TC_BUILD_IDLE);
  g_fail_text[0] = 0;
}

tc_build_state tc_build_status_get(unsigned long long *elapsed_ms) {
  /* One InterlockedCompareExchange used as an atomic read (full barrier) so a
     torn state cannot be observed. */
  const tc_build_state st = (tc_build_state)InterlockedCompareExchange(
      &g_state, TC_BUILD_IDLE, TC_BUILD_IDLE);
  if (elapsed_ms) {
    if (st == TC_BUILD_RUNNING)
      *elapsed_ms = GetTickCount64() - g_start_ms;
    else
      *elapsed_ms = 0;
  }
  return st;
}

void tc_build_status_set_overlay(int ready) {
  InterlockedExchange(&g_overlay_ready, ready ? 1 : 0);
}

int tc_build_status_overlay_ready(void) { return (int)g_overlay_ready; }