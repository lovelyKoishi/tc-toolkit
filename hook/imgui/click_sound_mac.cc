/* click_sound_mac.cc - button click sound (macOS), AudioToolbox bound lazily via dlopen.
 *
 * Path base differs from Windows: the dylib lives in <Game>.app/Contents/MacOS/ and the
 * assets in Contents/Resources/, so the path goes one level up then into Resources/.
 * Failures stay silent (no wav, no symbols, or playback error).
 */
#include <dlfcn.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "click_sound.hh"
#include "support.hh" /* module_dir: location only, no business logic */

typedef int32_t tc_osstatus;
typedef uint32_t tc_ossig; /* SystemSoundID = UInt32 */
typedef const void *tc_cfalloc;
typedef void *tc_cfurl;
typedef const unsigned char *tc_cfchar;
typedef long tc_cfindex; /* CFIndex = long (same on arm64/x86_64) */

/* AudioServicesCreateSystemSoundID(CFURLRef inURL, SystemSoundID* outID) -> OSStatus */
typedef tc_osstatus (*tc_as_create_t)(tc_cfurl inURL, tc_ossig *outID);
/* AudioServicesPlaySystemSound(SystemSoundID) -> void */
typedef void (*tc_as_play_t)(tc_ossig sid);
/* CFURLCreateFromFileSystemRepresentation(CFAllocatorRef, const UInt8*, CFIndex, Boolean isDir)
     -> CFURLRef */
typedef tc_cfurl (*tc_cfurl_create_t)(tc_cfalloc alloc, tc_cfchar buf,
                                      tc_cfindex len, int isDir);
/* CFRelease(CFTypeRef) -> void - only used for CFURLRef, which is a CF object. SystemSoundID
     is a UInt32 handle, not a CF object: it is released via AudioServicesDisposeSystemSoundID,
     a symbol this file does not bind (one create+play per click; the system reclaims short
     sound handles internally). */
typedef void (*tc_cfrelease_t)(void *cf);

static struct {
  int state; /* 0 = untried, 1 = usable, -1 = unavailable (binding only, not whether this click played) */
  void *audio_lib; /* AudioToolbox.framework */
  void *cf_lib;    /* CoreFoundation.framework */
  tc_as_create_t create;
  tc_as_play_t play;
  tc_cfurl_create_t url_create;
  tc_cfrelease_t cf_release;
} g_snd;

/* Idempotent binding of the AudioServices + CF symbols (first call only; failure sets
 * state=-1 permanently). Returns 1 = usable. */
static int snd_bind(void) {
  if (g_snd.state)
    return g_snd.state > 0;
  g_snd.audio_lib =
      dlopen("/System/Library/Frameworks/AudioToolbox.framework/AudioToolbox",
             RTLD_LAZY | RTLD_LOCAL);
  g_snd.cf_lib = dlopen(
      "/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation",
      RTLD_LAZY | RTLD_LOCAL);
  if (g_snd.audio_lib) {
    g_snd.create = (tc_as_create_t)dlsym(g_snd.audio_lib,
                                         "AudioServicesCreateSystemSoundID");
    g_snd.play =
        (tc_as_play_t)dlsym(g_snd.audio_lib, "AudioServicesPlaySystemSound");
  }
  if (g_snd.cf_lib) {
    g_snd.url_create = (tc_cfurl_create_t)dlsym(
        g_snd.cf_lib, "CFURLCreateFromFileSystemRepresentation");
    g_snd.cf_release = (tc_cfrelease_t)dlsym(g_snd.cf_lib, "CFRelease");
  }
  if (!g_snd.create || !g_snd.play || !g_snd.url_create || !g_snd.cf_release) {
    g_snd.state = -1;
    return 0; /* framework or symbol missing: go silent, no retry */
  }
  g_snd.state = 1;
  return 1;
}

/* Build the wav path from module_dir (".../Contents/MacOS/"): go up one level to
 * ".../Contents/" then append Resources/asset/... Returns 0 on success, -1 otherwise. */
static int wav_path_mac(char *out, size_t cap) {
  const std::string own =
      support::module_dir(); /* .../Contents/MacOS/, trailing slash kept */
  if (own.empty())
    return -1;
  std::string dir = own;
  /* Strip the trailing "MacOS/": the bundle layout is always Contents/MacOS, no game
     name is hardcoded. */
  const char tail[] = "MacOS/";
  size_t tl = sizeof tail - 1;
  if (dir.size() < tl || dir.compare(dir.size() - tl, tl, tail) != 0)
    return -1;
  dir.resize(dir.size() - tl); /* .../Contents/ */
  int w = snprintf(out, cap, "%sResources/asset/audio/sound/button.wav",
                   dir.c_str());
  return (w > 0 && (size_t)w < cap) ? 0 : -1;
}

int tc_play_click(void) {
  if (!snd_bind())
    return 0; /* AudioServices/CF unavailable: go silent (binding is cached) */

  char wav[PATH_MAX];
  if (wav_path_mac(wav, sizeof wav) != 0)
    return 0; /* path not buildable: go silent */
  /* No file existence pre-check: CreateSystemSoundID fails on a missing file and we
        return 0. Note this creates and plays on EVERY click (not once at bind time). */
  tc_cfurl url = g_snd.url_create(NULL /* kCFAllocatorDefault */,
                                  (const unsigned char *)wav,
                                  (tc_cfindex)strlen(wav), 0 /* isDir */);
  if (!url)
    return 0;
  tc_ossig sid = 0;
  if (g_snd.create(url, &sid) != 0) { /* kAudioServicesNoError = 0 */
    g_snd.cf_release(url);
    return 0;
  }
  g_snd.play(sid);
  g_snd.cf_release(url);
  /* sid is not disposed: AudioServicesDisposeSystemSoundID is another symbol. One
        create per click leaks a UInt32 handle that the system reclaims. */
  return 1;
}