/* log_view.cc - log ring buffer + ImGui drawing (cross-platform).
 *
 * The ImGui C API is resolved into `tc_ig` by the mechanism layer at install time
 * (imgui_api.hh); this file only uses that table, never dlsym. Writers on any thread
 * call tc_log_push; the render thread reads a lock-free snapshot per frame.
 */
#include <atomic>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "imgui_api.hh"
#include "imgui_hook.hh" /* tc_imgui_cursor_pos: cursor position, unrelated to io.MousePos */
#include "log_view.hh"

/* Ring buffer publish protocol: `w_idx` only claims a row number; the slot's own `seq`
 * release-stores that its content is readable. A release fence after the memcpy is not
 * enough (a reader could see the new index before the bytes). Readers verify `seq == row`
 * per slot and skip mismatches (still being written or already overwritten). */
typedef struct {
  std::atomic<long>
      seq; /* row number of the slot content; -1 = being written or empty */
  char line[TC_LOG_LINE_MAX];
} log_slot;

static log_slot ring[TC_LOG_RING];
static std::atomic<long> w_idx; /* claimed row number (monotonic) */
static int enabled = 1;

void tc_log_push(const char *line) {
  if (!line)
    return;
  size_t n = strlen(line);
  if (n >= TC_LOG_LINE_MAX)
    n = TC_LOG_LINE_MAX - 1;
  long idx = w_idx.fetch_add(1, std::memory_order_relaxed);
  log_slot *s = &ring[idx % TC_LOG_RING];
  s->seq.store(
      -1, std::memory_order_relaxed); /* invalidate first (overwrite case) */
  memcpy(s->line, line, n);
  s->line[n] = '\0';
  s->seq.store(
      idx,
      std::
          memory_order_release); /* publish the row only once content is ready */
}

void tc_log_pushf(const char *fmt, ...) {
  char buf[TC_LOG_LINE_MAX];
  va_list ap;
  va_start(ap, fmt);
  vsnprintf(buf, sizeof buf, fmt, ap);
  va_end(ap);
  tc_log_push(buf);
}

void tc_log_set_enabled(int on) { enabled = on ? 1 : 0; }
void tc_log_clear(void) { w_idx.store(0, std::memory_order_relaxed); }

/* Platform baseline font size, also the atlas load size (text is rasterized at the target
 * size): win 22px, mac 14px. Each frame it is additionally capped by viewport height
 * (TC_UI_MONO_RATIO in ui_scale.hh). */
#ifndef TC_LOG_MONO_PX
#if defined(_WIN32)
#define TC_LOG_MONO_PX 22.0f
#else
#define TC_LOG_MONO_PX 14.0f
#endif
#endif

/* Font atlas offset inside the GImGui context (igLoadFont / igGetFontAtlasTexID both
   load [GImGui+0x68] as ImFontAtlas*). Version-specific; a null result -> game font. */
#define TC_GIMGUI_FONT_ATLAS_OFF 0x68

/* Mono font for the log window, added to the game's atlas once per context. The atlas
   pointer is re-checked every call because the game can rebuild its ImGui context
   (invalidating old ImFont*). If no candidate loads, the game font is used. */
#ifndef _WIN32
static const char *TC_MONO_CANDIDATES[] = {
    "/System/Library/Fonts/Menlo.ttc",  /* preferred system mono */
    "/System/Library/Fonts/Monaco.ttf", /* classic macOS mono */
    "/System/Library/Fonts/Supplemental/Courier New.ttf",
};
#else
static const char *TC_MONO_CANDIDATES[] = {
    "C:\\Windows\\Fonts\\cour.ttf",    /* Courier New (preferred) */
    "C:\\Windows\\Fonts\\consola.ttf", /* Consolas */
    "C:\\Windows\\Fonts\\lucon.ttf",   /* Lucida Console */
};
#endif

static void *mono_font_for(void *atlas) {
  static void *cached_atlas;
  static void *cached_font;
  const char *const *candidates = TC_MONO_CANDIDATES;
  const unsigned n_candidates =
      sizeof TC_MONO_CANDIDATES / sizeof TC_MONO_CANDIDATES[0];
  if (!atlas)
    return NULL;
  if (atlas == cached_atlas)
    return cached_font;
  cached_atlas = atlas;
  cached_font = NULL;
  if (!tc_ig.igImFontAtlas_AddFontFromFileTTF)
    return NULL;
  for (unsigned i = 0; i < n_candidates && !cached_font; i++)
    if ((cached_font = tc_ig.igImFontAtlas_AddFontFromFileTTF(
             atlas, candidates[i], TC_LOG_MONO_PX, NULL, NULL)) != NULL)
      tc_imgui_diag(candidates[i]);
  if (!cached_font)
    tc_imgui_diag("mono font: all candidates failed, fallback to game font");
  return cached_font;
}

/* Font size is fixed per platform, independent of window size. The game exports
 * igPushFont with one parameter (the size argument is ignored, see imgui_api.hh) and the
 * atlas is loaded at TC_LOG_MONO_PX, so pushing it yields the loaded px at default scale
 * 1.0: rasterized at native size, no SetWindowFontScale needed. */
static void tc_log_push_font(void) {
  if (!(tc_ig.igPushFont && tc_ig.igPopFont))
    return;
  void *mono = NULL;
  if (tc_ig.igGetCurrentContext) {
    void *ctx = tc_ig.igGetCurrentContext();
    if (ctx)
      mono = mono_font_for(*(void **)((char *)ctx + TC_GIMGUI_FONT_ATLAS_OFF));
  }
  /* mono == NULL (atlas or font load failed): skip the push so the game font stays
       active (pushing NULL would keep the atlas default anyway). */
  if (mono)
    tc_ig.igPushFont(mono, TC_LOG_MONO_PX);
}
static void tc_log_pop_font(void) {
  if (tc_ig.igPopFont)
    tc_ig.igPopFont();
}

/* Draws the content of a window the caller already began: font push, scrolling child,
 * newest lines. Ends by moving the window to the end of g.Windows so it is topmost for
 * drawing and hit-testing (BringWindowToDisplayFront only reorders the vector; FocusWindow
 * would trigger an engine focus-change reinit that hits a `main_viewport->ID` assertion,
 * see imgui_api.hh). Callers skip this while the window is collapsed or clipped. */
#define TC_LOG_SHOW 128

void tc_log_draw_content(void) {
  if (!tc_ig.igBeginChild_Str || !tc_ig.igEndChild || !tc_ig.igSetScrollHereY ||
      !tc_ig.igTextUnformatted) {
    return;
  }

  /* Keep this window topmost for drawing and hit-testing: any click on the canvas brings
       the canvas to front and buries us (its body is empty, so we stay visible but
       unclickable). Reorders the layer only, never touches focus. */
  if (tc_ig.igBringWindowToDisplayFront && tc_ig.igGetCurrentWindow)
    tc_ig.igBringWindowToDisplayFront(tc_ig.igGetCurrentWindow());

  tc_log_push_font();

  long w = w_idx.load(std::memory_order_acquire);
  long first = w > TC_LOG_SHOW ? w - TC_LOG_SHOW : 0;

  /* Log lines go into a scrolling child that fills the window. */
  int visible = 1;
  tc_imvec2 zero = {0.0f, 0.0f};
  visible = tc_ig.igBeginChild_Str("##log", zero, 0, 0);

  if (visible) {
    /* Auto-follow only while scrolled to the bottom. Scroll must be read inside the
       child: before BeginChild it reads the outer window's scroll (always 0/0), which
       makes follow always true and igSetScrollHereY drags us back every frame. */
    int follow = 1;
    if (tc_ig.igGetScrollY && tc_ig.igGetScrollMaxY) {
      const float line =
          tc_ig.igGetTextLineHeight ? tc_ig.igGetTextLineHeight() : 14.0f;
      follow = (tc_ig.igGetScrollMaxY() - tc_ig.igGetScrollY()) <= line;
    }
    /* Copy the newest TC_LOG_SHOW lines into a local buffer and draw them in one call. */
    static char bulk[TC_LOG_SHOW * TC_LOG_LINE_MAX];
    size_t off = 0;
    for (long i = first; i < w; i++) {
      const log_slot *s = &ring[i % TC_LOG_RING];
      /* seq mismatch: still being written or already overwritten - skip it */
      if (s->seq.load(std::memory_order_acquire) != i)
        continue;
      const char *src = s->line;
      size_t l = strlen(src);
      if (off + l + 2 > sizeof bulk)
        break;
      memcpy(bulk + off, src, l);
      off += l;
      bulk[off++] = '\n';
    }
    if (off > 0) {
      bulk[off] = '\0';
      tc_ig.igTextUnformatted(bulk, NULL);
      if (follow)
        tc_ig.igSetScrollHereY(1.0f);
    } else {
      tc_ig.igTextUnformatted("(no log yet)", NULL);
    }
  }

  tc_ig.igEndChild();
  tc_log_pop_font();
}

/* Standalone entry (no toolbox): self-begins a collapsible window at the bottom left. */
#define TC_LOG_WIN_FLAGS 256 /* ImGuiWindowFlags_NoSavedSettings */
#define TC_LOG_COND_ONCE 2   /* ImGuiCond_Once */

void tc_log_draw(void) {
  /* Draw API not resolved (hook not installed / install failed): skip drawing. */
  if (!tc_ig.igBegin || !tc_ig.igEnd || !tc_ig.igTextUnformatted)
    return;
  if (!enabled)
    return;

  /* Anchored to the bottom-left of the game viewport and growing upward: uses the
       viewport pos/size, not WorkPos/WorkSize (that one is inset by the DockSpace).
       Collapsed to a title bar at the bottom by default; sizes are viewport-relative. */
  tc_imvec2 size = {800.0f, 420.0f};
  int have_vp = 0;
  tc_imvec2 vp_pos = {0.0f, 0.0f}, vp_size = {0.0f, 0.0f};
  if (tc_ig.igGetMainViewport) {
    const tc_imgui_viewport *vp = tc_ig.igGetMainViewport();
    if (vp) {
      /* Sanity range 40..20000 px, so a stale layout mirror cannot send us to 1e38. */
      if (vp->size.x > 40.0f && vp->size.x < 20000.0f && vp->size.y > 40.0f &&
          vp->size.y < 20000.0f) {
        have_vp = 1;
        vp_pos = vp->pos;
        vp_size = vp->size;
        float w2 = vp_size.x * 0.62f, h2 = vp_size.y * 0.46f;
        if (w2 < 800.0f)
          w2 = 800.0f;
        if (w2 > 2400.0f)
          w2 = 2400.0f;
        if (h2 < 260.0f)
          h2 = 260.0f;
        if (h2 > 760.0f)
          h2 = 760.0f;
        size.x = (w2 < vp_size.x) ? w2 : vp_size.x;
        size.y = (h2 < vp_size.y) ? h2 : vp_size.y;
      }
    }
  }
  if (have_vp && tc_ig.igSetNextWindowPos) {
    /* First frame places the top-left (pivot 0); the real bottom snap happens after
           Begin, once the collapsed height is known. */
    float y = vp_pos.y + vp_size.y - size.y;
    if (y < vp_pos.y)
      y = vp_pos.y;
    tc_imvec2 pos = {vp_pos.x, y};
    tc_imvec2 pivot = {0.0f, 0.0f};
    tc_ig.igSetNextWindowPos(pos, TC_LOG_COND_ONCE, pivot);
  }
  if (tc_ig.igSetNextWindowSize)
    tc_ig.igSetNextWindowSize(size, TC_LOG_COND_ONCE);
  if (tc_ig.igSetNextWindowCollapsed)
    tc_ig.igSetNextWindowCollapsed(1,
                                   TC_LOG_COND_ONCE); /* collapsed by default */
  /* Translucent background so it does not cover the game; text stays opaque. */
  if (tc_ig.igSetNextWindowBgAlpha)
    tc_ig.igSetNextWindowBgAlpha(0.35f);

  /* Begin returns false (SkipItems) while collapsed, so the code below must not be
       gated on its return value. */
  const int shown = tc_ig.igBegin("tc-compiler logs", NULL, TC_LOG_WIN_FLAGS);

  /* Snap to the bottom and clamp into the viewport; both need the real rect, so they
       run after Begin. Collapsing keeps the top edge, so the bottom-left is re-snapped
       every frame; clamping keeps the window out of ImGui's separate platform windows,
       which the game never renders (it would look gone or unclickable). */
  int collapsed = -1, docked = -1;
  if (tc_ig.igGetWindowPos && tc_ig.igGetWindowSize &&
      tc_ig.igSetWindowPos_WindowPtr && tc_ig.igGetCurrentWindow) {
    collapsed = tc_ig.igIsWindowCollapsed ? tc_ig.igIsWindowCollapsed() : 0;
    docked = tc_ig.igIsWindowDocked ? tc_ig.igIsWindowDocked() : 0;
    tc_imvec2 ws = {0, 0}, wp = {0, 0};
    tc_ig.igGetWindowSize(&ws); /* out-param convention, see imgui_api.hh */
    tc_ig.igGetWindowPos(&wp);
    tc_imvec2 want = wp;
    if (have_vp && ws.x > 1.0f && ws.y > 1.0f) {
      if (collapsed > 0) {
        want.x = vp_pos.x;
        want.y = vp_pos.y + vp_size.y - ws.y;
      }
      if (want.x < vp_pos.x)
        want.x = vp_pos.x;
      if (want.y < vp_pos.y)
        want.y = vp_pos.y;
      if (want.x + ws.x > vp_pos.x + vp_size.x)
        want.x = vp_pos.x + vp_size.x - ws.x;
      if (want.y + ws.y > vp_pos.y + vp_size.y)
        want.y = vp_pos.y + vp_size.y - ws.y;
      if (want.x < vp_pos.x)
        want.x =
            vp_pos.x; /* fallback when the window is larger than the viewport */
      if (want.y < vp_pos.y)
        want.y = vp_pos.y;
    }
    if (want.x != wp.x || want.y != wp.y) {
      /* cond must be Always(1): 0 is filtered out by the allow-flags (0 & any flag
               is 0) and does nothing. */
      tc_ig.igSetWindowPos_WindowPtr(tc_ig.igGetCurrentWindow(), want, 1);
    }
  }

  /* Diagnostic: on state change append one line to imgui_state.log next to the dll. */
  {
    static int last_coll = -1, last_dock = -1, last_shown = -1;
    if (collapsed != last_coll || docked != last_dock || shown != last_shown) {
      last_coll = collapsed;
      last_dock = docked;
      last_shown = shown;
      char buf[256];
      tc_imvec2 ws = {0, 0}, wp = {0, 0};
      if (tc_ig.igGetWindowSize)
        tc_ig.igGetWindowSize(&ws);
      if (tc_ig.igGetWindowPos)
        tc_ig.igGetWindowPos(&wp);
      snprintf(buf, sizeof buf,
               "win=(%.0f,%.0f %.0fx%.0f) vp=(%.0f,%.0f %.0fx%.0f) "
               "collapsed=%d docked=%d shown=%d have_vp=%d",
               wp.x, wp.y, ws.x, ws.y, vp_pos.x, vp_pos.y, vp_size.x, vp_size.y,
               collapsed, docked, shown, have_vp);
      tc_imgui_diag(buf);
    }
  }

  /* Begin returned false (collapsed/clipped): skip content but still call End. */
  if (shown)
    tc_log_draw_content();
  tc_ig.igEnd();
}
