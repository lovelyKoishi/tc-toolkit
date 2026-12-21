/* click_sound_win.cc - button click sound (Windows), winmm PlaySoundA bound lazily.
 *
 * The wav sits next to the dll (flat layout: dll dir == game root), unlike the macOS
 * bundle layout. winmm is a system DLL, resolved via LoadLibrary + GetProcAddress so no
 * import library is added. Failures stay silent; a failed bind is cached.
 *
 * SND_ASYNC keeps playback off the render frame; SND_NODEFAULT keeps it truly silent
 * when the file is missing.
 */
/* clang-format off */
#include <stddef.h>
#include <stdio.h>

#include <windows.h>

#include "click_sound.hh"
#include "support.hh" /* support::module_dir: location only, no business logic */
/* clang-format on */

/* No <mmsystem.h> (avoids the multimedia headers and their import lib); the PlaySoundA
   fdwSound flags are spelled out here:
     SND_FILENAME  = 0x00020000  pszSound is a file name, not a resource or alias
     SND_ASYNC     = 0x00000001  play in background, do not block this frame
     SND_NODEFAULT = 0x00000002  no system default sound when the file is missing */
#define TC_SND_FILENAME 0x00020000L
#define TC_SND_ASYNC 0x00000001L
#define TC_SND_NODEFAULT 0x00000002L

typedef BOOL(WINAPI *playsound_t)(LPCSTR pszSound, HMODULE hmod,
                                  DWORD fdwSound);

static struct {
  int state; /* 0 = untried, 1 = usable, -1 = unavailable (binding only, not whether this click played) */
  playsound_t play;
  HMODULE
  lib; /* kept loaded after bind (system DLL, never FreeLibrary'd) */
} g_mm;

/* Idempotent binding of winmm PlaySoundA (first call only; failure sets state=-1
 * permanently). Returns 1 = usable. */
static int mm_bind(void) {
  if (g_mm.state)
    return g_mm.state > 0;
  HMODULE m = LoadLibraryA("winmm.dll");
  if (m)
    g_mm.play = (playsound_t)GetProcAddress(m, "PlaySoundA");
  if (!m || !g_mm.play) {
    g_mm.state = -1;
    if (m)
      FreeLibrary(m);
    return 0;
  }
  g_mm.state = 1;
  g_mm.lib = m; /* keep the handle so the module cannot be unloaded */
  return 1;
}

int tc_play_click(void) {
  if (!mm_bind())
    return 0; /* winmm unavailable: go silent (mm_bind caches the failure) */

  const std::string dir = support::module_dir(); /* trailing '\' included */
  if (dir.empty())
    return 0; /* own directory unknown: go silent */
  char path[MAX_PATH];
  int n = snprintf(path, sizeof path, "%sasset\\audio\\sound\\button.wav",
                   dir.c_str());
  if (n < 0 || (size_t)n >= sizeof path)
    return 0; /* path does not fit: go silent */
  /* No file existence pre-check: SND_FILENAME|SND_NODEFAULT already play nothing when
        the file is missing. Note PlaySoundA is called on EVERY click (not once at bind time). */
  return g_mm.play(path, NULL,
                   TC_SND_FILENAME | TC_SND_ASYNC | TC_SND_NODEFAULT)
             ? 1
             : 0;
}