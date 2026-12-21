/* recompile_win.cc - panel button -> recompile on the game main thread (Windows).
 *
 * The exe carries COFF symbols, so both entries are addressed by RVA and verified
 * byte-for-byte against their prologues (any mismatch: no hook, game runs untouched):
 *   render_component_snapshots__main_u413 (0x4967D0) is called from main's render path
 *     with rcx=board, rdx=snapshot. It is not hit every frame (possibly once per session),
 *     so the detour only captures those two pointers.
 *   preorder_from_frontend__presenterZutilities_u17148 (0x32BDB0) is the game's
 *     "circuit changed -> recompile" entry: sim_stop_and_refresh -> reset_ui(board) ->
 *     preorder(head, progress, bool) -> compile_thread_send. Main thread only.
 * board and snapshot are locals on main's stack, alive for the whole process; snapshot is
 * a 0x17E8-byte circuit snapshot, the second argument of preorder_from_frontend.
 *
 * Trigger timing: the panel draw callback (igEndFrame hook) runs every frame and on the
 * same thread as main. So the button only sets pending, and once the frame's ImGui content
 * is done tc_recompile_frame consumes pending and issues one preorder_from_frontend - never
 * inside the button callback, which would run reset_ui mid-frame.
 *
 * loaded_level__modelZmodel95types_u841 (0x709CF0) is a NimString {int64 len; void* ptr}
 * read at runtime, used to skip the trigger while no level is loaded.
 */
/* clang-format off */
#define WIN32_LEAN_AND_MEAN
#include <stdint.h>
#include <string.h>
#include <windows.h>

#include "support.hh"
#include "inline_hook.hh"
#include "recompile.hh"
/* clang-format on */

#define RVA_RENDER_SNAPSHOTS 0x4967D0u
#define RVA_PREORDER_FROM_FRONTEND 0x32BDB0u
#define RVA_LOADED_LEVEL 0x709CF0u

static const unsigned char PAT_RENDER_SNAPSHOTS[13] = {
    0x41, 0x57, 0xB8, 0x08, 0x12, 0x00, 0x00,
    0x41, 0x56, 0x41, 0x55, 0x41, 0x54,
};
static const unsigned char PAT_PREORDER_FROM_FRONTEND[16] = {
    0x41, 0x56, 0xB8, 0x20, 0x18, 0x00, 0x00, 0x41,
    0x55, 0x41, 0x54, 0x55, 0x57, 0x56, 0x53, 0xE8,
};

typedef void (*preorder_from_frontend_fn)(void *board, void *snapshot);

static uint8_t *g_exe;
static preorder_from_frontend_fn g_preorder_from_frontend;
static volatile LONG g_installed;
static volatile LONG g_pending;
static volatile LONG g_captures;

/* Main thread only (capture writes, frame reads); the button thread only sets g_pending. */
static void *g_board;
static void *g_snapshot;

static int bytes_eq(const void *p, const unsigned char *pat, size_t n) {
  return p != NULL && memcmp(p, pat, n) == 0;
}

/* Light check on the global NimString: len is 0 on the main menu / with no level loaded,
 * and reset_ui would then look up campaign with an empty key (may abort). The len cap only
 * guards against garbage if the rva drifts. */
static int level_loaded(void) {
  const int64_t *s = (const int64_t *)(g_exe + RVA_LOADED_LEVEL);
  const int64_t len = s[0];
  const uintptr_t ptr = (uintptr_t)s[1];
  return len > 0 && len < 4096 && ptr > 0x10000u;
}

/* Detour on render_component_snapshots: only captures board / snapshot from main's stack,
 * and only overwrites when both are non-null (scene switch / exit paths pass null, so the
 * last good pointers are kept). */
static void tc_recompile_capture(void *board, void *snapshot) {
  if (!board || !snapshot)
    return;
  g_board = board;
  g_snapshot = snapshot;
  if (InterlockedIncrement(&g_captures) == 1)
    support::log(0, "recp", "state=captured");
}

/* End of the panel draw callback (main thread, inside the igEndFrame hook): consumes pending. */
void tc_recompile_frame(void) {
  if (InterlockedExchange(&g_pending, 0) == 0)
    return;

  if (!level_loaded()) {
    support::log(0, "recp", "skip=no_level");
    return;
  }
  if (!g_preorder_from_frontend || !g_board || !g_snapshot) {
    support::log(0, "recp", "skip=no_state");
    return;
  }

  support::log(
      0, "recp",
      "trigger=ui"); /* takes no compile sequence number (compile() allocates its own) */
  g_preorder_from_frontend(g_board, g_snapshot);
}

/* Panel button (main thread ImGui draw callback): only sets pending. */
void tc_recompile_request(void) { InterlockedExchange(&g_pending, 1); }

int tc_recompile_install(void) {
  if (g_installed)
    return 1;

  HMODULE exe = GetModuleHandleA(NULL);
  if (!exe)
    return 0;
  g_exe = (uint8_t *)exe;

  uint8_t *render_snapshots = g_exe + RVA_RENDER_SNAPSHOTS;
  uint8_t *preorder = g_exe + RVA_PREORDER_FROM_FRONTEND;
  if (!bytes_eq(render_snapshots, PAT_RENDER_SNAPSHOTS,
                sizeof PAT_RENDER_SNAPSHOTS) ||
      !bytes_eq(preorder, PAT_PREORDER_FROM_FRONTEND,
                sizeof PAT_PREORDER_FROM_FRONTEND)) {
    support::log(0, "recp", "skip=prologue_mismatch");
    return 0;
  }

  g_preorder_from_frontend = (preorder_from_frontend_fn)preorder;
  if (!tc_inline_hook_install_at(render_snapshots, tc_recompile_capture)) {
    support::log(0, "recp", "skip=hook_failed");
    return 0;
  }

  g_installed = 1;
  support::log(0, "recp", "hook=on");
  return 1;
}