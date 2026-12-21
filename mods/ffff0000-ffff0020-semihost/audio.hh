/* semihost SOUND audio backend (internal).
 * audio_init() runs once from tc_mods_desc_v1(): resolves the plugin dir, no thread.
 * audio_play/reset_and_play/stop are called from the JIT CMD write callback and only
 * enqueue lock-free (no alloc, no lock, no block); a lazily started worker thread
 * decodes and plays. */
#ifndef TCM_SEMIHOST_AUDIO_H
#define TCM_SEMIHOST_AUDIO_H

#include <cstdint>

struct TcModsEngine;

namespace tcm {

/* Record engine for logging and resolve <plugin dir>/assets/default_notes. */
void audio_init(const TcModsEngine *engine);

/* Enqueue one note: id = asset file name, vol 0..255, pitch 8.8 fixed.
 * false = not enqueued (dir unknown / queue full); SOUND has no return value. */
bool audio_play(std::uint32_t id, std::uint32_t vol, std::uint32_t pitch);

/* Enqueue reset_and_play: stop all voices, then play the new note. */
bool audio_reset_and_play(std::uint32_t id, std::uint32_t vol,
                          std::uint32_t pitch);

/* Enqueue stop: stop all voices. */
bool audio_stop();

} // namespace tcm

#endif // TCM_SEMIHOST_AUDIO_H
