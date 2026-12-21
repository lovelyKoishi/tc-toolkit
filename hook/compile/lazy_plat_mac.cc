/* lazy_plat_mac.cc - deferred compile platform primitives (macOS/arm64).
 *
 * pthread lock, hook.log sink plus panel broadcast, mach_vm_region readability,
 * mmap(MAP_JIT) executable memory, arm64 stub code, pthread_exit, usleep. The
 * protocol and flow live in `lazy_bridge.cc`, shared by both platforms.
 *
 * The MAP_JIT write-protect flip matches the product_setup_mac.cc copy path: on
 * arm64 a MAP_JIT region cannot be made writable in place with mprotect.
 */
#include <libkern/OSCacheControl.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <mach/vm_region.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#include "imgui_hook.hh" /* tc_ig_log_tap: broadcast the same line to the panel log window */
#include "lazy_plat.hh"
#include "support.hh" /* support::append_line: hook.log sink */

static pthread_mutex_t g_lock = PTHREAD_MUTEX_INITIALIZER;
static char g_log_dir[1024];

void lazy_plat_lock(void) { pthread_mutex_lock(&g_lock); }

void lazy_plat_unlock(void) { pthread_mutex_unlock(&g_lock); }

/* Line format `HH:MM:SS-<seq>-<event> <kv>` (event padded to 4 columns plus a
 * space), appended to hook.log and broadcast to the panel log window. Compiles out
 * under TC_NO_CAPTURE, like log_event in the shell: diagnostics are not a
 * feature. */
void lazy_plat_log(int32_t seq, const char *event, const char *kv) {
#ifndef TC_NO_CAPTURE
  char tm32[32];
  time_t now = time(NULL);
  struct tm tmv;
  localtime_r(&now, &tmv);
  strftime(tm32, sizeof tm32, "%H:%M:%S", &tmv);
  char line[320];
  int n = snprintf(line, sizeof line, "%s-%03d-%-4s %s", tm32, (int)seq,
                   event ? event : "", kv ? kv : "");
  if (n <= 0 || (size_t)n >= sizeof line)
    return;
  if (g_log_dir[0])
    support::append_line(g_log_dir, "hook.log", line);
  tc_ig_log_tap(line);
#else
  (void)seq;
  (void)event;
  (void)kv;
#endif
}

void lazy_plat_set_log_dir(const char *dir) {
  if (dir && *dir)
    snprintf(g_log_dir, sizeof g_log_dir, "%s", dir);
}

/* Readability: walk mach_vm_region; each region must be readable and [p, p+n)
 * must fall entirely inside consecutive readable regions. */
int lazy_plat_mem_readable(const void *p, size_t n) {
  if (!p || n == 0)
    return 0;
  mach_vm_address_t addr = (mach_vm_address_t)(uintptr_t)p;
  size_t remain = n;
  while (remain > 0) {
    mach_vm_address_t q = addr;
    mach_vm_size_t rsize = 0;
    vm_region_basic_info_data_64_t info;
    mach_msg_type_number_t cnt = VM_REGION_BASIC_INFO_COUNT_64;
    mach_port_t obj = MACH_PORT_NULL;
    if (mach_vm_region(mach_task_self(), &q, &rsize, VM_REGION_BASIC_INFO_64,
                       (vm_region_info_t)&info, &cnt, &obj) != KERN_SUCCESS)
      return 0;
    if (obj != MACH_PORT_NULL)
      mach_port_deallocate(mach_task_self(), obj);
    if (!(info.protection & VM_PROT_READ))
      return 0;
    const size_t avail = (size_t)(q + rsize - addr);
    if (avail >= remain)
      return 1;
    remain -= avail;
    addr += (mach_vm_address_t)avail;
  }
  return 1;
}

/* Executable memory: mmap(MAP_JIT) plus the write-protect flip. `*out_len` is
 * page-rounded because munmap needs the same value. */
void *lazy_plat_alloc_exec(const void *src, size_t n, size_t *out_len) {
  const size_t page = (size_t)sysconf(_SC_PAGESIZE);
  const size_t len = (n + page - 1) & ~(page - 1);
  if (len == 0)
    return NULL;
  void *p = mmap(NULL, len, PROT_READ | PROT_WRITE | PROT_EXEC,
                 MAP_PRIVATE | MAP_ANON | MAP_JIT, -1, 0);
  if (p == MAP_FAILED)
    return NULL;
  /* On arm64 a MAP_JIT region is not writable (W^X): drop write protection for
   * this thread before copying. */
  pthread_jit_write_protect_np(0);
  memcpy(p, src, n);
  sys_icache_invalidate(p, n);
  pthread_jit_write_protect_np(1);
  *out_len = len;
  return p;
}

void lazy_plat_free_exec(void *p, size_t len) {
  if (p && len)
    munmap(p, len);
}

/* Stub: arm64, 20 bytes of machine code (the bridge never returns, so no
 * fallback tail). It loads the bridge address into x16 in four 16-bit chunks
 * (movz for the low half, movk with lsl 16 / 32 / 48) and ends with blr x16. */
#define LAZY_STUB_CODE_LEN_ARM64 20

static int g_stub_built =
    0; /* 0 = not built / 1 = built (stub content never changes in a process) */

size_t lazy_plat_stub_code_len(void) { return LAZY_STUB_CODE_LEN_ARM64; }

void lazy_plat_ensure_stub(unsigned char *buf, void *bridge_fn) {
  if (g_stub_built)
    return;

  const uint64_t addr = (uint64_t)(uintptr_t)bridge_fn;
  uint32_t code[5];
  code[0] =
      0xD2800000u | ((uint32_t)(addr & 0xFFFFu) << 5) | 16u; /* movz x16 */
  code[1] = 0xF2A00000u | ((uint32_t)((addr >> 16) & 0xFFFFu) << 5) |
            16u; /* movk lsl16 */
  code[2] = 0xF2C00000u | ((uint32_t)((addr >> 32) & 0xFFFFu) << 5) |
            16u; /* movk lsl32 */
  code[3] = 0xF2E00000u | ((uint32_t)((addr >> 48) & 0xFFFFu) << 5) |
            16u;         /* movk lsl48 */
  code[4] = 0xD63F0200u; /* blr x16 */

  memcpy(buf + 8, code, sizeof code);

  const unsigned long long total = 8ull + LAZY_STUB_CODE_LEN_ARM64;
  const unsigned long long header =
      total | (1ull << 62); /* bit 62 tells the game not to free our buffer */
  memcpy(buf, &header, 8);

  g_stub_built = 1;
}

/* Thread exit, sleep, P cores, failure fallback. */
void lazy_plat_exit_thread(void) { pthread_exit(NULL); }

void lazy_plat_sleep_1ms(void) { usleep(1000); }

/* mac does not pin cores: 0 means "no reportable P-core count" and the bridge
 * then skips that log line. */
int lazy_plat_pin_pcores(void) { return 0; }

/* mac has no blocking dialog here: one on the JIT thread would stall
 * joinThreads, and there is no overlay to gate on. */
void lazy_plat_fail_notify(void) {}

/* Source original: on mac src_desc is already a NimStringDesc* (text at +8). */
void *lazy_plat_src_raw(char *base, int64_t len, lazy_nimstr *fake) {
  (void)len;
  (void)fake;
  return base;
}
