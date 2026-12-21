/* build_status.hh - process-wide "lazy compile in progress" state (no ImGui).
 *
 * The real compile runs on the game's JIT thread (lazy_bridge.c) while the
 * popup must be drawn in the render thread's ImGui frame; this state is all
 * they share. The JIT thread never calls ImGui (cross-thread ImGui breaks the
 * context) and the render thread never compiles.
 *
 * Fields are aligned LONG / ULONGLONG published with Interlocked: no lock, so
 * the render frame never blocks.
 */
#ifndef TC_BUILD_STATUS_H
#define TC_BUILD_STATUS_H

typedef enum {
  TC_BUILD_IDLE = 0,
  TC_BUILD_RUNNING = 1,
  TC_BUILD_FAILED = 2
} tc_build_state;

/* JIT thread: start/finish one real compile; success is called just before
 * jumping into the product. */
void tc_build_status_begin(void);
void tc_build_status_success(void);
/* Failure: the state stays for the UI until the user clicks OK
 * (tc_build_status_clear). */
void tc_build_status_fail(void);
/* Failure with a one-line summary (the immediate path's concrete error).
 * `detail` keeps only its first line and is truncated; NULL is equivalent to
 * tc_build_status_fail(). */
void tc_build_status_fail_detail(const char *detail);
void tc_build_status_clear(void);

/* Render thread: failure summary (static buffer, empty after clear, never
 * NULL). Only meaningful when tc_build_status_get() returned FAILED. */
const char *tc_build_status_failure_text(void);

/* Render thread: read the state; elapsed_ms is only meaningful while RUNNING
 * (may be NULL). */
tc_build_state tc_build_status_get(unsigned long long *elapsed_ms);

/* Whether the popup can really be drawn (toolbox/ImGui loaded and popup APIs
 * resolved). When 0 the lazy_bridge failure path falls back to MessageBox -
 * otherwise an in-game failure would give no feedback at all. */
void tc_build_status_set_overlay(int ready);
int tc_build_status_overlay_ready(void);

#endif /* TC_BUILD_STATUS_H */
