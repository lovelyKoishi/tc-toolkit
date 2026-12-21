/*
 * TCRV mmio-rt accelerator — host-side implementation.
 *
 * All arithmetic is performed with host float / double / int64 so the guest
 * compiler runtime gets correctly rounded results.  Operations complete
 * synchronously on the CMD store.
 *
 * The host is treated as a normal GCC/Clang target (macOS, MinGW): complex
 * arithmetic uses the native _Complex type and small integer helpers use the
 * compiler builtins.  Only the binary16 conversions are written out by hand,
 * because native _Float16 support is not guaranteed across MinGW GCC versions.
 */

#include "mmiort.h"

#include <complex.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "libm_ref/tcm_ref.h"
#include "tcm_mmio_rt.h"

/* ── aperture state ───────────────────────────────────────────────────── */
static uint32_t g_rt_flags;
static uint32_t g_rt_arg[8];
static uint32_t g_rt_res[4];
static uint32_t g_rt_cmd;

/* ── argument / result accessors ──────────────────────────────────────── */
#define A32(n) (g_rt_arg[(n)])
#define A64(n)                                                                 \
  ((uint64_t)g_rt_arg[2 * (n)] | ((uint64_t)g_rt_arg[2 * (n) + 1] << 32))
#define AF32(n) u32_to_f32(A32(n))
#define AF64(n) u64_to_f64(A64(n))

#define R32(v) (g_rt_res[0] = (uint32_t)(v))
#define R64(v)                                                                 \
  do {                                                                         \
    uint64_t r64_ = (uint64_t)(v);                                             \
    g_rt_res[0] = (uint32_t)r64_;                                              \
    g_rt_res[1] = (uint32_t)(r64_ >> 32);                                      \
  } while (0)
/* second 64-bit result slot (divmod remainder / complex imaginary part) */
#define R64HI(v)                                                               \
  do {                                                                         \
    uint64_t r64_ = (uint64_t)(v);                                             \
    g_rt_res[2] = (uint32_t)r64_;                                              \
    g_rt_res[3] = (uint32_t)(r64_ >> 32);                                      \
  } while (0)
#define RF32(v) R32(f32_to_u32(v))
#define RF64(v) R64(f64_to_u64(v))

/* ── bit casts ────────────────────────────────────────────────────────── */
static float u32_to_f32(uint32_t u) {
  union {
    uint32_t u;
    float f;
  } x;
  x.u = u;
  return x.f;
}
static uint32_t f32_to_u32(float f) {
  union {
    uint32_t u;
    float f;
  } x;
  x.f = f;
  return x.u;
}
static double u64_to_f64(uint64_t u) {
  union {
    uint64_t u;
    double d;
  } x;
  x.u = u;
  return x.d;
}
static uint64_t f64_to_u64(double d) {
  union {
    uint64_t u;
    double d;
  } x;
  x.d = d;
  return x.u;
}

/* ── libm verify (shadow reference model) ─────────────────────────────────
 * In -mmiort=verify mode every libm opcode is computed twice: the guest's
 * result comes from mmiort/libm_ref (the copy of picolibc's algorithm), and
 * an independent host implementation (the platform libm) is compared against
 * it bit for bit.
 *
 * Comparing the reference model against itself would prove nothing -- it IS
 * the guest's result.  The platform libm is the independent side, which is
 * what catches a mis-transcribed constant or a dropped rounding step.
 *
 * Only operations whose result IEEE 754 determines uniquely can be checked
 * this way; sqrt is correctly rounded, so any difference is a real bug.  The
 * transcendental families added later are NOT uniquely determined and will
 * need a weaker check (isnan / classification only).
 */
static bool g_rt_verify;

/* Either condition would silently change results, and neither is visible from
 * the aperture code, so assert them once at startup. */
static void rt_verify_env_check(void) {
  /* round-to-nearest: 1.0 + half an ulp must round back to 1.0 */
  volatile double one = 1.0;
  volatile double half_ulp = 0x1p-53;
  if (one + half_ulp != one) {
    fprintf(stderr, "[mmiort] verify FAIL: host FP rounding is not "
                    "round-to-nearest\n");
    abort();
  }
  /* subnormals must not be flushed: 2^-1022 * 0.5 is subnormal, not zero */
  volatile double tiny = 0x1p-1022;
  if (tiny * 0x1p-1 == 0.0) {
    fprintf(stderr, "[mmiort] verify FAIL: host FP has FTZ/DAZ enabled "
                    "(subnormals are flushed)\n");
    abort();
  }
#ifdef FLT_EVAL_METHOD
  if (FLT_EVAL_METHOD != 0) {
    fprintf(stderr, "[mmiort] verify FAIL: FLT_EVAL_METHOD is %d, expected 0 "
                    "(excess precision would break double math)\n",
            (int)FLT_EVAL_METHOD);
    abort();
  }
#endif
}

void mmio_rt_set_verify(bool verify) {
  g_rt_verify = verify;
  if (verify)
    rt_verify_env_check();
  fprintf(stderr, "[mmiort] libm verify %s\n", verify ? "enabled" : "disabled");
}

static void rt_verify_f32(const char *what, uint32_t a, float ref,
                          float host) {
  if (f32_to_u32(ref) == f32_to_u32(host))
    return;
  fprintf(stderr,
          "[mmiort] verify FAIL: %s(0x%08x)\n"
          "  reference model (guest result) 0x%08x\n"
          "  host platform libm            0x%08x\n",
          what, a, f32_to_u32(ref), f32_to_u32(host));
  abort();
}

static void rt_verify_f64(const char *what, uint64_t a, double ref,
                          double host) {
  if (f64_to_u64(ref) == f64_to_u64(host))
    return;
  fprintf(stderr,
          "[mmiort] verify FAIL: %s(0x%016llx)\n"
          "  reference model (guest result) 0x%016llx\n"
          "  host platform libm            0x%016llx\n",
          what, (unsigned long long)a, (unsigned long long)f64_to_u64(ref),
          (unsigned long long)f64_to_u64(host));
  abort();
}

/* Integer-returning opcodes (ilogb) must be compared as integers.  Squeezing
 * the result through a float both hides real differences - -2147483647 and
 * INT_MIN round to the same -2147483648.0f - and invents fake ones. */
static void rt_verify_i32(const char *what, unsigned long long a, int ref,
                          int host) {
  if (ref == host)
    return;
  fprintf(stderr,
          "[mmiort] verify FAIL: %s(0x%llx)\n"
          "  reference model (guest result) %d\n"
          "  host platform libm             %d\n",
          what, a, ref, host);
  abort();
}

/* ── IEEE-exact families: serve/oracle selection ─────────────────────────
 * TCM_RT_LIBM_EXACT_LOCAL (mmiort.h) picks which side feeds the guest for
 * the mandated-exact families.  The serve/oracle helpers are complementary,
 * so the verify-mode cross-check stays non-tautological under either
 * setting: if host libm and the vendored picolibc copy ever disagree on a
 * mandated-exact result, verify aborts with the bits. */
#if TCM_RT_LIBM_EXACT_LOCAL
  #define RT_EXACT_UN_SERVE_F32(name, x)      name(x)
  #define RT_EXACT_UN_SERVE_F64(name, x)      name(x)
  #define RT_EXACT_UN_ORACLE_F32(name, x)     tcm_ref_##name(x)
  #define RT_EXACT_UN_ORACLE_F64(name, x)     tcm_ref_##name(x)
  #define RT_EXACT_BIN_SERVE_F32(name, x, y)  name(x, y)
  #define RT_EXACT_BIN_SERVE_F64(name, x, y)  name(x, y)
  #define RT_EXACT_BIN_ORACLE_F32(name, x, y) tcm_ref_##name(x, y)
  #define RT_EXACT_BIN_ORACLE_F64(name, x, y) tcm_ref_##name(x, y)
#else
  #define RT_EXACT_UN_SERVE_F32(name, x)      tcm_ref_##name(x)
  #define RT_EXACT_UN_SERVE_F64(name, x)      tcm_ref_##name(x)
  #define RT_EXACT_UN_ORACLE_F32(name, x)     name(x)
  #define RT_EXACT_UN_ORACLE_F64(name, x)     name(x)
  #define RT_EXACT_BIN_SERVE_F32(name, x, y)  tcm_ref_##name(x, y)
  #define RT_EXACT_BIN_SERVE_F64(name, x, y)  tcm_ref_##name(x, y)
  #define RT_EXACT_BIN_ORACLE_F32(name, x, y) name(x, y)
  #define RT_EXACT_BIN_ORACLE_F64(name, x, y) name(x, y)
#endif

#define RT_LIBM_UN_CASE_EXACT(name32, name64, op32, op64)                      \
  case op32: {                                                                 \
    float x = AF32(0);                                                         \
    float r = RT_EXACT_UN_SERVE_F32(name32, x);                                \
    if (g_rt_verify)                                                           \
      rt_verify_f32(#name32, f32_to_u32(x), r, RT_EXACT_UN_ORACLE_F32(name32, x)); \
    RF32(r);                                                                   \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double x = AF64(0);                                                        \
    double r = RT_EXACT_UN_SERVE_F64(name64, x);                               \
    if (g_rt_verify)                                                           \
      rt_verify_f64(#name64, f64_to_u64(x), r, RT_EXACT_UN_ORACLE_F64(name64, x)); \
    RF64(r);                                                                   \
    break;                                                                     \
  }

#define RT_LIBM_BIN_CASE_EXACT(name32, name64, op32, op64)                     \
  case op32: {                                                                 \
    float x = AF32(0), y = AF32(1);                                            \
    float r = RT_EXACT_BIN_SERVE_F32(name32, x, y);                            \
    if (g_rt_verify)                                                           \
      rt_verify_f32(#name32, f32_to_u32(x), r,                                 \
                    RT_EXACT_BIN_ORACLE_F32(name32, x, y));                    \
    RF32(r);                                                                   \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double x = AF64(0), y = AF64(1);                                           \
    double r = RT_EXACT_BIN_SERVE_F64(name64, x, y);                           \
    if (g_rt_verify)                                                           \
      rt_verify_f64(#name64, f64_to_u64(x), r,                                 \
                    RT_EXACT_BIN_ORACLE_F64(name64, x, y));                    \
    RF64(r);                                                                   \
    break;                                                                     \
  }

/* ── comparisons (compiler-rt semantics) ──────────────────────────────────
 * __lesf2 / __eqsf2 / __ltsf2 / __nesf2: a<b -> -1, a==b -> 0, a>b -> 1,
 *                                        unordered -> 1
 * __gesf2 / __gtsf2:                     a<b or unordered -> -1, a==b -> 0,
 *                                        a>b -> 1
 * __unordsf2:                            1 when either operand is NaN
 */
static int le_f32(float a, float b) {
  if (a != a || b != b)
    return 1;
  if (a < b)
    return -1;
  if (a == b)
    return 0;
  return 1;
}
static int ge_f32(float a, float b) {
  if (a != a || b != b)
    return -1;
  if (a < b)
    return -1;
  if (a == b)
    return 0;
  return 1;
}
static int le_f64(double a, double b) {
  if (a != a || b != b)
    return 1;
  if (a < b)
    return -1;
  if (a == b)
    return 0;
  return 1;
}
static int ge_f64(double a, double b) {
  if (a != a || b != b)
    return -1;
  if (a < b)
    return -1;
  if (a == b)
    return 0;
  return 1;
}
static int unord_f32(float a, float b) { return (a != a) || (b != b); }
static int unord_f64(double a, double b) { return (a != a) || (b != b); }

/* ── IEEE binary16 <-> binary32 ───────────────────────────────────────── */
static float half_to_f32(uint16_t h) {
  uint32_t sign = (uint32_t)(h & 0x8000u) << 16;
  uint32_t exp = (h >> 10) & 0x1Fu;
  uint32_t mant = h & 0x3FFu;
  uint32_t bits;
  if (exp == 0) {
    if (mant == 0) {
      bits = sign;
    } else {
      int e = -1;
      do {
        e++;
        mant <<= 1;
      } while ((mant & 0x400u) == 0);
      mant &= 0x3FFu;
      bits = sign | ((uint32_t)(127 - 15 - e) << 23) | (mant << 13);
    }
  } else if (exp == 0x1Fu) {
    bits = sign | 0x7F800000u | (mant << 13);
  } else {
    bits = sign | ((exp + 112u) << 23) | (mant << 13);
  }
  return u32_to_f32(bits);
}

static uint16_t f32_to_half(float f) {
  uint32_t x = f32_to_u32(f);
  uint32_t sign = (x >> 16) & 0x8000u;
  uint32_t mag = x & 0x7FFFFFFFu;
  int exp = (int)(mag >> 23) - 127;
  uint32_t mant = mag & 0x7FFFFFu;

  if (mag >= 0x7F800000u) /* inf / nan */
    return (uint16_t)(sign | 0x7C00u | (mag > 0x7F800000u ? 0x200u : 0u));
  if (mag == 0)
    return (uint16_t)sign;
  if (exp > 15)
    return (uint16_t)(sign | 0x7C00u); /* overflow -> inf */

  if (exp >= -14) {
    uint32_t h = ((uint32_t)(exp + 15) << 10) | (mant >> 13);
    uint32_t rem = mant & 0x1FFFu;
    if (rem > 0x1000u || (rem == 0x1000u && (h & 1u))) {
      h++;
      if ((h & 0x7C00u) == 0x7C00u)
        return (uint16_t)(sign | 0x7C00u);
    }
    return (uint16_t)(sign | h);
  }

  /* subnormal / underflow */
  if (exp < -24)
    return (uint16_t)sign;
  mant |= 0x800000u;
  {
    int shift = -14 - exp; /* 1..10 */
    uint32_t h = mant >> (shift + 13);
    uint32_t rem = mant & ((1u << (shift + 13)) - 1u);
    uint32_t halfway = 1u << (shift + 12);
    if (rem > halfway || (rem == halfway && (h & 1u)))
      h++;
    return (uint16_t)(sign | h);
  }
}

/* ── complex arithmetic (explicit, MSVC-safe) ─────────────────────────── */
static void c32_mul(float ar, float ai, float br, float bi, float *rr,
                    float *ri) {
  float _Complex r = (ar + ai * _Complex_I) * (br + bi * _Complex_I);
  *rr = __real__ r;
  *ri = __imag__ r;
}
static void c32_div(float ar, float ai, float br, float bi, float *rr,
                    float *ri) {
  float _Complex r = (ar + ai * _Complex_I) / (br + bi * _Complex_I);
  *rr = __real__ r;
  *ri = __imag__ r;
}
static void c64_mul(double ar, double ai, double br, double bi, double *rr,
                    double *ri) {
  double _Complex r = (ar + ai * _Complex_I) * (br + bi * _Complex_I);
  *rr = __real__ r;
  *ri = __imag__ r;
}
static void c64_div(double ar, double ai, double br, double bi, double *rr,
                    double *ri) {
  double _Complex r = (ar + ai * _Complex_I) / (br + bi * _Complex_I);
  *rr = __real__ r;
  *ri = __imag__ r;
}

/* ── powi (same algorithm as compiler-rt __powisf2/__powidf2) ─────────── */
static float powi_f32(float a, int32_t b) {
  const int recip = b < 0;
  float r = 1.0f;
  for (;;) {
    if (b & 1)
      r *= a;
    b /= 2;
    if (b == 0)
      break;
    a *= a;
  }
  return recip ? 1.0f / r : r;
}
static double powi_f64(double a, int32_t b) {
  const int recip = b < 0;
  double r = 1.0;
  for (;;) {
    if (b & 1)
      r *= a;
    b /= 2;
    if (b == 0)
      break;
    a *= a;
  }
  return recip ? 1.0 / r : r;
}

/* ── overflow-checked integer helpers ─────────────────────────────────── */
static int ovf_add64(int64_t a, int64_t b, int64_t *r) {
  return __builtin_add_overflow(a, b, r);
}
static int ovf_sub64(int64_t a, int64_t b, int64_t *r) {
  return __builtin_sub_overflow(a, b, r);
}
static int ovf_mul64(int64_t a, int64_t b, int64_t *r) {
  return __builtin_mul_overflow(a, b, r);
}
static int ovf_add32(int32_t a, int32_t b, int32_t *r) {
  return __builtin_add_overflow(a, b, r);
}
static int ovf_sub32(int32_t a, int32_t b, int32_t *r) {
  return __builtin_sub_overflow(a, b, r);
}
static int ovf_mul32(int32_t a, int32_t b, int32_t *r) {
  return __builtin_mul_overflow(a, b, r);
}

/* ── bit helpers ──────────────────────────────────────────────────────── */
static int clz64(uint64_t x) { return x ? __builtin_clzll(x) : 64; }
static int ctz64(uint64_t x) { return x ? __builtin_ctzll(x) : 64; }
static int popcount64(uint64_t x) { return __builtin_popcountll(x); }
static int ffs64(uint64_t x) { return x ? __builtin_ctzll(x) + 1 : 0; }
static uint64_t bswap64(uint64_t x) { return __builtin_bswap64(x); }
static int clz32(uint32_t x) { return x ? __builtin_clz(x) : 32; }
static int ctz32(uint32_t x) { return x ? __builtin_ctz(x) : 32; }
static int popcount32(uint32_t x) { return __builtin_popcount(x); }
static int ffs32(uint32_t x) { return x ? __builtin_ctz(x) + 1 : 0; }
static uint32_t bswap32(uint32_t x) { return __builtin_bswap32(x); }

/* ── shifts (compiler-rt semantics) ───────────────────────────────────── */
static int64_t shl64(int64_t a, int32_t b) {
  if (b <= 0)
    return a;
  if (b >= 64)
    return 0;
  return (int64_t)((uint64_t)a << b);
}
static int64_t shr64(int64_t a, int32_t b) {
  if (b <= 0)
    return a;
  if (b >= 64)
    return a < 0 ? -1 : 0;
  return a >> b; /* arithmetic shift on GCC/Clang */
}
static int64_t ushr64(int64_t a, int32_t b) {
  if (b <= 0)
    return a;
  if (b >= 64)
    return 0;
  return (int64_t)((uint64_t)a >> b);
}

/* ── opcode execution ─────────────────────────────────────────────────── */
static void rt_execute(uint32_t op) {
  g_rt_flags = 0;
  memset(g_rt_res, 0, sizeof(g_rt_res));

  switch (op) {
  case TCM_RT_OP_NOOP:
    break;

  /* ---- f32 arithmetic ---- */
  case TCM_RT_OP_ADD_F32:
    RF32(AF32(0) + AF32(1));
    break;
  case TCM_RT_OP_SUB_F32:
    RF32(AF32(0) - AF32(1));
    break;
  case TCM_RT_OP_MUL_F32:
    RF32(AF32(0) * AF32(1));
    break;
  case TCM_RT_OP_DIV_F32:
    RF32(AF32(0) / AF32(1));
    break;
  case TCM_RT_OP_NEG_F32:
    RF32(-AF32(0));
    break;

  /* ---- f64 arithmetic ---- */
  case TCM_RT_OP_ADD_F64:
    RF64(AF64(0) + AF64(1));
    break;
  case TCM_RT_OP_SUB_F64:
    RF64(AF64(0) - AF64(1));
    break;
  case TCM_RT_OP_MUL_F64:
    RF64(AF64(0) * AF64(1));
    break;
  case TCM_RT_OP_DIV_F64:
    RF64(AF64(0) / AF64(1));
    break;
  case TCM_RT_OP_NEG_F64:
    RF64(-AF64(0));
    break;

  /* ---- f32 comparisons ---- */
  case TCM_RT_OP_CMP_EQ_F32:
  case TCM_RT_OP_CMP_NE_F32:
  case TCM_RT_OP_CMP_LE_F32:
  case TCM_RT_OP_CMP_LT_F32:
  case TCM_RT_OP_CMP_F32:
    R32((uint32_t)le_f32(AF32(0), AF32(1)));
    break;
  case TCM_RT_OP_CMP_GE_F32:
  case TCM_RT_OP_CMP_GT_F32:
    R32((uint32_t)ge_f32(AF32(0), AF32(1)));
    break;
  case TCM_RT_OP_CMP_UNORD_F32:
    R32((uint32_t)unord_f32(AF32(0), AF32(1)));
    break;

  /* ---- f64 comparisons ---- */
  case TCM_RT_OP_CMP_EQ_F64:
  case TCM_RT_OP_CMP_NE_F64:
  case TCM_RT_OP_CMP_LE_F64:
  case TCM_RT_OP_CMP_LT_F64:
  case TCM_RT_OP_CMP_F64:
    R32((uint32_t)le_f64(AF64(0), AF64(1)));
    break;
  case TCM_RT_OP_CMP_GE_F64:
  case TCM_RT_OP_CMP_GT_F64:
    R32((uint32_t)ge_f64(AF64(0), AF64(1)));
    break;
  case TCM_RT_OP_CMP_UNORD_F64:
    R32((uint32_t)unord_f64(AF64(0), AF64(1)));
    break;

  /* ---- float / half conversions ---- */
  case TCM_RT_OP_SF2DF:
    RF64((double)AF32(0));
    break;
  case TCM_RT_OP_DF2SF:
    RF32((float)AF64(0));
    break;
  case TCM_RT_OP_HF2SF:
    RF32(half_to_f32((uint16_t)(A32(0) & 0xFFFFu)));
    break;
  case TCM_RT_OP_SF2HF:
    R32((uint32_t)f32_to_half(AF32(0)));
    break;
  case TCM_RT_OP_DF2HF:
    R32((uint32_t)f32_to_half((float)AF64(0)));
    break;

  /* ---- float -> integer ---- */
  /* KNOWN ISSUE: these are plain host C casts, i.e. UB for out-of-range /
   * NaN inputs, so the result follows the *host* ISA, not compiler-rt:
   *   arm64 host (fcvtzs/fcvtzu)  : saturates; NaN -> 0
   *   x86-64 host (cvttss2si etc.): indefinite 0x8000... / wraps unsigned
   * compiler-rt's deterministic semantics (fp_fixint_impl.inc,
   * fp_fixuint_impl.inc) are:
   *   NaN          -> saturate BY SIGN (+NaN -> INTMAX/UINTMAX, -NaN -> INTMIN/0)
   *   s, |v| in [2^(W-1), 2^W) -> exact truncation, low W bits wrap (no saturate)
   *   s, |v| >= 2^W -> +INTMAX / -INTMIN
   *   u, v < 0 (incl. -NaN) -> 0;   u, v >= 2^W -> UINTMAX
   * In-range inputs (the only ones a non-UB program can produce) agree
   * everywhere.  Fix these 8 opcodes with a bit-level fixint/fixuint port if
   * exact cross-host / cross-runtime (clang-rt vs mmio-rt) equality of UB
   * inputs ever matters. */
  case TCM_RT_OP_FIX_F32_S32:
    R32((uint32_t)(int32_t)AF32(0));
    break;
  case TCM_RT_OP_FIX_F32_S64:
    R64((uint64_t)(int64_t)AF32(0));
    break;
  case TCM_RT_OP_FIX_F32_U32:
    R32((uint32_t)AF32(0));
    break;
  case TCM_RT_OP_FIX_F32_U64:
    R64((uint64_t)AF32(0));
    break;
  case TCM_RT_OP_FIX_F64_S32:
    R32((uint32_t)(int32_t)AF64(0));
    break;
  case TCM_RT_OP_FIX_F64_S64:
    R64((uint64_t)(int64_t)AF64(0));
    break;
  case TCM_RT_OP_FIX_F64_U32:
    R32((uint32_t)AF64(0));
    break;
  case TCM_RT_OP_FIX_F64_U64:
    R64((uint64_t)AF64(0));
    break;

  /* ---- integer -> float ---- */
  case TCM_RT_OP_FLOAT_S32_F32:
    RF32((float)(int32_t)A32(0));
    break;
  case TCM_RT_OP_FLOAT_S64_F32:
    RF32((float)(int64_t)A64(0));
    break;
  case TCM_RT_OP_FLOAT_U32_F32:
    RF32((float)A32(0));
    break;
  case TCM_RT_OP_FLOAT_U64_F32:
    RF32((float)A64(0));
    break;
  case TCM_RT_OP_FLOAT_S32_F64:
    RF64((double)(int32_t)A32(0));
    break;
  case TCM_RT_OP_FLOAT_S64_F64:
    RF64((double)(int64_t)A64(0));
    break;
  case TCM_RT_OP_FLOAT_U32_F64:
    RF64((double)A32(0));
    break;
  case TCM_RT_OP_FLOAT_U64_F64:
    RF64((double)A64(0));
    break;

  /* ---- powi (compiler runtime: __powisf2 / __powidf2) ---- */
  case TCM_RT_OP_POW_F32:
    RF32(powi_f32(AF32(0), (int32_t)A32(2)));
    break;
  case TCM_RT_OP_POW_F64:
    RF64(powi_f64(AF64(0), (int32_t)A32(2)));
    break;

  /* ---- complex (arg0=a.re, arg1=a.im, arg2=b.re, arg3=b.im) ---- */
  /* 32-bit complex: re = RES0 (slot 0 low), im = RES2 (slot 1 low) */
  case TCM_RT_OP_MUL_C32: {
    float rr, ri;
    c32_mul(AF32(0), AF32(2), AF32(4), AF32(6), &rr, &ri);
    g_rt_res[0] = f32_to_u32(rr);
    g_rt_res[2] = f32_to_u32(ri); /* slot 1 */
    break;
  }
  case TCM_RT_OP_DIV_C32: {
    float rr, ri;
    c32_div(AF32(0), AF32(2), AF32(4), AF32(6), &rr, &ri);
    g_rt_res[0] = f32_to_u32(rr);
    g_rt_res[2] = f32_to_u32(ri); /* slot 1 */
    break;
  }
  case TCM_RT_OP_MUL_C64: {
    double rr, ri;
    c64_mul(AF64(0), AF64(1), AF64(2), AF64(3), &rr, &ri);
    RF64(rr);
    R64HI(f64_to_u64(ri));
    break;
  }
  case TCM_RT_OP_DIV_C64: {
    double rr, ri;
    c64_div(AF64(0), AF64(1), AF64(2), AF64(3), &rr, &ri);
    RF64(rr);
    R64HI(f64_to_u64(ri));
    break;
  }

  /* ---- i64 arithmetic ---- */
  case TCM_RT_OP_MUL_I64:
    R64((uint64_t)A64(0) * (uint64_t)A64(1));
    break;
  case TCM_RT_OP_NEG_I64:
    R64((uint64_t)(-(int64_t)A64(0)));
    break;
  case TCM_RT_OP_DIV_I64: {
    int64_t a = (int64_t)A64(0), b = (int64_t)A64(1);
    if (b == 0) {
      R64(0);
      break;
    }
    if (a == INT64_MIN && b == -1) {
      R64((uint64_t)INT64_MIN);
      break;
    }
    R64((uint64_t)(a / b));
    break;
  }
  case TCM_RT_OP_MOD_I64: {
    int64_t a = (int64_t)A64(0), b = (int64_t)A64(1);
    if (b == 0) {
      R64(0);
      break;
    }
    if (a == INT64_MIN && b == -1) {
      R64(0);
      break;
    }
    R64((uint64_t)(a % b));
    break;
  }
  case TCM_RT_OP_UDIV_I64: {
    uint64_t b = A64(1);
    R64(b == 0 ? 0 : A64(0) / b);
    break;
  }
  case TCM_RT_OP_UMOD_I64: {
    uint64_t b = A64(1);
    R64(b == 0 ? 0 : A64(0) % b);
    break;
  }
  case TCM_RT_OP_DIVMOD_I64: {
    int64_t a = (int64_t)A64(0), b = (int64_t)A64(1), q = 0, r = 0;
    if (b != 0) {
      if (a == INT64_MIN && b == -1) {
        q = INT64_MIN;
        r = 0;
      } else {
        q = a / b;
        r = a % b;
      }
    }
    R64((uint64_t)q);
    R64HI((uint64_t)r);
    break;
  }
  case TCM_RT_OP_UDIVMOD_I64: {
    uint64_t a = A64(0), b = A64(1), q = 0, r = 0;
    if (b != 0) {
      q = a / b;
      r = a % b;
    }
    R64(q);
    R64HI(r);
    break;
  }

  /* ---- i64 shifts ---- */
  case TCM_RT_OP_SHL_I64:
    R64((uint64_t)shl64((int64_t)A64(0), (int32_t)A32(2)));
    break;
  case TCM_RT_OP_SHR_I64:
    R64((uint64_t)shr64((int64_t)A64(0), (int32_t)A32(2)));
    break;
  case TCM_RT_OP_USHR_I64:
    R64((uint64_t)ushr64((int64_t)A64(0), (int32_t)A32(2)));
    break;

  /* ---- i64 bit manipulation ---- */
  case TCM_RT_OP_FFS_I64:
    R32((uint32_t)ffs64(A64(0)));
    break;
  case TCM_RT_OP_CLZ_I64:
    R32((uint32_t)clz64(A64(0)));
    break;
  case TCM_RT_OP_CTZ_I64:
    R32((uint32_t)ctz64(A64(0)));
    break;
  case TCM_RT_OP_POPCOUNT_I64:
    R32((uint32_t)popcount64(A64(0)));
    break;
  case TCM_RT_OP_PARITY_I64:
    R32((uint32_t)(popcount64(A64(0)) & 1));
    break;
  case TCM_RT_OP_BSWAP_I64:
    R64(bswap64(A64(0)));
    break;

  /* ---- i64 comparison / overflow-checked ---- */
  case TCM_RT_OP_CMP_I64: {
    int64_t a = (int64_t)A64(0), b = (int64_t)A64(1);
    R32(a < b ? 0u : (a == b ? 1u : 2u));
    break;
  }
  case TCM_RT_OP_UCMP_I64: {
    uint64_t a = A64(0), b = A64(1);
    R32(a < b ? 0u : (a == b ? 1u : 2u));
    break;
  }
  case TCM_RT_OP_ABSV_I64: {
    int64_t a = (int64_t)A64(0), r;
    if (a == INT64_MIN) {
      r = INT64_MIN;
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    } else {
      r = a < 0 ? -a : a;
    }
    R64((uint64_t)r);
    break;
  }
  case TCM_RT_OP_NEGV_I64: {
    int64_t a = (int64_t)A64(0), r;
    if (a == INT64_MIN) {
      r = INT64_MIN;
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    } else {
      r = -a;
    }
    R64((uint64_t)r);
    break;
  }
  case TCM_RT_OP_ADDV_I64: {
    int64_t r;
    if (ovf_add64((int64_t)A64(0), (int64_t)A64(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R64((uint64_t)r);
    break;
  }
  case TCM_RT_OP_SUBV_I64: {
    int64_t r;
    if (ovf_sub64((int64_t)A64(0), (int64_t)A64(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R64((uint64_t)r);
    break;
  }
  case TCM_RT_OP_MULV_I64:
  case TCM_RT_OP_MULO_I64: {
    int64_t r;
    if (ovf_mul64((int64_t)A64(0), (int64_t)A64(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R64((uint64_t)r);
    break;
  }

  /* ---- i32 division ---- */
  case TCM_RT_OP_DIV_I32: {
    int32_t a = (int32_t)A32(0), b = (int32_t)A32(1);
    if (b == 0) {
      R32(0);
      break;
    }
    if (a == INT32_MIN && b == -1) {
      R32((uint32_t)INT32_MIN);
      break;
    }
    R32((uint32_t)(a / b));
    break;
  }
  case TCM_RT_OP_MOD_I32: {
    int32_t a = (int32_t)A32(0), b = (int32_t)A32(1);
    if (b == 0) {
      R32(0);
      break;
    }
    if (a == INT32_MIN && b == -1) {
      R32(0);
      break;
    }
    R32((uint32_t)(a % b));
    break;
  }
  case TCM_RT_OP_UDIV_I32: {
    uint32_t b = A32(1);
    R32(b == 0 ? 0u : A32(0) / b);
    break;
  }
  case TCM_RT_OP_UMOD_I32: {
    uint32_t b = A32(1);
    R32(b == 0 ? 0u : A32(0) % b);
    break;
  }
  case TCM_RT_OP_DIVMOD_I32: {
    int32_t a = (int32_t)A32(0), b = (int32_t)A32(1), q = 0, r = 0;
    if (b != 0) {
      if (a == INT32_MIN && b == -1) {
        q = INT32_MIN;
      } else {
        q = a / b;
        r = a % b;
      }
    }
    g_rt_res[0] = (uint32_t)q;
    g_rt_res[2] = (uint32_t)r; /* slot 1 */
    break;
  }
  case TCM_RT_OP_UDIVMOD_I32: {
    uint32_t a = A32(0), b = A32(1), q = 0, r = 0;
    if (b != 0) {
      q = a / b;
      r = a % b;
    }
    g_rt_res[0] = q;
    g_rt_res[2] = r; /* slot 1 */
    break;
  }

  /* ---- i32 bit manipulation ---- */
  case TCM_RT_OP_FFS_I32:
    R32((uint32_t)ffs32(A32(0)));
    break;
  case TCM_RT_OP_CLZ_I32:
    R32((uint32_t)clz32(A32(0)));
    break;
  case TCM_RT_OP_CTZ_I32:
    R32((uint32_t)ctz32(A32(0)));
    break;
  case TCM_RT_OP_POPCOUNT_I32:
    R32((uint32_t)popcount32(A32(0)));
    break;
  case TCM_RT_OP_PARITY_I32:
    R32((uint32_t)(popcount32(A32(0)) & 1));
    break;
  case TCM_RT_OP_BSWAP_I32:
    R32(bswap32(A32(0)));
    break;

  /* ---- i32 overflow-checked ---- */
  case TCM_RT_OP_ABSV_I32: {
    int32_t a = (int32_t)A32(0), r;
    if (a == INT32_MIN) {
      r = INT32_MIN;
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    } else {
      r = a < 0 ? -a : a;
    }
    R32((uint32_t)r);
    break;
  }
  case TCM_RT_OP_NEGV_I32: {
    int32_t a = (int32_t)A32(0), r;
    if (a == INT32_MIN) {
      r = INT32_MIN;
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    } else {
      r = -a;
    }
    R32((uint32_t)r);
    break;
  }
  case TCM_RT_OP_ADDV_I32: {
    int32_t r;
    if (ovf_add32((int32_t)A32(0), (int32_t)A32(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R32((uint32_t)r);
    break;
  }
  case TCM_RT_OP_SUBV_I32: {
    int32_t r;
    if (ovf_sub32((int32_t)A32(0), (int32_t)A32(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R32((uint32_t)r);
    break;
  }
  case TCM_RT_OP_MULV_I32:
  case TCM_RT_OP_MULO_I32: {
    int32_t r;
    if (ovf_mul32((int32_t)A32(0), (int32_t)A32(1), &r))
      g_rt_flags |= TCM_RT_FLAG_OVERFLOW;
    R32((uint32_t)r);
    break;
  }

  /* ---- libm: 幂根 / 精确族 ---- */
  /* The exact families are IEEE/C-mandated, so the vendored picolibc copy and
   * the platform libm are bit-identical here by definition;
   * TCM_RT_LIBM_EXACT_LOCAL (mmiort.h) only moves WHICH side serves the
   * guest, and the cross-check stays meaningful either way. */
  RT_LIBM_UN_CASE_EXACT(sqrtf, sqrt, TCM_RT_OP_LIBM_SQRT_F32, TCM_RT_OP_LIBM_SQRT_F64)

  /* ---- libm: 舍入 ---- */
  /* Same split as sqrt (TCM_RT_LIBM_EXACT_LOCAL).  All six are exact in the
   * IEEE sense, so any difference is a real bug. */
#define RT_LIBM_UN_CASE(name32, name64, op32, op64)                            \
  case op32: {                                                                 \
    float x = AF32(0);                                                         \
    float r = tcm_ref_##name32(x);                                             \
    if (g_rt_verify)                                                           \
      rt_verify_f32(#name32, f32_to_u32(x), r, name32(x));                     \
    RF32(r);                                                                   \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double x = AF64(0);                                                        \
    double r = tcm_ref_##name64(x);                                            \
    if (g_rt_verify)                                                           \
      rt_verify_f64(#name64, f64_to_u64(x), r, name64(x));                     \
    RF64(r);                                                                   \
    break;                                                                     \
  }

/* NOVERIFY exists for two reasons, both about the platform libm being an
 * unusable oracle rather than about the accelerator:
 *
 *   - Transcendental functions are NOT uniquely determined by IEEE 754.
 *     picolibc ships fdlibm; the host ships its own polynomial, and the two
 *     legitimately differ in the last bit (cos(-4.85) is the case that showed
 *     it).  A bit comparison there would be a false alarm.
 *   - Bessel functions of order 0/1 are not declared by every host libm at
 *     all (macOS hides j0f/y0f behind feature macros).
 *
 * These are still checked for "same code as picolibc" -- they just cannot be
 * checked against the platform.  Exactly-specified operations (sqrt, the
 * rounding family, logb) keep the strong cross-check. */
#define RT_LIBM_UN_CASE_NOVERIFY(name32, name64, op32, op64)                   \
  case op32: {                                                                 \
    RF32(tcm_ref_##name32(AF32(0)));                                           \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    RF64(tcm_ref_##name64(AF64(0)));                                           \
    break;                                                                     \
  }

  RT_LIBM_UN_CASE_EXACT(floorf, floor, TCM_RT_OP_LIBM_FLOOR_F32, TCM_RT_OP_LIBM_FLOOR_F64)
  RT_LIBM_UN_CASE_EXACT(ceilf, ceil, TCM_RT_OP_LIBM_CEIL_F32, TCM_RT_OP_LIBM_CEIL_F64)
  RT_LIBM_UN_CASE_EXACT(truncf, trunc, TCM_RT_OP_LIBM_TRUNC_F32, TCM_RT_OP_LIBM_TRUNC_F64)
  RT_LIBM_UN_CASE_EXACT(roundf, round, TCM_RT_OP_LIBM_ROUND_F32, TCM_RT_OP_LIBM_ROUND_F64)
  RT_LIBM_UN_CASE_EXACT(rintf, rint, TCM_RT_OP_LIBM_RINT_F32, TCM_RT_OP_LIBM_RINT_F64)
  RT_LIBM_UN_CASE_EXACT(nearbyintf, nearbyint, TCM_RT_OP_LIBM_NEARBYINT_F32,
                  TCM_RT_OP_LIBM_NEARBYINT_F64)
  RT_LIBM_UN_CASE_NOVERIFY(cbrtf, cbrt, TCM_RT_OP_LIBM_CBRTF_F32, TCM_RT_OP_LIBM_CBRT_F64)
  RT_LIBM_UN_CASE_NOVERIFY(sinf, sin, TCM_RT_OP_LIBM_SINF_F32, TCM_RT_OP_LIBM_SIN_F64)
  RT_LIBM_UN_CASE_NOVERIFY(cosf, cos, TCM_RT_OP_LIBM_COSF_F32, TCM_RT_OP_LIBM_COS_F64)
  RT_LIBM_UN_CASE_NOVERIFY(tanf, tan, TCM_RT_OP_LIBM_TANF_F32, TCM_RT_OP_LIBM_TAN_F64)
  RT_LIBM_UN_CASE_NOVERIFY(asinf, asin, TCM_RT_OP_LIBM_ASINF_F32, TCM_RT_OP_LIBM_ASIN_F64)
  RT_LIBM_UN_CASE_NOVERIFY(acosf, acos, TCM_RT_OP_LIBM_ACOSF_F32, TCM_RT_OP_LIBM_ACOS_F64)
  RT_LIBM_UN_CASE_NOVERIFY(atanf, atan, TCM_RT_OP_LIBM_ATANF_F32, TCM_RT_OP_LIBM_ATAN_F64)
  RT_LIBM_UN_CASE_NOVERIFY(expf, exp, TCM_RT_OP_LIBM_EXPF_F32, TCM_RT_OP_LIBM_EXP_F64)
  RT_LIBM_UN_CASE_NOVERIFY(expm1f, expm1, TCM_RT_OP_LIBM_EXPM1F_F32, TCM_RT_OP_LIBM_EXPM1_F64)
  RT_LIBM_UN_CASE_NOVERIFY(logf, log, TCM_RT_OP_LIBM_LOGF_F32, TCM_RT_OP_LIBM_LOG_F64)
  RT_LIBM_UN_CASE_NOVERIFY(log10f, log10, TCM_RT_OP_LIBM_LOG10F_F32, TCM_RT_OP_LIBM_LOG10_F64)
  RT_LIBM_UN_CASE_NOVERIFY(log1pf, log1p, TCM_RT_OP_LIBM_LOG1PF_F32, TCM_RT_OP_LIBM_LOG1P_F64)
  RT_LIBM_UN_CASE_NOVERIFY(sinhf, sinh, TCM_RT_OP_LIBM_SINHF_F32, TCM_RT_OP_LIBM_SINH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(coshf, cosh, TCM_RT_OP_LIBM_COSHF_F32, TCM_RT_OP_LIBM_COSH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(tanhf, tanh, TCM_RT_OP_LIBM_TANHF_F32, TCM_RT_OP_LIBM_TANH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(asinhf, asinh, TCM_RT_OP_LIBM_ASINHF_F32, TCM_RT_OP_LIBM_ASINH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(acoshf, acosh, TCM_RT_OP_LIBM_ACOSHF_F32, TCM_RT_OP_LIBM_ACOSH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(atanhf, atanh, TCM_RT_OP_LIBM_ATANHF_F32, TCM_RT_OP_LIBM_ATANH_F64)
  RT_LIBM_UN_CASE_NOVERIFY(erff, erf, TCM_RT_OP_LIBM_ERFF_F32, TCM_RT_OP_LIBM_ERF_F64)
  RT_LIBM_UN_CASE_NOVERIFY(erfcf, erfc, TCM_RT_OP_LIBM_ERFCF_F32, TCM_RT_OP_LIBM_ERFC_F64)
  RT_LIBM_UN_CASE_NOVERIFY(tgammaf, tgamma, TCM_RT_OP_LIBM_TGAMMAF_F32, TCM_RT_OP_LIBM_TGAMMA_F64)
  RT_LIBM_UN_CASE_NOVERIFY(j0f, j0, TCM_RT_OP_LIBM_J0F_F32, TCM_RT_OP_LIBM_J0_F64)
  RT_LIBM_UN_CASE_NOVERIFY(j1f, j1, TCM_RT_OP_LIBM_J1F_F32, TCM_RT_OP_LIBM_J1_F64)
  RT_LIBM_UN_CASE_NOVERIFY(y0f, y0, TCM_RT_OP_LIBM_Y0F_F32, TCM_RT_OP_LIBM_Y0_F64)
  RT_LIBM_UN_CASE_NOVERIFY(y1f, y1, TCM_RT_OP_LIBM_Y1F_F32, TCM_RT_OP_LIBM_Y1_F64)
  RT_LIBM_UN_CASE_EXACT(logbf, logb, TCM_RT_OP_LIBM_LOGBF_F32, TCM_RT_OP_LIBM_LOGB_F64)

/* ---- libm: 取余 ---- */
  /* fmod is exact per IEEE 754, so the platform libm is a valid oracle here. */
#define RT_LIBM_BIN_CASE(name32, name64, op32, op64)                           \
  case op32: {                                                                 \
    float x = AF32(0), y = AF32(1);                                            \
    float r = tcm_ref_##name32(x, y);                                          \
    if (g_rt_verify) rt_verify_f32(#name32, f32_to_u32(x), r, name32(x, y));   \
    RF32(r);                                                                   \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double x = AF64(0), y = AF64(1);                                           \
    double r = tcm_ref_##name64(x, y);                                         \
    if (g_rt_verify) rt_verify_f64(#name64, f64_to_u64(x), r, name64(x, y));   \
    RF64(r);                                                                   \
    break;                                                                     \
  }
  RT_LIBM_BIN_CASE_EXACT(fmodf, fmod, TCM_RT_OP_LIBM_FMODF_F32, TCM_RT_OP_LIBM_FMOD_F64)

/* Transcendental binary ops: the platform libm is not a valid oracle. */
#define RT_LIBM_BIN_CASE_NOVERIFY(name32, name64, op32, op64)                  \
  case op32: {                                                                 \
    RF32(tcm_ref_##name32(AF32(0), AF32(1)));                                  \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    RF64(tcm_ref_##name64(AF64(0), AF64(1)));                                  \
    break;                                                                     \
  }

/* ilogb returns an int, so it is compared as one.
 *
 * The special-value results are implementation-defined: C99 7.12.6.5 lets
 * FP_ILOGB0 be INT_MIN or -INT_MAX and FP_ILOGBNAN be INT_MIN or INT_MAX.
 * picolibc picks FP_ILOGB0 = -INT_MAX and FP_ILOGBNAN = INT_MAX; the host
 * libm we verify against may pick INT_MIN for one or both.  For x == 0 and
 * x == NaN the two sides therefore differ by standard latitude, not by
 * defect, so those inputs are skipped.  +-inf is still compared because C99
 * mandates INT_MAX there, and every finite nonzero x is exact.
 *
 * Not an RT_LIBM_*_CASE_EXACT family on purpose: 0 and NaN return
 * implementation-defined sentinels, so a host-libm fast path would serve
 * INT_MIN where the vendored copy (and a software-fallback build) returns
 * picolibc's choice.  Keeping ilogb on the copy preserves ON/OFF
 * transparency on exactly the input class that already bit us once. */
#define RT_LIBM_ILOGB_CASE(name32, name64, op32, op64)                         \
  case op32: {                                                                 \
    float x = AF32(0);                                                         \
    int r = tcm_ref_##name32(x);                                               \
    if (g_rt_verify && x != 0.0f && !isnan(x))                                 \
      rt_verify_i32(#name32, f32_to_u32(x), r, name32(x));                     \
    R32((uint32_t)r);                                                          \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double x = AF64(0);                                                        \
    int r = tcm_ref_##name64(x);                                               \
    if (g_rt_verify && x != 0.0 && !isnan(x))                                  \
      rt_verify_i32(#name64, f64_to_u64(x), r, name64(x));                     \
    R32((uint32_t)r);                                                          \
    break;                                                                     \
  }
  RT_LIBM_BIN_CASE_EXACT(remainderf, remainder, TCM_RT_OP_LIBM_REMAINDERF_F32, TCM_RT_OP_LIBM_REMAINDER_F64)
  RT_LIBM_BIN_CASE_NOVERIFY(powf, pow, TCM_RT_OP_LIBM_POWF_F32, TCM_RT_OP_LIBM_POW_F64)
  RT_LIBM_BIN_CASE_NOVERIFY(hypotf, hypot, TCM_RT_OP_LIBM_HYPOTF_F32, TCM_RT_OP_LIBM_HYPOT_F64)
  RT_LIBM_BIN_CASE_NOVERIFY(atan2f, atan2, TCM_RT_OP_LIBM_ATAN2F_F32, TCM_RT_OP_LIBM_ATAN2_F64)
  RT_LIBM_ILOGB_CASE(ilogbf, ilogb, TCM_RT_OP_LIBM_ILOGBF_F32, TCM_RT_OP_LIBM_ILOGB_F64)

/* jn/yn: (int order, floating x).  No platform oracle -- macOS does not
 * declare jn before C23 and we do not want a host libm dependency here. */
#define RT_LIBM_JN_CASE(name32, name64, op32, op64)                            \
  case op32: {                                                                 \
    RF32(tcm_ref_##name32((int)A32(1), AF32(0)));                              \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    RF64(tcm_ref_##name64((int)A32(2), AF64(0)));                              \
    break;                                                                     \
  }
/* sincos: one operand, two results -- sin in slot 0, cos in slot 1. */
#define RT_LIBM_SINCOS_CASE(name32, name64, op32, op64)                        \
  case op32: {                                                                 \
    float s_, c_;                                                              \
    tcm_ref_##name32(AF32(0), &s_, &c_);                                       \
    g_rt_res[0] = f32_to_u32(s_);                                              \
    g_rt_res[2] = f32_to_u32(c_);                                              \
    break;                                                                     \
  }                                                                            \
  case op64: {                                                                 \
    double s_, c_;                                                             \
    tcm_ref_##name64(AF64(0), &s_, &c_);                                       \
    R64(f64_to_u64(s_));                                                       \
    R64HI(f64_to_u64(c_));                                                     \
    break;                                                                     \
  }
  RT_LIBM_JN_CASE(jnf, jn, TCM_RT_OP_LIBM_JNF_F32, TCM_RT_OP_LIBM_JN_F64)
  RT_LIBM_JN_CASE(ynf, yn, TCM_RT_OP_LIBM_YNF_F32, TCM_RT_OP_LIBM_YN_F64)
  RT_LIBM_SINCOS_CASE(sincosf, sincos, TCM_RT_OP_LIBM_SINCOSF_F32, TCM_RT_OP_LIBM_SINCOS_F64)

  default:
    /* Unknown opcode.  Reporting it matters: the aperture has no capability
     * register (decided against, protocol still fluid), so a guest built
     * against a newer protocol than the aperture implements lands here.
     * Staying silent would turn that into wrong results with no symptom.
     * Warn once only -- a hot loop would otherwise flood stderr -- and treat
     * it as fatal under -mmiort=verify, where it means the wiring is
     * incomplete rather than the board being old. */
    if (g_rt_verify) {
      fprintf(stderr, "[mmiort] verify FAIL: unimplemented opcode 0x%02x\n",
              op);
      abort();
    } else {
      static bool warned;
      if (!warned) {
        warned = true;
        fprintf(stderr,
                "[mmiort] unimplemented opcode 0x%02x (result left at 0)\n",
                op);
      }
    }
    break;
  }
}

/* ── public interface ─────────────────────────────────────────────────── */
/* -mmiort=off: pretend this board does not implement the window at all, so a
 * dual-mode guest falls back to its software compiler runtime.  Deliberately
 * not reset by mmio_rt_init(): it is a board property, not aperture state. */
static bool g_rt_enabled = true;

void mmio_rt_set_enabled(bool enabled) { g_rt_enabled = enabled; }

void mmio_rt_init(void) {
  memset(g_rt_arg, 0, sizeof(g_rt_arg));
  memset(g_rt_res, 0, sizeof(g_rt_res));
  g_rt_flags = 0;
  g_rt_cmd = 0;
}

bool mmio_rt_read(uint32_t reg, uint32_t *value) {
  if (!value || !g_rt_enabled)
    return false;

  switch (reg) {
  case TCM_MMIO_RT_MAGIC:
    *value = TCM_RT_MAGIC;
    return true;
  case TCM_MMIO_RT_FLAGS:
    *value = g_rt_flags;
    return true;
  case TCM_MMIO_RT_CMD:
    *value = g_rt_cmd;
    return true;
  default:
    break;
  }

  if (reg >= TCM_MMIO_RT_ARG0 && reg < TCM_MMIO_RT_RES0) {
    *value = g_rt_arg[(reg - TCM_MMIO_RT_ARG0) / 4u];
    return true;
  }
  if (reg >= TCM_MMIO_RT_RES0 && reg <= TCM_MMIO_RT_RES3) {
    *value = g_rt_res[(reg - TCM_MMIO_RT_RES0) / 4u];
    return true;
  }
  return false;
}

bool mmio_rt_write(uint32_t reg, uint32_t value) {
  if (!g_rt_enabled)
    return false;

  switch (reg) {
  case TCM_MMIO_RT_CMD:
    g_rt_cmd = value;
    rt_execute(value);
    return true;



  default:
    break;
  }

  if (reg >= TCM_MMIO_RT_ARG0 && reg < TCM_MMIO_RT_RES0) {
    g_rt_arg[(reg - TCM_MMIO_RT_ARG0) / 4u] = value;
    return true;
  }
  /* MAGIC / FLAGS / RES are read-only */
  return false;
}