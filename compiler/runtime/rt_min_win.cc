/* rt_min_win.cc - minimal Windows runtime.
 *
 * Provides `thread_exit()` (the program epilogue; the original compiler emits
 * `kernel32.'ExitThread'(0)`) and `tc_array_alloc()` for `array(<T>, n)`.
 * Everything is `extern "C"` because the assembler matches bare symbol names.
 * Undefined symbols such as `ExitThread` stay external: the assembler emits a
 * `movabs rax,imm64 ; jmp rax` trampoline for them.
 */
/* clang-format off */
#include <windows.h>
/* clang-format on */

extern "C" void thread_exit(void) { ExitThread(0); /* never returns */ }

/* `array(<T>, n)`: the 8-byte header before the payload holds `n << 16` (what `.len()`
 * reads), the payload is zeroed and elements are packed at their byte stride. Each
 * evaluation allocates fresh: `array(...)` can sit inside a per-cycle loop body, and a
 * per-call-site global would hand a later iteration the previous contents.
 *
 * `VirtualAlloc` instead of CRT `malloc` because CRT symbols cannot be resolved by
 * `ExternResolver`, while the host stubs `VirtualAlloc` deterministically (addresses
 * increase per request, committed pages are zero). Address determinism is part of the
 * harness contract. */
extern "C" void *tc_array_alloc(unsigned long long count,
                                unsigned long long elem_bytes) {
  const unsigned long long payload = count * elem_bytes;
  auto *p = static_cast<unsigned char *>(VirtualAlloc(
      NULL, 8 + payload, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE));
  if (p == NULL)
    return NULL;

  const unsigned long long header = count << 16;
  for (unsigned i = 0; i < 8; ++i)
    p[i] = static_cast<unsigned char>((header >> (8 * i)) & 0xFFu);
  /* Zero explicitly instead of relying on fresh pages being zero. The loop is volatile
     * so GCC does not fold it into `call memset`, a CRT symbol `ExternResolver` cannot
     * resolve, which would make the whole product fail to assemble. */
  volatile unsigned char *z = p + 8;
  for (unsigned long long i = 0; i < payload; ++i)
    z[i] = 0;
  return p + 8;
}
