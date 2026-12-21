/*
 * TCRV mmio-rt accelerator — reference implementation interface.
 *
 * Every taken-over libm opcode is computed here twice on the host: once to
 * produce the guest-visible result, and (with -mmiort=verify) once more
 * through the reference model to cross-check.  Because both sides are this
 * same code, the check actually validates the wiring rather than an
 * independent reimplementation.
 *
 * MOD PORTING NOTE
 * ----------------
 * This directory is the authoritative copy.  A game-side MOD implementing the
 * mmio-rt aperture must copy these files verbatim (not re-derive them) and
 * build with the flags in README.md.  Any change here has to be mirrored
 * there; the emulator's -mmiort=verify mode is what catches a drift.
 */

#ifndef TCM_REF_H
#define TCM_REF_H

#ifdef __cplusplus
extern "C" {
#endif

/* ── invalid-operation result ───────────────────────────────────────────
 * Mirrors picolibc's __math_invalidf / __math_invalid:
 *   - NaN input is propagated through x + x
 *   - anything else returns 0.0f / 0.0f (a real division, see the .c file)
 * Bit patterns are NOT promised to match the accelerator-absent runtime. */
float tcm_ref_invalidf(float x);
double tcm_ref_invalidd(double x);

/* ── 幂根 ─────────────────────────────────────────────────────────────── */
float tcm_ref_sqrtf(float x);
double tcm_ref_sqrt(double x);

/* ── 舍入 ─────────────────────────────────────────────────────────────── */
float tcm_ref_floorf(float x);
double tcm_ref_floor(double x);
float tcm_ref_ceilf(float x);
double tcm_ref_ceil(double x);
float tcm_ref_truncf(float x);
double tcm_ref_trunc(double x);
float tcm_ref_roundf(float x);
double tcm_ref_round(double x);
float tcm_ref_rintf(float x);
double tcm_ref_rint(double x);
float tcm_ref_nearbyintf(float x);
double tcm_ref_nearbyint(double x);

float tcm_ref_cbrtf(float x);
double tcm_ref_cbrt(double x);
float tcm_ref_sinf(float x);
double tcm_ref_sin(double x);
float tcm_ref_cosf(float x);
double tcm_ref_cos(double x);
float tcm_ref_tanf(float x);
double tcm_ref_tan(double x);
float tcm_ref_asinf(float x);
double tcm_ref_asin(double x);
float tcm_ref_acosf(float x);
double tcm_ref_acos(double x);
float tcm_ref_atanf(float x);
double tcm_ref_atan(double x);
float tcm_ref_expf(float x);
double tcm_ref_exp(double x);
float tcm_ref_expm1f(float x);
double tcm_ref_expm1(double x);
float tcm_ref_logf(float x);
double tcm_ref_log(double x);
float tcm_ref_log10f(float x);
double tcm_ref_log10(double x);
float tcm_ref_log1pf(float x);
double tcm_ref_log1p(double x);
float tcm_ref_sinhf(float x);
double tcm_ref_sinh(double x);
float tcm_ref_coshf(float x);
double tcm_ref_cosh(double x);
float tcm_ref_tanhf(float x);
double tcm_ref_tanh(double x);
float tcm_ref_asinhf(float x);
double tcm_ref_asinh(double x);
float tcm_ref_acoshf(float x);
double tcm_ref_acosh(double x);
float tcm_ref_atanhf(float x);
double tcm_ref_atanh(double x);
float tcm_ref_erff(float x);
double tcm_ref_erf(double x);
float tcm_ref_erfcf(float x);
double tcm_ref_erfc(double x);
float tcm_ref_tgammaf(float x);
double tcm_ref_tgamma(double x);
float tcm_ref_j0f(float x);
double tcm_ref_j0(double x);
float tcm_ref_j1f(float x);
double tcm_ref_j1(double x);
float tcm_ref_y0f(float x);
double tcm_ref_y0(double x);
float tcm_ref_y1f(float x);
double tcm_ref_y1(double x);
float tcm_ref_logbf(float x);
double tcm_ref_logb(double x);

float tcm_ref_powf(float x, float y);
double tcm_ref_pow(double x, double y);
float tcm_ref_hypotf(float x, float y);
double tcm_ref_hypot(double x, double y);
float tcm_ref_atan2f(float x, float y);
double tcm_ref_atan2(double x, double y);
float tcm_ref_fmodf(float x, float y);
double tcm_ref_fmod(double x, double y);
float tcm_ref_remainderf(float x, float y);
double tcm_ref_remainder(double x, double y);
float tcm_ref_jnf(int n, float x);
double tcm_ref_jn(int n, double x);
float tcm_ref_ynf(int n, float x);
double tcm_ref_yn(int n, double x);
void tcm_ref_sincosf(float x, float *s, float *c);
void tcm_ref_sincos(double x, double *s, double *c);
int tcm_ref_ilogbf(float x);
int tcm_ref_ilogb(double x);

float tcm_ref_fmodf(float x, float y);
double tcm_ref_fmod(double x, double y);

#ifdef __cplusplus
} /* extern "C" */
#endif

#endif /* TCM_REF_H */
