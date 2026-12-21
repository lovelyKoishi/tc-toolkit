/* toolbox_view.hh - in-game fixed toolbox panel (business layer, cross-platform).
 *
 * A row of toggles pinned to the viewport's bottom-right corner: logs (toggles the log
 * window right-aligned directly above it), compiler (ref/ours), lazy compile, and while
 * compiler = ours one toggle per optimization (DCE, GSA, LCM, FDP) plus MOD inject.
 * Draw order is mirrored so the visual order left to right is FDP, LCM, GSA, DCE,
 * MOD inject, compiler, lazy compile, logs (logs always rightmost). Every toggle is
 * process-global and requests one recompile; lazy compile is its own group and is
 * independent of the compiler choice.
 *
 * All toggle state lives in the tc::config::Config singleton, the only reader of the ini
 * and the only env entry point; this layer just calls get_bool to display and set_bool on
 * click. The shims call tc_toolbox_install() once on first compile()/NimMain; it is
 * idempotent.
 */
#ifndef TC_TOOLBOX_VIEW_H
#define TC_TOOLBOX_VIEW_H

/* Installs the ImGui frame hook, the log tap and this view's draw callback. Idempotent.
 *   win  target_module = "game_engine.dll", endframe_sym = "igEndFrame"
 *   mac  both args are ignored (the GOT hook locates the slot by VA); pass the same pair
 *        for interface symmetry.
 * Returns 1 = hook installed (overlay running), 0 = failed (game keeps running untouched).
 * Failures go to imgui_state.log via tc_imgui_diag, never to hook.log. */
int tc_toolbox_install(void);

#endif /* TC_TOOLBOX_VIEW_H */
