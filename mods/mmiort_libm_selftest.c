/* mmiort_libm_selftest.c —— mmiort 的 libm 算子判据（**非搬来文件**）。
 *
 * 不经过 mod 引擎，直接把 mmiort.c 的 aperture 当 guest 来驱动：写 ARG、写 CMD、
 * 读 RES，然后与 libm_ref 的同名参考实现逐位比对。它验的是**接线**：
 *
 *   - 每个 opcode 落到对的算子（错一个位置，结果立刻不同）；
 *   - 参数槽位（f32 按 32 位原始槽、f64 按 64 位槽、jn 的阶数槽）；
 *   - 双结果槽（sincos 的 cos 在 RES2/RES3）；
 *   - libm 段没有覆盖 compiler-rt 的老 opcode（0x36 __powisf2）。
 *
 * 精确族（sqrt / 舍入 / fmod / remainder / logb）另外与宿主 libm 逐位比对 ——
 * 那正是 `-mmiort=verify` 的口径。超越函数不与宿主比：IEEE 754 不唯一确定它们，
 * picolibc 的 fdlibm 与宿主多项式末位合法地不同。
 *
 * 用法：mmiort_libm_selftest [verify]
 *   verify：先打开上游的影子模型（mmio_rt_set_verify），每个 libm 算子由宿主
 *           libm 独立再算一遍。比较类型与 opcode 返回类型一致（ilogb 按 int 比）；
 *           只有 0 与 NaN 这两类输入在 verify 下跳过 —— picolibc 的
 *           FP_ILOGB0/FP_ILOGBNAN 是 -2147483647/INT_MAX，宿主 libm 的
 *           FP_ILOGB0 是 INT_MIN，两侧常量本就不同（不是比较方式的问题）。
 *           ±inf 两侧一致，保留校验。
 *
 * 输出与退出码：全部通过打 `N checks, 0 failures` 并返回 0；否则逐条打印 FAIL
 * 并返回 1。
 */
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "mmiort.h"
#include "tcm_mmio_rt.h"
#include "tcm_ref.h"

static int g_fail;
static int g_checked;
static int g_verify;

static void put(uint32_t reg, uint32_t v) { (void)mmio_rt_write(reg, v); }
static uint32_t get(uint32_t reg) {
  uint32_t v = 0;
  (void)mmio_rt_read(reg, &v);
  return v;
}

/* f64 参数按 64 位槽（第 k 个占 ARG[2k]/ARG[2k+1]）。 */
static void set_f64(int k, double d) {
  uint64_t u;
  memcpy(&u, &d, 8);
  put(TCM_MMIO_RT_ARG0 + 8u * k, (uint32_t)u);
  put(TCM_MMIO_RT_ARG0 + 8u * k + 4u, (uint32_t)(u >> 32));
}
/* f32 参数按 32 位原始槽（第 k 个占 ARG[k]），与 guest 侧 rt_arg32(k) 一致。 */
static void set_f32(int k, float f) {
  uint32_t u;
  memcpy(&u, &f, 4);
  put(TCM_MMIO_RT_ARG0 + 4u * k, u);
}
static void set_i32(int k, int32_t i) {
  put(TCM_MMIO_RT_ARG0 + 4u * k, (uint32_t)i);
}

static double run_f64(uint32_t op, int hi) {
  put(TCM_MMIO_RT_CMD, op);
  const uint32_t lo = hi ? TCM_MMIO_RT_RES2 : TCM_MMIO_RT_RES0;
  uint64_t u = (uint64_t)get(lo) | ((uint64_t)get(lo + 4u) << 32);
  double d;
  memcpy(&d, &u, 8);
  return d;
}
static float run_f32(uint32_t op, int hi) {
  put(TCM_MMIO_RT_CMD, op);
  uint32_t u = get(hi ? TCM_MMIO_RT_RES2 : TCM_MMIO_RT_RES0);
  float f;
  memcpy(&f, &u, 4);
  return f;
}
static int32_t run_i32(uint32_t op) {
  put(TCM_MMIO_RT_CMD, op);
  return (int32_t)get(TCM_MMIO_RT_RES0);
}

/* NaN 只比较「是不是 NaN」：位型跨运行时本来就不承诺（见 mmiort.txt）。 */
static void cmp_f32(const char *name, uint32_t op, float a, float got,
                    float want) {
  g_checked++;
  uint32_t g, w;
  memcpy(&g, &got, 4);
  memcpy(&w, &want, 4);
  if (isnan(want) && isnan(got))
    return;
  if (g != w) {
    printf("FAIL %-14s op=0x%02x x=%-14.9g got=%08x want=%08x\n", name, op, a,
           g, w);
    g_fail++;
  }
}
static void cmp_f64(const char *name, uint32_t op, double a, double got,
                    double want) {
  g_checked++;
  uint64_t g, w;
  memcpy(&g, &got, 8);
  memcpy(&w, &want, 8);
  if (isnan(want) && isnan(got))
    return;
  if (g != w) {
    printf("FAIL %-14s op=0x%02x x=%-20.13g got=%016llx want=%016llx\n", name,
           op, a, (unsigned long long)g, (unsigned long long)w);
    g_fail++;
  }
}

static const double k_d[] = {0.0,    -0.0,  1.0,    -1.0,  0.5,      2.5,
                             -2.5,   0.25,  -0.75,  3.7,   -3.7,     1e-8,
                             1e8,    0.1,   INFINITY, -INFINITY, NAN, 4.85};
static const float k_f[] = {0.0f,   -0.0f,  1.0f,   -1.0f,  0.5f,     2.5f,
                            -2.5f,  0.25f,  -0.75f, 3.7f,   -3.7f,    1e-8f,
                            1e8f,   0.1f,   INFINITY, -INFINITY, NAN, 4.85f};

#define N_F (sizeof k_f / sizeof *k_f)
#define N_D (sizeof k_d / sizeof *k_d)

/* 一元：aperture 结果 == 参考实现；HOST 版本再加一条 == 宿主 libm。 */
#define UN1(name, op32, op64)                                                  \
  do {                                                                         \
    for (unsigned i = 0; i < N_F; i++) {                                       \
      set_f32(0, k_f[i]);                                                      \
      cmp_f32(#name "f", op32, k_f[i], run_f32(op32, 0),                       \
              tcm_ref_##name##f(k_f[i]));                                      \
      set_f64(0, k_d[i]);                                                      \
      cmp_f64(#name, op64, k_d[i], run_f64(op64, 0), tcm_ref_##name(k_d[i]));  \
    }                                                                          \
  } while (0)

#define UN1_HOST(name, op32, op64)                                             \
  do {                                                                         \
    UN1(name, op32, op64);                                                     \
    for (unsigned i = 0; i < N_F; i++) {                                       \
      set_f32(0, k_f[i]);                                                      \
      cmp_f32(#name "f/host", op32, k_f[i], run_f32(op32, 0), name##f(k_f[i]));\
      set_f64(0, k_d[i]);                                                      \
      cmp_f64(#name "/host", op64, k_d[i], run_f64(op64, 0), name(k_d[i]));    \
    }                                                                          \
  } while (0)

#define UN2(name, op32, op64)                                                  \
  do {                                                                         \
    for (unsigned i = 0; i < N_F; i++) {                                       \
      for (unsigned j = 0; j < N_F; j += 3) {                                  \
        set_f32(0, k_f[i]);                                                    \
        set_f32(1, k_f[j]);                                                    \
        cmp_f32(#name "f", op32, k_f[i], run_f32(op32, 0),                     \
                tcm_ref_##name##f(k_f[i], k_f[j]));                            \
        set_f64(0, k_d[i]);                                                    \
        set_f64(1, k_d[j]);                                                    \
        cmp_f64(#name, op64, k_d[i], run_f64(op64, 0),                         \
                tcm_ref_##name(k_d[i], k_d[j]));                               \
      }                                                                        \
    }                                                                          \
  } while (0)

#define UN2_HOST(name, op32, op64)                                             \
  do {                                                                         \
    UN2(name, op32, op64);                                                     \
    for (unsigned i = 0; i < N_F; i++) {                                       \
      for (unsigned j = 0; j < N_F; j += 3) {                                  \
        set_f32(0, k_f[i]);                                                    \
        set_f32(1, k_f[j]);                                                    \
        cmp_f32(#name "f/host", op32, k_f[i], run_f32(op32, 0),                \
                name##f(k_f[i], k_f[j]));                                      \
        set_f64(0, k_d[i]);                                                    \
        set_f64(1, k_d[j]);                                                    \
        cmp_f64(#name "/host", op64, k_d[i], run_f64(op64, 0),                 \
                name(k_d[i], k_d[j]));                                         \
      }                                                                        \
    }                                                                          \
  } while (0)

int main(int argc, char **argv) {
  mmio_rt_init();
  g_verify = argc > 1 && strcmp(argv[1], "verify") == 0;
  if (g_verify)
    mmio_rt_set_verify(1);

  if (get(TCM_MMIO_RT_MAGIC) != 0x54524354u) {
    printf("FAIL magic != 'TCRT'\n");
    return 1;
  }

  /* 幂根：sqrt 正确舍入，精确族。 */
  UN1_HOST(sqrt, TCM_RT_OP_LIBM_SQRT_F32, TCM_RT_OP_LIBM_SQRT_F64);
  UN1(cbrt, TCM_RT_OP_LIBM_CBRTF_F32, TCM_RT_OP_LIBM_CBRT_F64);
  /* 舍入：结果由 IEEE 754 唯一确定。 */
  UN1_HOST(floor, TCM_RT_OP_LIBM_FLOOR_F32, TCM_RT_OP_LIBM_FLOOR_F64);
  UN1_HOST(ceil, TCM_RT_OP_LIBM_CEIL_F32, TCM_RT_OP_LIBM_CEIL_F64);
  UN1_HOST(trunc, TCM_RT_OP_LIBM_TRUNC_F32, TCM_RT_OP_LIBM_TRUNC_F64);
  UN1_HOST(round, TCM_RT_OP_LIBM_ROUND_F32, TCM_RT_OP_LIBM_ROUND_F64);
  UN1_HOST(rint, TCM_RT_OP_LIBM_RINT_F32, TCM_RT_OP_LIBM_RINT_F64);
  UN1_HOST(nearbyint, TCM_RT_OP_LIBM_NEARBYINT_F32,
           TCM_RT_OP_LIBM_NEARBYINT_F64);
  /* 三角 / 指数 / 对数 / 双曲：只与参考实现比（不是 IEEE 唯一值）。 */
  UN1(sin, TCM_RT_OP_LIBM_SINF_F32, TCM_RT_OP_LIBM_SIN_F64);
  UN1(cos, TCM_RT_OP_LIBM_COSF_F32, TCM_RT_OP_LIBM_COS_F64);
  UN1(tan, TCM_RT_OP_LIBM_TANF_F32, TCM_RT_OP_LIBM_TAN_F64);
  UN1(asin, TCM_RT_OP_LIBM_ASINF_F32, TCM_RT_OP_LIBM_ASIN_F64);
  UN1(acos, TCM_RT_OP_LIBM_ACOSF_F32, TCM_RT_OP_LIBM_ACOS_F64);
  UN1(atan, TCM_RT_OP_LIBM_ATANF_F32, TCM_RT_OP_LIBM_ATAN_F64);
  UN1(exp, TCM_RT_OP_LIBM_EXPF_F32, TCM_RT_OP_LIBM_EXP_F64);
  UN1(expm1, TCM_RT_OP_LIBM_EXPM1F_F32, TCM_RT_OP_LIBM_EXPM1_F64);
  UN1(log, TCM_RT_OP_LIBM_LOGF_F32, TCM_RT_OP_LIBM_LOG_F64);
  UN1(log10, TCM_RT_OP_LIBM_LOG10F_F32, TCM_RT_OP_LIBM_LOG10_F64);
  UN1(log1p, TCM_RT_OP_LIBM_LOG1PF_F32, TCM_RT_OP_LIBM_LOG1P_F64);
  UN1(sinh, TCM_RT_OP_LIBM_SINHF_F32, TCM_RT_OP_LIBM_SINH_F64);
  UN1(cosh, TCM_RT_OP_LIBM_COSHF_F32, TCM_RT_OP_LIBM_COSH_F64);
  UN1(tanh, TCM_RT_OP_LIBM_TANHF_F32, TCM_RT_OP_LIBM_TANH_F64);
  UN1(asinh, TCM_RT_OP_LIBM_ASINHF_F32, TCM_RT_OP_LIBM_ASINH_F64);
  UN1(acosh, TCM_RT_OP_LIBM_ACOSHF_F32, TCM_RT_OP_LIBM_ACOSH_F64);
  UN1(atanh, TCM_RT_OP_LIBM_ATANHF_F32, TCM_RT_OP_LIBM_ATANH_F64);
  /* 误差 / 伽马 / 贝塞尔。 */
  UN1(erf, TCM_RT_OP_LIBM_ERFF_F32, TCM_RT_OP_LIBM_ERF_F64);
  UN1(erfc, TCM_RT_OP_LIBM_ERFCF_F32, TCM_RT_OP_LIBM_ERFC_F64);
  UN1(tgamma, TCM_RT_OP_LIBM_TGAMMAF_F32, TCM_RT_OP_LIBM_TGAMMA_F64);
  UN1(j0, TCM_RT_OP_LIBM_J0F_F32, TCM_RT_OP_LIBM_J0_F64);
  UN1(j1, TCM_RT_OP_LIBM_J1F_F32, TCM_RT_OP_LIBM_J1_F64);
  UN1(y0, TCM_RT_OP_LIBM_Y0F_F32, TCM_RT_OP_LIBM_Y0_F64);
  UN1(y1, TCM_RT_OP_LIBM_Y1F_F32, TCM_RT_OP_LIBM_Y1_F64);
  UN1_HOST(logb, TCM_RT_OP_LIBM_LOGBF_F32, TCM_RT_OP_LIBM_LOGB_F64);
  /* 二元。fmod / remainder 精确，pow / hypot / atan2 不唯一。 */
  UN2(pow, TCM_RT_OP_LIBM_POWF_F32, TCM_RT_OP_LIBM_POW_F64);
  UN2(hypot, TCM_RT_OP_LIBM_HYPOTF_F32, TCM_RT_OP_LIBM_HYPOT_F64);
  UN2(atan2, TCM_RT_OP_LIBM_ATAN2F_F32, TCM_RT_OP_LIBM_ATAN2_F64);
  UN2_HOST(fmod, TCM_RT_OP_LIBM_FMODF_F32, TCM_RT_OP_LIBM_FMOD_F64);
  UN2_HOST(remainder, TCM_RT_OP_LIBM_REMAINDERF_F32,
           TCM_RT_OP_LIBM_REMAINDER_F64);

  /* ilogb：只有 RES0 低字的整数有意义，所以按 int 比（不是 float/double）。
     verify 下跳过 0 与 NaN 这两类：picolibc 的 FP_ILOGB0/FP_ILOGBNAN 与宿主
     libm 的 INT_MIN 本来就是两套常量（见 README），跳过它们只放弃一个必然分歧
     的点。±inf 两侧都返回 FP_ILOGBNAN = INT_MAX，保留校验。 */
  for (unsigned i = 0; i < N_F; i++) {
    if (g_verify && (k_f[i] == 0.0f || isnan(k_f[i])))
      continue;
    set_f32(0, k_f[i]);
    g_checked++;
    if (run_i32(TCM_RT_OP_LIBM_ILOGBF_F32) != tcm_ref_ilogbf(k_f[i])) {
      printf("FAIL ilogbf op=0x%02x x=%g\n",
             (unsigned)TCM_RT_OP_LIBM_ILOGBF_F32, (double)k_f[i]);
      g_fail++;
    }
    set_f64(0, k_d[i]);
    g_checked++;
    if (run_i32(TCM_RT_OP_LIBM_ILOGB_F64) != tcm_ref_ilogb(k_d[i])) {
      printf("FAIL ilogb op=0x%02x x=%g\n",
             (unsigned)TCM_RT_OP_LIBM_ILOGB_F64, k_d[i]);
      g_fail++;
    }
  }

  /* jn / yn：阶数走 ARG1（f32）与 ARG2（f64）。 */
  for (int n = -2; n <= 4; n++) {
    for (unsigned i = 2; i < N_F; i++) {
      set_f32(0, k_f[i]);
      set_i32(1, n);
      cmp_f32("jnf", TCM_RT_OP_LIBM_JNF_F32, k_f[i],
              run_f32(TCM_RT_OP_LIBM_JNF_F32, 0), tcm_ref_jnf(n, k_f[i]));
      cmp_f32("ynf", TCM_RT_OP_LIBM_YNF_F32, k_f[i],
              run_f32(TCM_RT_OP_LIBM_YNF_F32, 0), tcm_ref_ynf(n, k_f[i]));
      set_f64(0, k_d[i]);
      set_i32(2, n);
      cmp_f64("jn", TCM_RT_OP_LIBM_JN_F64, k_d[i],
              run_f64(TCM_RT_OP_LIBM_JN_F64, 0), tcm_ref_jn(n, k_d[i]));
      cmp_f64("yn", TCM_RT_OP_LIBM_YN_F64, k_d[i],
              run_f64(TCM_RT_OP_LIBM_YN_F64, 0), tcm_ref_yn(n, k_d[i]));
    }
  }

  /* sincos：sin 在 RES0，cos 在 RES2/RES3。 */
  for (unsigned i = 0; i < N_F; i++) {
    float s, c;
    set_f32(0, k_f[i]);
    const float gs = run_f32(TCM_RT_OP_LIBM_SINCOSF_F32, 0);
    const float gc = run_f32(TCM_RT_OP_LIBM_SINCOSF_F32, 1);
    tcm_ref_sincosf(k_f[i], &s, &c);
    cmp_f32("sincosf.sin", TCM_RT_OP_LIBM_SINCOSF_F32, k_f[i], gs, s);
    cmp_f32("sincosf.cos", TCM_RT_OP_LIBM_SINCOSF_F32, k_f[i], gc, c);

    double s2, c2;
    set_f64(0, k_d[i]);
    const double gs2 = run_f64(TCM_RT_OP_LIBM_SINCOS_F64, 0);
    const double gc2 = run_f64(TCM_RT_OP_LIBM_SINCOS_F64, 1);
    tcm_ref_sincos(k_d[i], &s2, &c2);
    cmp_f64("sincos.sin", TCM_RT_OP_LIBM_SINCOS_F64, k_d[i], gs2, s2);
    cmp_f64("sincos.cos", TCM_RT_OP_LIBM_SINCOS_F64, k_d[i], gc2, c2);
  }

  /* libm 段不能盖掉 compiler-rt 的老 opcode：0x36 仍是 __powisf2。 */
  set_f32(0, 2.0f);
  set_i32(2, 10);
  g_checked++;
  if (run_f32(0x36u, 0) != 1024.0f) {
    printf("FAIL __powisf2 op=0x36 被 libm 段覆盖\n");
    g_fail++;
  }

  printf("%d checks, %d failures%s\n", g_checked, g_fail,
         g_verify ? " (verify mode)" : "");
  return g_fail != 0;
}
