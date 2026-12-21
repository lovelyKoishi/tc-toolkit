/* ui_scale.hh - single scale policy for the panel (business layer, cross-platform).
 *
 * Layout constants assume a 1080-high viewport, while the game font is a fixed
 * 45px at any resolution, so small windows break the UI first. Two rules, both
 * shrink-only (grown sizes are untested; only TC_UI_SCALE_MAX gates it):
 *   1) layout: s = viewport_h / TC_UI_REF_H, clamped to [MIN, MAX];
 *   2) font: min(want_px, viewport_h * ratio), panel body text uses
 *      TC_UI_FONT_RATIO.
 * The log monospace font is a fixed per-platform value and ignores scaling.
 * A missing or absurd viewport (same 40..20000 sanity range as tc_imgui_viewport)
 * yields no scaling instead of pushing the panel off-screen.
 *
 * Scale with igSetWindowFontScale, not igPushFont (its size argument is dropped
 * by this cimgui build). Usage: tc_ui_viewport() -> tc_ui_scale(vp) for layout,
 * tc_ui_cap_px(vp, want_px, TC_UI_FONT_RATIO) for fonts.
 */
#ifndef TC_UI_SCALE_H
#define TC_UI_SCALE_H

#include "imgui_api.hh" /* tc_imvec2 / tc_imgui_viewport / tc_ig */

/* Reference viewport height: constants keep their original values here. */
#define TC_UI_REF_H 1080.0f
/* Lower bound: below this the UI is unclickable (1080 x 0.55). */
#define TC_UI_SCALE_MIN 0.55f
/* Upper bound: 1.0 = shrink only. */
#define TC_UI_SCALE_MAX 1.0f
/* Panel body (button label) font cap = viewport height * this.
 * 2.0%: 1080 -> 21.6px, 816 -> 16.3px. */
#define TC_UI_FONT_RATIO 0.020f

/* Main viewport pos/size with a sanity check (absurd sizes count as missing).
 * Both out pointers may be NULL. Returns 1 if valid. */
static inline int tc_ui_viewport(tc_imvec2 *pos, tc_imvec2 *size) {
  if (!tc_ig.igGetMainViewport)
    return 0;
  const tc_imgui_viewport *vp = tc_ig.igGetMainViewport();
  if (!vp)
    return 0;
  if (vp->size.x <= 40.0f || vp->size.x >= 20000.0f)
    return 0;
  if (vp->size.y <= 40.0f || vp->size.y >= 20000.0f)
    return 0;
  if (pos)
    *pos = vp->pos;
  if (size)
    *size = vp->size;
  return 1;
}

/* Layout scale factor; NULL (invalid viewport) returns 1.0, keeping original sizes. */
static inline float tc_ui_scale(const tc_imvec2 *vp_size) {
  if (!vp_size)
    return 1.0f;
  float s = vp_size->y / TC_UI_REF_H;
  if (s > TC_UI_SCALE_MAX)
    s = TC_UI_SCALE_MAX;
  if (s < TC_UI_SCALE_MIN)
    s = TC_UI_SCALE_MIN;
  return s;
}

/* Font cap: want_px is the unscaled pixel size; returns min(want_px, viewport_h *
 * ratio). Never raises the value, so callers can tell whether scaling is needed.
 * NULL viewport or non-positive want_px returns want_px. */
static inline float tc_ui_cap_px(const tc_imvec2 *vp_size, float want_px,
                                 float ratio) {
  if (!vp_size || want_px <= 0.0f)
    return want_px;
  const float cap = vp_size->y * ratio;
  return (want_px < cap) ? want_px : cap;
}

#endif /* TC_UI_SCALE_H */