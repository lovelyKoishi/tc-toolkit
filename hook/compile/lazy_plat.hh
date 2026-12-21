/* lazy_plat.hh - deferred compile platform primitives (one .cc per platform).
 *
 * Platform-dependent pieces live here: lock, log sink, address readability,
 * executable memory, stub code, thread teardown, sleep, P-core pinning, failure
 * notice and the source pointer shape. Everything else is shared in
 * `lazy_bridge.cc`, so the two platforms cannot drift.
 *
 * This header may only use <stdint.h> / <stddef.h> and the types below; it must
 * not include platform headers.
 */
#ifndef TC_LAZY_PLAT_H
#define TC_LAZY_PLAT_H

#include <stddef.h>
#include <stdint.h>

/* Max stub code length (x64 36 bytes / arm64 20 bytes); the shared side sizes
 * its buffer for the larger. */
#define LAZY_STUB_MAX_CODE 36

/* Fake descriptor for the source pointer handed to the compile callback: win's
 * ref backend only accepts a NimStr (`{int64 len; void* p;}`, data at p+8),
 * while mac's own src_desc is already a NimStringDesc*. */
typedef struct {
  int64_t len;
  void *ptr;
} lazy_nimstr;

/* Lock serializing store / bridge compile / product fetch. */
void lazy_plat_lock(void);
void lazy_plat_unlock(void);

/* One event line (time and seq prefix are added by the platform); event is
 * padded to 4 columns to match support::log(seq, event, kv). win only logs
 * "lazy" and "pin". */
void lazy_plat_log(int32_t seq, const char *event, const char *kv);

/* hook.log directory: win's support knows its own path (no-op here), mac gets
 * it injected by the shell. */
void lazy_plat_set_log_dir(const char *dir);

/* Is the protocol pointer readable (VirtualQuery / mach_vm_region). */
int lazy_plat_mem_readable(const void *p, size_t n);

/* Copy n bytes of src into executable memory; NULL on failure. */
void *lazy_plat_alloc_exec(const void *src, size_t n, size_t *out_len);
void lazy_plat_free_exec(void *p, size_t len);

/* Idempotently fill buf with [8-byte header][machine code]; the caller provides
 * an 8+36+8 buffer and `bridge_fn` is the bridge the stub jumps to. Building once
 * is synchronized inside (win Interlocked states, mac a single flag). */
void lazy_plat_ensure_stub(unsigned char *buf, void *bridge_fn);
size_t lazy_plat_stub_code_len(void);

/* Thread and scheduling. */
void lazy_plat_exit_thread(void)
    __attribute__((noreturn)); /* exit the current thread, never returns */
void lazy_plat_sleep_1ms(void);
int lazy_plat_pin_pcores(
    void); /* win pins to P cores and returns the count; mac returns 0 */

/* Last resort when the status overlay is not up: win shows a MessageBox, mac
 * does nothing. */
void lazy_plat_fail_notify(void);

/* win fills fake and returns it; mac ignores fake and returns base. */
void *lazy_plat_src_raw(char *base, int64_t len, lazy_nimstr *fake);

#endif /* TC_LAZY_PLAT_H */
