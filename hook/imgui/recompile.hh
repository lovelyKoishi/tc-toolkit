/* recompile.hh - panel button -> recompile on the game main thread (toolbox feature).
 *
 * Draw code only calls tc_recompile_request(); the call into the game's "circuit changed
 * -> recompile" entry must not live in the draw function, since its timing and thread
 * safety belong to the mechanism layer.
 *
 * One implementation per platform, same interface:
 *   Windows (recompile_win.cc): COFF symbols in the exe; an inline detour on
 *     render_component_snapshots captures board/snapshot from main's stack.
 *   macOS (recompile_mac.cc): __TEXT is not writable (arm64 W^X + adhoc signing), so the
 *     game code stays untouched and a frame backtrace derives board/snapshot from main.
 *
 * Semantics on both platforms: install is idempotent on first compile (0 = failure, the
 * game runs untouched); the button setter only sets pending; the draw callback consumes
 * pending at end of frame and issues one recompile on the same thread.
 */
#ifndef TC_RECOMPILE_H
#define TC_RECOMPILE_H

/* Installs everything the trigger needs (idempotent). 0 on failure: the game runs
 * untouched and no byte is written. */
int tc_recompile_install(void);

/* Called by the panel button (inside the render thread's ImGui draw callback): only sets
 * pending, never calls into the game directly. */
void tc_recompile_request(void);

/* Called at the end of every panel draw callback: consumes pending and issues one
 * recompile. Must be the main thread path that closes the frame, not the button click
 * itself (which happens before the ImGui frame is finished). */
void tc_recompile_frame(void);

#if !defined(_WIN32)
/* macOS: directory holding hook.log, given by the shell on first compile (without it the
 * line is only shown in the panel log view). A setter because path resolution is the
 * shell's business; this layer is only mechanism. */
void tc_recompile_set_log_dir(const char *dir);
#endif

#endif /* TC_RECOMPILE_H */
