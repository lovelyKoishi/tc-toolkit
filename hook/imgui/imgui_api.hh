/* imgui_api.hh - ImGui C API table resolved from game_engine (cimgui ig* names).
 *
 * The mechanism layer already resolves igEndFrame by name to hook it, so the
 * drawing entries are resolved there too and business code never touches
 * GetProcAddress/dlsym. All entries are non-NULL after a successful install and
 * NULL otherwise; check before use.
 */
#ifndef TC_IMGUI_API_H
#define TC_IMGUI_API_H

/* tc_ig and tc_imgui_diag are defined in the mechanism layer; declarations and
 * definitions are both C++, so the mangled names link without extern "C". */

/* ImVec2 must be passed by value as a struct, never float[2] or float*: an
 * 8-byte struct travels in XMM0/XMM1 (arm64 v0/v1), while an array decays to a
 * pointer in rcx/r8 and the callee reads stale register garbage - window
 * position/size go wild, and negative sizes trip ImGui's `size.x >= 0` assert. */
typedef struct {
  float x, y;
} tc_imvec2;
typedef struct {
  float x, y, z, w;
} tc_imvec4; /* ImVec4: PushStyleColor_Vec4 color argument */

/* Prefix mirror of ImGuiViewport: only the leading fields are read (layout
 * stable since 1.71), used to anchor the window to the work-area bottom-left.
 * Callers range-check the values, so a moved field only loses positioning. */
typedef struct {
  unsigned int id;     /* offset 0  */
  unsigned int flags;  /* offset 4  */
  tc_imvec2 pos;       /* offset 8  */
  tc_imvec2 size;      /* offset 16 */
  tc_imvec2 work_pos;  /* offset 24 */
  tc_imvec2 work_size; /* offset 32 */
  float dpi_scale;     /* offset 40 */
} tc_imgui_viewport;

typedef struct {
  int (*igBegin)(const char *name, int *p_open, int flags);
  void (*igEnd)(void);
  void (*igTextUnformatted)(const char *text, const char *text_end);
  void (*igSetNextWindowPos)(tc_imvec2 pos, int cond, tc_imvec2 pivot);
  void (*igSetNextWindowSize)(tc_imvec2 size, int cond);
  /* Real modals (lazy-compile status window): OpenPopup + BeginPopupModal +
     EndPopup. cimgui export names as in game_engine 1.92; these may be NULL on
     the mac side. */
  void (*igOpenPopup_Str)(const char *str_id, int popup_flags);
  int (*igBeginPopupModal)(const char *name, int *p_open, int flags);
  void (*igEndPopup)(void);
  void (*igCloseCurrentPopup)(void);
  /* WindowPadding is an ImVec2 (Count=2): must use the Vec2 variant, the _Float
     one trips the game's ImGui assert. */
  void (*igPushStyleVar_Vec2)(int idx, tc_imvec2 val);
  /* Scroll region: the log is taller than the window, so a child window plus a
     per-frame scroll to the bottom (otherwise only the oldest lines show). */
  int (*igBeginChild_Str)(const char *str_id, tc_imvec2 size, int child_flags,
                          int window_flags);
  void (*igEndChild)(void);
  void (*igSetScrollHereY)(float center_y_ratio);
  /* Following the tail needs to know we are at the bottom already: a forced
     scroll every frame would drag the user back while scrolling up. */
  float (*igGetScrollY)(void);
  float (*igGetScrollMaxY)(void);
  float (*igGetTextLineHeight)(void);
  /* Semi-transparent background (an opaque block is too heavy over 4K). */
  void (*igSetNextWindowBgAlpha)(float alpha);
  /* Positioning: work-area size varies with resolution, hardcoded coords can
     land off-screen. */
  tc_imgui_viewport *(*igGetMainViewport)(void);
  /* Font size: 1.92 dropped SetWindowFontScale in favour of PushFont(font, size)
     (font NULL = keep the current face). Push after this window's Begin and Pop
     before End - it edits the current window's font stack.
     The game's cimgui exports the 1-arg wrapper (only x0 reaches
     ImGui::PushFont(ImFont*)), so the size argument has no effect; the 2-arg
     declaration is kept for implementations that do take it. */
  void (*igPushFont)(void *font, float size_base_unscaled);
  void (*igPopFont)(void);
  float (*igGetFontSize)(void);
  /* Scales the current window's font (relative to the window default, so callers
     pass target_px / game_px): the only export of this cimgui build that really
     changes the size. It is state, not a stack (ImGuiWindow::FontWindowScale):
     rewrite it every frame at the current resolution, 1.0 included, or a resized
     window keeps the previous factor. NULL on upstream 1.92+, then callers fall
     back to PushFont. */
  void (*igSetWindowFontScale)(float scale);
  /* Monospace font: add the TTF to the game's own atlas (1.92 fonts are dynamic,
     the backend uploads the new texture at runtime) and push the returned
     ImFont*. Atlas path from the disassembly of igLoadFont /
     igGetFontAtlasTexID: GImGui + 0x68, which is version-dependent. Callers check
     the ImFont* and fall back to the original face. */
  void *(*igGetCurrentContext)(void);
  void *(*igImFontAtlas_AddFontFromFileTTF)(void *atlas, const char *filename,
                                            float size_pixels,
                                            const void *font_cfg,
                                            const unsigned short *glyph_ranges);
  /* Topmost: only BringWindowToDisplayFront (imgui_internal) - it moves the
     window to the end of g.Windows, a plain vector reorder that touches neither
     focus nor viewport. Do not use FocusWindow / SetWindowFocus /
     SetNextWindowFocus: that triggers the game's focus re-init and trips the
     imgui.cpp `main_viewport->ID == IMGUI_VIEWPORT_DEFAULT_ID` assert. */
  void *(*igGetCurrentWindow)(void);
  void (*igBringWindowToDisplayFront)(void *window);
  /* Bottom-anchored collapse plus staying inside the viewport:
     - re-anchor the bottom edge whenever the collapsed state flips (a collapsed
       window is title-bar high, so it would otherwise stay at the old tall
       offset instead of sitting in the corner);
     - clamp the window rect into the main viewport every frame: with multiple
       viewports a dragged-out window becomes its own OS window and appears to
       vanish or stop responding. */
  int (*igIsWindowCollapsed)(void);
  int (*igIsWindowDocked)(void);
  /* Returning-ImVec2 functions in this cimgui use an out-pointer convention
     (igGetWindowSize is `movss %xmm0,(%rcx)`): declaring them to return ImVec2
     by value writes through a garbage pointer. ImVec2 inputs are by value. */
  void (*igGetWindowPos)(tc_imvec2 *out);
  void (*igGetWindowSize)(tc_imvec2 *out);
  void (*igSetWindowPos_WindowPtr)(void *window, tc_imvec2 pos, int cond);
  /* Collapse switch: starts collapsed to a title bar, click the triangle to expand. */
  void (*igSetNextWindowCollapsed)(int collapsed, int cond);
  /* Button and same-line layout: igButton(label, size) returns 1 on click, size
     (0,0) = default. igSameLine's signature is unstable across cimgui versions
     (no-arg wrapper or float params under the same name) and calling the wrong
     one leaves register garbage, so toolbox computes x itself with the two
     functions below. */
  int (*igButton)(const char *label, tc_imvec2 size);
  void (*igSameLine)(void); /* declaration kept, toolbox does not rely on it */
  void (*igSetCursorPosX)(
      float
          x); /* same-line fallback: sets x only, y stays on the next line unless igSetCursorPos follows */
  /* Cursor (window-content relative): igGetCursorPos reads via out-pointer,
     igSetCursorPos takes ImVec2 by value. Record y before the first button and
     pin it back for each one, since SetCursorPosX alone leaves y on the next line. */
  void (*igSetCursorPos)(tc_imvec2 pos);  /* by value */
  void (*igGetCursorPos)(tc_imvec2 *out); /* out-pointer */
  void (*igGetItemRectMax)(
      tc_imvec2 *
          out); /* out-pointer, same convention -> right edge of previous button */
  /* igSetNextWindowSizeConstraints was removed from the table: the mac cimgui
     wrapper has an ABI bug (caller x0/x1 land in the C++ cb/ud slots, polluting
     NextWindowData.SizeCallback -> garbage on the first auto-fit blr -> SIGBUS).
     Both sides instead estimate the height on the first frame and self-correct
     from the second. */
  /* Style push/pop (semi-transparent buttons). igPopStyleVar takes an int count:
     calling it as void(void) leaves garbage in the count register and pops too
     many entries -> EndFrame asserts "Missing PopStyleVar". Always pass count=1.
     PushStyleVar_Float(idx, val) is stable. */
  void (*igPushStyleVar_Float)(int idx,
                               float val); /* idx = ImGuiStyleVar enum */
  void (*igPopStyleVar)(int count);        /* always 1 */
  /* Color push/pop for button backgrounds. Enum values verified in this build:
     Col_Button=21, Hovered=22, Active=23. */
  void (*igPushStyleColor_Vec4)(int idx, tc_imvec4 col); /* ImVec4 by value */
  void (*igPopStyleColor)(int count);                    /* always 1 */
  /* Style struct pointer (ImGuiStyle*), used to verify the FrameRounding offset. */
  void *(*igGetStyle)(void);
  /* Color enum name: passing 21/22/23 returns "Button"/"ButtonHovered"/
     "ButtonActive", which confirms the ImGuiCol values at runtime. */
  const char *(*igGetStyleColorName)(int col);
  /* Checkbox: *v is the on/off state, return is clicked-this-frame. Toolbox has
     its own click-only flip logic and keeps its state in tc_cfg, so it reads only
     the return value and never ImGui's copy of *v. */
  int (*igCheckbox)(const char *label, int *v);
  /* Whether the previous item (the button just drawn) is hovered; flags 0. Drives
     the toolbar auto-hide, falling back to click-only lifetime when the pointer is
     unavailable. */
  int (*igIsItemHovered)(int flags);
  /* Add drawing functions here as needed; business code touches only the table. */
} tc_imgui_api;

/* Valid after install; read-only (install completes before the drawing thread reads). */
extern tc_imgui_api tc_ig;

/* Diagnostics: appends one line to <this dll dir>/imgui_state.log (silent on
   failure, unbuffered). Use it for overlay state issues instead of hook.log, which
   the panel itself would flood. */
void tc_imgui_diag(const char *line);

#endif /* TC_IMGUI_API_H */
