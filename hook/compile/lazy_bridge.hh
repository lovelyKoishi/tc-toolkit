/* lazy_bridge.hh - deferred compile mechanism, one header for both platforms.
 *
 * The game's compile() stores a source copy and returns a fake product (stub);
 * the stub calls the bridge function, which speaks the game's sim protocol:
 *   refresh -> only write settings[sim_last_command_id] (so wait_until_synced
 *              passes), no compile;
 *   quit    -> exit the thread (so joinThreads returns);
 *   run     -> only then call the shell's callback, copy into executable memory
 *              and jump to the product entry (never returns).
 *
 * Protocol parsing, waiting for run, failure drain and long-compile replay live
 * in `lazy_bridge.cc`; only stub code, executable memory and thread teardown are
 * per platform (`lazy_plat.hh`). This layer does not know ours/ref: the shell
 * picks the callback per the compiler setting of the moment.
 */
#ifndef TC_LAZY_BRIDGE_H
#define TC_LAZY_BRIDGE_H

#include <stdint.h>

#include "game_result.hh" /* tc_result: the one 40-byte Result shape, shared by both platforms */

/* Really compiles one source (supplied by the shell).
 *
 *   out       - caller's 40-byte Result, filled in the game's shape (tc_result)
 *   src_mut   - writable source copy (DCE blanks it in place)
 *   src_raw   - original source: a faked NimStr on win, a NimStringDesc* on mac
 *   src_wrote - caller already dumped hook_src_<seq>.si for the manifest
 *
 * The return value keeps the win shape (ref passes the worker's value through);
 * the bridge does not read it: success is judged from out.len/out.p, like the
 * game does.
 */
typedef void *(*tc_lazy_compile_fn)(tc_result *out, char *src_mut, int64_t slen,
                                    void *src_raw, int32_t flags, int32_t seq,
                                    int src_wrote);

/* Store one job's source (a copy), freeing the previous job's source and
 * executable memory. The caller has already taken a seq and dumped
 * hook_src_<seq>.si (src_wrote says whether that really happened).
 *
 * `log_dir` is the hook.log directory (NULL/empty = platform default, ignored on
 * win). Returns 1 = stored, so tc_lazy_fill_stub can be returned; 0 = not stored
 * (allocation failed, or the source lacks the sim protocol's `var commands` /
 * `var settings` and enums) and the caller must compile immediately, because a
 * stub without protocol info never syncs and the game exits. */
int tc_lazy_store(const char *src, int64_t slen, int32_t flags, int32_t seq,
                  int src_wrote, tc_lazy_compile_fn compile,
                  const char *log_dir);

/* Write the fake product (bridge stub) into the game's 40-byte Result; a NULL
 * out is a no-op. The stub is fixed machine code jumping to the bridge function
 * here (x64 aligned stack + shadow space; arm64 blr). */
void tc_lazy_fill_stub(tc_result *out);

/* Drop the pending source and the previous job's executable memory (not needed
 * on process exit). */
void tc_lazy_discard(void);

#endif /* TC_LAZY_BRIDGE_H */
