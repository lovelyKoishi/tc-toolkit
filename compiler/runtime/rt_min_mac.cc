/* rt_min_mac.cc - minimal macOS runtime (counterpart of the Windows one).
 *
 * codegen emits an implicit `call @thread_exit`, so this symbol must be provided here;
 * the reference compiler defines it in the stdlib prefix instead. Everything is
 * `extern "C"` because the assembler matches bare symbol names. `pthread_exit` stays
 * external: the assembler stubs it and the host resolves it by name at runtime.
 */
#include <pthread.h>
#include <stddef.h>

extern "C" void thread_exit(void) { pthread_exit(nullptr); /* never returns */ }

/* Allocation for `array(<T>, n)`, same layout as the Windows runtime: the 8-byte header
 * before the payload holds `count << 16` (what `.len()` reads), the payload start is
 * returned, the payload is zeroed and elements are packed at their byte stride. Each
 * evaluation allocates fresh because `array(...)` may sit in a per-cycle loop body.
 *
 * `malloc` resolves through dlsym here (the host falls back to RTLD_DEFAULT), unlike
 * Windows where CRT symbols have no deterministic stub.
 *
 * The zeroing loop is volatile so the compiler does not fold it into `memset`, which
 * would add one more external symbol for the host to resolve.
 */
extern "C" void *tc_array_alloc(unsigned long long count,
                                unsigned long long elem_bytes) {
  const unsigned long long payload = count * elem_bytes;
  unsigned char *p =
      static_cast<unsigned char *>(__builtin_malloc(8 + payload));
  if (p == nullptr)
    return nullptr;

  const unsigned long long header = count << 16;
  for (unsigned i = 0; i < 8; ++i)
    p[i] = static_cast<unsigned char>((header >> (8 * i)) & 0xFFu);
  volatile unsigned char *z = p + 8;
  for (unsigned long long i = 0; i < payload; ++i)
    z[i] = 0;
  return p + 8;
}