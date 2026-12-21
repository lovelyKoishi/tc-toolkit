/*
 * Host-side compatibility shims for the copied picolibc sources.
 *
 * None of these names belong to the guest ABI; they exist because the copies
 * are plain picolibc translation units compiled on a Darwin host:
 *
 *   finite/finitef/__finite/__finitef
 *       BSD classification helper that fdlibm still calls.
 *   __issignaling/__issignalingf
 *       picolibc's sNaN test, provided by its libc, absent from the host.
 *   __isinfd/__isinff/__isnand/__isnanf
 *       GCC's -fsignaling-nans (applied to the reference model) defines
 *       __SUPPORT_SNAN__, which makes picolibc's <math.h> route isinf/isnan
 *       through these functions instead of the __builtin_* forms.  On the
 *       guest, rv32's machine/math.h supplies them as inlines; on the host
 *       nothing does, so mirror the builtin semantics here.  Both return the
 *       guest inline's 1/0 (not the builtin's signed -1) so a caller reading
 *       isinf()'s sign cannot diverge between the host reference model and
 *       the guest implementation.
 */
#include <stdint.h>

int finite(double x);
int finitef(float x);

int finite(double x) { return __builtin_isfinite(x); }
int finitef(float x) { return __builtin_isfinite(x); }
int __finite(double x) { return __builtin_isfinite(x); }
int __finitef(float x) { return __builtin_isfinite(x); }

int __isinfd(double x) { return __builtin_isinf_sign(x) != 0; }
int __isinff(float x) { return __builtin_isinf_sign(x) != 0; }
int __isnand(double x) { return __builtin_isnan(x) ? 1 : 0; }
int __isnanf(float x) { return __builtin_isnan(x) ? 1 : 0; }

/* A signalling NaN has an all-ones exponent, a non-zero mantissa and a clear
 * quiet bit. */
int __issignaling(double x) {
  union { double d; uint64_t u; } v;
  v.d = x;
  return (v.u & 0x7FF0000000000000ull) == 0x7FF0000000000000ull &&
         (v.u & 0x000FFFFFFFFFFFFFull) != 0 &&
         (v.u & 0x0008000000000000ull) == 0;
}
int __issignalingf(float x) {
  union { float f; uint32_t u; } v;
  v.f = x;
  return (v.u & 0x7F800000u) == 0x7F800000u &&
         (v.u & 0x007FFFFFu) != 0 && (v.u & 0x00400000u) == 0;
}
