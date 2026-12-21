/* inline_hook.hh - generic inline hook mechanism (Windows x64).
 *
 * Second target kind on the same trampoline machinery as imgui_hook_win.cc:
 * any function entry, with the callback receiving the target's rcx/rdx (used to
 * reach a game object pointer from a heartbeat-style function).
 * Kept a separate header so panel features do not pull in ImGui drawing; the
 * implementation stays in imgui_hook_win.cc to avoid a second copy of the
 * decoder, trampoline allocation and suspend protocol.
 * Non-Windows builds get no-op inline stubs so shared code still compiles.
 */
#ifndef TC_INLINE_HOOK_H
#define TC_INLINE_HOOK_H

/* Receives the target's rcx/rdx unchanged. Runs on the target's thread, so it
 * must be fast and non-blocking; on return the trampoline restores all volatile
 * registers and flags, then runs the moved prologue. */
typedef void (*tc_inline_cb)(void *arg0, void *arg1);

#if defined(_WIN32)

/* Installs a 13-byte detour (mov r11, tramp; jmp r11) at target. The prologue
 * must decode with the existing decoder, cover at least 13 bytes and end on an
 * instruction boundary; otherwise returns 0 without writing anything.
 * Idempotent: returns 1 if already installed. */
int tc_inline_hook_install_at(void *target, tc_inline_cb cb);

/* Restores the original prologue bytes and frees the trampoline. Returns 1 on success. */
int tc_inline_hook_uninstall_at(void);

/* Whether the hook is currently installed. */
int tc_inline_hook_installed_at(void);

#else

static inline int tc_inline_hook_install_at(void *target, tc_inline_cb cb) {
  (void)target;
  (void)cb;
  return 0;
}
static inline int tc_inline_hook_uninstall_at(void) { return 0; }
static inline int tc_inline_hook_installed_at(void) { return 0; }

#endif

#endif /* TC_INLINE_HOOK_H */
