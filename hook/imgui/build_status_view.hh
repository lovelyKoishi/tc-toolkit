/* build_status_view.hh - centered modal popup for the lazy-compile state (Windows UI).
 *
 * State comes from hook/compile/build_status_win.cc; drawn in the render-thread
 * ImGui frame from tc_toolbox_draw().
 */
#ifndef TC_BUILD_STATUS_VIEW_H
#define TC_BUILD_STATUS_VIEW_H

void tc_build_status_draw(void);

#endif /* TC_BUILD_STATUS_VIEW_H */
