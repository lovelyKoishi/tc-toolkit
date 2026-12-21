/* log_view.hh - log ring buffer and ImGui drawing of its content.
 *
 * imgui_hook (mechanism) calls a callback once per frame inside the game's ImGui
 * context; this layer owns the ring buffer and renders the lines.
 *
 * tc_log_push is the only entry: the shell wires it to the log tap, so the window
 * shows hook.log lines in real time. Window placement/visibility belongs to
 * toolbox_view; this layer only paints content into an already-Begun window.
 *
 * Threads: push from any thread, draw on the render thread. A lock-free handoff
 * (atomic per-slot sequence number + fixed-size line copy) keeps the writer off
 * any lock.
 */
#ifndef TC_LOG_VIEW_H
#define TC_LOG_VIEW_H

#include <stddef.h>

/* Max bytes per line including NUL; longer pushes are truncated to TC_LOG_LINE_MAX-1. */
#define TC_LOG_LINE_MAX 256

/* Ring capacity in lines; when full the oldest line is overwritten. */
#define TC_LOG_RING 512

/* Push one line (thread-safe). tc_log_pushf formats like snprintf. */
void tc_log_push(const char *line);
void tc_log_pushf(const char *fmt, ...);

/* Draw the log content inside the caller's already-Begun window (scroll child +
   font scaling). The caller owns position/size/visibility/flags. Returns early if
   the draw APIs were not resolved. */
void tc_log_draw_content(void);

/* Legacy convenience: Begin a log window with default placement (bottom-left,
   collapsible) for scenes without a toolbox. */
void tc_log_draw(void);

/* Draw switch: when off nothing is drawn, but the buffer still receives lines. */
void tc_log_set_enabled(int on);

/* Clear the buffer. */
void tc_log_clear(void);

#endif /* TC_LOG_VIEW_H */
