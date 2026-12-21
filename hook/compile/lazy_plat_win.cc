/* lazy_plat_win.cc - deferred compile platform primitives (Windows/x64).
 *
 * Lock, log sink, VirtualQuery, VirtualAlloc, x64 stub code, ExitThread, Sleep,
 * P-core pinning, MessageBox fallback and the faked NimStr. The protocol and flow
 * live in `lazy_bridge.cc`, shared by both platforms.
 */
/* clang-format off */
#define WIN32_LEAN_AND_MEAN
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <windows.h>

#include "build_status.hh" /* tc_build_status_overlay_ready: gate for the failure dialog */
#include "lazy_plat.hh"
#include "support.hh" /* support::log / pin_current_thread_to_pcores */
/* clang-format on */

/* Lock: a CRITICAL_SECTION built lazily through INIT_ONCE. */
static INIT_ONCE g_once = INIT_ONCE_STATIC_INIT;
static CRITICAL_SECTION g_lock;

static BOOL CALLBACK lazy_init_once(PINIT_ONCE once, PVOID param, PVOID *ctx) {
  (void)once;
  (void)param;
  (void)ctx;
  InitializeCriticalSection(&g_lock);
  return TRUE;
}

void lazy_plat_lock(void) {
  InitOnceExecuteOnce(&g_once, lazy_init_once, NULL, NULL);
  EnterCriticalSection(&g_lock);
}

void lazy_plat_unlock(void) { LeaveCriticalSection(&g_lock); }

/* Logging goes through support, which owns the time/seq prefix and the event
 * alignment. */
void lazy_plat_log(int32_t seq, const char *event, const char *kv) {
#ifndef TC_NO_CAPTURE
  support::log((long)seq, event, kv);
#else
  (void)seq;
  (void)event;
  (void)kv;
#endif
}

/* win's support knows the hook.log directory, so the shell's value is
 * ignored. */
void lazy_plat_set_log_dir(const char *dir) { (void)dir; }

/* Readability via VirtualQuery State/Protect/RegionSize. */
int lazy_plat_mem_readable(const void *p, size_t n) {
  MEMORY_BASIC_INFORMATION mbi;
  if (!p)
    return 0;
  if (VirtualQuery(p, &mbi, sizeof mbi) == 0)
    return 0;
  if (mbi.State != MEM_COMMIT)
    return 0;
  if (mbi.Protect & (PAGE_NOACCESS | PAGE_GUARD))
    return 0;
  const char *base = (const char *)mbi.BaseAddress;
  const char *addr = (const char *)p;
  if (!base || addr < base)
    return 0;
  return (size_t)(addr - base) + n <= mbi.RegionSize;
}

/* Executable memory: VirtualAlloc(RWX) then copy. */
void *lazy_plat_alloc_exec(const void *src, size_t n, size_t *out_len) {
  void *p = VirtualAlloc(NULL, (SIZE_T)n, MEM_COMMIT | MEM_RESERVE,
                         PAGE_EXECUTE_READWRITE);
  if (!p)
    return NULL;
  memcpy(p, src, n);
  *out_len = n;
  return p;
}

/* VirtualFree(MEM_RELEASE) ignores the length; `len` only keeps the mac
 * signature. */
void lazy_plat_free_exec(void *p, size_t len) {
  (void)len;
  if (p)
    VirtualFree(p, 0, MEM_RELEASE);
}

/* Thread exit, sleep, P cores. */
void lazy_plat_exit_thread(void) { ExitThread(0); }

void lazy_plat_sleep_1ms(void) { Sleep(1); }

int lazy_plat_pin_pcores(void) {
  return support::pin_current_thread_to_pcores();
}

/* Source original: ref only accepts a NimStr (`{int64 len; void* p;}`), so fake
 * one here. */
void *lazy_plat_src_raw(char *base, int64_t len, lazy_nimstr *fake) {
  fake->len = len;
  fake->ptr = base;
  return (void *)fake;
}

/* Stub: x86-64, 36 bytes; both absolute addresses are baked in on first build.
 *
 *   48 83 E4 F0   and  rsp, -16    ; entered by jmp, so the stack may be misaligned
 *   48 83 EC 20   sub  rsp, 0x20   ; shadow space
 *   48 B8 <addr>  mov  rax, bridge
 *   FF D0         call rax
 *   31 C9         xor  ecx, ecx    ; the bridge should not return: fall back to
 *   48 B8 <addr>  mov  rax, ExitThread
 *   FF D0         call rax
 *   0F 0B         ud2
 *
 * This DLL is never unloaded, so its addresses stay valid. The header word sets
 * bit 62 (the game must not free our buffer) and the trailing 8 bytes of padding
 * absorb the game's memcpy overread. */
#define LAZY_STUB_CODE_LEN_X64 36

static volatile LONG g_stub_built =
    0; /* 0 = not built / 1 = building / 2 = built */

size_t lazy_plat_stub_code_len(void) { return LAZY_STUB_CODE_LEN_X64; }

void lazy_plat_ensure_stub(unsigned char *buf, void *bridge_fn) {
  for (;;) {
    LONG st = InterlockedCompareExchange(&g_stub_built, 1, 0);
    if (st == 0)
      break; /* this thread builds it */
    if (st == 2)
      return; /* already built */
    Sleep(0); /* another thread is building */
  }

  unsigned char *p = buf + 8;

  void *bridge_addr = bridge_fn;
  void *exit_addr = (void *)&ExitThread;

  *p++ = 0x48;
  *p++ = 0x83;
  *p++ = 0xE4;
  *p++ = 0xF0; /* and rsp, -16 */
  *p++ = 0x48;
  *p++ = 0x83;
  *p++ = 0xEC;
  *p++ = 0x20; /* sub rsp, 0x20 */
  *p++ = 0x48;
  *p++ = 0xB8;
  memcpy(p, &bridge_addr, 8);
  p += 8; /* mov rax, bridge */
  *p++ = 0xFF;
  *p++ = 0xD0; /* call rax */
  *p++ = 0x31;
  *p++ = 0xC9; /* xor ecx, ecx */
  *p++ = 0x48;
  *p++ = 0xB8;
  memcpy(p, &exit_addr, 8);
  p += 8; /* mov rax, ExitThread */
  *p++ = 0xFF;
  *p++ = 0xD0; /* call rax */
  *p++ = 0x0F;
  *p++ = 0x0B; /* ud2 */

  const unsigned long long total = 8ull + LAZY_STUB_CODE_LEN_X64;
  const unsigned long long header =
      total | (1ull << 62); /* bit 62 tells the game not to free our buffer */
  memcpy(buf, &header, 8);

  InterlockedExchange(&g_stub_built, 2);
}

/* Failure fallback: show a MessageBox when the status overlay is not up. user32
 * is not linked statically; the entry point is resolved from the loaded user32 on
 * demand. MB_TOPMOST, so even this fallback cannot sit behind the game window and
 * block the thread forever. */
void lazy_plat_fail_notify(void) {
#ifndef TC_HOOK_OFFLINE
  if (!tc_build_status_overlay_ready()) {
    HMODULE u = GetModuleHandleA("user32.dll");
    if (!u)
      u = LoadLibraryA("user32.dll");
    if (u) {
      typedef int(WINAPI * message_box_fn)(HWND, LPCSTR, LPCSTR, UINT);
      message_box_fn mb =
          (message_box_fn)(void *)GetProcAddress(u, "MessageBoxA");
      if (mb)
        mb(NULL, "Compile failed.", "tc-compiler",
           MB_OK | MB_ICONERROR | MB_SETFOREGROUND | MB_TOPMOST);
    }
  }
#endif
}
