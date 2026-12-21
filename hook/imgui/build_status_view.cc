/* build_status_view.cc - modal popup for the lazy-compile state.
 *
 * A real ImGui modal (OpenPopup + BeginPopupModal) blocks editor input while compiling;
 * it closes on success and stays open on failure until OK is clicked.
 *
 * The protocol stub sets settings[sim_last_command_id] before compiling, so the game's
 * wait_until_synced() returns at once and the render thread keeps pumping frames.
 *
 * OpenPopup/BeginPopupModal need a current window on the ID stack, so a 1x1 invisible
 * host window is opened first: the modal is created last and stays on top.
 */
#include <stdio.h>
#include <string.h>

#include "build_status.hh"
#include "build_status_view.hh"
#include "click_sound.hh" /* click sound: tc_play_click on both platforms */
#include "imgui_api.hh"
#include "ui_scale.hh" /* fixed sizes still scale from the 1080 baseline */

#define TC_BUILD_POPUP_ID "tc-compiler build status"
#define TC_BUILD_HOST_ID "##tc-compiler build host"

/* ImGuiCond / ImGuiWindowFlags values (ImGui 1.92 enum). */
#define TC_IMGUI_COND_ALWAYS 1
#define TC_IMGUI_WIN_NO_TITLE_BAR 1
#define TC_IMGUI_WIN_NO_RESIZE 2
#define TC_IMGUI_WIN_NO_MOVE 4
#define TC_IMGUI_WIN_NO_SCROLLBAR 8
#define TC_IMGUI_WIN_NO_COLLAPSE 32
#define TC_IMGUI_WIN_AUTO_RESIZE 64
#define TC_IMGUI_WIN_NO_BACKGROUND 128
#define TC_IMGUI_WIN_NO_SAVED 256
#define TC_IMGUI_WIN_NO_MOUSE_INPUTS 512
#define TC_IMGUI_WIN_NO_FOCUS_ON_APPEAR 4096
#define TC_IMGUI_WIN_NO_BRING_TO_FRONT 8192
#define TC_IMGUI_WIN_NO_NAV_INPUTS 65536
#define TC_IMGUI_WIN_NO_NAV_FOCUS 131072

/* Fixed size + fixed pivot 0.5: an AutoResize window has no size on the first frame,
 * so its pivot would use a stale or default size and the popup would be off-center. */
#define TC_BUILD_W 760.0f
#define TC_BUILD_H 240.0f
#define TC_BUILD_PAD_X 64.0f
#define TC_BUILD_PAD_Y 32.0f

static const int k_modal_flags =
    TC_IMGUI_WIN_NO_TITLE_BAR | TC_IMGUI_WIN_NO_RESIZE | TC_IMGUI_WIN_NO_MOVE |
    TC_IMGUI_WIN_NO_SCROLLBAR | TC_IMGUI_WIN_NO_COLLAPSE |
    TC_IMGUI_WIN_NO_SAVED;

static const int k_host_flags =
    TC_IMGUI_WIN_NO_TITLE_BAR | TC_IMGUI_WIN_NO_RESIZE | TC_IMGUI_WIN_NO_MOVE |
    TC_IMGUI_WIN_NO_SCROLLBAR | TC_IMGUI_WIN_NO_BACKGROUND |
    TC_IMGUI_WIN_NO_SAVED | TC_IMGUI_WIN_NO_MOUSE_INPUTS |
    TC_IMGUI_WIN_NO_FOCUS_ON_APPEAR | TC_IMGUI_WIN_NO_BRING_TO_FRONT |
    TC_IMGUI_WIN_NO_NAV_INPUTS | TC_IMGUI_WIN_NO_NAV_FOCUS;

/* Whether a modal is still open and needs closing (on the success frame). */
static int g_popup_open = 0;

/* Index of ImGuiCol_ModalWindowDimBg (1.92 = 54). Verified by name, because an
 * out-of-range igGetStyleColorName asserts; on mismatch return -1 and skip the push. */
static int modal_dim_index(void) {
  static int idx = -2;
  if (idx != -2)
    return idx;
  idx = -1;
  if (tc_ig.igGetStyleColorName) {
    const char *n = tc_ig.igGetStyleColorName(54);
    if (n && strcmp(n, "ModalWindowDimBg") == 0)
      idx = 54;
  }
  return idx;
}

void tc_build_status_draw(void) {
  /* Need the popup, text and button APIs; missing any means no draw. */
  if (!tc_ig.igBegin || !tc_ig.igEnd || !tc_ig.igOpenPopup_Str ||
      !tc_ig.igBeginPopupModal || !tc_ig.igEndPopup ||
      !tc_ig.igCloseCurrentPopup || !tc_ig.igTextUnformatted || !tc_ig.igButton)
    return;

  unsigned long long elapsed_ms = 0;
  const tc_build_state st = tc_build_status_get(&elapsed_ms);
  if (st != TC_BUILD_IDLE)
    g_popup_open = 1;
  if (!g_popup_open)
    return;

  /* Invisible host window: gives OpenPopup/BeginPopupModal a current window and ID
     * stack, and makes them the last (topmost) windows created. */
  if (tc_ig.igSetNextWindowPos)
    tc_ig.igSetNextWindowPos((tc_imvec2){0.0f, 0.0f}, TC_IMGUI_COND_ALWAYS,
                             (tc_imvec2){0.0f, 0.0f});
  if (tc_ig.igSetNextWindowSize)
    tc_ig.igSetNextWindowSize((tc_imvec2){1.0f, 1.0f}, TC_IMGUI_COND_ALWAYS);
  if (tc_ig.igSetNextWindowBgAlpha)
    tc_ig.igSetNextWindowBgAlpha(0.0f);

  /* Begin may return false (clipped/collapsed); End is still required and the popup works. */
  tc_ig.igBegin(TC_BUILD_HOST_ID, NULL, k_host_flags);

  if (st != TC_BUILD_IDLE)
    tc_ig.igOpenPopup_Str(TC_BUILD_POPUP_ID, 0);

  /* Center on the whole game viewport, not the work area (which menus/taskbar shrink). */
  tc_imvec2 center = {0.0f, 0.0f};
  float ui_s = 1.0f;
  if (tc_ig.igGetMainViewport) {
    const tc_imgui_viewport *vp = tc_ig.igGetMainViewport();
    if (vp) {
      center.x = vp->pos.x + vp->size.x * 0.5f;
      center.y = vp->pos.y + vp->size.y * 0.5f;
      ui_s = tc_ui_scale(&vp->size);
    }
  }
  const tc_imvec2 popup_size = {TC_BUILD_W * ui_s, TC_BUILD_H * ui_s};
  if (tc_ig.igSetNextWindowPos)
    tc_ig.igSetNextWindowPos(center, TC_IMGUI_COND_ALWAYS,
                             (tc_imvec2){0.5f, 0.5f});
  if (tc_ig.igSetNextWindowSize)
    tc_ig.igSetNextWindowSize(popup_size, TC_IMGUI_COND_ALWAYS);
  /* More opaque than the log window (0.35) so the popup stands out. */
  if (tc_ig.igSetNextWindowBgAlpha)
    tc_ig.igSetNextWindowBgAlpha(0.90f);

  /* Make ModalWindowDimBg fully transparent so the game backdrop is not dimmed. */
  int pushed_col = 0, pushed_var = 0;
  const int dim = modal_dim_index();
  if (dim >= 0 && tc_ig.igPushStyleColor_Vec4 && tc_ig.igPopStyleColor) {
    tc_ig.igPushStyleColor_Vec4(dim, (tc_imvec4){0.0f, 0.0f, 0.0f, 0.0f});
    ++pushed_col;
  }
  /* WindowPadding is an ImVec2 (count 2): must use the Vec2 variant; the _Float one
     * trips the game_engine assertion "PushStyleVar() variant with wrong type". */
  if (tc_ig.igPushStyleVar_Vec2 && tc_ig.igPopStyleVar) {
    tc_ig.igPushStyleVar_Vec2(
        2, (tc_imvec2){TC_BUILD_PAD_X * ui_s, TC_BUILD_PAD_Y * ui_s});
    ++pushed_var;
  }
  /* No border, large rounding. cimgui versions disagree on which rounding popups use
       (PopupRounding vs WindowRounding), so all three window roundings are raised and all
       three border sizes zeroed. ImGui 1.92 order: 3 WindowRounding / 4 WindowBorderSize /
       7 ChildRounding / 8 ChildBorderSize / 9 PopupRounding / 10 PopupBorderSize (all float). */
  if (tc_ig.igPushStyleVar_Float && tc_ig.igPopStyleVar) {
    tc_ig.igPushStyleVar_Float(3, 16.0f * ui_s); /* WindowRounding */
    tc_ig.igPushStyleVar_Float(4, 0.0f);         /* WindowBorderSize */
    tc_ig.igPushStyleVar_Float(7, 16.0f * ui_s); /* ChildRounding */
    tc_ig.igPushStyleVar_Float(8, 0.0f);         /* ChildBorderSize */
    tc_ig.igPushStyleVar_Float(9, 16.0f * ui_s); /* PopupRounding */
    tc_ig.igPushStyleVar_Float(10, 0.0f);        /* PopupBorderSize */
    pushed_var += 6;
  }

  if (tc_ig.igBeginPopupModal(TC_BUILD_POPUP_ID, NULL, k_modal_flags)) {
    /* Re-align using the real size: cimgui versions differ in popup pivot handling. */
    if (tc_ig.igGetWindowSize && tc_ig.igGetCurrentWindow &&
        tc_ig.igSetWindowPos_WindowPtr) {
      tc_imvec2 ws = {0.0f, 0.0f};
      tc_ig.igGetWindowSize(&ws);
      if (ws.x > 1.0f && ws.y > 1.0f) {
        const tc_imvec2 want = {center.x - ws.x * 0.5f, center.y - ws.y * 0.5f};
        tc_ig.igSetWindowPos_WindowPtr(tc_ig.igGetCurrentWindow(), want,
                                       TC_IMGUI_COND_ALWAYS);
      }
    }
    /* Vertically center the text: cursor y = (height - line_h) / 2. */
    if (tc_ig.igGetWindowSize && tc_ig.igGetTextLineHeight &&
        tc_ig.igGetCursorPos && tc_ig.igSetCursorPos) {
      tc_imvec2 ws = {0.0f, 0.0f}, cur = {0.0f, 0.0f};
      tc_ig.igGetWindowSize(&ws);
      tc_ig.igGetCursorPos(&cur);
      const float lh = tc_ig.igGetTextLineHeight();
      if (ws.y > lh && lh > 0.0f) {
        const float y = (ws.y - lh) * 0.5f;
        if (y > cur.y)
          tc_ig.igSetCursorPos((tc_imvec2){cur.x, y});
      }
    }

    if (st == TC_BUILD_IDLE) {
      /* Compile succeeded (JIT thread cleared state): close the popup this frame. */
      tc_ig.igCloseCurrentPopup();
      g_popup_open = 0;
    } else if (st == TC_BUILD_RUNNING) {
      static unsigned spin = 0;
      static const char frames[] = "-\\|/";
      char line[128];
      snprintf(line, sizeof line, "正在编译…… %c  已耗时 %.1f 秒",
               frames[(spin++ / 30) & 3], (double)elapsed_ms / 1000.0);
      tc_ig.igTextUnformatted(line, NULL);
    } else {
      tc_ig.igTextUnformatted("编译失败。", NULL);
      /* One-line summary (first line only; newlines and truncation handled by the writer). */
      const char *why = tc_build_status_failure_text();
      if (why != NULL && why[0] != 0)
        tc_ig.igTextUnformatted(why, NULL);
      if (tc_ig.igButton("确定", (tc_imvec2){0.0f, 0.0f})) {
        tc_play_click(); /* click sound; silent if the wav missing or playback fails */
        tc_build_status_clear();
        tc_ig.igCloseCurrentPopup();
        g_popup_open = 0;
      }
    }
    tc_ig.igEndPopup();
  }

  if (pushed_var > 0)
    tc_ig.igPopStyleVar(pushed_var);
  if (pushed_col > 0)
    tc_ig.igPopStyleColor(pushed_col);

  tc_ig.igEnd();
}