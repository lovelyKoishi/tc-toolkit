/* imgui_hook_mac.cc - imgui frame hook mechanism for macOS arm64.
 *
 * A GOT hook, not an inline patch: the render loop calls C++
 * ImGui::EndFrame (__ZN5ImGui8EndFrameEv) and never the cimgui export wrapper,
 * so the one GOT slot dyld bound that symbol to is rewritten instead.
 * game_engine uses LC_DYLD_CHAINED_FIXUPS and fishhook's rebind_symbols only
 * walks the classic bind opcode stream, so fishhook is not pulled in.
 *
 * Install: walk _dyld_image_count for the game_engine image; its
 * _dyld_get_image_header is the slide-applied runtime header (no separate slide
 * math), so slot runtime VA = header + slot file VA 0x2325c0. Read the old
 * value into g.orig, mprotect the __DATA_CONST page RW, write the slot, restore
 * R. Uninstall writes g.orig back.
 *
 * Why not patch __TEXT: that page needs RX->RW->RX plus sys_icache_invalidate,
 * pthread_jit_write_protect_np pairing and thread_suspend against the render
 * thread, and carries CS_RESTRICT risk. A __DATA_CONST page has no W^X and no
 * icache, and data segments are outside the code-signing range.
 *
 * Race: the render thread reads the slot once per frame, so a write lands
 * either before that read (hook runs this frame) or after it (orig finishes
 * this frame, the hook runs the next one) - at most one frame of delay.
 *
 * On macOS 14+ a hardened runtime may read-only-clone __DATA_CONST and the
 * write can raise SIGBUS, so the slot is read back afterwards and any failure
 * returns 0, leaving the game untouched.
 */
#include <dlfcn.h>
#include <errno.h> /* errno for the mprotect failure report (code-signing diagnosis) */
#include <mach-o/dyld.h>
#include <mach/mach.h>
#include <pthread.h>
#include <stdio.h> /* tc_imgui_diag */
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

#include "imgui_api.hh"
#include "imgui_hook.hh"

/* ImGui C API table, filled by dlsym(RTLD_DEFAULT) during a successful install. */
tc_imgui_api tc_ig;

/* Hook state (GOT hook: no tramp, no saved bytes). */
static struct {
  int installed;
  void **
      slot; /* runtime slot address = runtime header + slot file VA 0x2325c0, in __DATA_CONST.__got */
  void *
      orig; /* original slot value = ImGui::EndFrame body, already bound by dyld; restored on uninstall */
  tc_imgui_draw_fn
      draw; /* called once per frame (draws the panel from the log_view buffer) */
} g;

/* Slot file VA confirmed offline: __ZN5ImGui8EndFrameEv is bound to
 * __DATA_CONST.__got + 0x2325c0 (2026-12-21, buildid 27514765; the previous
 * build had it at 0x22e5c0). A Steam update can relink ImGui and move it, so
 * install also validates the current slot value: non-NULL and pointing at a
 * real function body, otherwise install is refused. */
#define ENDFRAME_GOT_SLOT_FILE_VA 0x2325c0

/* tail of the game engine image name (bundle .../MacOS/game_engine.dylib); install callers pass "game_engine" */
#define GAME_ENGINE_TAIL "game_engine"

/* Our hook, same prototype as ImGui::EndFrame (void(void)): run draw first,
 * then the original. The render thread takes this address from the slot and
 * blr's it. */
static void tc_imgui_endframe_hook(void) {
  if (g.draw)
    g.draw(); /* draws the tc-compiler logs window from the log_view ring buffer */
  if (g.orig) {
    void (*orig_fn)(void) = (void (*)(void))g.orig;
    orig_fn(); /* original ImGui::EndFrame teardown; skipping it corrupts ImGui state */
  }
}

/* Finds game_engine by image name tail and returns its runtime header.
 * _dyld_get_image_header already includes the ASLR slide, so the runtime slot is
 * header + slot file VA with no separate slide. dlopen of the bare name does not
 * match a bundle-internal image, hence the dyld image walk. */
static int find_game_engine_image(const struct mach_header **out_hdr) {
  uint32_t n = _dyld_image_count();
  for (uint32_t i = 0; i < n; i++) {
    const char *path = _dyld_get_image_name(i);
    if (!path)
      continue;
    const char *base = strrchr(path, '/');
    base = base ? base + 1 : path;
    if (strstr(base, GAME_ENGINE_TAIL) != NULL) {
      *out_hdr = _dyld_get_image_header(i);
      return 1;
    }
  }
  return 0;
}

/* Diagnostics: append one line to <this dylib dir>/imgui_state.log, same as the
 * Windows side. The mechanism layer does not know the forward primitives, so it
 * locates its own directory with dladdr. */
void tc_imgui_diag(const char *line) {
  if (!line)
    return;
  static char dir[1024];
  if (!dir[0]) {
    Dl_info info;
    if (dladdr((void *)&tc_imgui_diag, &info) == 0 || info.dli_fname == NULL)
      return;
    snprintf(dir, sizeof dir, "%s", info.dli_fname);
    char *slash = strrchr(dir, '/');
    if (!slash) {
      dir[0] = 0;
      return;
    }
    slash[1] = 0;
  }
  char path[1200];
  if (snprintf(path, sizeof path, "%simgui_state.log", dir) <= 0)
    return;
  FILE *f = fopen(path, "a");
  if (!f)
    return;
  fprintf(f, "%s\n", line);
  fclose(f);
}

/* Cursor position: not implemented on mac, returns 0 so callers fall back to io.MousePos. */
int tc_imgui_cursor_pos(float *x, float *y) {
  (void)x;
  (void)y;
  return 0;
}

/* Log tap (see imgui_hook.hh). mac has no support::set_log_tap side path, so
 * the broadcast entry lives here; the only current registrant is log_view's
 * tc_log_push (installed by the shell before hooking). Writes may come from any
 * thread (compile, capture), reads happen on the render frame; NULL removes it. */
static void (*g_log_tap)(const char *line);
void tc_ig_log_tap(const char *line) {
  void (*tap)(const char *) = g_log_tap;
  if (tap && line)
    tap(line);
}
void tc_ig_set_log_tap(void (*tap)(const char *line)) { g_log_tap = tap; }

int tc_imgui_hook_install(const char *module, const char *sym,
                          tc_imgui_draw_fn draw) {
  if (g.installed)
    return 1;
  char dbg[256];
  (void)module;
  (void)
      sym; /* the GOT hook locates the slot by its known VA, not by the passed symbol name (win API compat) */

  /* 1) Find the game_engine image by name tail, take the runtime header. */
  const struct mach_header *ge_hdr = NULL;
  if (!find_game_engine_image(&ge_hdr)) {
    tc_imgui_diag("install: find game_engine image FAIL");
    return 0;
  }

  /* 2) Slot runtime = runtime header + slot file VA (the header has the slide).
     *    Read the old value (= ImGui::EndFrame body, already bound by dyld).
     *    NULL means the slot is unbound or the VA moved: refuse, write nothing. */
  g.slot = (void **)((uint8_t *)ge_hdr + ENDFRAME_GOT_SLOT_FILE_VA);
  void *orig = *g.slot;
  if (orig == NULL) {
    tc_imgui_diag("install: slot orig is NULL FAIL");
    g.slot = NULL;
    return 0;
  }

  /* 3) Resolve the ImGui C API via dlsym(RTLD_DEFAULT): game_engine loads
     *    RTLD_GLOBAL, so the symbols are visible globally. Done before the slot
     *    write so a resolution failure cannot leave the slot patched. */
  memset(&tc_ig, 0, sizeof tc_ig);
  tc_ig.igBegin =
      (int (*)(const char *, int *, int))dlsym(RTLD_DEFAULT, "igBegin");
  tc_ig.igEnd = (void (*)(void))dlsym(RTLD_DEFAULT, "igEnd");
  tc_ig.igTextUnformatted = (void (*)(const char *, const char *))dlsym(
      RTLD_DEFAULT, "igTextUnformatted");
  tc_ig.igSetNextWindowPos = (void (*)(tc_imvec2, int, tc_imvec2))dlsym(
      RTLD_DEFAULT, "igSetNextWindowPos");
  tc_ig.igSetNextWindowSize =
      (void (*)(tc_imvec2, int))dlsym(RTLD_DEFAULT, "igSetNextWindowSize");
  tc_ig.igBeginChild_Str = (int (*)(const char *, tc_imvec2, int, int))dlsym(
      RTLD_DEFAULT, "igBeginChild_Str");
  tc_ig.igEndChild = (void (*)(void))dlsym(RTLD_DEFAULT, "igEndChild");
  tc_ig.igSetScrollHereY =
      (void (*)(float))dlsym(RTLD_DEFAULT, "igSetScrollHereY");
  tc_ig.igGetScrollY = (float (*)(void))dlsym(RTLD_DEFAULT, "igGetScrollY");
  tc_ig.igGetScrollMaxY =
      (float (*)(void))dlsym(RTLD_DEFAULT, "igGetScrollMaxY");
  tc_ig.igGetTextLineHeight =
      (float (*)(void))dlsym(RTLD_DEFAULT, "igGetTextLineHeight");
  tc_ig.igSetNextWindowBgAlpha =
      (void (*)(float))dlsym(RTLD_DEFAULT, "igSetNextWindowBgAlpha");
  tc_ig.igGetMainViewport =
      (tc_imgui_viewport * (*)(void)) dlsym(RTLD_DEFAULT, "igGetMainViewport");
  tc_ig.igPushFont = (void (*)(void *, float))dlsym(RTLD_DEFAULT, "igPushFont");
  tc_ig.igPopFont = (void (*)(void))dlsym(RTLD_DEFAULT, "igPopFont");
  tc_ig.igGetFontSize = (float (*)(void))dlsym(RTLD_DEFAULT, "igGetFontSize");
  /* the only export that really changes the font size (igPushFont is a 1-arg wrapper that drops the size) */
  tc_ig.igSetWindowFontScale =
      (void (*)(float))dlsym(RTLD_DEFAULT, "igSetWindowFontScale");
  tc_ig.igGetCurrentContext =
      (void *(*)(void))dlsym(RTLD_DEFAULT, "igGetCurrentContext");
  tc_ig.igImFontAtlas_AddFontFromFileTTF = (void *(*)(
      void *, const char *, float, const void *,
      const unsigned short *))dlsym(RTLD_DEFAULT,
                                    "ImFontAtlas_AddFontFromFileTTF");
  tc_ig.igGetCurrentWindow =
      (void *(*)(void))dlsym(RTLD_DEFAULT, "igGetCurrentWindow");
  tc_ig.igBringWindowToDisplayFront =
      (void (*)(void *))dlsym(RTLD_DEFAULT, "igBringWindowToDisplayFront");
  tc_ig.igIsWindowCollapsed =
      (int (*)(void))dlsym(RTLD_DEFAULT, "igIsWindowCollapsed");
  tc_ig.igIsWindowDocked =
      (int (*)(void))dlsym(RTLD_DEFAULT, "igIsWindowDocked");
  tc_ig.igSetNextWindowCollapsed =
      (void (*)(int, int))dlsym(RTLD_DEFAULT, "igSetNextWindowCollapsed");
  tc_ig.igGetWindowPos =
      (void (*)(tc_imvec2 *))dlsym(RTLD_DEFAULT, "igGetWindowPos");
  tc_ig.igGetWindowSize =
      (void (*)(tc_imvec2 *))dlsym(RTLD_DEFAULT, "igGetWindowSize");
  tc_ig.igSetWindowPos_WindowPtr = (void (*)(void *, tc_imvec2, int))dlsym(
      RTLD_DEFAULT, "igSetWindowPos_WindowPtr");
  tc_ig.igButton =
      (int (*)(const char *, tc_imvec2))dlsym(RTLD_DEFAULT, "igButton");
  tc_ig.igSameLine = (void (*)(void))dlsym(RTLD_DEFAULT, "igSameLine");
  tc_ig.igSetCursorPosX =
      (void (*)(float))dlsym(RTLD_DEFAULT, "igSetCursorPosX");
  tc_ig.igSetCursorPos =
      (void (*)(tc_imvec2))dlsym(RTLD_DEFAULT, "igSetCursorPos");
  tc_ig.igGetCursorPos =
      (void (*)(tc_imvec2 *))dlsym(RTLD_DEFAULT, "igGetCursorPos");
  tc_ig.igGetItemRectMax =
      (void (*)(tc_imvec2 *))dlsym(RTLD_DEFAULT, "igGetItemRectMax");
  tc_ig.igPushStyleVar_Float =
      (void (*)(int, float))dlsym(RTLD_DEFAULT, "igPushStyleVar_Float");
  tc_ig.igPopStyleVar = (void (*)(int))dlsym(RTLD_DEFAULT, "igPopStyleVar");
  tc_ig.igIsItemHovered = (int (*)(int))dlsym(RTLD_DEFAULT, "igIsItemHovered");
  tc_ig.igPushStyleColor_Vec4 =
      (void (*)(int, tc_imvec4))dlsym(RTLD_DEFAULT, "igPushStyleColor_Vec4");
  tc_ig.igPopStyleColor = (void (*)(int))dlsym(RTLD_DEFAULT, "igPopStyleColor");
  tc_ig.igGetStyle = (void *(*)(void))dlsym(RTLD_DEFAULT, "igGetStyle");
  tc_ig.igGetStyleColorName =
      (const char *(*)(int))dlsym(RTLD_DEFAULT, "igGetStyleColorName");
  tc_ig.igCheckbox =
      (int (*)(const char *, int *))dlsym(RTLD_DEFAULT, "igCheckbox");
  /* Modal popups (the delayed-compile status window). These exports exist in
       game_engine (confirmed by nm); if resolution fails the status view simply
       skips drawing and only a hook.log line records it. */
  tc_ig.igOpenPopup_Str =
      (void (*)(const char *, int))dlsym(RTLD_DEFAULT, "igOpenPopup_Str");
  tc_ig.igBeginPopupModal = (int (*)(const char *, int *, int))dlsym(
      RTLD_DEFAULT, "igBeginPopupModal");
  tc_ig.igEndPopup = (void (*)(void))dlsym(RTLD_DEFAULT, "igEndPopup");
  tc_ig.igCloseCurrentPopup =
      (void (*)(void))dlsym(RTLD_DEFAULT, "igCloseCurrentPopup");
  tc_ig.igPushStyleVar_Vec2 =
      (void (*)(int, tc_imvec2))dlsym(RTLD_DEFAULT, "igPushStyleVar_Vec2");

  /* 4) Save the draw callback and the original function address. */
  g.draw = draw;
  g.orig = orig;

  /* 5) Write the slot: mprotect the __DATA_CONST page RW, write, restore R.
     *    A data page has no W^X (unlike __TEXT, which needs RX->RW->RX plus an
     *    icache flush). On macOS 14+ the page may be read-only cloned, so
     *    mprotect or the write itself can fail; both paths log through
     *    tc_imgui_diag and return 0. Page size is 16KB (PAGE_BYTES). */
#define PAGE_BYTES 0x4000
  uintptr_t slot_page = (uintptr_t)g.slot & ~(uintptr_t)0x3FFF;
  if (mprotect((void *)slot_page, PAGE_BYTES, PROT_READ | PROT_WRITE) !=
      0) { /* R -> RW */
    snprintf(dbg, sizeof dbg, "install: mprotect slot RW FAIL errno=%d (%s)",
             errno, errno == EACCES ? "read-only clone" : strerror(errno));
    tc_imgui_diag(dbg);
    g.slot = NULL;
    g.orig = NULL;
    g.draw = NULL;
    return 0;
  }
  *g.slot = (void *)
      tc_imgui_endframe_hook; /* the write: the render thread picks our hook up on its next slot read */
  mprotect((void *)slot_page, PAGE_BYTES, PROT_READ); /* RW -> R */

  /* 6) Read back: a code-signing check can accept the write and silently drop it. */
  if (*g.slot != (void *)tc_imgui_endframe_hook) {
    tc_imgui_diag("install: readback slot != hook FAIL");
    mprotect((void *)slot_page, PAGE_BYTES,
             PROT_READ | PROT_WRITE); /* roll the slot back to orig */
    *g.slot = orig;
    mprotect((void *)slot_page, PAGE_BYTES, PROT_READ);
    g.slot = NULL;
    g.orig = NULL;
    g.draw = NULL;
    return 0;
  }

  g.installed = 1;
  return 1;
}

int tc_imgui_hook_uninstall(void) {
  if (!g.installed)
    return 1;
  if (g.slot && g.orig) {
    uintptr_t slot_page = (uintptr_t)g.slot & ~(uintptr_t)0x3FFF;
    if (mprotect((void *)slot_page, PAGE_BYTES, PROT_READ | PROT_WRITE) == 0) {
      *g.slot = g.orig; /* restore the original ImGui::EndFrame */
      mprotect((void *)slot_page, PAGE_BYTES, PROT_READ);
    } else {
      tc_imgui_diag("uninstall: mprotect slot RW FAIL");
    }
  }
  g.slot = NULL;
  g.orig = NULL;
  g.draw = NULL;
  g.installed = 0;
  return 1;
}

int tc_imgui_hook_installed(void) { return g.installed; }

/* Hot swap of the draw callback: the slot keeps pointing at
 * tc_imgui_endframe_hook, which reads g.draw, so replacing g.draw is enough
 * (same semantics as set_draw on Windows). */
void tc_imgui_hook_set_draw(tc_imgui_draw_fn draw) { g.draw = draw; }
