/*
 * TCRV mmio-rt accelerator — reference implementation of the taken-over libm
 * functions (host side).
 *
 * ── What this is for ────────────────────────────────────────────────────
 * The accelerator must return exactly what picolibc returns.  Rather than
 * re-deriving the algorithms, the bodies below are copied from picolibc
 * 1.8.11 with only mechanical changes (fixed-width types, bit twiddling
 * inlined, the rounding-mode branch collapsed).  Being the same source is
 * what makes "same result" verifiable instead of hopeful.
 *
 * ── Why the copies are not built from picolibc ──────────────────────────
 * The game-side MOD has to implement the same semantics, and it cannot reuse
 * picolibc's build system.  This directory is therefore the authoritative
 * copy: the emulator compiles it directly, and the MOD copies it verbatim.
 * See README.md for the build flags both sides must use.
 *
 * ── Provenance ──────────────────────────────────────────────────────────
 *   tcm_ref_sqrtf / tcm_ref_sqrt
 *     core/lib/picolibc-1.8.11/libm/math/sf_sqrt.c  (sqrtf)
 *     core/lib/picolibc-1.8.11/libm/math/s_sqrt.c   (sqrt)
 *     picolibc 1.8.11, derived from Sun Microsystems fdlibm
 *     (Copyright (C) 1993 by Sun Microsystems, Inc.)
 *   tcm_ref_invalidf / tcm_ref_invalidd
 *     core/lib/picolibc-1.8.11/libm/common/math_errf_invalidf.c (and the
 *     double counterpart), with the fenv/errno machinery removed.
 */

#include "tcm_ref.h"

#include <stdint.h>

/* ══ invalid-operation result ═══════════════════════════════════════════
 * picolibc's __math_invalidf() computes VAL / VAL, i.e. 0.0f / 0.0f, rather
 * than returning a NaN constant:
 *
 *   static CONST_FORCE_FLOAT VAL = pick_float_except(0.0f, (float)NAN);
 *   __math_invalidf(float x) { x = pick_float_except(VAL / VAL, VAL); ... }
 *
 * (libm/common/math_errf_invalidf.c:32-40).  __FLOAT_NOEXCEPT is not defined
 * in this build, so pick_float_except() selects the division.
 *
 * The zero is volatile for a reason: with a plain 0.0f clang folds the
 * division at compile time into the canonical quiet NaN (0x7FC00000), while
 * the guest's path performs a real division on the host FPU and gets
 * 0xFFC00000.  picolibc marks its copy volatile for exactly the same reason
 * (CONST_FORCE_FLOAT is `const volatile float` under clang).  Keeping the
 * division real is what keeps this reference equal to the guest.
 *
 * NaN bit patterns are not promised to match the accelerator-absent
 * (compiler-rt soft-float) runtime -- see the design doc §10.2. */
static const volatile float tcm_ref_zero_f = 0.0f;
static const volatile double tcm_ref_zero_d = 0.0;

float tcm_ref_invalidf(float x) {
  if (x != x) /* NaN in: picolibc propagates it through x + x */
    return x + x;
  return tcm_ref_zero_f / tcm_ref_zero_f;
}

double tcm_ref_invalidd(double x) {
  if (x != x)
    return x + x;
  return tcm_ref_zero_d / tcm_ref_zero_d;
}

/* ══ float: sqrtf ═══════════════════════════════════════════════════════
 * Copied from sf_sqrt.c.  Only difference: the rounding-mode branch
 * (FE_DECL_ROUND / __is_nearest / __is_upward) is collapsed to the
 * round-to-nearest arm, because TCRV selects machine/fenv-softfloat.h and
 * therefore has no other mode.
 *
 * Correctly rounded for every input with round-to-nearest, so the accelerator
 * and the guest agree bit for bit -- including sqrt(+-0) = +-0. */
float tcm_ref_sqrtf(float x) {
  union {
    float f;
    uint32_t u;
  } v;
  float z;
  uint32_t r, hx;
  int32_t ix, s, q, m, t, i;

  v.f = x;
  ix = (int32_t)v.u;
  hx = (uint32_t)ix & 0x7fffffffu;

  /* take care of Inf and NaN */
  if (hx >= 0x7f800000u) {
    if (ix < 0 && !(hx > 0x7f800000u))
      return tcm_ref_invalidf(x); /* sqrt(-inf)=sNaN */
    return x + x;                 /* sqrt(NaN)=NaN, sqrt(+inf)=+inf */
  }

  /* take care of zero and -ves */
  if (hx == 0)
    return x; /* sqrt(+-0) = +-0 */
  if (ix < 0)
    return tcm_ref_invalidf(x); /* sqrt(-ve) = sNaN */

  /* normalize x */
  m = (ix >> 23);
  if (hx < 0x00800000u) { /* subnormal x */
    for (i = 0; (ix & 0x00800000L) == 0; i++)
      ix <<= 1;
    m -= i - 1;
  }
  m -= 127; /* unbias exponent */
  ix = (ix & 0x007fffffL) | 0x00800000L;
  if (m & 1) /* odd m, double x to make it even */
    ix += ix;
  m >>= 1; /* m = [m/2] */

  /* generate sqrt(x) bit by bit */
  ix += ix;
  q = s = 0;       /* q = sqrt(x) */
  r = 0x01000000L; /* r = moving bit from right to left */

  while (r != 0) {
    t = s + r;
    if (t <= ix) {
      s = t + r;
      ix -= t;
      q += r;
    }
    ix += ix;
    r >>= 1;
  }

  /* round to nearest (the only rounding mode this target has) */
  if (ix != 0)
    q += (q & 1);

  ix = (q >> 1) + 0x3f000000L;
  ix += (int32_t)((uint32_t)m << 23);
  v.u = (uint32_t)ix;
  z = v.f;
  return z;
}

/* ══ double: sqrt ═══════════════════════════════════════════════════════
 * Copied from s_sqrt.c (the 32-bit-word bit-by-bit algorithm, not the
 * Newton/reciproot sketches in the trailing comment of that file).  Same
 * single change: round-to-nearest only.
 *
 * EXTRACT_WORDS/INSERT_WORDS are replaced by shifts on the 64-bit pattern;
 * the guest is little-endian and every host this runs on is too, but doing it
 * by shift rather than by struct punning keeps it endian-independent. */
double tcm_ref_sqrt(double x) {
  union {
    double d;
    uint64_t u;
  } v;
  double z;
  uint32_t sign = 0x80000000u;
  uint32_t r, t1, s1, ix1, q1;
  int32_t ix0, s0, q, m, t, i;

  v.d = x;
  ix0 = (int32_t)(uint32_t)(v.u >> 32);
  ix1 = (uint32_t)(v.u & 0xffffffffu);

  /* take care of Inf and NaN */
  if ((ix0 & 0x7ff00000) == 0x7ff00000) {
    /* -inf: negative, exponent all ones, zero mantissa (== ix0 < 0 && !isnan) */
    if (ix0 < 0 && (ix0 & 0x000fffff) == 0 && ix1 == 0)
      return tcm_ref_invalidd(x); /* sqrt(-inf)=sNaN */
    return x + x;                 /* sqrt(NaN)=NaN, sqrt(+inf)=+inf */
  }
  /* take care of zero */
  if (ix0 <= 0) {
    if ((((uint32_t)ix0 & (~sign)) | ix1) == 0)
      return x; /* sqrt(+-0) = +-0 */
    else if (ix0 < 0)
      return tcm_ref_invalidd(x); /* sqrt(-ve) = sNaN */
  }
  /* normalize x */
  m = (ix0 >> 20);
  if (m == 0) { /* subnormal x */
    while (ix0 == 0) {
      m -= 21;
      ix0 |= (int32_t)(ix1 >> 11);
      ix1 <<= 21;
    }
    for (i = 0; (ix0 & 0x00100000) == 0; i++)
      ix0 <<= 1;
    m -= i - 1;
    if (i)
      ix0 |= (int32_t)(ix1 >> (32 - i));
    ix1 <<= i;
  }
  m -= 1023; /* unbias exponent */
  ix0 = (ix0 & 0x000fffff) | 0x00100000;
  if (m & 1) { /* odd m, double x to make it even */
    ix0 += ix0 + (int32_t)((ix1 & sign) >> 31);
    ix1 += ix1;
  }
  m >>= 1; /* m = [m/2] */

  /* generate sqrt(x) bit by bit */
  ix0 += ix0 + (int32_t)((ix1 & sign) >> 31);
  ix1 += ix1;
  q = q1 = s0 = s1 = 0; /* [q,q1] = sqrt(x) */
  r = 0x00200000;       /* r = moving bit from right to left */

  while (r != 0) {
    t = s0 + (int32_t)r;
    if (t <= ix0) {
      s0 = t + (int32_t)r;
      ix0 -= t;
      q += (int32_t)r;
    }
    ix0 += ix0 + (int32_t)((ix1 & sign) >> 31);
    ix1 += ix1;
    r >>= 1;
  }

  r = sign;
  while (r != 0) {
    t1 = s1 + r;
    t = s0;
    if ((t < ix0) || ((t == ix0) && (t1 <= ix1))) {
      s1 = t1 + r;
      if (((t1 & sign) == sign) && (s1 & sign) == 0)
        s0 += 1;
      ix0 -= t;
      if (ix1 < t1)
        ix0 -= 1;
      ix1 -= t1;
      q1 += r;
    }
    ix0 += ix0 + (int32_t)((ix1 & sign) >> 31);
    ix1 += ix1;
    r >>= 1;
  }

  /* round to nearest (the only rounding mode this target has) */
  if ((ix0 | (int32_t)ix1) != 0) {
    if (q1 == (uint32_t)0xffffffff) {
      q1 = 0;
      q += 1;
    } else
      q1 += (q1 & 1);
  }
  ix0 = (q >> 1) + 0x3fe00000;
  ix1 = q1 >> 1;
  if ((q & 1) == 1)
    ix1 |= sign;
  ix0 += (int32_t)((uint32_t)m << 20);
  v.u = ((uint64_t)(uint32_t)ix0 << 32) | (uint64_t)ix1;
  z = v.d;
  return z;
}
