/* imgui_hook.hh - draw our own ImGui window inside the game's frame (mechanism).
 *
 * Takes over the frame-end function of an already loaded module and calls a draw
 * callback before it. Windows (x64) hooks the real igEndFrame body with an inline
 * detour (resolved by name); macOS (arm64) patches the ImGui::EndFrame GOT slot
 * (file VA 0x2325c0). install/uninstall/set_draw behave the same on both sides.
 */
#ifndef TC_IMGUI_HOOK_H
#define TC_IMGUI_HOOK_H

#include <stddef.h>

/* Called once per frame before the hooked original runs, while the game's ImGui
 * context is already live (igNewFrame done): draw directly with igBegin/igEnd.
 * Must not throw. Never create a context or touch global window show state here,
 * that trips the game's ImGui `scale > 0.0f` assert. */
typedef void (*tc_imgui_draw_fn)(void);

/* Installs the hook; idempotent (returns 1 when already installed).
 * Returns 1 on success, 0 on failure - the process then keeps running untouched,
 * with no byte written.
 * Windows: 13-byte inline detour at the real igEndFrame body (`mov r11,tramp;
 *   jmp r11`), trampoline relocates the covered prologue, written under
 *   VirtualProtect + FlushInstructionCache with other threads suspended.
 * macOS: single-slot GOT patch, mprotect the __DATA_CONST page RW -> write -> R.
 * target_module / endframe_sym: resolved by name on Windows; ignored on macOS
 *   (fixed slot VA) and kept only for interface parity.
 * draw: per-frame callback, may be NULL (hook without drawing, for verifying the
 *   install itself).
 * Call from a normal business thread (first compile()), never under the loader
 * lock on Windows.
 */
int tc_imgui_hook_install(const char *target_module, const char *endframe_sym,
                          tc_imgui_draw_fn draw);

/* Removes the hook and restores the original frame-end (Windows: original
 * prologue bytes; macOS: the saved GOT value). Returns 1 on success; install can
 * be called again afterwards. */
int tc_imgui_hook_uninstall(void);

/* Whether the hook is currently installed. */
int tc_imgui_hook_installed(void);

/* Swaps the draw callback without reinstalling; NULL stops drawing but keeps the
 * hook. Windows rewrites the trampoline draw slot, macOS swaps g.draw (the GOT
 * slot always points at tc_imgui_endframe_hook). */
void tc_imgui_hook_set_draw(tc_imgui_draw_fn draw);

/* Log tap: the single entry for broadcasting one hook.log line to the log_view
 * ring buffer (the mechanism layer holds no buffering of its own).
 * Windows forwards from support::log after the line is written; the macOS shell
 * calls tc_ig_log_tap directly. Writers may be any thread, reads happen on the
 * render frame. tc_ig_log_tap drops the line when no tap is registered;
 * tc_ig_set_log_tap(NULL) detaches. */
void tc_ig_log_tap(const char *line);
void tc_ig_set_log_tap(void (*tap)(const char *line));

/* Cursor position in ImGui coordinates of the hooked host window (not pixels,
 * not screen coords). Returns 1 when valid and inside the client area; 0 when
 * unavailable, outside or unimplemented on the platform.
 * Reads the window system directly: io.MousePos goes stale once the game stops
 * feeding ImGui input, and the pointer-over-panel test is what regaining the
 * topmost layer depends on. */
int tc_imgui_cursor_pos(float *x, float *y);

#endif /* TC_IMGUI_HOOK_H */
