/* toolbox_view.cc - in-game fixed toolbox panel (business layer, cross-platform).
 *
 * One row of toggles pinned to the viewport's bottom-right corner, plus the log window
 * right-aligned directly above it. Each toggle writes the tc::config key it owns and asks
 * for one recompile; on/off shows as the button background (green/gray). Lazy compile is
 * its own group: it changes when compile() runs, not what it produces, and is independent
 * of the compiler choice. Draw order is mirrored so the rightmost button (logs) is drawn
 * last: FDP, LCM, GSA, DCE, compiler, lazy compile, logs.
 *
 * Layout constraints:
 *   - AutoFit; the window pos pivot is the right edge, so growth goes leftward. Never
 *     re-pin with SetWindowPos every frame: it fights the internal auto-fit and clips the
 *     top. Clamp back only on the frame the bottom edge overflows the viewport.
 *   - No igSameLine: cimgui exports both a no-arg and a (float,float) form, and calling the
 *     no-arg declaration lands in the parameterised one, leaving register garbage that
 *     overlaps buttons. Place buttons with igSetCursorPos in local coordinates.
 *   - igGetItemRectMax is screen space, so the natural width is
 *     ItemRectMax.x - (window x + local x0); subtracting the local x0 pushes the row
 *     off-screen once the window hugs the right edge.
 *   - The first frame reports no real window height; a static carries it to the next frame.
 *
 * Threading: draw runs on the render thread inside the igEndFrame hook; config fields are
 * plain ints read by compile threads, so a toggle may tear the one build in flight. No
 * locks - the panel must never stall a frame.
 */
#include <stdio.h>
#include <string.h>

#include <chrono> /* opt group auto-hide timing */

#include "config.hh" /* process-wide config (sole reader of the ini and env) */
#include "imgui_api.hh"
#include "imgui_hook.hh" /* tc_imgui_hook_install (mechanism) + mac tc_ig_set_log_tap */
#include "log_view.hh" /* tc_log_draw_content */
#include "mods_engine.hh" /* tc_mods_drain_log: drained each frame at the top of draw */
#include "toolbox_view.hh"
#include "ui_scale.hh" /* resolution adaptation (layout scale + font cap), same as log_view */

namespace cfg = tc::config;
/* Single config entry point: key names match the ini, state lives in the singleton. */
static cfg::Config &C() { return cfg::Config::instance(); }
#include "build_status.hh" /* lazy compile status: JIT thread writes, this frame reads */
#include "build_status_view.hh" /* centered compile modal */
#include "click_sound.hh" /* button click sound (same name on both platforms) */
#include "recompile.hh" /* click sets pending; the rebuild is issued at end of frame */
#if defined(_WIN32)
#include "support.hh" /* support::set_log_tap (win disk-log bypass tap) */
#else
#include "support.hh" /* support::append_line (mac disk log) */
#endif

/* Standard ImGui enums, hardcoded for ImGui 1.92 like log_view.cc (no game headers). */
/* Two flag sets: the toolbox window has no background at all (BgAlpha 0 plus NoBackground,
   so the frame edge is not read as a border); the log window keeps a translucent backdrop
   because text needs it. */
#define TB_WINFLAGS_TOOLBOX                                                    \
  (1 | 2 | 4 | 32 | 64 | 128 |                                                 \
   256) /* NoTitleBar|NoResize|NoMove|NoCollapse|AlwaysAutoResize|NoBackground|NoSavedSettings */
/* Log window: no AlwaysAutoResize(64) (fixed height TB_LOG_H with an inner scrolling child
   cannot blow up) and no NoBackground(128) (0.35 backdrop keeps text legible). */
#define TB_WINFLAGS_LOGS                                                       \
  (1 | 2 | 4 | 32 |                                                            \
   256) /* NoTitleBar|NoResize|NoMove|NoCollapse|NoSavedSettings */
#define TB_COND_ALWAYS 1 /* ImGuiCond_Always (write every frame) */

/* Appearance constants, all baseline pixel values for a 1080-high viewport: multiply by
 * ui_s (tc_ui_scale, 1.0 at 1080 and above) before use. Font size has its own cap
 * (tc_ui_cap_px, ui_scale.hh): the game font is 34px on mac and would blow the row up in a
 * 1352x816 window. The log window follows the toolbox width but is never narrower than
 * TB_LOG_W. TB_TOOLBOX_H is only the first-frame position guess, used until the real height
 * is available. */
#define TB_TOOLBOX_H                                                           \
  30.0f /* first-frame position guess (later frames use the cached height) */
#define TB_LOG_W 720.0f
#define TB_LOG_H 320.0f
#define TB_MARGIN                                                              \
  32.0f /* distance to the viewport right/bottom edges (same both sides) */
#define TB_GAP 6.0f /* gap between the log window bottom and the toolbox top */
#define TB_BUTTON_SPACING 16.0f /* spacing inside a group */
#define TB_GROUP_GAP                                                           \
  32.0f /* spacing between groups (logs | compiler group): grouping is what gives
                                        the main switch any hierarchy */
#define TB_BTN_PAD_X                                                           \
  32.0f /* extra horizontal padding per label side (1080 baseline) */
#define TB_TOGGLE_MIN_H                                                        \
  30.0f /* button height floor; actual height = max(this, font * 1.9) */

/* Toggle visuals: state colors, per-label width, rounded border. */
/* ImGuiCol values measured in this game: Button/Hovered/Active = 21/22/23 (see
   imgui_api.hh for the GetStyleColorName proof). */
#define TB_COL_BUTTON 21
#define TB_COL_BUTTON_HOVERED 22
#define TB_COL_BUTTON_ACTIVE 23
/* ImGuiStyleVar values (enum order unchanged from 1.68 to 1.92). This is the only
   version-dependent guess in the file: if the game logs "Called PushStyleVar() float
   variant but variable is not a float!", set TB_USE_FRAME_ROUNDING to 0 and everything
   else keeps working. */
#define TB_STYLEVAR_FRAME_ROUNDING 12
#define TB_STYLEVAR_FRAME_BORDER_SIZE 13
#define TB_USE_FRAME_ROUNDING 1

/* On/off palettes (dark, still legible over the game); alpha is built in, so the window
   alpha does not affect them. The whole background carries the state instead of a [+]/[-]
   glyph, so a glance at the color tells which toggles are on. */
static const tc_imvec4 TB_ON_BASE = {0.16f, 0.42f, 0.22f, 0.95f};
static const tc_imvec4 TB_ON_HOVER = {0.22f, 0.54f, 0.29f, 1.00f};
static const tc_imvec4 TB_ON_ACTIVE = {0.11f, 0.33f, 0.17f, 1.00f};
static const tc_imvec4 TB_OFF_BASE = {0.26f, 0.26f, 0.29f, 0.85f};
static const tc_imvec4 TB_OFF_HOVER = {0.34f, 0.34f, 0.37f, 1.00f};
static const tc_imvec4 TB_OFF_ACTIVE = {0.20f, 0.20f, 0.22f, 1.00f};

/* Log window visibility, written by the render thread. Panel-only state, so it stays out of
   g_tc_cfg: it is not compile behavior. */
static int g_logs_open = 0;

/* Each label's natural width is measured once and then used as an explicit size.x, so
 * buttons never affect each other when the compiler expands/collapses the opt group or the
 * log window opens. A label is first drawn with size.x = 0 (self-sizing) and cached once
 * measured; a font or scale change clears the cache. */
#define TB_WCACHE_MAX 12
typedef struct {
  char label[64];
  float w;
} tb_wcache;
static tb_wcache s_wcache[TB_WCACHE_MAX];
static int s_wcache_n;
static float s_wcache_btn_h = -1.0f;
static float s_wcache_pad = -1.0f;

static float tb_cache_get(const char *label, float btn_h, float pad) {
  if (btn_h != s_wcache_btn_h || pad != s_wcache_pad) {
    s_wcache_n = 0;
    s_wcache_btn_h = btn_h;
    s_wcache_pad = pad;
  }
  for (int i = 0; i < s_wcache_n && i < TB_WCACHE_MAX; ++i)
    if (strcmp(s_wcache[i].label, label) == 0)
      return s_wcache[i].w;
  return 0.0f;
}
static void tb_cache_put(const char *label, float w) {
  for (int i = 0; i < s_wcache_n && i < TB_WCACHE_MAX; ++i) {
    if (strcmp(s_wcache[i].label, label) == 0) {
      s_wcache[i].w = w;
      return;
    }
  }
  const int slot =
      (s_wcache_n < TB_WCACHE_MAX) ? s_wcache_n : (s_wcache_n % TB_WCACHE_MAX);
  snprintf(s_wcache[slot].label, sizeof s_wcache[slot].label, "%s", label);
  s_wcache[slot].w = w;
  ++s_wcache_n;
}

/* Config setters for the button callbacks; all go through the config singleton, the panel
   holds no config state of its own. */
typedef void (*tb_setter)(int on);
static void set_compiler(int on) {
  /* Two modes: ref / ours. There is no fallback mode - a failed build just fails. */
  C().set_compiler_on(on != 0);
  tc_recompile_request();
}
static void set_lcm(int on) {
  C().set_bool("opt", "lcm", on != 0);
  tc_recompile_request();
}
/* FDP = Field Dispatch Pass: finds regions of a hot per-tick loop where bits of one integer
 * drive a constant compare tree, duplicates them per bit range, pins the control bits to
 * constants and lets O2 fold the tree. */
static void set_field_dispatch(int on) {
  C().set_bool("opt", "fdp", on != 0);
  tc_recompile_request();
}
/* GSA = top-level scalar global mirroring (codegen): high-frequency globals such as
 * `var cycle` get a mirror in the root function. STV (state slot promotion, HIR pass
 * compiler/opt/state_var.cc) is folded into GSA: GSA on turns STV on, off turns it off, and
 * there is no separate button or config key. */
static void set_gsa(int on) {
  C().set_bool("opt", "gsa", on != 0);
  tc_recompile_request();
}
static void set_dce(int on) {
  C().set_bool("opt", "dce", on != 0);
  tc_recompile_request();
}
/* Lazy compile (own group, between compiler and logs): it changes when compile() runs, not
 * what it produces, so it is independent of the compiler toggle. Toggling it requests a
 * rebuild so the current circuit switches immediately; which compiler runs is still decided
 * by the compiler mode at that moment (log: `lazy mode=stub compiler=ref|ours`). */
static void set_lazy(int on) {
  C().set_bool("core", "lazy", on != 0);
  tc_recompile_request();
}

/* A toggle only sets pending; after the frame's ImGui content is fully drawn,
 * tc_recompile_frame() issues preorder_from_frontend(board, snapshot) on the same thread -
 * the game's own "circuit changed -> recompile" path. So a click takes effect immediately
 * without editing the circuit, without touching the undo stack, and without focus.
 *
 * Calling the game function directly does not work: compile_thread_start cannot be called
 * again (it spawns a second worker and trips a version assert), and preorder_from_frontend
 * needs the main thread plus a live board/snapshot. Issuing at the end of a main-thread
 * frame sidesteps both. */

/* Pushes one toggle's state colors (on = green, off = gray); returns the number of pushed
 * levels (0 = API unavailable, the caller draws anyway). All three colors must be pushed
 * together: replacing only Button makes hover/active jump back to the default gray-blue.
 * igPopStyleColor must be given a count - calling the no-arg form pops through the stack. */
static int tb_push_toggle(int on) {
  if (!tc_ig.igPushStyleColor_Vec4 || !tc_ig.igPopStyleColor)
    return 0;
  tc_ig.igPushStyleColor_Vec4(TB_COL_BUTTON, on ? TB_ON_BASE : TB_OFF_BASE);
  tc_ig.igPushStyleColor_Vec4(TB_COL_BUTTON_HOVERED,
                              on ? TB_ON_HOVER : TB_OFF_HOVER);
  tc_ig.igPushStyleColor_Vec4(TB_COL_BUTTON_ACTIVE,
                              on ? TB_ON_ACTIVE : TB_OFF_ACTIVE);
  return 3;
}
static void tb_pop_toggle(int n) {
  if (n > 0)
    tc_ig.igPopStyleColor(n);
}

/* Draws one toggle at (x, y) with its state colors and advances x.
 * p_cur_x     - in: top-left x, out: next button's x (gap already added)
 * out_rect    - optional, receives this button's rect max (diag)
 * out_natural - optional, receives the natural width measured this frame (fills the width
 *               cache while size.x is 0)
 * Returns 1 if clicked this frame. */
static int tb_toggle_button(const char *label, int on, float y, float *p_cur_x,
                            float win_x, tc_imvec2 size, float gap,
                            tc_imvec2 *out_rect, float *out_natural,
                            int *out_hovered = NULL) {
  tc_imvec2 r = {0.0f, 0.0f};
  const float x0 = *p_cur_x;
  const float screen_x0 = win_x + x0;
  float measured_w = 0.0f;
  tc_ig.igSetCursorPos((tc_imvec2){x0, y});
  const int pc = tb_push_toggle(on);
  const int clicked = tc_ig.igButton(label, size);
  if (out_hovered != NULL)
    *out_hovered = tc_ig.igIsItemHovered ? tc_ig.igIsItemHovered(0) : 0;
  if (clicked)
    tc_play_click(); /* missing wav or a failed playback is silent, no effect on input */
  tb_pop_toggle(pc);
  if (tc_ig.igGetItemRectMax) {
    tc_ig.igGetItemRectMax(&r);
    /* ItemRectMax is screen space, so subtract the item's top-left screen x
            (win_x + local x0); subtracting the local x0 adds win_x for free and pushes
            the next button off-screen once the window hugs the right edge. */
    measured_w = (r.x > screen_x0) ? (r.x - screen_x0) : 0.0f;
  }
  /* The next x stays in local coordinates: use the fixed width when present, else the
        width just measured (first-frame self-sizing), else fall back to gap only. */
  if (size.x > 0.0f)
    *p_cur_x = x0 + size.x + gap;
  else if (measured_w > 0.0f)
    *p_cur_x = x0 + measured_w + gap;
  else
    *p_cur_x = x0 + gap;
  if (out_rect)
    *out_rect = tc_ig.igGetItemRectMax ? r : (tc_imvec2){-1.0f, -1.0f};
  if (out_natural)
    *out_natural = measured_w;
  return clicked;
}

/* Opt group auto-hide master switch: 0 = disabled, the group stays visible while the
 * compiler is on. The implementation is kept intact; set it to 1 to restore the fade. */
#define TB_OPT_AUTOHIDE 0

/* Auto-hide state: the last moment someone looked at the group (steady clock, so system
 * time jumps do not matter). Interaction = the mouse hovering or clicking the compiler or
 * any opt button; the timer starts once interaction is lost.
 *
 * Alpha is state and approaches its target per frame instead of being derived from idle, so
 * the mouse returning mid-fade fades in instead of snapping to 1.0, which reads as a blink. */
static std::chrono::steady_clock::time_point g_opt_touch;
static std::chrono::steady_clock::time_point
    g_opt_prev; /* previous frame time (for dt) */
static int g_opt_init =
    0; /* first frame: set touch to already expired, so the group starts hidden */
static float g_opt_alpha = 0.0f;       /* current alpha (0 = hidden) */
static const double kOptHoldSec = 2.0; /* idle time before fading starts */
static const double kOptFadeSec = 0.3; /* fade in / fade out duration each */

/* Per-frame draw, called by the imgui_hook draw callback. */
static void tc_toolbox_draw(void) {
  /* Draining the mods log comes first: lines logged this frame are visible this frame in
     the panel and hook.log, and it still runs when the ImGui API table is incomplete (this
     function is about to return early) - otherwise mod lines would sit in the ring forever. */
  tc_mods_drain_log();

  if (!tc_ig.igBegin || !tc_ig.igEnd)
    return;

  tc_imvec2 vp_pos = {0.0f, 0.0f},
            vp_size = {0.0f, 0.0f}; /* init: -Werror maybe-uninitialized */
  const int have_vp = tc_ui_viewport(&vp_pos, &vp_size);

  /* Resolution adaptation (single source of truth: ui_scale.hh).
     * ui_s  - layout scale: viewport height / 1080, shrink only (1.0 at >= 1080, so Windows
     *         looks unchanged).
     * ui_fs - panel font: capped at 1.8% of the viewport height. The mac game font is 34px
     *         (4.1% of 816) and would eat 3/4 of the row width; when the font is already
     *         sane (16-20px on Windows) ui_fs == game_fs and no font scale is pushed. */
  const tc_imvec2 *const vp_p = have_vp ? &vp_size : NULL;
  const float ui_s = tc_ui_scale(vp_p);
  const float game_fs = tc_ig.igGetFontSize ? tc_ig.igGetFontSize() : 0.0f;
  const float ui_fs = tc_ui_cap_px(vp_p, game_fs, TC_UI_FONT_RATIO);
  /* Layout constants are all 1080 baselines, scaled by ui_s. */
  const float tb_margin = TB_MARGIN * ui_s;
  const float tb_gap = TB_GAP * ui_s;
  const float btn_spacing = TB_BUTTON_SPACING * ui_s;
  const float group_gap = TB_GROUP_GAP * ui_s;
  const float toggle_min_h = TB_TOGGLE_MIN_H * ui_s;

  /* Previous frame's real height (cross-frame static), used to pin the bottom edge before
     Begin; 0 on the first frame, where TB_TOOLBOX_H is the fallback. */
  static float tb_h_prev = 0.0f;

  /* Toolbox main window: bottom-right, fixed, no title bar. Pos is set before Begin with
     * pivot.x = 1 (pos is the right edge), so AutoFit growth goes leftward and the right edge
     * stays pinned; y uses the previous frame's real height, TB_TOOLBOX_H on the first frame.
     *
     * igSetNextWindowSizeConstraints is not used to cover the first frame: the mac cimgui
     * wrapper has an ABI bug that moves the caller's x0/x1 into the cb/ud slots and corrupts
     * NextWindowData.SizeCallback, which SIGBUSes on foundry load. The first-frame guess plus
     * the next frame's cached height heals the layout instead. */
  if (tc_ig.igSetNextWindowPos) {
    tc_imvec2 pos = {0.0f, 0.0f};
    tc_imvec2 pivot = {0.0f, 0.0f};
    if (have_vp) {
      const float h = (tb_h_prev > 1.0f) ? tb_h_prev : TB_TOOLBOX_H * ui_s;
      pos.x = vp_pos.x + vp_size.x -
              tb_margin; /* right edge on the viewport right */
      pos.y = vp_pos.y + vp_size.y - tb_margin -
              h;      /* bottom edge on the viewport bottom */
      pivot.x = 1.0f; /* anchor on the right edge */
    }
    tc_ig.igSetNextWindowPos(pos, TB_COND_ALWAYS, pivot);
  }
  /* Fully transparent window background (alpha 0) so only the button row floats over the
        game; the log window keeps a 0.35 backdrop because its text needs one. */
  if (tc_ig.igSetNextWindowBgAlpha)
    tc_ig.igSetNextWindowBgAlpha(0.0f);

  const int shown =
      tc_ig.igBegin("tc-compiler toolbox", NULL, TB_WINFLAGS_TOOLBOX);

  /* Window font scale for resolution adaptation; prefer whichever path actually works.
     *   1. igSetWindowFontScale(k) - the only export in this cimgui build that really changes
     *      the font. The module reports "1.92.6" but exports an older form: igPushFont only
     *      forwards the font pointer and nothing reads the float size argument, so
     *      PushFont(NULL, 12.6) leaves buttons at 45px. See imgui_api.hh.
     *   2. igPushFont(NULL, px) - only effective on a real 1.92+ two-arg implementation.
     * Both only shrink, and SetWindowFontScale is state rather than a stack: write 1.0
     * explicitly when the resolution goes back, or the previous factor lingers in the window.
     * The call is made every frame, including when the scale is 1.0. */
  float font_scale = 1.0f;
  if (game_fs > 0.0f && ui_fs > 0.0f)
    font_scale = ui_fs / game_fs;
  if (font_scale > 1.0f)
    font_scale = 1.0f;
  int font_pushed = 0;
  if (shown) {
    if (tc_ig.igSetWindowFontScale) {
      tc_ig.igSetWindowFontScale(font_scale);
    } else if (font_scale < 0.999f && tc_ig.igPushFont && tc_ig.igPopFont) {
      tc_ig.igPushFont(
          NULL,
          ui_fs); /* fallback for the two-arg form; a one-arg build no-ops */
      font_pushed = 1;
    }
  }

  /* Real rect (only valid after Begin), read-only: no per-frame SetWindowPos re-pin down
     * here, it fights the internal auto-fit and clips the top. The real height is written back
     * to the static for the next frame's pin; if the bottom edge overflows the viewport, clamp
     * once on that frame only. */
  tc_imvec2 tb_pos = {0.0f, 0.0f}, tb_size = {0.0f, 0.0f};
  if (shown && tc_ig.igGetWindowPos && tc_ig.igGetWindowSize) {
    tc_ig.igGetWindowSize(&tb_size);
    tc_ig.igGetWindowPos(&tb_pos);
    if (tb_size.y > 1.0f)
      tb_h_prev = tb_size.y;
    if (have_vp &&
        tb_pos.y + tb_size.y >
            vp_pos.y + vp_size.y - 1.0f) { /* bottom edge overflows */
      float want_y = vp_pos.y + vp_size.y - tb_margin - tb_size.y;
      if (want_y < vp_pos.y)
        want_y = vp_pos.y;
      if (tc_ig.igSetWindowPos_WindowPtr && tc_ig.igGetCurrentWindow)
        tc_ig.igSetWindowPos_WindowPtr(tc_ig.igGetCurrentWindow(),
                                       (tc_imvec2){tb_pos.x, want_y},
                                       TB_COND_ALWAYS);
      tb_pos.y = want_y;
    }
  }

  /* Raise in the display order only; do not grab focus - FocusWindow trips an engine assert
     (see imgui_api.hh). */
  if (shown && tc_ig.igBringWindowToDisplayFront && tc_ig.igGetCurrentWindow)
    tc_ig.igBringWindowToDisplayFront(tc_ig.igGetCurrentWindow());

  /* The row is laid out with SetCursorPos, never igSameLine (unstable signature, see the
     * header). The background carries on/off (green/gray) with the [+]/[-] prefix as a
     * redundant cue for color-blind or grayscale displays; row height follows the font so game
     * UI scaling never clips glyphs; each button uses its own label width, so opt buttons
     * coming and going never move the compiler or log buttons; logs get a wider group gap
     * because six evenly spaced buttons have no hierarchy.
     *
     * Style pops always pass a count - igPopStyleColor / igPopStyleVar take an int count in
     * cimgui, and the no-arg declaration pops through the stack. Push 3 colors, pop 3. */
  if (shown && tc_ig.igButton && tc_ig.igGetCursorPos && tc_ig.igSetCursorPos) {
    tc_imvec2 cursor = {0.0f, 0.0f};
    tc_ig.igGetCursorPos(&cursor);
    const float row_y =
        cursor.y; /* row y of the first button; later buttons pin back to it */
    float cur_x = cursor.x; /* first button x uses the default cursor x */
    const int have_rect = (tc_ig.igGetItemRectMax != NULL);
    tc_imvec2 first_max = {-1.0f, -1.0f}, last_max = {-1.0f, -1.0f};

    /* Row height = max(floor * ui_s, font size * 1.9); width is no longer uniform - every
           button passes size.x = 0 and is sized by its own label, so the compiler and log
           buttons keep their width and position when opt buttons come and go. */
    float btn_h = toggle_min_h;
    if (tc_ig.igGetFontSize) {
      const float want = tc_ig.igGetFontSize() * 1.9f;
      if (want > btn_h)
        btn_h = want;
    }
    const float btn_pad_x =
        TB_BTN_PAD_X * ui_s; /* extra horizontal padding per side */

    /* Rounded corners plus a 1px border, pushed once for the whole row so button edges stay
           clear over the game. */
    int sv = 0;
#if TB_USE_FRAME_ROUNDING
    /* Rounding scales with ui_s but keeps a 2px floor - bigger rounding on a short button
       stops reading as a button. */
    float rounding = 5.0f * ui_s;
    if (rounding < 2.0f)
      rounding = 2.0f;
    if (tc_ig.igPushStyleVar_Float && tc_ig.igPopStyleVar) {
      tc_ig.igPushStyleVar_Float(TB_STYLEVAR_FRAME_ROUNDING, rounding);
      tc_ig.igPushStyleVar_Float(TB_STYLEVAR_FRAME_BORDER_SIZE, 1.0f);
      sv = 2;
    }
#endif

    /* Mirrored visual order: logs stay rightmost, so drawing runs opt group first (FDP,
           LCM, GSA, DCE), then compiler, then lazy compile, then logs, which reads left to
           right as FDP, LCM, GSA, DCE, compiler, lazy compile, logs.
           The four opt items (absent unless compiler = ours):
             DCE - pre-compile source rewrites: orphaned state stores, the switch halt
                   self-check, and a pure switch's multi-driver |= collapsed into =.
             GSA - top-level scalar global mirroring (codegen): global scalars become allocas
                   in the root frame; STV (state slots in a cycle loop -> locals) is folded in.
             LCM - conditional sinking: computations with several uses move behind their guard.
             FDP - Field Dispatch Pass (codegen): a hot loop's constant compare tree, driven by
                   bits of one integer, is duplicated per bit range so O2 can fold it. */
    /* Opt group auto-hide: the group only exists while the compiler is on, and the row gets
       long. Whoever looks at it keeps it alive - kOptHoldSec after the last interaction it
       starts fading out, and the mouse returning to any row button resets the timer and fades
       it back in. Alpha approaches its target per frame over kOptFadeSec. It starts hidden
       (touch begins pre-expired), not shown-then-faded.
       With TB_OPT_AUTOHIDE = 0 the timer still runs but alpha is forced to 1. */
    const auto opt_now = std::chrono::steady_clock::now();
    double opt_dt = 0.0;
    if (!g_opt_init) {
      g_opt_touch = opt_now - std::chrono::milliseconds(static_cast<long>(
                                  (kOptHoldSec + kOptFadeSec) * 1000.0));
      g_opt_init = 1;
    } else {
      opt_dt = std::chrono::duration<double>(opt_now - g_opt_prev).count();
    }
    g_opt_prev = opt_now;
    const double opt_idle =
        std::chrono::duration<double>(opt_now - g_opt_touch).count();
    const bool opt_want = C().compiler_on() && opt_idle < kOptHoldSec;
    const float opt_step =
        (opt_dt > 0.0) ? static_cast<float>(opt_dt / kOptFadeSec) : 0.0f;
    if (opt_want) {
      g_opt_alpha += opt_step;
      if (g_opt_alpha > 1.0f)
        g_opt_alpha = 1.0f;
    } else {
      g_opt_alpha -= opt_step;
      if (g_opt_alpha < 0.0f)
        g_opt_alpha = 0.0f;
    }
    /* TB_OPT_AUTOHIDE gates the fade: when 0 the alpha is forced to 1 and the group stays
       visible. */
    const float opt_alpha = TB_OPT_AUTOHIDE ? g_opt_alpha : 1.0f;
    const int opt_visible = C().compiler_on() && opt_alpha > 0.0f;
    /* insert_mode_step forces GSA off in Config, so the panel hides that button too. */
    const bool step_on = C().get_bool("opt", "insert_mode_step");
    if (opt_visible) {
      int opt_sv = 0;
      if (opt_alpha < 1.0f && tc_ig.igPushStyleVar_Float &&
          tc_ig.igPopStyleVar) {
        tc_ig.igPushStyleVar_Float(0 /* ImGuiStyleVar_Alpha */, opt_alpha);
        opt_sv = 1;
      }
      /* STV is folded into GSA, so there is no separate entry - set_gsa drives both. The
       * arrays follow draw order (visually right to left): DCE, GSA, LCM, FDP, which puts FDP
       * leftmost. */
      static const char *nm[4] = {"DCE优化", "GSA优化", "LCM优化", "FDP优化"};
      const int vals[4] = {
          C().get_bool("opt", "dce"), C().get_bool("opt", "gsa"),
          C().get_bool("opt", "lcm"), C().get_bool("opt", "fdp")};
      const tb_setter set[4] = {set_dce, set_gsa, set_lcm, set_field_dispatch};
      for (int i = 3; i >= 0; --i) {
        if (i == 1 && step_on)
          continue;
        /* Labels are just the name; on/off is carried by the background color. */
        const char *label = nm[i];
        const float w = tb_cache_get(nm[i], btn_h, btn_pad_x);
        float natural = 0.0f;
        /* i == 3 (FDP) is the first button drawn on the mirrored row and feeds first_max. */
        int hovered = 0;
        const int clicked = tb_toggle_button(
            label, vals[i], row_y, &cur_x, tb_pos.x, (tc_imvec2){w, btn_h},
            btn_spacing, i == 3 ? &first_max : NULL, &natural, &hovered);
        if (w <= 0.0f && natural > 0.0f)
          tb_cache_put(nm[i], natural + 2.0f * btn_pad_x);
        if (clicked)
          set[i](!vals[i]);
        if (clicked || hovered)
          g_opt_touch =
              opt_now; /* hovering or clicking keeps the group alive */
      }
      if (opt_sv)
        tc_ig.igPopStyleVar(1);
    } else if (C().compiler_on()) {
      /* Fully faded out: keep the space but draw nothing, advancing cur_x by the widths
         measured earlier so the row width stays fixed and the three right-hand buttons never
         jump. The widths come from tb_cache_* (warm from the group's first frame); a cold
         cache skips the advance, costing at most one frame of jitter. */
      static const char *ph[4] = {"FDP优化", "LCM优化", "GSA优化", "DCE优化"};
      float advance = 0.0f;
      int warm = 1;
      for (int i = 0; i < 4; ++i) {
        if (i == 2 && step_on)
          continue;
        const float w = tb_cache_get(ph[i], btn_h, btn_pad_x);
        if (w <= 0.0f) {
          warm = 0;
          break;
        }
        advance += w + btn_spacing;
      }
      if (warm)
        cur_x += advance;
    }

    /* Compiler button: ours = on, ref = off (the ours/ref wording is gone so every toggle
           reads the same). State is the background color; the [+]/[-] prefix is dropped. */
    {
      const char *label = "优化编译";
      const int ours_on = C().compiler_on() ? 1 : 0;
      const float w = tb_cache_get("优化编译", btn_h, btn_pad_x);
      float natural = 0.0f;
      /* With ref selected or the opt group faded out, compiler is the leftmost button;
         otherwise FDP records first_max instead. */
      int hovered = 0;
      const int clicked = tb_toggle_button(
          label, ours_on, row_y, &cur_x, tb_pos.x, (tc_imvec2){w, btn_h},
          btn_spacing, (ours_on && opt_visible) ? NULL : &first_max, &natural,
          &hovered);
      if (clicked || hovered)
        g_opt_touch =
            opt_now; /* hovering the compiler button brings the opt group back */
      if (w <= 0.0f && natural > 0.0f)
        tb_cache_put("优化编译", natural + 2.0f * btn_pad_x);
      if (clicked)
        set_compiler(!ours_on);
    }

    /* Lazy compile is its own group: one group_gap on each side. It is not an optimization
           - it changes when compile() runs (edits return a protocol stub and the real build
           happens on the game's run command) and is independent of the compiler toggle. The
           helper advances after drawing, so the extra group spacing goes onto cur_x first. */
    if (group_gap > btn_spacing)
      cur_x += group_gap - btn_spacing;
    {
      const int lazy_on = C().get_bool("core", "lazy");
      const char *label = "延迟编译";
      const float w = tb_cache_get("延迟编译", btn_h, btn_pad_x);
      float natural = 0.0f;
      const int clicked =
          tb_toggle_button(label, lazy_on, row_y, &cur_x, tb_pos.x,
                           (tc_imvec2){w, btn_h}, btn_spacing, NULL, &natural);
      if (w <= 0.0f && natural > 0.0f)
        tb_cache_put("延迟编译", natural + 2.0f * btn_pad_x);
      if (clicked)
        set_lazy(!lazy_on);
    }

    /* Log button, drawn last so it stays rightmost; its label keeps the ": on/off" form. A
           group_gap separates it from the compiler group; the helper advances after drawing,
           so the extra spacing goes onto cur_x first and only plain spacing follows it. */
    if (group_gap > btn_spacing)
      cur_x += group_gap - btn_spacing;
    {
      const char *label = g_logs_open ? "日志: 开" : "日志: 关";
      const float w = tb_cache_get("日志", btn_h, btn_pad_x);
      float natural = 0.0f;
      const int clicked = tb_toggle_button(label, g_logs_open, row_y, &cur_x,
                                           tb_pos.x, (tc_imvec2){w, btn_h},
                                           btn_spacing, &last_max, &natural);
      if (w <= 0.0f && natural > 0.0f)
        tb_cache_put("日志", natural + 2.0f * btn_pad_x);
      if (clicked)
        g_logs_open = !g_logs_open;
    }
    if (sv > 0)
      tc_ig.igPopStyleVar(sv);
    if (have_rect)
      tc_ig.igGetItemRectMax(&last_max);

    /* Diag: first/last button rect.y against the window height shows whether buttons are
           clipped (bot_margin = win_h - last_max.y below ~5 means the bottom is cut, a bad
           row_y points at the top), plus the window pos/size to verify the auto-fit result and
           the cached height, the ImGuiCol proof (GetStyleColorName(21/22/23) should report
           Button/ButtonHovered/ButtonActive), and the scale inputs, so after a machine or
           window change the log line tells "not scaled" from "over-scaled". */
    {
      static tc_imvec2 s_fm = {-1, -1}, s_lm = {-1, -1};
      static float s_ry = -1, s_wx = -1, s_wh = -1;
      static int s_col_ok = -1;
      static float s_vp_h = -1, s_s = -1, s_fs = -1;
      const char *n21 =
          (tc_ig.igGetStyleColorName) ? tc_ig.igGetStyleColorName(21) : NULL;
      const char *n22 =
          (tc_ig.igGetStyleColorName) ? tc_ig.igGetStyleColorName(22) : NULL;
      const char *n23 =
          (tc_ig.igGetStyleColorName) ? tc_ig.igGetStyleColorName(23) : NULL;
      /* Proof: name 21 contains "Button" without a Hovered/Active suffix. */
      const int col_ok = (n21 && strstr(n21, "Button") &&
                          !strstr(n21, "Hovered") && !strstr(n21, "Active"))
                             ? 1
                             : 0;
      if (first_max.y != s_fm.y || last_max.y != s_lm.y || row_y != s_ry ||
          tb_size.x != s_wx || tb_size.y != s_wh || col_ok != s_col_ok ||
          vp_size.y != s_vp_h || ui_s != s_s || ui_fs != s_fs) {
        s_fm = first_max;
        s_lm = last_max;
        s_ry = row_y;
        s_wx = tb_size.x;
        s_wh = tb_size.y;
        s_col_ok = col_ok;
        s_vp_h = vp_size.y;
        s_s = ui_s;
        s_fs = ui_fs;
        char buf[512];
        snprintf(
            buf, sizeof buf,
            "toolbox pos=(%.0f,%.0f) size=(%.0f,%.0f) btn=(auto x%.0f) "
            "btn_first_ymax=%.0f btn_last_ymax=%.0f row_y=%.0f bot_margin=%.0f "
            "scale=%.2f font=%.1f(game %.1f) vp=(%.0fx%.0f) "
            "col21=%s col22=%s col23=%s",
            tb_pos.x, tb_pos.y, tb_size.x, tb_size.y, btn_h, first_max.y,
            last_max.y, row_y, tb_size.y - last_max.y, ui_s, ui_fs, game_fs,
            vp_size.x, vp_size.y, n21 ? n21 : "(nil)", n22 ? n22 : "(nil)",
            n23 ? n23 : "(nil)");
        tc_imgui_diag(buf);
      }
    }
  }
  if (font_pushed)
    tc_ig
        .igPopFont(); /* must run before igEnd: the font stack belongs to this window */
  tc_ig.igEnd();

  /* Log window: drawn only while open, right-aligned directly above the toolbox and no
     * narrower than TB_LOG_W * ui_s. Sizes scale by ui_s too - a fixed 720x320 window eats half
     * of a 1352x816 screen - and are additionally clamped to the viewport for small windows. */
  if (g_logs_open && tc_ig.igBegin && tc_ig.igEnd && have_vp &&
      tb_size.x > 1.0f) {
    float log_w = tb_size.x > TB_LOG_W * ui_s ? tb_size.x : TB_LOG_W * ui_s;
    float log_h = TB_LOG_H * ui_s;
    if (log_h > vp_size.y * 0.6f)
      log_h = vp_size.y * 0.6f; /* not so tall that nothing else is visible */
    if (log_w > vp_size.x - 2.0f * tb_margin)
      log_w = vp_size.x - 2.0f * tb_margin;
    if (tc_ig.igSetNextWindowPos) {
      /* Right edge matches the toolbox right edge; grows left when wider. */
      tc_imvec2 pos = {tb_pos.x + tb_size.x - log_w, tb_pos.y - tb_gap - log_h};
      if (pos.x < vp_pos.x)
        pos.x = vp_pos.x; /* too wide: pin to the viewport left */
      if (pos.x + log_w > vp_pos.x + vp_size.x - tb_margin)
        pos.x = vp_pos.x + vp_size.x - tb_margin - log_w;
      if (pos.y < vp_pos.y)
        pos.y = vp_pos.y; /* too tall: stop at the viewport top */
      tc_ig.igSetNextWindowPos(pos, TB_COND_ALWAYS, (tc_imvec2){0.0f, 0.0f});
    }
    /* Width follows the toolbox every frame (FirstUseEver applies to the first Begin only, so
           the log window would not follow when the toolbox width changes). NoResize makes
           forcing the size each frame harmless. */
    if (tc_ig.igSetNextWindowSize)
      tc_ig.igSetNextWindowSize((tc_imvec2){log_w, log_h}, TB_COND_ALWAYS);
    if (tc_ig.igSetNextWindowBgAlpha)
      tc_ig.igSetNextWindowBgAlpha(0.35f);

    const int lshown = tc_ig.igBegin("tc-compiler logs", NULL, TB_WINFLAGS_LOGS);
    /* The log window has a fixed height and sits on the toolbox top edge; after reading the
           real size, only clamp x / snap the edges. It must not use AlwaysAutoResize (long
           content would blow up the height), which is why TB_WINFLAGS_LOGS omits that flag. */
    if (lshown && tc_ig.igGetWindowPos && tc_ig.igGetWindowSize &&
        tc_ig.igSetWindowPos_WindowPtr && tc_ig.igGetCurrentWindow) {
      tc_imvec2 ws = {0, 0}, wp = {0, 0};
      tc_ig.igGetWindowSize(&ws);
      tc_ig.igGetWindowPos(&wp);
      tc_imvec2 want = {tb_pos.x + tb_size.x - ws.x, tb_pos.y - tb_gap - ws.y};
      if (want.x < vp_pos.x)
        want.x = vp_pos.x;
      if (want.x + ws.x > vp_pos.x + vp_size.x - tb_margin)
        want.x = vp_pos.x + vp_size.x - tb_margin - ws.x;
      if (want.x < vp_pos.x)
        want.x = vp_pos.x;
      if (want.y < vp_pos.y)
        want.y = vp_pos.y;
      if (want.x != wp.x || want.y != wp.y)
        tc_ig.igSetWindowPos_WindowPtr(tc_ig.igGetCurrentWindow(), want,
                                       TB_COND_ALWAYS);
    }
    if (lshown)
      tc_log_draw_content();
    tc_ig.igEnd();
  }

  /* Lazy compile modal (in progress / failed). Must be drawn after every normal window; the
       JIT thread writes the state and this function only reads it. */
  tc_build_status_draw();

  /* Consume the recompile the buttons owe now that this frame's ImGui is finished. igEndFrame
     * runs every frame on the main thread, so issuing here instead of from the button callbacks
     * avoids calling the game's reset_ui/preorder mid-frame. */
  tc_recompile_frame();
}

/* Install (idempotent): frame hook plus log tap, draw callback = this view. */
static int g_installed = 0;

int tc_toolbox_install(void) {
  if (g_installed)
    return 1;
  g_installed = 1;

  /* Log tap: every hook.log line is bypassed into the log_view ring buffer for on-screen
       display. win goes through the forward layer's disk-log bypass (support::set_log_tap);
       mac goes through the imgui_hook broadcast hook (tc_ig_set_log_tap, called from the
       shim's log_line when it writes hook.log). Both are hooked here with one consumer,
       tc_log_push. */
#if defined(_WIN32)
  support::set_log_tap(tc_log_push);
#else
  tc_ig_set_log_tap(tc_log_push);
#endif

  /* Frame hook: target_module / endframe_sym are used on win and ignored on mac (the GOT hook
     locates the slot by VA), so the same pair is passed for symmetry. */
#if defined(_WIN32)
  const char *mod = "game_engine.dll", *sym = "igEndFrame";
#else
  const char *mod = "game_engine", *sym = "igEndFrame";
#endif
  int ok = tc_imgui_hook_install(mod, sym, tc_toolbox_draw);
  /* Failures are not written to hook.log (it would pollute the panel's own source); they go
     to imgui_state.log via tc_imgui_diag. */
  if (!ok)
    tc_imgui_diag("tc_toolbox_install: tc_imgui_hook_install FAIL");
  /* Whether the modal can be drawn: frame hook installed plus the popup/text/button APIs
       resolved. lazy_bridge uses this to pick between drawing the modal and logging one line
       to hook.log. */
  if (ok && tc_ig.igOpenPopup_Str && tc_ig.igBeginPopupModal &&
      tc_ig.igEndPopup && tc_ig.igCloseCurrentPopup &&
      tc_ig.igTextUnformatted && tc_ig.igButton) {
    tc_build_status_set_overlay(1);
  }
  /* Note: restyling ImGui's default buttons (rounding, border, translucency) was dropped in
       favor of the native look. Changing style fields (FrameRounding/FrameBorderSize) has
       process-wide side effects and PushStyleVar(Alpha) trips a "Missing PopStyleVar" assert in
       this game, so neither is used. tc_ig.igGetStyle / igPushStyleVar_Float /
       igPushStyleColor_Vec4 stay resolved in case they are proven safe later. */
  return ok;
}
