/* miniaudio + stb_vorbis implementation TU (one TU per single-header lib).
 * Separate so CMake can disable warnings (-w) for this third-party code while
 * audio.cc keeps -Wall/-Werror. miniaudio 0.11 has no Vorbis decoder: pull in
 * stb_vorbis header-only first (it defines STB_VORBIS_INCLUDE_STB_VORBIS_H so
 * miniaudio enables ogg decoding), then the miniaudio implementation, then
 * stb_vorbis.c again for its implementation. */
#define STB_VORBIS_HEADER_ONLY
#include "stb_vorbis.c"

#define MINIAUDIO_IMPLEMENTATION
#include "miniaudio.h"

#undef STB_VORBIS_HEADER_ONLY
#include "stb_vorbis.c"