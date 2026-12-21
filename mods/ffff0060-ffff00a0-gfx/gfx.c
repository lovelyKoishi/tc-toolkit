/*
 * gfx_core �?fixed-function batch interpreter.
 *
 * Implements batch validation, private color/depth target, 2D fill/line/blit,
 * transformed triangles with depth/stencil/blend/alpha/cull/scissor,
 * lighting, two texture units with mipmaps, GL_COMBINE, linear/EXP/EXP2 fog,
 * clip planes, and present.
 */
#include "gfx.h"

#include <stdlib.h>
#include <string.h>

/* Host SIMD paths are compiled conditionally: SSE2 on x86_64 (baseline) and
 * NEON on AArch64.  The RV32 guest build falls through to the scalar code, so
 * both sides keep bit-identical results. */
#if defined(__x86_64__) || defined(_M_X64)
#include <emmintrin.h>
#define GFX_SIMD_X64 1
#elif defined(__aarch64__) && (defined(__clang__) || defined(__GNUC__))
#include <arm_neon.h>
#define GFX_SIMD_ARM64 1
#endif

/* Hosts with hardware IEEE-754 double may use sqrt/divide estimates followed by
 * exact integer correction.  Every such result is proven identical to the
 * integer reference, so host and RV32 guest stay bit-identical. */
#if defined(GFX_SIMD_X64) || defined(GFX_SIMD_ARM64)
#define GFX_HOST_FP 1
#else
#define GFX_HOST_FP 0
#endif

/* ── small fixed-point helpers ─────────────────────────────────────────── */

static int32_t clamp_to_i32(int64_t v) {
  if (v > INT32_MAX)
    return INT32_MAX;
  if (v < INT32_MIN)
    return INT32_MIN;
  return (int32_t)v;
}

/* Saturating 64-bit add: hostile batch values can make a 4-term dot product
 * exceed int64 even though each int32*int32 product fits.  The builtin lets the
 * compiler emit branchless add+csel instead of two compare/branches. */
static int64_t sat_add64(int64_t a, int64_t b) {
#if defined(__has_builtin)
#if __has_builtin(__builtin_add_overflow)
  int64_t r;
  if (__builtin_add_overflow(a, b, &r))
    return b > 0 ? INT64_MAX : INT64_MIN;
  return r;
#endif
#endif
  if (b > 0 && a > INT64_MAX - b)
    return INT64_MAX;
  if (b < 0 && a < INT64_MIN - b)
    return INT64_MIN;
  return a + b;
}

/* Saturating 64-bit multiply for products of state/batch extremes where the
 * mathematical result can exceed int64 (e.g. polygon factor * depth slope). */
static int64_t sat_mul64(int64_t a, int64_t b) {
#if defined(__has_builtin)
#if __has_builtin(__builtin_mul_overflow)
  int64_t r;
  if (__builtin_mul_overflow(a, b, &r))
    return ((a < 0) != (b < 0)) ? INT64_MIN : INT64_MAX;
  return r;
#endif
#endif
  if (a == 0 || b == 0)
    return 0;
  if (a > 0) {
    if (b > 0) {
      if (a > INT64_MAX / b)
        return INT64_MAX;
    } else {
      if (b < INT64_MIN / a)
        return INT64_MIN;
    }
  } else {
    if (b > 0) {
      if (a < INT64_MIN / b)
        return INT64_MIN;
    } else {
      if (a < INT64_MAX / b)
        return INT64_MAX;
    }
  }
  return a * b;
}

/* (sum + 0.5) / 65536 with saturation to int32, matching the rounding of the
 * original (int32_t)((sum + 0x8000) >> 16) for in-range results. */
static int32_t round_shift16_sat(int64_t sum) {
  const int64_t hi = (int64_t)INT32_MAX * 65536LL;
  const int64_t lo = (int64_t)INT32_MIN * 65536LL;
  if (sum > hi - 0x8000LL)
    return INT32_MAX;
  if (sum < lo - 0x8000LL)
    return INT32_MIN;
  return (int32_t)((sum + 0x8000LL) >> 16);
}

/* Number of significant bits (0 for 0).  Host x64/arm64 compiles this to
 * bsr/clz; RV32 gets __clzdi2, still far cheaper than a loop for MSB search. */
static unsigned bit_length_u64(uint64_t v) {
#if defined(__GNUC__) || defined(__clang__)
  return v ? (unsigned)(64 - __builtin_clzll(v)) : 0u;
#else
  unsigned n = 0;
  while (v) {
    v >>= 1;
    n++;
  }
  return n;
#endif
}

/* Exact reciprocal for floor(n / d) over 0 <= n <= nmax:
 *   s = bits(nmax) + bits(d) + 1
 *   m = ceil(2^s / d)
 * Error e = m*d - 2^s < d, so n*e < 2^s and floor(n*m/2^s) == floor(n/d).
 * The product n*m stays within 128 bits for nmax < 2^62. */
static void gfx_magic_init(gfx_magic_t *mg, uint64_t d, uint64_t nmax) {
  unsigned bn = bit_length_u64(nmax);
  unsigned bd = bit_length_u64(d);
  unsigned s = bn + bd + 1u;
  mg->m = 0;
  mg->s = 0;
  mg->valid = 0;
  mg->d = d;
  mg->nmax = nmax;
  if (d == 0 || bn > 61u || s > 126u)
    return;
#if defined(__SIZEOF_INT128__)
  {
    unsigned __int128 two_s = ((unsigned __int128)1) << s;
    unsigned __int128 m =
        (two_s + (unsigned __int128)d - 1u) / (unsigned __int128)d;
    if (m > (unsigned __int128)(~0ull))
      return;
    mg->m = (uint64_t)m;
    mg->s = s;
    mg->valid = 1;
  }
#endif
}

/* Exact division for non-negative n and the divisor the magic was built for.
 * The caller guarantees 0 <= n <= nmax for the fast path; otherwise falls back
 * to `/`, keeping identical results for pathological inputs. */
static int64_t gfx_magic_div_pos(const gfx_magic_t *mg, int64_t n) {
#if defined(__SIZEOF_INT128__)
  if (mg->valid && (uint64_t)n <= mg->nmax)
    return (int64_t)((((unsigned __int128)(uint64_t)n) * mg->m) >> mg->s);
#endif
  return n / (int64_t)mg->d;
}

/* Exact truncating division by a positive constant using a precomputed magic.
 * Falls back to `/` when the magic is unavailable or |n| exceeds nmax (keeps
 * identical results for pathological/overflowing inputs). */
static int64_t gfx_magic_div(const gfx_magic_t *mg, int64_t n, int64_t d) {
#if defined(__SIZEOF_INT128__)
  if (mg->valid && d == (int64_t)mg->d) {
    if (n >= 0) {
      uint64_t u = (uint64_t)n;
      if (u <= mg->nmax)
        return (int64_t)((((unsigned __int128)u) * mg->m) >> mg->s);
    } else {
      uint64_t u = (uint64_t)(-(n + 1)) + 1u;
      if (u <= mg->nmax)
        return -(int64_t)((((unsigned __int128)u) * mg->m) >> mg->s);
    }
  }
#else
  (void)mg;
#endif
  return d ? n / d : 0;
}

/* Attenuation of a directional light (position.w == 0): its distance is 0, so
 * the denominator collapses to constant_att and the quotient is state-level
 * constant.  Bit-identical to the general expression, cached per light. */
static int32_t light_att_dir(const gfx_light_t *l) {
  int32_t att = 65536;
  if (l->constant_att > 0) {
    att = (int32_t)(((int64_t)65536 * 65536) / l->constant_att);
    if (att < 0)
      att = 0;
    if (att > 65536)
      att = 65536;
  }
  return att;
}

static int32_t fx_div(int32_t a, int32_t b) {
  int64_t q;
  if (b == 0)
    return 0;
  /* Multiply instead of shifting: left-shifting a negative value is UB in C. */
  q = ((int64_t)a * 65536) / (int64_t)b;
  return clamp_to_i32(q);
}

#if GFX_HOST_FP
/* Exact replacement for fx_div(a, b) sharing one 1/b estimate across the three
 * NDC components.  The double product is within 1 of the true quotient; the
 * integer correction makes the result bit-identical to trunc(a*65536 / b). */
static int32_t fx_div_inv(int32_t a, int32_t b, double inv_b) {
  int64_t n, q;
  int neg;
  uint64_t un, qabs;
  if (b == 0)
    return 0;
  n = (int64_t)a * 65536;
  neg = n < 0;
  un = neg ? (uint64_t)(-(n + 1)) + 1u : (uint64_t)n;
  q = (int64_t)((double)a * inv_b);
  qabs = (uint64_t)(q < 0 ? -q : q);
  while (qabs * (uint64_t)b > un)
    qabs--;
  while ((qabs + 1u) * (uint64_t)b <= un)
    qabs++;
  q = neg ? -(int64_t)qabs : (int64_t)qabs;
  return clamp_to_i32(q);
}
#endif

/* exp(-x) for x >= 0 in 16.16, via exp2 and a 17-entry fractional table.
 * Fog only needs a few percent accuracy and must stay integer/soft-float
 * friendly on RV32IM. */
static int32_t fx_exp_neg(int32_t x) {
  static const uint32_t exp2_frac[17] = {
      65536, 62757, 60097, 57549, 55109, 52773, 50535, 48393, 46341,
      44376, 42495, 40693, 38968, 37316, 35734, 34219, 32768};
  int64_t y;
  int32_t k, v, v1;
  uint32_t frac, idx, rem;
  if (x <= 0)
    return 65536;
  if (x >= 12 * 65536)
    return 0;
  /* exp(-x) = 2^(-x*log2(e)) */
  y = (int64_t)x + (((int64_t)x * 29019) >> 16);
  k = (int32_t)(y >> 16);
  if (k >= 16)
    return 0;
  frac = (uint32_t)(y & 0xffff);
  idx = (frac * 16u) >> 16;
  if (idx > 15u)
    idx = 15u;
  rem = (frac * 16u) & 0xffffu;
  v = exp2_frac[idx];
  v1 = exp2_frac[idx + 1];
  v += (int32_t)(((int64_t)(v1 - v) * (int32_t)rem) >> 16);
  return v >> k;
}

/* GL fog factor: 1 = object color, 0 = fog color.  fd is the interpolated
 * eye-space distance in 16.16. */
static int32_t fog_factor(const gfx_core_t *c, int64_t fd) {
  int64_t x;
  if (c->fog_mode == GL_EXP || c->fog_mode == GL_EXP2) {
    x = ((int64_t)c->fog_density * fd) >> 16;
    if (x < 0)
      x = 0;
    if (c->fog_mode == GL_EXP2) {
      if (x > 4 * 65536) /* x^2 >= 16 in 16.16 => fully fogged */
        return 0;
      x = (x * x) >> 16;
    }
    if (x >= 12 * 65536)
      return 0;
    return fx_exp_neg((int32_t)x);
  }
  if (c->fog_end > c->fog_start) {
    int64_t d32 = (int64_t)c->fog_end - (int64_t)c->fog_start;
    int64_t num = ((int64_t)c->fog_end - fd) * 65536;
    return (int32_t)gfx_magic_div(&c->fog_lin_magic, num, d32);
  }
  return 0;
}

/* Cache the exact reciprocal for the LINEAR fog divisor (state-level
 * constant).  Must be called whenever fog_start/fog_end change. */
static void fog_magic_update(gfx_core_t *c) {
  int64_t d32 = (int64_t)c->fog_end - (int64_t)c->fog_start;
  gfx_magic_init(&c->fog_lin_magic, d32 > 0 ? (uint64_t)d32 : 1u,
                 1ULL << 50);
}

/* Map a clip-space z/w pair directly to the 24-bit window depth.  Going
 * through a 16.16 NDC value first would quantise vertex depth back to 16 bits
 * (the original z16 limit) and defeat the 24-bit depth buffer. */
static uint32_t z24_from_clip(int32_t clip_z, int32_t clip_w,
                              int32_t depth_near, int32_t depth_far) {
  int64_t a, b;
  uint64_t d24, near24, delta;
  uint32_t range;
  int reversed;
  if (clip_w <= 0)
    return 0;
  if (depth_near < 0) depth_near = 0;
  if (depth_near > 65536) depth_near = 65536;
  if (depth_far < 0) depth_far = 0;
  if (depth_far > 65536) depth_far = 65536;
  /* d = (ndc_z + 1) / 2 = (clip_z + clip_w) / (2 * clip_w), in [0, 1]. */
  a = (int64_t)clip_z + (int64_t)clip_w;
  b = (int64_t)clip_w * 2;
  if (a <= 0)
    d24 = 0;
  else if (a >= b)
    d24 = 1ULL << 24;
  else
    d24 = ((uint64_t)a << 24) / (uint64_t)b;
  near24 = ((uint64_t)depth_near * (uint64_t)GFX_DEPTH_MAX) >> 16;
  reversed = depth_far < depth_near;
  range = (uint32_t)(reversed ? depth_near - depth_far : depth_far - depth_near);
  /* d24 (24 fractional bits) * range (16.16 units) * GFX_DEPTH_MAX, then
   * remove 2^40.  The product stays below 2^64 for all clamped inputs. */
  delta = (d24 * range * (uint64_t)GFX_DEPTH_MAX) >> 40;
  if (reversed)
    near24 = near24 > delta ? near24 - delta : 0;
  else
    near24 += delta;
  if (near24 > (uint64_t)GFX_DEPTH_MAX)
    near24 = (uint64_t)GFX_DEPTH_MAX;
  return (uint32_t)near24;
}

static uint8_t cclamp(int v) {
  if (v < 0)
    return 0;
  if (v > 255)
    return 255;
  return (uint8_t)v;
}

static int alpha_of(uint32_t c) { return (int)((c >> 24) & 0xffu); }
static int red_of(uint32_t c) { return (int)((c >> 16) & 0xffu); }
static int green_of(uint32_t c) { return (int)((c >> 8) & 0xffu); }
static int blue_of(uint32_t c) { return (int)(c & 0xffu); }

static uint32_t pack_rgba(int r, int g, int b, int a) {
  return ((uint32_t)cclamp(a) << 24) | ((uint32_t)cclamp(r) << 16) |
         ((uint32_t)cclamp(g) << 8) | (uint32_t)cclamp(b);
}

/* Merge `src` over `dst` using the per-channel color mask (bit0 red, bit1
 * green, bit2 blue, bit3 alpha).  Shared by the 3D and 2D write paths. */
static uint32_t apply_color_mask(uint32_t mask, uint32_t src, uint32_t dst) {
  if (!(mask & 1u))
    src = (src & 0xFF00FFFFu) | (dst & 0x00FF0000u);
  if (!(mask & 2u))
    src = (src & 0xFFFF00FFu) | (dst & 0x0000FF00u);
  if (!(mask & 4u))
    src = (src & 0xFFFFFF00u) | (dst & 0x000000FFu);
  if (!(mask & 8u))
    src = (src & 0x00FFFFFFu) | (dst & 0xFF000000u);
  return src;
}

/* ── matrices ──────────────────────────────────────────────────────────── */

static void mat_identity(gfx_mat4_t *m) {
  memset(m, 0, sizeof(*m));
  m->m[0] = m->m[5] = m->m[10] = m->m[15] = 65536;
}

static int mat_is_identity(const gfx_mat4_t *m) {
  int i;
  for (i = 0; i < 16; i++) {
    if (m->m[i] != ((i == 0 || i == 5 || i == 10 || i == 15) ? 65536 : 0))
      return 0;
  }
  return 1;
}

static void mat_mul(gfx_mat4_t *dst, const gfx_mat4_t *a, const gfx_mat4_t *b) {
  gfx_mat4_t out;
  int r, c, k;
  for (c = 0; c < 4; c++) {
    for (r = 0; r < 4; r++) {
      int64_t sum = 0;
      for (k = 0; k < 4; k++)
        sum = sat_add64(sum, (int64_t)a->m[k * 4 + r] *
                             (int64_t)b->m[c * 4 + k]);
      out.m[c * 4 + r] = round_shift16_sat(sum);
    }
  }
  *dst = out;
}

static void vec4_mul(const gfx_mat4_t *m, const int32_t in[4], int32_t out[4]) {
  int r;
  for (r = 0; r < 4; r++) {
    int64_t sum = 0;
    int k;
    for (k = 0; k < 4; k++)
      sum = sat_add64(sum, (int64_t)m->m[k * 4 + r] * (int64_t)in[k]);
    out[r] = round_shift16_sat(sum);
  }
}

/* ── defaults / lifecycle ──────────────────────────────────────────────── */

static void state_defaults(gfx_core_t *c) {
  int i;
  mat_identity(&c->mv);
  mat_identity(&c->proj);
  mat_identity(&c->tex0);
  mat_identity(&c->tex1);
  for (i = 0; i < 9; i++)
    c->normal_matrix.m[i] = (i == 0 || i == 4 || i == 8) ? 65536 : 0;
  c->normal_matrix_dirty = 0;
  c->mv_sp = c->proj_sp = c->tex0_sp = c->tex1_sp = 0;
  c->matrix_mode = 0;
  c->viewport_x = c->viewport_y = 0;
  c->viewport_w = c->viewport_h = 0;
  c->depth_near = 0;
  c->depth_far = 65536;
  c->scissor_x = c->scissor_y = 0;
  c->scissor_w = c->scissor_h = 0;
  c->clip_x = c->clip_y = 0;
  c->clip_w = c->clip_h = 0;
  c->enable_depth = c->enable_blend = c->enable_alpha = c->enable_cull = 0;
  c->enable_scissor = c->enable_texture0 = c->enable_texture1 = 0;
  c->blend_src = GL_ONE;
  c->blend_dst = GL_ZERO;
  c->blend_eq = GL_ADD;
  c->depth_func = GL_LESS;
  c->depth_mask = 1;
  c->alpha_func = GL_ALWAYS;
  c->alpha_ref = 0;
  c->cull_face = GL_BACK;
  c->front_face = GL_CCW;
  c->shade_model = GL_SMOOTH;
  c->color_mask = 0xFu;
  c->clear_color = 0;
  c->clear_depth = GFX_DEPTH_MAX;
  c->line_width = 65536;
  c->point_size = 65536;
  c->polygon_factor = 0;
  c->polygon_units = 0;
  c->polygon_mode_front = GL_FILL;
  c->polygon_mode_back = GL_FILL;
  c->enable_logic = 0;
  c->logic_op = GL_COPY;
  c->enable_line_stipple = 0;
  c->line_stipple_factor = 1;
  c->line_stipple_pattern = 0xFFFFu;
  c->enable_polygon_stipple = 0;
  memset(c->polygon_stipple, 0xFF, sizeof(c->polygon_stipple));
  c->current_color = 0xFFFFFFFFu;
  c->current_normal[0] = c->current_normal[1] = 0;
  c->current_normal[2] = 32767;
  c->current_tex0[0] = c->current_tex0[1] = 0;
  c->current_tex1[0] = c->current_tex1[1] = 0;
  for (i = 0; i < (int)GFX_TEX_MAX; i++) {
    c->tex_wrap_s[i] = GL_REPEAT;
    c->tex_wrap_t[i] = GL_REPEAT;
    c->tex_min[i] = GL_NEAREST;
    c->tex_mag[i] = GL_NEAREST;
    c->tex_base_level[i] = 0;
    c->tex_max_level[i] = 1000; /* GL default */
  }
  for (i = 0; i < 2; i++) {
    gfx_tex_env_t *e = &c->tex_env[i];
    int k;
    c->bound_tex[i] = 0;
    c->bound_tex_1d[i] = 0;
    c->enable_tex_2d[i] = 0;
    c->enable_tex_1d[i] = 0;
    e->mode = GL_MODULATE;
    e->combine_rgb = e->combine_alpha = GL_MODULATE;
    for (k = 0; k < 3; k++) {
      e->source_rgb[k] = (k == 0) ? GL_TEXTURE
                                  : (k == 1 ? GL_PREVIOUS : GL_CONSTANT);
      e->source_alpha[k] = e->source_rgb[k];
      e->operand_rgb[k] = e->operand_alpha[k] = GL_SRC_COLOR;
    }
    e->rgb_scale = 65536;
    e->alpha_scale = 65536;
    e->color = 0;
  }
  c->enable_lighting = 0;
  c->enable_color_material = 0;
  for (i = 0; i < 8; i++) {
    gfx_light_t *l = &c->lights[i];
    c->enable_light[i] = 0;
    l->enabled = 0;
    l->position[0] = l->position[1] = 0;
    l->position[2] = 65536;
    l->position[3] = 0;
    l->ambient = 0xFF000000u;
    l->diffuse = (i == 0) ? 0xFFFFFFFFu : 0xFF000000u;
    l->specular = (i == 0) ? 0xFFFFFFFFu : 0xFF000000u;
    l->constant_att = 65536;
    l->linear_att = 0;
    l->quadratic_att = 0;
    l->att_dir = light_att_dir(l);
  }
  c->light_model_ambient = 0xFF333333u;
  c->light_two_side = 0;
  c->material.ambient = 0xFF333333u;
  c->material.diffuse = 0xFFCCCCCCu;
  c->material.specular = 0;
  c->material.emission = 0;
  c->material.shininess = 0;
  c->color_material_mode = GL_AMBIENT_AND_DIFFUSE;
  c->color_material_face = GL_FRONT_AND_BACK;
  c->enable_fog = 0;
  c->fog_mode = GL_LINEAR;
  c->fog_color = 0;
  c->fog_start = 0;
  c->fog_end = 65536;
  c->fog_density = 65536;
  fog_magic_update(c);
  c->clip_enable_mask = 0;
  memset(c->clip_planes, 0, sizeof(c->clip_planes));
  c->enable_stencil = 0;
  c->stencil_func = GL_ALWAYS;
  c->stencil_ref = 0;
  c->stencil_value_mask = 0xFFu;
  c->stencil_sfail = GL_KEEP;
  c->stencil_dpfail = GL_KEEP;
  c->stencil_dppass = GL_KEEP;
  c->stencil_write_mask = 0xFFu;
  c->clear_stencil = 0;
}

static void target_free(gfx_core_t *c) {
  free(c->target.color);
  free(c->target.depth);
  free(c->target.stencil);
  c->target.color = NULL;
  c->target.depth = NULL;
  c->target.stencil = NULL;
  c->target.have_target = 0;
  c->target.last_exec_ok = 0;
}

int gfx_core_init(gfx_core_t *c) {
  if (!c)
    return TCM_GFX_E_INVAL;
  memset(c, 0, sizeof(*c));
  state_defaults(c);
  return TCM_GFX_OK;
}

void gfx_core_reset(gfx_core_t *c) {
  if (!c)
    return;
  target_free(c);
  memset(c, 0, sizeof(*c));
  state_defaults(c);
}

int gfx_core_set_texture(gfx_core_t *c, uint32_t id,
                         const gfx_texture_t *tex) {
  int rc;
  if (!c || id >= GFX_TEX_MAX || !tex)
    return TCM_GFX_E_INVAL;
  rc = gfx_texture_validate(tex);
  if (rc != TCM_GFX_OK)
    return rc;
  c->textures[id] = *tex;
  c->texture_valid[id] = 1;
  return TCM_GFX_OK;
}

int gfx_core_delete_texture(gfx_core_t *c, uint32_t id) {
  if (!c || id >= GFX_TEX_MAX)
    return TCM_GFX_E_INVAL;
  memset(&c->textures[id], 0, sizeof(c->textures[id]));
  c->texture_valid[id] = 0;
  if (c->bound_tex[0] == id)
    c->bound_tex[0] = 0;
  if (c->bound_tex[1] == id)
    c->bound_tex[1] = 0;
  if (c->bound_tex_1d[0] == id)
    c->bound_tex_1d[0] = 0;
  if (c->bound_tex_1d[1] == id)
    c->bound_tex_1d[1] = 0;
  return TCM_GFX_OK;
}

static uint32_t core_active_tex(const gfx_core_t *c, int unit) {
  if (c->enable_tex_2d[unit] || !c->enable_tex_1d[unit])
    return c->bound_tex[unit];
  return c->bound_tex_1d[unit];
}

/* ── target / present ──────────────────────────────────────────────────── */

static int target_ensure(gfx_core_t *c, uint32_t w, uint32_t h, uint32_t stride,
                         uint32_t format) {
  size_t color_bytes, depth_bytes, stencil_bytes;
  if (format != 0)
    return TCM_GFX_E_UNSUPPORTED;
  if (w == 0 || h == 0 || w > TCM_GFX_MAX_W || h > TCM_GFX_MAX_H)
    return TCM_GFX_E_RANGE;
  if (stride < w * 4u || stride > TCM_GFX_MAX_W * 4u || (stride & 3u))
    return TCM_GFX_E_INVAL;
  color_bytes = (size_t)stride * h;
  depth_bytes = (size_t)stride * h;
  stencil_bytes = (size_t)w * h;
  if (c->target.have_target && c->target.width == w &&
      c->target.height == h && c->target.stride == stride &&
      c->target.format == format)
    return TCM_GFX_OK;

  free(c->target.color);
  free(c->target.depth);
  free(c->target.stencil);
  c->target.color = (uint32_t *)malloc(color_bytes);
  c->target.depth = (uint32_t *)malloc(depth_bytes);
  c->target.stencil = (uint8_t *)malloc(stencil_bytes);
  if (!c->target.color || !c->target.depth || !c->target.stencil) {
    free(c->target.color);
    free(c->target.depth);
    free(c->target.stencil);
    c->target.color = NULL;
    c->target.depth = NULL;
    c->target.stencil = NULL;
    c->target.have_target = 0;
    return TCM_GFX_E_NOMEM;
  }
  memset(c->target.color, 0, color_bytes);
  memset(c->target.depth, 0, depth_bytes);
  memset(c->target.stencil, 0, stencil_bytes);
  c->target.width = w;
  c->target.height = h;
  c->target.stride = stride;
  c->target.format = format;
  c->target.have_target = 1;
  c->last_width = (int32_t)w;
  c->last_height = (int32_t)h;
  c->last_stride = (int32_t)stride;
  c->last_format = (int32_t)format;
  return TCM_GFX_OK;
}

/* Internal batch colors are 0xAARRGGBB; TCRV Pixel32 stores bytes R,G,B,A
 * (little-endian 0xAABBGGRR).  Convert only at the present boundary. */
uint32_t gfx_color_to_hw(uint32_t c) {
  return (c & 0xFF00FF00u) | ((c & 0x00FF0000u) >> 16) |
         ((c & 0x000000FFu) << 16);
}

void gfx_color_row_to_hw(uint32_t *dst, const void *src, uint32_t count) {
  const uint8_t *sp = (const uint8_t *)src;
  uint32_t i = 0;
#if defined(GFX_SIMD_X64)
  if (count >= 4u) {
    const __m128i keep = _mm_set1_epi32((int)0xFF00FF00u);
    const __m128i swap = _mm_set1_epi32(0x00FF00FF);
    for (; i + 4u <= count; i += 4u) {
      __m128i v = _mm_loadu_si128((const __m128i *)(const void *)(sp +
                                                        (size_t)i * 4u));
      __m128i lo = _mm_and_si128(v, swap);
      __m128i hi = _mm_and_si128(v, keep);
      lo = _mm_or_si128(_mm_slli_epi32(lo, 16), _mm_srli_epi32(lo, 16));
      _mm_storeu_si128((__m128i *)(void *)(dst + i), _mm_or_si128(hi, lo));
    }
  }
#elif defined(GFX_SIMD_ARM64)
  if (count >= 4u) {
    static const uint8_t swap_tbl[16] = {
        2, 1, 0, 3, 6, 5, 4, 7, 10, 9, 8, 11, 14, 13, 12, 15};
    uint8x16_t tbl = vld1q_u8(swap_tbl);
    for (; i + 4u <= count; i += 4u) {
      uint8x16_t v = vld1q_u8(sp + (size_t)i * 4u);
      vst1q_u8((uint8_t *)(void *)(dst + i), vqtbl1q_u8(v, tbl));
    }
  }
#endif
  for (; i < count; i++) {
    uint32_t v;
    memcpy(&v, sp + (size_t)i * 4u, sizeof(v));
    dst[i] = gfx_color_to_hw(v);
  }
}

int gfx_core_present(gfx_core_t *c, void *dst, uint32_t dst_stride,
                     uint32_t dst_format) {
  uint32_t y;
  if (!c || !c->target.have_target || !c->target.last_exec_ok ||
      !c->target.color)
    return TCM_GFX_E_STATE;
  if (!dst || ((uintptr_t)dst & 3u))
    return TCM_GFX_E_INVAL;
  if (dst_format != 0)
    return TCM_GFX_E_UNSUPPORTED;
  if (dst_stride < (uint32_t)c->target.width * 4u || (dst_stride & 3u))
    return TCM_GFX_E_RANGE;
  for (y = 0; y < c->target.height; y++) {
    const uint32_t *src = (const uint32_t *)((const uint8_t *)c->target.color +
                                             (size_t)y * c->target.stride);
    uint32_t *out = (uint32_t *)((uint8_t *)dst + (size_t)y * dst_stride);
    gfx_color_row_to_hw(out, src, c->target.width);
  }
  return TCM_GFX_OK;
}

/* ── clipping / pixel writes ───────────────────────────────────────────── */

/* Canonical clip rectangle.  The batch header and TCM_GFX_OP_SET_CLIP both go
 * through this helper: a non-positive width/height disables the clip (full
 * target) and the rectangle is intersected with the target once, so every
 * primitive path sees the same bounds and downstream sums cannot overflow. */
static void clip_set(gfx_core_t *c, int32_t x, int32_t y, int32_t w,
                     int32_t h) {
  int64_t x0, y0, x1, y1;
  if (w <= 0 || h <= 0) {
    c->clip_x = 0;
    c->clip_y = 0;
    c->clip_w = (int32_t)c->target.width;
    c->clip_h = (int32_t)c->target.height;
    return;
  }
  x0 = x;
  y0 = y;
  x1 = (int64_t)x + (int64_t)w;
  y1 = (int64_t)y + (int64_t)h;
  if (x0 < 0) x0 = 0;
  if (y0 < 0) y0 = 0;
  if (x1 > (int64_t)c->target.width) x1 = (int64_t)c->target.width;
  if (y1 > (int64_t)c->target.height) y1 = (int64_t)c->target.height;
  if (x1 < x0) x1 = x0;
  if (y1 < y0) y1 = y0;
  c->clip_x = (int32_t)x0;
  c->clip_y = (int32_t)y0;
  c->clip_w = (int32_t)(x1 - x0);
  c->clip_h = (int32_t)(y1 - y0);
}

static void clip_bounds(const gfx_core_t *c, int *xmin, int *ymin, int *xmax,
                        int *ymax) {
  int x0 = c->clip_x, y0 = c->clip_y;
  int x1 = c->clip_x + c->clip_w, y1 = c->clip_y + c->clip_h;
  if (x0 < 0) x0 = 0;
  if (y0 < 0) y0 = 0;
  if (x1 > (int)c->target.width) x1 = (int)c->target.width;
  if (y1 > (int)c->target.height) y1 = (int)c->target.height;
  if (x1 < x0) x1 = x0;
  if (y1 < y0) y1 = y0;
  if (c->enable_scissor) {
    if (c->scissor_w <= 0 || c->scissor_h <= 0) {
      /* An empty scissor rejects every pixel; make that explicit for callers
       * such as cmd_clear() that use this helper instead of fragment_test(). */
      x1 = x0;
      y1 = y0;
    } else {
      int sx0 = c->scissor_x, sy0 = c->scissor_y;
      int sx1 = c->scissor_x + c->scissor_w;
      int sy1 = c->scissor_y + c->scissor_h;
      if (sx0 > x0) x0 = sx0;
      if (sy0 > y0) y0 = sy0;
      if (sx1 < x1) x1 = sx1;
      if (sy1 < y1) y1 = sy1;
    }
  }
  if (x1 < x0) x1 = x0;
  if (y1 < y0) y1 = y0;
  *xmin = x0;
  *ymin = y0;
  *xmax = x1;
  *ymax = y1;
}

static uint32_t *color_row(gfx_core_t *c, int y) {
  return (uint32_t *)((uint8_t *)c->target.color + (size_t)y * c->target.stride);
}

static uint32_t *depth_row(gfx_core_t *c, int y) {
  return (uint32_t *)((uint8_t *)c->target.depth +
                      (size_t)y * c->target.stride);
}

static uint8_t *stencil_row(gfx_core_t *c, int y) {
  return c->target.stencil + (size_t)y * c->target.width;
}

/* GL_COLOR_LOGIC_OP bitwise ROP (GL 1.x).  Channels are independent bytes in
 * the 0xAARRGGBB packing, so a 32-bit bitwise operation applies to all four. */
static uint32_t logic_op_apply(uint32_t op, uint32_t s, uint32_t d) {
  switch (op) {
  case GL_CLEAR: return 0u;
  case GL_SET: return 0xFFFFFFFFu;
  case GL_COPY: return s;
  case GL_COPY_INVERTED: return ~s;
  case GL_NOOP: return d;
  case GL_INVERT: return ~d;
  case GL_AND: return s & d;
  case GL_NAND: return ~(s & d);
  case GL_OR: return s | d;
  case GL_NOR: return ~(s | d);
  case GL_XOR: return s ^ d;
  case GL_EQUIV: return ~(s ^ d);
  case GL_AND_REVERSE: return s & ~d;
  case GL_AND_INVERTED: return ~s & d;
  case GL_OR_REVERSE: return s | ~d;
  case GL_OR_INVERTED: return ~s | d;
  default: return s;
  }
}

static int line_stipple_on(const gfx_core_t *c, int64_t step) {
  uint32_t factor = c->line_stipple_factor ? c->line_stipple_factor : 1u;
  uint32_t idx = (uint32_t)((uint64_t)step / factor) & 15u;
  return (int)((c->line_stipple_pattern >> idx) & 1u);
}

static int polygon_stipple_on(const gfx_core_t *c, int x, int y) {
  int row = y & 31;
  int col = x & 31;
  return (c->polygon_stipple[row * 4 + (col >> 3)] &
          (0x80u >> (col & 7))) != 0;
}

/* Write one 2D pixel into a row whose bounds/clip/scissor and color_mask!=0
 * have already been validated by the caller. */
static void put_pixel2d_row(gfx_core_t *c, uint32_t *row, int x, uint32_t color,
                            gfx_stats_t *st) {
  if (c->enable_logic)
    color = logic_op_apply(c->logic_op, color, row[x]);
  if (c->color_mask != 0xFu)
    color = apply_color_mask(c->color_mask, color, row[x]);
  row[x] = color;
  if (st)
    st->pixels++;
}

/* Per-channel write-enable bits expanded to byte masks of 0xAARRGGBB. */
static uint32_t color_mask_bytes(uint32_t mask) {
  uint32_t m = 0;
  if (mask & 1u) m |= 0x00FF0000u;
  if (mask & 2u) m |= 0x0000FF00u;
  if (mask & 4u) m |= 0x000000FFu;
  if (mask & 8u) m |= 0xFF000000u;
  return m;
}

/* Fill row[x0..x1) with color, honouring the 4-bit colour write mask. */
static void fill_row_pixels(uint32_t *row, int x0, int x1, uint32_t color,
                            uint32_t mask) {
  uint32_t wm = color_mask_bytes(mask);
  int x = x0;
  if (!wm)
    return;
#if defined(GFX_SIMD_X64)
  {
    __m128i vs = _mm_set1_epi32((int)color);
    if (wm == 0xFFFFFFFFu) {
      for (; x + 4 <= x1; x += 4)
        _mm_storeu_si128((__m128i *)(void *)(row + x), vs);
    } else {
      __m128i vwm = _mm_set1_epi32((int)wm);
      __m128i vkp = _mm_set1_epi32((int)~wm);
      for (; x + 4 <= x1; x += 4) {
        __m128i vd = _mm_loadu_si128((const __m128i *)(const void *)(row + x));
        vd = _mm_or_si128(_mm_and_si128(vs, vwm), _mm_and_si128(vd, vkp));
        _mm_storeu_si128((__m128i *)(void *)(row + x), vd);
      }
    }
  }
#elif defined(GFX_SIMD_ARM64)
  {
    uint32x4_t vs = vdupq_n_u32(color);
    if (wm == 0xFFFFFFFFu) {
      for (; x + 4 <= x1; x += 4)
        vst1q_u32(row + x, vs);
    } else {
      uint32x4_t vwm = vdupq_n_u32(wm);
      uint32x4_t vkp = vdupq_n_u32(~wm);
      for (; x + 4 <= x1; x += 4) {
        uint32x4_t vd = vld1q_u32(row + x);
        vd = vorrq_u32(vandq_u32(vs, vwm), vandq_u32(vd, vkp));
        vst1q_u32(row + x, vd);
      }
    }
  }
#endif
  if (wm == 0xFFFFFFFFu) {
    for (; x < x1; x++)
      row[x] = color;
  } else {
    for (; x < x1; x++)
      row[x] = (color & wm) | (row[x] & ~wm);
  }
}

static int depth_pass(const gfx_core_t *c, uint32_t z, uint32_t old) {
  switch (c->depth_func) {
  case GL_NEVER: return 0;
  case GL_LESS: return z < old;
  case GL_EQUAL: return z == old;
  case GL_LEQUAL: return z <= old;
  case GL_GREATER: return z > old;
  case GL_NOTEQUAL: return z != old;
  case GL_GEQUAL: return z >= old;
  case GL_ALWAYS:
  default: return 1;
  }
}

static int stencil_pass(const gfx_core_t *c, uint8_t old) {
  uint32_t ref = c->stencil_ref & c->stencil_value_mask;
  uint32_t v = old & c->stencil_value_mask;
  switch (c->stencil_func) {
  case GL_NEVER: return 0;
  case GL_LESS: return ref < v;
  case GL_EQUAL: return ref == v;
  case GL_LEQUAL: return ref <= v;
  case GL_GREATER: return ref > v;
  case GL_NOTEQUAL: return ref != v;
  case GL_GEQUAL: return ref >= v;
  case GL_ALWAYS:
  default: return 1;
  }
}

static uint8_t stencil_apply(const gfx_core_t *c, uint32_t op, uint8_t old) {
  switch (op) {
  case GL_ZERO: return 0;
  case GL_REPLACE: return (uint8_t)c->stencil_ref;
  case GL_INCR: return old == 0xFFu ? 0xFFu : (uint8_t)(old + 1u);
  case GL_DECR: return old == 0 ? 0 : (uint8_t)(old - 1u);
  case GL_INVERT: return (uint8_t)~old;
  case GL_INCR_WRAP: return (uint8_t)(old + 1u);
  case GL_DECR_WRAP: return (uint8_t)(old - 1u);
  case GL_KEEP:
  default: return old;
  }
}

/* Compute the four per-channel blend factors for one blend factor enum in a
 * single switch (8 switches -> 2 per pixel).  Semantics match the scalar
 * per-channel helper exactly: alpha uses the alpha channel of both operands,
 * and GL_SRC_ALPHA_SATURATE has alpha factor 1. */
static void blend_factors4(uint32_t f, uint32_t src, uint32_t dst, int o[4]) {
  int sr = red_of(src), sg = green_of(src), sb = blue_of(src), sa = alpha_of(src);
  int dr = red_of(dst), dg = green_of(dst), db = blue_of(dst), da = alpha_of(dst);
  switch (f) {
  case GL_ZERO: o[0] = o[1] = o[2] = o[3] = 0; break;
  case GL_ONE: o[0] = o[1] = o[2] = o[3] = 255; break;
  case GL_SRC_COLOR: o[0] = sr; o[1] = sg; o[2] = sb; o[3] = sa; break;
  case GL_ONE_MINUS_SRC_COLOR:
    o[0] = 255 - sr; o[1] = 255 - sg; o[2] = 255 - sb; o[3] = 255 - sa;
    break;
  case GL_SRC_ALPHA: o[0] = o[1] = o[2] = o[3] = sa; break;
  case GL_ONE_MINUS_SRC_ALPHA:
    o[0] = o[1] = o[2] = o[3] = 255 - sa;
    break;
  case GL_DST_ALPHA: o[0] = o[1] = o[2] = o[3] = da; break;
  case GL_ONE_MINUS_DST_ALPHA:
    o[0] = o[1] = o[2] = o[3] = 255 - da;
    break;
  case GL_DST_COLOR: o[0] = dr; o[1] = dg; o[2] = db; o[3] = da; break;
  case GL_ONE_MINUS_DST_COLOR:
    o[0] = 255 - dr; o[1] = 255 - dg; o[2] = 255 - db; o[3] = 255 - da;
    break;
  case GL_SRC_ALPHA_SATURATE: {
    /* GL: f = min(As, 1 - Ad) for colour; alpha factor is 1. */
    int s = sa < 255 - da ? sa : 255 - da;
    if (s < 0)
      s = 0;
    o[0] = o[1] = o[2] = s;
    o[3] = 255;
    break;
  }
  default: o[0] = o[1] = o[2] = o[3] = 255; break;
  }
}

static uint32_t blend_pixel(const gfx_core_t *c, uint32_t src, uint32_t dst) {
  int sr = red_of(src), sg = green_of(src), sb = blue_of(src), sa = alpha_of(src);
  int dr = red_of(dst), dg = green_of(dst), db = blue_of(dst), da = alpha_of(dst);
  int fs[4], fd[4];
  int sr_c, sg_c, sb_c, sa_c, dr_c, dg_c, db_c, da_c;
  int r, g, b, a;
  blend_factors4(c->blend_src, src, dst, fs);
  blend_factors4(c->blend_dst, src, dst, fd);
  sr_c = sr * fs[0]; sg_c = sg * fs[1]; sb_c = sb * fs[2]; sa_c = sa * fs[3];
  dr_c = dr * fd[0]; dg_c = dg * fd[1]; db_c = db * fd[2]; da_c = da * fd[3];
  if (c->blend_eq == GL_FUNC_SUBTRACT) {
    r = (sr_c - dr_c) / 255;
    g = (sg_c - dg_c) / 255;
    b = (sb_c - db_c) / 255;
    a = (sa_c - da_c) / 255;
  } else if (c->blend_eq == GL_FUNC_REVERSE_SUBTRACT) {
    r = (dr_c - sr_c) / 255;
    g = (dg_c - sg_c) / 255;
    b = (db_c - sb_c) / 255;
    a = (da_c - sa_c) / 255;
  } else {
    r = (sr_c + dr_c) / 255;
    g = (sg_c + dg_c) / 255;
    b = (sb_c + db_c) / 255;
    a = (sa_c + da_c) / 255;
  }
  return pack_rgba(r, g, b, a);
}

/* Scissor/alpha/stencil/depth test and stencil/depth update.
 * Color-dependent alpha test must be done only after shading; callers with
 * alpha testing enabled use this after computing color. */
/* Fragment tests for a pixel already known to be inside clip_bounds; rows are
 * supplied by scanline callers to avoid recomputing row pointers per pixel. */
static int fragment_test_rows(gfx_core_t *c, int x, uint32_t z, int a,
                              uint32_t *zrow, uint8_t *srow) {
  if (c->enable_alpha) {
    int ref = (int)c->alpha_ref;
    int ok = 1;
    switch (c->alpha_func) {
    case GL_NEVER: ok = 0; break;
    case GL_LESS: ok = a < ref; break;
    case GL_EQUAL: ok = a == ref; break;
    case GL_LEQUAL: ok = a <= ref; break;
    case GL_GREATER: ok = a > ref; break;
    case GL_NOTEQUAL: ok = a != ref; break;
    case GL_GEQUAL: ok = a >= ref; break;
    case GL_ALWAYS: default: ok = 1; break;
    }
    if (!ok)
      return 0;
  }
  if (c->enable_stencil && srow) {
    uint8_t old_s = srow[x];
    uint8_t new_s;
    if (!stencil_pass(c, old_s)) {
      new_s = stencil_apply(c, c->stencil_sfail, old_s);
      srow[x] = (uint8_t)((new_s & c->stencil_write_mask) |
                          (old_s & ~c->stencil_write_mask));
      return 0;
    }
    if (c->enable_depth && !depth_pass(c, z, zrow[x])) {
      new_s = stencil_apply(c, c->stencil_dpfail, old_s);
      srow[x] = (uint8_t)((new_s & c->stencil_write_mask) |
                          (old_s & ~c->stencil_write_mask));
      return 0;
    }
    new_s = stencil_apply(c, c->stencil_dppass, old_s);
    srow[x] = (uint8_t)((new_s & c->stencil_write_mask) |
                        (old_s & ~c->stencil_write_mask));
  } else if (c->enable_depth) {
    if (!depth_pass(c, z, zrow[x]))
      return 0;
  }
  if (c->enable_depth && c->depth_mask)
    zrow[x] = z;
  return 1;
}

static void put_pixel_color_row(gfx_core_t *c, uint32_t *row, int x,
                                uint32_t color, gfx_stats_t *st) {
  uint32_t out;
  if (c->color_mask == 0)
    return;
  out = row[x];
  if (c->enable_logic)
    out = logic_op_apply(c->logic_op, color, out);
  else if (c->enable_blend)
    out = blend_pixel(c, color, out);
  else
    out = color;
  if (c->color_mask != 0xFu)
    out = apply_color_mask(c->color_mask, out, row[x]);
  row[x] = out;
  if (st)
    st->pixels++;
}

/* ── 2D ────────────────────────────────────────────────────────────────── */

static void cmd_clear(gfx_core_t *c, uint32_t mask, gfx_stats_t *st) {
  const uint32_t color = c->clear_color;
  const int full_color_mask = (c->color_mask == 0xFu);
  /* Byte-uniform colours (black 0x00000000 / white 0xFFFFFFFF) can be written
   * with memset instead of one masked store per pixel -- the common case for
   * a black backdrop.  Depth has the same shape: GFX_DEPTH_MAX (far) is
   * all-ones for 24-bit depth. */
  const int color_black = full_color_mask && color == 0u;
  const int color_white = full_color_mask && color == 0xFFFFFFFFu;
  const int depth_far = (c->clear_depth >= GFX_DEPTH_MAX);
  int x, y, x0, y0, x1, y1, w;

  clip_bounds(c, &x0, &y0, &x1, &y1);
  w = x1 - x0;
  if (w <= 0)
    return;

  for (y = y0; y < y1; y++) {
    uint32_t *row = color_row(c, y);
    uint32_t *zrow = depth_row(c, y);
    uint8_t *srow = c->target.stencil ? stencil_row(c, y) : NULL;

    if (mask & 1u) {
      if (color_black) {
        memset(row + x0, 0x00, (size_t)w * sizeof(uint32_t));
      } else if (color_white) {
        memset(row + x0, 0xFF, (size_t)w * sizeof(uint32_t));
      } else if (c->color_mask) {
        fill_row_pixels(row, x0, x1, color, c->color_mask);
      }
      if (c->color_mask && st)
        st->pixels += (uint32_t)w;
    }

    if ((mask & 2u) && c->depth_mask) {
      if (depth_far) {
        for (x = x0; x < x1; x++)
          zrow[x] = GFX_DEPTH_MAX;
      } else {
        for (x = x0; x < x1; x++)
          zrow[x] = (uint32_t)c->clear_depth;
      }
    }

    if ((mask & 4u) && srow) {
      for (x = x0; x < x1; x++) {
        uint8_t old_s = srow[x];
        srow[x] = (uint8_t)(((uint8_t)c->clear_stencil & c->stencil_write_mask) |
                            (old_s & ~c->stencil_write_mask));
        if (st) st->pixels++;
      }
    }
  }
}

static void cmd_fill_rect(gfx_core_t *c, int x, int y, int w, int h,
                          uint32_t color, gfx_stats_t *st) {
  int xmin, ymin, xmax, ymax, yy;
  int64_t xa, ya, xb, yb;
  if (w <= 0 || h <= 0)
    return;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  if (xmin >= xmax || ymin >= ymax)
    return;
  xa = x;
  ya = y;
  xb = (int64_t)x + w;
  yb = (int64_t)y + h;
  if (xa < xmin) xa = xmin;
  if (ya < ymin) ya = ymin;
  if (xb > xmax) xb = xmax;
  if (yb > ymax) yb = ymax;
  if (xa >= xb || ya >= yb || c->color_mask == 0)
    return;
  {
    int x0 = (int)xa, x1 = (int)xb;
    if (c->enable_logic) {
      int xx;
      for (yy = (int)ya; yy < (int)yb; yy++) {
        uint32_t *row = color_row(c, yy);
        for (xx = x0; xx < x1; xx++)
          put_pixel2d_row(c, row, xx, color, st);
      }
    } else {
      for (yy = (int)ya; yy < (int)yb; yy++)
        fill_row_pixels(color_row(c, yy), x0, x1, color, c->color_mask);
      if (st)
        st->pixels += (uint32_t)((int)yb - (int)ya) * (uint32_t)(x1 - x0);
    }
  }
}

/* A screen-space line segment plus the [t0, t1] parameter interval (16.16) of
 * the original segment that survives clipping.  Keeping the interval lets the
 * rasteriser evaluate colour at the original line parameter, so clipping only
 * trims the visible geometry and never squeezes the gradient into it. */
typedef struct {
  int x0, y0, x1, y1;
  int64_t t0, t1;
} gfx_segment_t;

/* Liang-Barsky clip in 16.16 parameter space.  Keeps the integer core free of
 * floating point and bounds the Bresenham loop even for hostile coordinates.
 * Writes the clipped endpoints back into `s` and records the surviving
 * parameter interval in `s->t0..s->t1`. */
static int clip_segment(gfx_core_t *c, gfx_segment_t *s) {
  int xmin, ymin, xmax, ymax;
  int64_t xa = s->x0, ya = s->y0, xb = s->x1, yb = s->y1;
  int64_t dx = xb - xa, dy = yb - ya;
  int64_t t0 = 0, t1 = 65536;
  int64_t p[4], q[4];
  int i;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  if (xmin >= xmax || ymin >= ymax)
    return 0;
  xmax--;
  ymax--;
  p[0] = -dx; q[0] = xa - xmin;
  p[1] = dx;  q[1] = xmax - xa;
  p[2] = -dy; q[2] = ya - ymin;
  p[3] = dy;  q[3] = ymax - ya;
  for (i = 0; i < 4; i++) {
    int64_t r;
    if (p[i] == 0) {
      if (q[i] < 0)
        return 0;
      continue;
    }
    r = q[i] * 65536 / p[i];
    if (p[i] < 0) {
      if (r > t0) t0 = r;
    } else if (r < t1) {
      t1 = r;
    }
    if (t0 > t1)
      return 0;
  }
  s->x0 = (int)(xa + dx * t0 / 65536);
  s->y0 = (int)(ya + dy * t0 / 65536);
  s->x1 = (int)(xa + dx * t1 / 65536);
  s->y1 = (int)(ya + dy * t1 / 65536);
  s->t0 = t0;
  s->t1 = t1;
  return 1;
}

/* Round a 16.16 width/size to whole pixels, clamped to a sane maximum so a
 * hostile or accidental huge value cannot blow up the raster cost. */
static int width_px(int32_t fx, int max_px) {
  int px;
  if (fx <= 0)
    return 1;
  px = (int)(((int64_t)fx + 32768) >> 16);
  if (px < 1)
    px = 1;
  if (px > max_px)
    px = max_px;
  return px;
}

/* Row-cached 2D target for line rasterisation: bounds, clip, scissor and the
 * colour mask are resolved once per line instead of per pixel.  The canonical
 * clip rectangle is already normalised by clip_set(). */
typedef struct {
  int xmin, ymin, xmax, ymax; /* half-open */
  int row_y;
  uint32_t *row;
  int active;
} gfx_line_target_t;

static void line_target_init(gfx_core_t *c, gfx_line_target_t *t) {
  int xmin, ymin, xmax, ymax;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  t->xmin = xmin;
  t->ymin = ymin;
  t->xmax = xmax;
  t->ymax = ymax;
  t->row_y = -1;
  t->row = NULL;
  t->active = (c->color_mask != 0) && xmin < xmax && ymin < ymax;
}

/* Stamp a px*px square brush centred on (x, y).  A 1-pixel brush is the plain
 * single-pixel path, so default-width lines keep their old cost. */
static void line_stamp(gfx_core_t *c, gfx_line_target_t *t, int x, int y,
                       int px, uint32_t color, gfx_stats_t *st) {
  int half, dx, dy;
  if (!t->active)
    return;
  if (px <= 1) {
    if (x >= t->xmin && x < t->xmax && y >= t->ymin && y < t->ymax) {
      if (y != t->row_y) {
        t->row_y = y;
        t->row = color_row(c, y);
      }
      put_pixel2d_row(c, t->row, x, color, st);
    }
    return;
  }
  half = px / 2;
  for (dy = -half; dy < px - half; dy++) {
    int yy = y + dy;
    if (yy < t->ymin || yy >= t->ymax)
      continue;
    if (yy != t->row_y) {
      t->row_y = yy;
      t->row = color_row(c, yy);
    }
    for (dx = -half; dx < px - half; dx++) {
      int xx = x + dx;
      if (xx >= t->xmin && xx < t->xmax)
        put_pixel2d_row(c, t->row, xx, color, st);
    }
  }
}

static uint32_t lerp_color(uint32_t a, uint32_t b, int64_t t) {
  if (t <= 0)
    return a;
  if (t >= 65536)
    return b;
  return pack_rgba(
      (int)((int64_t)red_of(a) + ((int64_t)red_of(b) - red_of(a)) * t / 65536),
      (int)((int64_t)green_of(a) +
            ((int64_t)green_of(b) - green_of(a)) * t / 65536),
      (int)((int64_t)blue_of(a) +
            ((int64_t)blue_of(b) - blue_of(a)) * t / 65536),
      (int)((int64_t)alpha_of(a) +
            ((int64_t)alpha_of(b) - alpha_of(a)) * t / 65536));
}

/* Line with optional end colour (smooth shading) and pixel width.  Default
 * 2D lines pass the same colour twice and width 1. */
static void cmd_line_ex(gfx_core_t *c, int x0, int y0, int x1, int y1,
                        uint32_t c0, uint32_t c1, int px, gfx_stats_t *st) {
  gfx_segment_t seg;
  int64_t dx, dy, err, e2, steps, step, span;
  gfx_magic_t tmag;
  gfx_line_target_t target;
  int sx, sy;
  seg.x0 = x0;
  seg.y0 = y0;
  seg.x1 = x1;
  seg.y1 = y1;
  if (!clip_segment(c, &seg))
    return;
  dx = (int64_t)seg.x1 - seg.x0;
  dy = (int64_t)seg.y1 - seg.y0;
  sx = dx < 0 ? -1 : 1;
  sy = dy < 0 ? -1 : 1;
  dx = dx < 0 ? -dx : dx;
  dy = dy < 0 ? -dy : dy;
  line_target_init(c, &target);
  steps = dx > dy ? dx : dy;
  span = seg.t1 - seg.t0;
  /* Clip bounds cap |dx|,|dy| by the target size, so steps <= 1024 and
   * (span * step + steps / 2) stays far below the 2^50 bound magic needs. */
  gfx_magic_init(&tmag, steps > 0 ? (uint64_t)steps : 1u, 1ULL << 50);
  err = dx - dy;
  for (step = 0;; step++) {
    uint32_t color;
    if (c0 == c1) {
      color = c0;
    } else {
      int64_t t;
      if (steps == 0)
        t = seg.t1;
      else
        t = seg.t0 + gfx_magic_div_pos(&tmag, span * step + steps / 2);
      color = lerp_color(c0, c1, t);
    }
    if (!c->enable_line_stipple || line_stipple_on(c, step))
      line_stamp(c, &target, seg.x0, seg.y0, px, color, st);
    if (seg.x0 == seg.x1 && seg.y0 == seg.y1)
      break;
    e2 = 2 * err;
    if (e2 > -dy) { err -= dy; seg.x0 += sx; }
    if (e2 < dx) { err += dx; seg.y0 += sy; }
  }
}

static void cmd_line(gfx_core_t *c, int x0, int y0, int x1, int y1,
                     uint32_t color, gfx_stats_t *st) {
  cmd_line_ex(c, x0, y0, x1, y1, color, color, 1, st);
}

static uint32_t expand_rgb332(uint8_t v) {
  uint32_t r = (v >> 5) & 7u, g = (v >> 2) & 7u, b = v & 3u;
  uint32_t r8 = (r << 5) | (r << 2) | (r >> 1);
  uint32_t g8 = (g << 5) | (g << 2) | (g >> 1);
  uint32_t b8 = (b << 6) | (b << 4) | (b << 2) | b;
  /* Channels are already in [0,255]: pack directly (same as pack_rgba). */
  return 0xFF000000u | (r8 << 16) | (g8 << 8) | b8;
}

static uint32_t src_pixel_row(const uint8_t *row, uint32_t fmt, uint32_t x) {
  if (fmt == TCM_GFX_FMT_RGBA8888) {
    const uint8_t *p = row + (size_t)x * 4u;
    return ((uint32_t)p[3] << 24) | ((uint32_t)p[0] << 16) |
           ((uint32_t)p[1] << 8) | (uint32_t)p[2];
  }
  if (fmt == TCM_GFX_FMT_RGB888) {
    const uint8_t *p = row + (size_t)x * 3u;
    return 0xFF000000u | ((uint32_t)p[0] << 16) | ((uint32_t)p[1] << 8) |
           (uint32_t)p[2];
  }
  if (fmt == TCM_GFX_FMT_RGB332)
    return expand_rgb332(row[x]);
  {
    const uint8_t *p = row + (x >> 3);
    return (*p & (1u << (7 - (x & 7)))) ? 0xFFFFFFFFu : 0xFF000000u;
  }
}

static int cmd_blit(gfx_core_t *c, const gfx_mem_t *cmd, uint32_t src_off,
                    uint32_t src_stride, uint32_t src_w, uint32_t src_h,
                    uint32_t src_fmt, int dst_x, int dst_y, uint32_t flags,
                    uint32_t key_color, int dst_w, int dst_h,
                    gfx_stats_t *st) {
  uint32_t bpp, max_sx, max_sy;
  int xmin, ymin, xmax, ymax;
  int64_t xa, ya, xb, yb;
  uint32_t qx, rx, sx_start, remx_start;
  uint32_t qy, ry, sy_cur, remy;
  uint32_t x;
  if (src_w == 0 || src_h == 0 || src_w > TCM_GFX_MAX_W ||
      src_h > TCM_GFX_MAX_H)
    return TCM_GFX_E_RANGE;
  if (dst_w <= 0) dst_w = (int)src_w;
  if (dst_h <= 0) dst_h = (int)src_h;
  if (dst_w <= 0 || dst_h <= 0 || dst_w > (int)TCM_GFX_MAX_W ||
      dst_h > (int)TCM_GFX_MAX_H)
    return TCM_GFX_E_RANGE;
  if (src_fmt == TCM_GFX_FMT_RGBA8888)
    bpp = 4u;
  else if (src_fmt == TCM_GFX_FMT_RGB888)
    bpp = 3u;
  else if (src_fmt == TCM_GFX_FMT_RGB332 || src_fmt == TCM_GFX_FMT_1BPP)
    bpp = 1u;
  else
    return TCM_GFX_E_UNSUPPORTED;

  /* The old per-pixel check can be hoisted: source coordinates grow
   * monotonically with x/y, so the last destination pixel touches the
   * highest offset the blit can ever read. */
  max_sx = (uint32_t)((uint64_t)(dst_w - 1) * src_w / (uint32_t)dst_w);
  max_sy = (uint32_t)((uint64_t)(dst_h - 1) * src_h / (uint32_t)dst_h);
  {
    uint64_t last;
    if (src_fmt == TCM_GFX_FMT_1BPP)
      last = (uint64_t)src_off + (uint64_t)max_sy * src_stride +
             (max_sx >> 3) + 1u;
    else
      last = (uint64_t)src_off + (uint64_t)max_sy * src_stride +
             (uint64_t)max_sx * bpp + bpp;
    if (last > cmd->size)
      return TCM_GFX_E_RANGE;
  }

  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  if (xmin >= xmax || ymin >= ymax)
    return TCM_GFX_OK;
  xa = dst_x;
  ya = dst_y;
  xb = (int64_t)dst_x + dst_w;
  yb = (int64_t)dst_y + dst_h;
  if (xa < xmin) xa = xmin;
  if (ya < ymin) ya = ymin;
  if (xb > xmax) xb = xmax;
  if (yb > ymax) yb = ymax;
  if (xa >= xb || ya >= yb || c->color_mask == 0)
    return TCM_GFX_OK;

  /* Unscaled RGBA8888 blit without colorkey/mask is a plain R/B byte swap per
   * pixel, which the host SIMD row helper handles directly. */
  if (src_fmt == TCM_GFX_FMT_RGBA8888 && dst_w == (int)src_w &&
      dst_h == (int)src_h && c->color_mask == 0xFu && !(flags & 1u) &&
      !c->enable_logic) {
    int yy;
    uint32_t x0 = (uint32_t)(xa - dst_x);
    uint32_t len = (uint32_t)(xb - xa);
    for (yy = (int)ya; yy < (int)yb; yy++) {
      int sy = yy - dst_y;
      const uint8_t *srcp = cmd->base + src_off +
                            (size_t)sy * src_stride + (size_t)x0 * 4u;
      gfx_color_row_to_hw(color_row(c, yy) + (int)xa, srcp, len);
    }
    if (st)
      st->pixels += (uint32_t)((int)yb - (int)ya) * len;
    return TCM_GFX_OK;
  }

  /* Bresenham-style stepping gives floor(x*src/dst) for every destination
   * coordinate with one multiply-free increment per pixel. */
  qx = src_w / (uint32_t)dst_w;
  rx = src_w % (uint32_t)dst_w;
  sx_start = 0;
  remx_start = 0;
  for (x = 0; x < (uint32_t)(xa - dst_x); x++) {
    sx_start += qx;
    remx_start += rx;
    if (remx_start >= (uint32_t)dst_w) {
      remx_start -= (uint32_t)dst_w;
      sx_start++;
    }
  }
  qy = src_h / (uint32_t)dst_h;
  ry = src_h % (uint32_t)dst_h;
  sy_cur = 0;
  remy = 0;
  {
    int64_t y;
    for (y = 0; y < ya - dst_y; y++) {
      sy_cur += qy;
      remy += ry;
      if (remy >= (uint32_t)dst_h) {
        remy -= (uint32_t)dst_h;
        sy_cur++;
      }
    }
  }

  {
    int yy, xx;
    for (yy = (int)ya; yy < (int)yb; yy++) {
      const uint8_t *srow = cmd->base + src_off +
                            (size_t)sy_cur * src_stride;
      uint32_t *drow = color_row(c, yy);
      uint32_t sx = sx_start;
      uint32_t remx = remx_start;
      for (xx = (int)xa; xx < (int)xb; xx++) {
        uint32_t px = src_pixel_row(srow, src_fmt, sx);
        if (!((flags & 1u) && ((px & 0x00FFFFFFu) ==
                               (key_color & 0x00FFFFFFu))))
          put_pixel2d_row(c, drow, xx, px, st);
        sx += qx;
        remx += rx;
        if (remx >= (uint32_t)dst_w) {
          remx -= (uint32_t)dst_w;
          sx++;
        }
      }
      sy_cur += qy;
      remy += ry;
      if (remy >= (uint32_t)dst_h) {
        remy -= (uint32_t)dst_h;
        sy_cur++;
      }
    }
  }
  return TCM_GFX_OK;
}

static int cmd_blit_1bpp(gfx_core_t *c, const gfx_mem_t *cmd, uint32_t src_off,
                         uint32_t src_stride, uint32_t src_w, uint32_t src_h,
                         int dst_x, int dst_y, uint32_t fg, uint32_t bg,
                         gfx_stats_t *st) {
  int xmin, ymin, xmax, ymax;
  int64_t xa, ya, xb, yb;
  if (src_w == 0 || src_h == 0 || src_w > TCM_GFX_MAX_W ||
      src_h > TCM_GFX_MAX_H)
    return TCM_GFX_E_RANGE;
  if ((uint64_t)src_off + (uint64_t)(src_h - 1u) * src_stride +
          (src_w + 7u) / 8u > cmd->size)
    return TCM_GFX_E_RANGE;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  if (xmin >= xmax || ymin >= ymax)
    return TCM_GFX_OK;
  xa = dst_x;
  ya = dst_y;
  xb = (int64_t)dst_x + src_w;
  yb = (int64_t)dst_y + src_h;
  if (xa < xmin) xa = xmin;
  if (ya < ymin) ya = ymin;
  if (xb > xmax) xb = xmax;
  if (yb > ymax) yb = ymax;
  if (xa >= xb || ya >= yb || c->color_mask == 0)
    return TCM_GFX_OK;
  {
    int dy, dx;
    for (dy = (int)ya; dy < (int)yb; dy++) {
      int sy = dy - dst_y;
      const uint8_t *srow = cmd->base + src_off +
                            (size_t)sy * src_stride;
      uint32_t *drow = color_row(c, dy);
      for (dx = (int)xa; dx < (int)xb; dx++) {
        int sx = dx - dst_x;
        int bit = (srow[sx >> 3] >> (7 - (sx & 7))) & 1;
        put_pixel2d_row(c, drow, dx, bit ? fg : bg, st);
      }
    }
  }
  return TCM_GFX_OK;
}

/* ── vertex transform / raster ────────────────────────────────────────── */

typedef enum {
  GFX_CLIP_LEFT,
  GFX_CLIP_RIGHT,
  GFX_CLIP_BOTTOM,
  GFX_CLIP_TOP,
  GFX_CLIP_NEAR,
  GFX_CLIP_FAR,
  GFX_CLIP_PLANE_COUNT
} gfx_clip_plane_t;

#define GFX_CLIP_POLY_MAX 16

typedef struct {
  int32_t x, y;   /* screen 16.16 */
  uint32_t z;     /* 24-bit depth 0..0xFFFFFF */
  uint32_t color;
  int32_t u0, v0, u1, v1;
  int32_t normal[3];
  int32_t eye[3];
  int32_t fog;
  int64_t inv_w; /* raw 16.16 reciprocal clip w (scaled per triangle in draw_triangle) */
  int32_t clip[4]; /* homogeneous clip space, retained for frustum clipping */
  int32_t cdist[GFX_MAX_CLIP_PLANES];
  int valid;
} gfx_out_vertex_t;

static int64_t clip_plane_distance(const int32_t clip[4],
                                   gfx_clip_plane_t plane) {
  switch (plane) {
  case GFX_CLIP_LEFT:   return (int64_t)clip[0] + clip[3];
  case GFX_CLIP_RIGHT:  return (int64_t)clip[3] - clip[0];
  case GFX_CLIP_BOTTOM: return (int64_t)clip[1] + clip[3];
  case GFX_CLIP_TOP:    return (int64_t)clip[3] - clip[1];
  case GFX_CLIP_NEAR:   return (int64_t)clip[2] + clip[3];
  case GFX_CLIP_FAR:    return (int64_t)clip[3] - clip[2];
  default:              return -1;
  }
}

static void set_clip_plane_boundary(int32_t clip[4],
                                    gfx_clip_plane_t plane) {
  switch (plane) {
  case GFX_CLIP_LEFT:   clip[0] = clamp_to_i32(-(int64_t)clip[3]); break;
  case GFX_CLIP_RIGHT:  clip[0] = clip[3]; break;
  case GFX_CLIP_BOTTOM: clip[1] = clamp_to_i32(-(int64_t)clip[3]); break;
  case GFX_CLIP_TOP:    clip[1] = clip[3]; break;
  case GFX_CLIP_NEAR:   clip[2] = clamp_to_i32(-(int64_t)clip[3]); break;
  case GFX_CLIP_FAR:    clip[2] = clip[3]; break;
  default: break;
  }
}

/* Project a vertex whose clip[] is already filled.  Kept separate so the
 * frustum clipper can create new vertices without re-reading a batch. */
static void project_vertex(gfx_core_t *c, gfx_out_vertex_t *out) {
  int32_t ndc[4];
  int64_t t;
  int64_t iw;
  if (out->clip[3] <= 0) {
    out->valid = 0;
    out->inv_w = 0;
    return;
  }
#if GFX_HOST_FP
  {
    int64_t b = out->clip[3];
    double inv_b = 65536.0 / (double)b;
    uint64_t target = (uint64_t)65536 * 65536;
    uint64_t q = (uint64_t)(65536.0 * inv_b);
    while ((q + 1u) * (uint64_t)b <= target)
      q++;
    while (q * (uint64_t)b > target)
      q--;
    iw = (int64_t)q;
    out->inv_w = iw;
    ndc[0] = fx_div_inv(out->clip[0], out->clip[3], inv_b);
    ndc[1] = fx_div_inv(out->clip[1], out->clip[3], inv_b);
  }
#else
  iw = ((int64_t)65536 * 65536) / out->clip[3];
  out->inv_w = iw;
  ndc[0] = fx_div(out->clip[0], out->clip[3]);
  ndc[1] = fx_div(out->clip[1], out->clip[3]);
#endif
  t = ((int64_t)ndc[0] + 65536) >> 1;
  out->x = clamp_to_i32(t * (int64_t)c->viewport_w / 65536 +
                        (int64_t)c->viewport_x);
  t = ((int64_t)ndc[1] + 65536) >> 1;
  /* GL window coordinates are bottom-left with +Y up; target rows are
   * top-down, so flip around the target height (all in 16.16 fixed point). */
  out->y = clamp_to_i32(((int64_t)c->target.height << 16) -
                        (t * (int64_t)c->viewport_h / 65536 +
                         (int64_t)c->viewport_y));
  out->z = z24_from_clip(out->clip[2], out->clip[3], c->depth_near,
                         c->depth_far);
  out->valid = 1;
}

static void transform_vertex(gfx_core_t *c, const int32_t pos[4],
                             uint32_t color, gfx_out_vertex_t *out) {
  int32_t eye[4];
  vec4_mul(&c->mv, pos, eye);
  vec4_mul(&c->proj, eye, out->clip);
  out->color = color;
  out->u0 = out->v0 = out->u1 = out->v1 = 0;
  out->eye[0] = eye[0];
  out->eye[1] = eye[1];
  out->eye[2] = eye[2];
  {
    int64_t nz = -(int64_t)eye[2];
    out->fog = nz > 0 ? (int32_t)(nz > INT32_MAX ? INT32_MAX : nz) : 0;
  }
  if (c->clip_enable_mask) {
    int p;
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
      const int32_t *pl = c->clip_planes[p];
      int64_t sum = 0;
      int k;
      for (k = 0; k < 4; k++)
        sum = sat_add64(sum, (int64_t)pl[k] * (int64_t)eye[k]);
      out->cdist[p] = round_shift16_sat(sum);
    }
  } else {
    /* No clip plane enabled: keep cdist deterministic for clipped vertices. */
    int p;
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++)
      out->cdist[p] = 0;
  }
  out->normal[0] = 0;
  out->normal[1] = 0;
  out->normal[2] = 65536;
  /* Mark vertices outside the clip volume: project_vertex() must not run on
   * them (their NDC can overflow screen space).  Clipping consumers keep the
   * clip coordinates of an invalid vertex to cut triangles and line segments;
   * points drop it. */
  {
    int64_t cx = out->clip[0], cy = out->clip[1];
    int64_t cz = out->clip[2], cw = out->clip[3];
    if (cw <= 0 || cz + cw < 0 || cw - cz < 0 ||
        cx + cw < 0 || cw - cx < 0 || cy + cw < 0 || cw - cy < 0) {
      out->valid = 0;
      out->inv_w = 0;
      return;
    }
  }
  project_vertex(c, out);
}

/* Normal matrix = transpose(inverse(upper-left 3x3 of modelview)).  The core
 * owns this derived state so display-list replay and mid-list modelview
 * changes always share a matching normal matrix; updated lazily on use. */
static int32_t cofactor_16(int64_t pos, int64_t neg) {
  return round_shift16_sat(sat_add64(pos, -neg));
}

static void normal_matrix_update(gfx_core_t *c) {
  const int32_t *m = c->mv.m;
  int64_t a00 = m[0], a10 = m[1], a20 = m[2];
  int64_t a01 = m[4], a11 = m[5], a21 = m[6];
  int64_t a02 = m[8], a12 = m[9], a22 = m[10];
  int32_t c00 = cofactor_16(a11 * a22, a12 * a21);
  int32_t c01 = cofactor_16(a12 * a20, a10 * a22);
  int32_t c02 = cofactor_16(a10 * a21, a11 * a20);
  int32_t c10 = cofactor_16(a02 * a21, a01 * a22);
  int32_t c11 = cofactor_16(a00 * a22, a02 * a20);
  int32_t c12 = cofactor_16(a01 * a20, a00 * a21);
  int32_t c20 = cofactor_16(a01 * a12, a02 * a11);
  int32_t c21 = cofactor_16(a02 * a10, a00 * a12);
  int32_t c22 = cofactor_16(a00 * a11, a01 * a10);
  int64_t det;
  int i;
  int32_t cofs[9];
  cofs[0] = c00; cofs[1] = c10; cofs[2] = c20;
  cofs[3] = c01; cofs[4] = c11; cofs[5] = c21;
  cofs[6] = c02; cofs[7] = c12; cofs[8] = c22;
  det = sat_add64(a00 * c00, sat_add64(a01 * c01, a02 * c02));
  /* |det_real| < 1e-6 (det is 32.32): fall back to identity, matching the
   * previous shim-side computation. */
  if (det > -4295 && det < 4295) {
    for (i = 0; i < 9; i++)
      c->normal_matrix.m[i] = (i == 0 || i == 4 || i == 8) ? 65536 : 0;
    c->normal_matrix_dirty = 0;
    return;
  }
  {
    /* N_q16 = cof * 2^32 / det.  Shift 4 bits out of det (Q28) so the
     * numerator stays within int64 for any int32 cofactor. */
    int64_t den = det / 16;
    if (den == 0) {
      for (i = 0; i < 9; i++)
        c->normal_matrix.m[i] = (i == 0 || i == 4 || i == 8) ? 65536 : 0;
      c->normal_matrix_dirty = 0;
      return;
    }
    for (i = 0; i < 9; i++) {
      int64_t num = (int64_t)cofs[i] * (1LL << 28);
      c->normal_matrix.m[i] = clamp_to_i32(num / den);
    }
  }
  c->normal_matrix_dirty = 0;
}

static int tex_bpp(uint32_t format) {
  switch (format) {
  case TCM_GFX_FMT_RGBA8888: return 4;
  case TCM_GFX_FMT_RGB888: return 3;
  case TCM_GFX_FMT_RGB332: return 1;
  default: return 0;
  }
}

int gfx_texture_validate(const gfx_texture_t *tex) {
  uint32_t bpp, base_w, base_h;
  int l;
  if (!tex)
    return TCM_GFX_E_INVAL;
  bpp = (uint32_t)tex_bpp(tex->format);
  if (bpp == 0 || tex->mip_count == 0 ||
      tex->mip_count > GFX_MAX_MIP_LEVELS)
    return TCM_GFX_E_INVAL;
  base_w = tex->levels[0].width;
  base_h = tex->levels[0].height;
  if (base_w == 0 || base_w > TCM_GFX_MAX_TEX_DIM || base_h == 0 ||
      base_h > TCM_GFX_MAX_TEX_DIM)
    return TCM_GFX_E_INVAL;
  for (l = 0; l < (int)tex->mip_count; l++) {
    const gfx_tex_level_t *lv = &tex->levels[l];
    uint32_t ew = base_w >> l;
    uint32_t eh = base_h >> l;
    uint32_t need;
    if (ew == 0)
      ew = 1;
    if (eh == 0)
      eh = 1;
    if (!lv->data || (uint32_t)lv->width != ew ||
        (uint32_t)lv->height != eh)
      return TCM_GFX_E_INVAL;
    if ((uint32_t)lv->stride < (uint32_t)lv->width * bpp)
      return TCM_GFX_E_INVAL;
    need = (uint32_t)lv->stride * (uint32_t)lv->height;
    if (lv->bytes < need)
      return TCM_GFX_E_INVAL;
  }
  return TCM_GFX_OK;
}

static int tex_coord(int32_t v, uint32_t wrap, int size) {
  int64_t t;
  if (size <= 0)
    return 0;
  if (wrap == GL_REPEAT) {
    v &= 0xFFFF;
    t = ((int64_t)v * size) >> 16;
    if (t >= size) t = size - 1;
    return (int)t;
  }
  if (v < 0) v = 0;
  if (v > 65535) v = 65535;
  t = ((int64_t)v * size) >> 16;
  if (t < 0) t = 0;
  if (t >= size) t = size - 1;
  return (int)t;
}

/* Effective mip range for a texture: GL_TEXTURE_BASE_LEVEL / MAX_LEVEL
 * clamped to the levels actually uploaded. */
static int tex_max_valid_level(const gfx_core_t *c, uint32_t id) {
  const gfx_texture_t *t = &c->textures[id];
  int last = (int)t->mip_count - 1;
  int max = (int)c->tex_max_level[id];
  if (last < 0)
    last = 0;
  if (max > last)
    max = last;
  if (max < 0)
    max = 0;
  return max;
}

static int tex_base_valid_level(const gfx_core_t *c, uint32_t id) {
  int base = (int)c->tex_base_level[id];
  int max = tex_max_valid_level(c, id);
  if (base < 0)
    base = 0;
  if (base > max)
    base = max;
  return base;
}

static void tex_level(const gfx_core_t *c, uint32_t id, const gfx_texture_t *t,
                      int level, const uint8_t **data, int *w, int *h,
                      int *stride) {
  int base = tex_base_valid_level(c, id);
  int hi = tex_max_valid_level(c, id);
  const gfx_tex_level_t *lv;
  if (t->mip_count == 0 || !t->levels[0].data) {
    *data = NULL;
    *w = *h = *stride = 0;
    return;
  }
  if (level < base)
    level = base;
  if (level > hi)
    level = hi;
  if (level < 0)
    level = 0;
  if (level >= (int)t->mip_count)
    level = (int)t->mip_count - 1;
  if (level >= GFX_MAX_MIP_LEVELS)
    level = GFX_MAX_MIP_LEVELS - 1;
  lv = &t->levels[level];
  *data = lv->data;
  *w = (int)lv->width;
  *h = (int)lv->height;
  *stride = (int)lv->stride;
}

/* Fetch one texel at an already wrapped/in-range coordinate. */
static uint32_t texel_at(const uint8_t *data, int stride, uint32_t format,
                         int x, int y) {
  const uint8_t *p = data + (size_t)y * (size_t)stride;
  if (format == TCM_GFX_FMT_RGBA8888) {
    p += (size_t)x * 4u;
    /* Bytes are already 0..255; pack without cclamp branches. */
    return ((uint32_t)p[3] << 24) | ((uint32_t)p[0] << 16) |
           ((uint32_t)p[1] << 8) | (uint32_t)p[2];
  }
  if (format == TCM_GFX_FMT_RGB888) {
    p += (size_t)x * 3u;
    return 0xFF000000u | ((uint32_t)p[0] << 16) | ((uint32_t)p[1] << 8) |
           (uint32_t)p[2];
  }
  return expand_rgb332(p[x]);
}

typedef struct {
  const uint8_t *data;
  int w, h, stride;
  uint32_t format, wrap_s, wrap_t;
  gfx_magic_t wmag, hmag; /* exact mod for non-power-of-two REPEAT */
} gfx_sampler_t;

/* Resolve the bound texture + LOD once per triangle instead of per pixel. */
static void sampler_init(const gfx_core_t *c, uint32_t id, int level,
                         gfx_sampler_t *s) {
  const gfx_texture_t *t;
  s->data = NULL;
  s->w = s->h = s->stride = 0;
  s->format = 0;
  s->wrap_s = s->wrap_t = 0;
  s->wmag.valid = 0;
  s->hmag.valid = 0;
  if (id >= GFX_TEX_MAX || !c->texture_valid[id])
    return;
  t = &c->textures[id];
  if (!t->levels[0].data || t->levels[0].width == 0 ||
      t->levels[0].height == 0)
    return;
  tex_level(c, id, t, level, &s->data, &s->w, &s->h, &s->stride);
  s->format = t->format;
  s->wrap_s = c->tex_wrap_s[id];
  s->wrap_t = c->tex_wrap_t[id];
  /* Only the bilinear REPEAT path takes a modulo (non power-of-two sizes).
   * ux0/uy0 are bounded by |u|*w >> 16 < 2^26 for w <= 1024; 2^31 covers all
   * legitimate values and gfx_magic_div falls back to '/' beyond it. */
  if (s->wrap_s == GL_REPEAT && s->w > 1 && (s->w & (s->w - 1)) != 0)
    gfx_magic_init(&s->wmag, (uint64_t)s->w, 1ULL << 31);
  if (s->wrap_t == GL_REPEAT && s->h > 1 && (s->h & (s->h - 1)) != 0)
    gfx_magic_init(&s->hmag, (uint64_t)s->h, 1ULL << 31);
}

static uint32_t bilinear_mix(uint32_t p00, uint32_t p10, uint32_t p01,
                             uint32_t p11, int fx, int fy) {
#if defined(GFX_SIMD_X64)
  __m128i z = _mm_setzero_si128();
  __m128i u00 = _mm_unpacklo_epi8(_mm_cvtsi32_si128((int)p00), z);
  __m128i u10 = _mm_unpacklo_epi8(_mm_cvtsi32_si128((int)p10), z);
  __m128i u01 = _mm_unpacklo_epi8(_mm_cvtsi32_si128((int)p01), z);
  __m128i u11 = _mm_unpacklo_epi8(_mm_cvtsi32_si128((int)p11), z);
  __m128i wx0 = _mm_set1_epi16((short)(256 - fx));
  __m128i wx1 = _mm_set1_epi16((short)fx);
  __m128i wy0 = _mm_set1_epi16((short)(256 - fy));
  __m128i wy1 = _mm_set1_epi16((short)fy);
  __m128i h0 = _mm_srli_epi16(
      _mm_add_epi16(_mm_mullo_epi16(u00, wx0), _mm_mullo_epi16(u10, wx1)), 8);
  __m128i h1 = _mm_srli_epi16(
      _mm_add_epi16(_mm_mullo_epi16(u01, wx0), _mm_mullo_epi16(u11, wx1)), 8);
  __m128i res = _mm_srli_epi16(
      _mm_add_epi16(_mm_mullo_epi16(h0, wy0), _mm_mullo_epi16(h1, wy1)), 8);
  return (uint32_t)_mm_cvtsi128_si32(_mm_packus_epi16(res, res));
#elif defined(GFX_SIMD_ARM64)
  uint16x8_t u00 = vmovl_u8(vreinterpret_u8_u32(vdup_n_u32(p00)));
  uint16x8_t u10 = vmovl_u8(vreinterpret_u8_u32(vdup_n_u32(p10)));
  uint16x8_t u01 = vmovl_u8(vreinterpret_u8_u32(vdup_n_u32(p01)));
  uint16x8_t u11 = vmovl_u8(vreinterpret_u8_u32(vdup_n_u32(p11)));
  uint16x8_t wx0 = vdupq_n_u16((uint16_t)(256 - fx));
  uint16x8_t wx1 = vdupq_n_u16((uint16_t)fx);
  uint16x8_t wy0 = vdupq_n_u16((uint16_t)(256 - fy));
  uint16x8_t wy1 = vdupq_n_u16((uint16_t)fy);
  uint16x8_t h0 = vshrq_n_u16(
      vaddq_u16(vmulq_u16(u00, wx0), vmulq_u16(u10, wx1)), 8);
  uint16x8_t h1 = vshrq_n_u16(
      vaddq_u16(vmulq_u16(u01, wx0), vmulq_u16(u11, wx1)), 8);
  uint16x8_t res = vaddq_u16(vmulq_u16(h0, wy0), vmulq_u16(h1, wy1));
  uint8x8_t packed = vshrn_n_u16(res, 8);
  return vget_lane_u32(vreinterpret_u32_u8(packed), 0);
#else
  int r00 = red_of(p00), g00 = green_of(p00), b00 = blue_of(p00), a00 = alpha_of(p00);
  int r10 = red_of(p10), g10 = green_of(p10), b10 = blue_of(p10), a10 = alpha_of(p10);
  int r01 = red_of(p01), g01 = green_of(p01), b01 = blue_of(p01), a01 = alpha_of(p01);
  int r11 = red_of(p11), g11 = green_of(p11), b11 = blue_of(p11), a11 = alpha_of(p11);
  int r0 = (r00 * (256 - fx) + r10 * fx) >> 8;
  int g0 = (g00 * (256 - fx) + g10 * fx) >> 8;
  int b0 = (b00 * (256 - fx) + b10 * fx) >> 8;
  int a0 = (a00 * (256 - fx) + a10 * fx) >> 8;
  int r1 = (r01 * (256 - fx) + r11 * fx) >> 8;
  int g1 = (g01 * (256 - fx) + g11 * fx) >> 8;
  int b1 = (b01 * (256 - fx) + b11 * fx) >> 8;
  int a1 = (a01 * (256 - fx) + a11 * fx) >> 8;
  return pack_rgba((r0 * (256 - fy) + r1 * fy) >> 8,
                   (g0 * (256 - fy) + g1 * fy) >> 8,
                   (b0 * (256 - fy) + b1 * fy) >> 8,
                   (a0 * (256 - fy) + a1 * fy) >> 8);
#endif
}

static uint32_t sample_texture(const gfx_sampler_t *s, int32_t u, int32_t v,
                               int linear) {
  const uint8_t *data;
  uint32_t format;
  int w, h, stride, x0, y0, x1, y1, fx, fy;
  uint32_t p00, p10, p01, p11;
  if (!s->data || s->w <= 0 || s->h <= 0)
    return 0xFF000000u;
  data = s->data;
  w = s->w;
  h = s->h;
  stride = s->stride;
  format = s->format;
  if (!linear) {
    int x = tex_coord(u, s->wrap_s, w);
    int y = tex_coord(v, s->wrap_t, h);
    return texel_at(data, stride, format, x, y);
  }
  {
    /* GL linear filtering samples at (u,v)*size - 0.5 (half texel). */
    int64_t su = (int64_t)u * w - 32768;
    int64_t sv = (int64_t)v * h - 32768;
    int64_t fu = su & 0xFFFF;
    int64_t fv = sv & 0xFFFF;
    int ux0 = (int)(su >> 16);
    int uy0 = (int)(sv >> 16);
    fx = (int)(fu >> 8);
    fy = (int)(fv >> 8);
    if (s->wrap_s == GL_REPEAT) {
      if ((w & (w - 1)) == 0) {
        x0 = ux0 & (w - 1);
      } else {
        int64_t qx = gfx_magic_div(&s->wmag, ux0, w);
        x0 = (int)((int64_t)ux0 - qx * (int64_t)w);
        if (x0 < 0) x0 += w;
      }
      x1 = x0 + 1;
      if (x1 >= w) x1 = 0;
    } else {
      int ux1 = ux0 + 1;
      x0 = ux0 < 0 ? 0 : (ux0 >= w ? w - 1 : ux0);
      x1 = ux1 < 0 ? 0 : (ux1 >= w ? w - 1 : ux1);
    }
    if (s->wrap_t == GL_REPEAT) {
      if ((h & (h - 1)) == 0) {
        y0 = uy0 & (h - 1);
      } else {
        int64_t qy = gfx_magic_div(&s->hmag, uy0, h);
        y0 = (int)((int64_t)uy0 - qy * (int64_t)h);
        if (y0 < 0) y0 += h;
      }
      y1 = y0 + 1;
      if (y1 >= h) y1 = 0;
    } else {
      int uy1 = uy0 + 1;
      y0 = uy0 < 0 ? 0 : (uy0 >= h ? h - 1 : uy0);
      y1 = uy1 < 0 ? 0 : (uy1 >= h ? h - 1 : uy1);
    }
  }
  p00 = texel_at(data, stride, format, x0, y0);
  p10 = texel_at(data, stride, format, x1, y0);
  p01 = texel_at(data, stride, format, x0, y1);
  p11 = texel_at(data, stride, format, x1, y1);
  return bilinear_mix(p00, p10, p01, p11, fx, fy);
}

/* Fractional part of log2 for a positive 64-bit value in Q16.16.  The top 15
 * mantissa bits index a 16-segment lookup table, so RV32 needs no floating
 * point and only a tiny constant table. */
static int32_t tex_log2_frac_fx(uint64_t v) {
  static const uint32_t tab[17] = {
      0,     5732,  11136, 16251, 21097, 25707, 30109, 34312,
      38331, 42195, 45904, 49473, 52910, 56227, 59429, 62539,
      65536};
  unsigned k;
  uint64_t norm;
  uint32_t mant, idx, rem, lo, hi;
  if (v == 0)
    return 0;
  k = bit_length_u64(v) - 1u;
  norm = v << (63u - k);
  mant = (uint32_t)(norm >> 48) & 0x7FFFu;
  idx = mant >> 11;
  rem = mant & 0x7FFu;
  lo = tab[idx];
  hi = tab[idx + 1u];
  return (int32_t)(lo + (((hi - lo) * rem + 1024u) >> 11));
}

/* Per-triangle LOD approximation in Q16.16: ratio of UV area to screen area,
 * enough for the fixed-function subset and avoids per-pixel derivatives.  The
 * fractional part lets *_MIPMAP_LINEAR blend adjacent mip levels. */
static int32_t tex_lod_fx(const gfx_core_t *c, uint32_t id, int unit,
                          const gfx_out_vertex_t *v0,
                          const gfx_out_vertex_t *v1,
                          const gfx_out_vertex_t *v2, int64_t area) {
  const gfx_texture_t *t;
  uint32_t f;
  int64_t du1, dv1, du2, dv2, uv_area, ratio;
  int lo, hi;
  if (id >= GFX_TEX_MAX || !c->texture_valid[id])
    return 0;
  t = &c->textures[id];
  lo = tex_base_valid_level(c, id);
  hi = tex_max_valid_level(c, id);
  if (t->mip_count <= 1)
    return (int32_t)lo << 16;
  f = c->tex_min[id];
  if (f != GL_NEAREST_MIPMAP_NEAREST && f != GL_LINEAR_MIPMAP_NEAREST &&
      f != GL_NEAREST_MIPMAP_LINEAR && f != GL_LINEAR_MIPMAP_LINEAR)
    return (int32_t)lo << 16;
  if (area < 0)
    area = -area;
  if (area == 0)
    return (int32_t)lo << 16;
  if (unit) {
    du1 = (int64_t)v1->u1 - v0->u1;
    dv1 = (int64_t)v1->v1 - v0->v1;
    du2 = (int64_t)v2->u1 - v0->u1;
    dv2 = (int64_t)v2->v1 - v0->v1;
  } else {
    du1 = (int64_t)v1->u0 - v0->u0;
    dv1 = (int64_t)v1->v0 - v0->v0;
    du2 = (int64_t)v2->u0 - v0->u0;
    dv2 = (int64_t)v2->v0 - v0->v0;
  }
  /* Keep the area product in range even for wild texture coordinates. */
  {
    const int64_t lim = 4 << 16;
    if (du1 > lim) du1 = lim; else if (du1 < -lim) du1 = -lim;
    if (dv1 > lim) dv1 = lim; else if (dv1 < -lim) dv1 = -lim;
    if (du2 > lim) du2 = lim; else if (du2 < -lim) du2 = -lim;
    if (dv2 > lim) dv2 = lim; else if (dv2 < -lim) dv2 = -lim;
  }
  uv_area = du1 * dv2 - du2 * dv1;
  if (uv_area < 0)
    uv_area = -uv_area;
  if (uv_area == 0)
    return (int32_t)lo << 16;
  ratio = (uv_area * (int64_t)t->levels[0].width *
           (int64_t)t->levels[0].height) / area;
  if (ratio <= 65536)
    return (int32_t)lo << 16;
  {
    uint64_t r = (uint64_t)ratio;
    unsigned k = bit_length_u64(r) - 1u;
    int64_t frac = tex_log2_frac_fx(r);
    int64_t lod_fx = (((int64_t)k << 16) + frac - ((int64_t)32 << 16)) / 2;
    if (lod_fx < ((int64_t)lo << 16))
      lod_fx = (int64_t)lo << 16;
    if (lod_fx > ((int64_t)hi << 16))
      lod_fx = (int64_t)hi << 16;
    return (int32_t)lod_fx;
  }
}

static int tex_filter_linear(const gfx_core_t *c, uint32_t id, int level) {
  uint32_t f;
  if (id >= GFX_TEX_MAX)
    return 0;
  /* The magnification filter applies at and below the base level (clamped to
   * the levels actually uploaded, matching tex_lod/tex_level). */
  f = level > tex_base_valid_level(c, id) ? c->tex_min[id] : c->tex_mag[id];
  return f == GL_LINEAR || f == GL_LINEAR_MIPMAP_NEAREST ||
         f == GL_LINEAR_MIPMAP_LINEAR;
}

static int chan(uint32_t c, int ch) {
  switch (ch) {
  case 0: return red_of(c);
  case 1: return green_of(c);
  case 2: return blue_of(c);
  default: return alpha_of(c);
  }
}

static int combine_source(const gfx_tex_env_t *e, int idx, int is_alpha,
                          uint32_t tex, uint32_t tex0, uint32_t primary,
                          uint32_t prev, uint32_t constant, int ch) {
  uint32_t src;
  int v;
  switch (is_alpha ? e->source_alpha[idx] : e->source_rgb[idx]) {
  case GL_TEXTURE:
  case GL_TEXTURE1:
    src = tex;
    break;
  case GL_TEXTURE0: src = tex0; break;
  case GL_PRIMARY_COLOR: src = primary; break;
  case GL_PREVIOUS: src = prev; break;
  case GL_CONSTANT: src = constant; break;
  default: src = prev; break;
  }
  v = chan(src, ch);
  switch (is_alpha ? e->operand_alpha[idx] : e->operand_rgb[idx]) {
  case GL_ONE_MINUS_SRC_COLOR:
    v = 255 - v;
    break;
  case GL_SRC_ALPHA:
    v = alpha_of(src);
    break;
  case GL_ONE_MINUS_SRC_ALPHA:
    v = 255 - alpha_of(src);
    break;
  default:
    break;
  }
  return v;
}

static int combine_op(uint32_t op, int a, int b, int c) {
  switch (op) {
  case GL_REPLACE: return a;
  case GL_MODULATE: return (a * b) / 255;
  case GL_ADD: return a + b;
  case GL_ADD_SIGNED: return a + b - 128;
  case GL_INTERPOLATE: return (a * c + b * (255 - c)) / 255;
  case GL_SUBTRACT: return a - b;
  default: return a;
  }
}

static uint32_t apply_tex_env(const gfx_tex_env_t *e, uint32_t tex,
                              uint32_t tex0, uint32_t primary, uint32_t prev) {
  int r, g, b, a;
  if (e->mode == GL_COMBINE) {
    int s[3];
    int i;
    for (i = 0; i < 3; i++)
      s[i] = combine_source(e, i, 0, tex, tex0, primary, prev, e->color, 0);
    r = combine_op(e->combine_rgb, s[0], s[1], s[2]);
    for (i = 0; i < 3; i++)
      s[i] = combine_source(e, i, 0, tex, tex0, primary, prev, e->color, 1);
    g = combine_op(e->combine_rgb, s[0], s[1], s[2]);
    for (i = 0; i < 3; i++)
      s[i] = combine_source(e, i, 0, tex, tex0, primary, prev, e->color, 2);
    b = combine_op(e->combine_rgb, s[0], s[1], s[2]);
    for (i = 0; i < 3; i++)
      s[i] = combine_source(e, i, 1, tex, tex0, primary, prev, e->color, 3);
    a = combine_op(e->combine_alpha, s[0], s[1], s[2]);
    {
      int rs = (int)(e->rgb_scale >> 16);
      int as = (int)(e->alpha_scale >> 16);
      if (rs < 1) rs = 1;
      if (as < 1) as = 1;
      r *= rs; g *= rs; b *= rs; a *= as;
    }
    return pack_rgba(r, g, b, a);
  }
  switch (e->mode) {
  case GL_REPLACE:
    return tex;
  case GL_ADD:
    /* Fixed-function ADD: Cv = Cp + Cs, Av = Ap * As. */
    return pack_rgba(red_of(tex) + red_of(primary),
                     green_of(tex) + green_of(primary),
                     blue_of(tex) + blue_of(primary),
                     (alpha_of(tex) * alpha_of(primary)) / 255);
  case GL_DECAL: {
    /* GL_DECAL: C = Ct*At + Cf*(1-At), A = Af.  Results are in [0,255], so
     * pack directly without cclamp branches. */
    int ta = alpha_of(tex);
    uint32_t dr = (uint32_t)((red_of(tex) * ta + red_of(primary) * (255 - ta)) / 255);
    uint32_t dg = (uint32_t)((green_of(tex) * ta + green_of(primary) * (255 - ta)) / 255);
    uint32_t db = (uint32_t)((blue_of(tex) * ta + blue_of(primary) * (255 - ta)) / 255);
    return ((uint32_t)alpha_of(primary) << 24) | (dr << 16) | (dg << 8) | db;
  }
  case GL_BLEND: {
    /* GL_BLEND: Cv = Cp*(1-Cs) + Cc*Cs, Av = Ap * As. */
    int tr = red_of(tex), tg = green_of(tex), tb = blue_of(tex);
    int cr = red_of(e->color), cg = green_of(e->color), cb = blue_of(e->color);
    uint32_t br =
        (uint32_t)((red_of(primary) * (255 - tr) + cr * tr) / 255);
    uint32_t bg =
        (uint32_t)((green_of(primary) * (255 - tg) + cg * tg) / 255);
    uint32_t bb =
        (uint32_t)((blue_of(primary) * (255 - tb) + cb * tb) / 255);
    uint32_t ba = (uint32_t)((alpha_of(primary) * alpha_of(tex)) / 255);
    return (ba << 24) | (br << 16) | (bg << 8) | bb;
  }
  case GL_MODULATE:
  default: {
    uint32_t mr = (uint32_t)((red_of(tex) * red_of(primary)) / 255);
    uint32_t mg = (uint32_t)((green_of(tex) * green_of(primary)) / 255);
    uint32_t mb = (uint32_t)((blue_of(tex) * blue_of(primary)) / 255);
    uint32_t ma = (uint32_t)((alpha_of(tex) * alpha_of(primary)) / 255);
    return (ma << 24) | (mr << 16) | (mg << 8) | mb;
  }
  }
}

static void tex_matrix_apply(const gfx_core_t *c, int unit, int32_t *u,
                             int32_t *v) {
  int32_t in[4], out[4];
  const gfx_mat4_t *m = unit ? &c->tex1 : &c->tex0;
  in[0] = *u;
  in[1] = *v;
  in[2] = 0;
  in[3] = 65536;
  vec4_mul(m, in, out);
  if (out[3] != 0) {
    *u = fx_div(out[0], out[3]);
    *v = fx_div(out[1], out[3]);
  }
}

/* Shared fragment stage: every 3D primitive (points, lines, triangles) uses
 * the same state snapshot, texture/tex-env/fog shading, alpha/depth/stencil
 * test and colour write so no primitive can silently bypass GL state. */
typedef struct {
  int enabled;
  gfx_sampler_t samp;
  gfx_sampler_t samp_hi;
  int linear;
  int identity;
  int blend;    /* 1 = trilinear blend between samp and samp_hi */
  int blend_fx; /* 0..65536 weight of samp_hi */
  /* Per-pixel mip selection (triangle path).  Lines keep the single-sample
   * fields above; mipmapped triangles build one sampler per valid level and
   * choose the level from screen-space UV derivatives at each pixel. */
  int pixel_lod;
  int mip_linear;
  int mip_blend;
  int mag_linear;
  int lod_lo, lod_hi;
  uint32_t tex_id;
  gfx_sampler_t mips[GFX_MAX_MIP_LEVELS];
} gfx_tex_stage_t;

typedef struct {
  int64_t qs;
  int64_t dun[2], dvn[2];     /* x-step of perspective numerator */
  int64_t duny[2], dvny[2];   /* y-step of perspective numerator */
  int64_t dqs, dqsy;          /* x/y-step of denominator sum */
} gfx_frag_deriv_t;

typedef struct {
  gfx_tex_stage_t t0, t1;
  int fog_en;
  int early_z;
  int needs_frag;
  uint32_t cmask;
} gfx_frag_pipe_t;

static void frag_pipe_init(const gfx_core_t *c, gfx_frag_pipe_t *p) {
  p->t0.enabled = c->enable_texture0;
  p->t1.enabled = c->enable_texture1;
  p->t0.linear = 0;
  p->t1.linear = 0;
  p->t0.identity = 1;
  p->t1.identity = 1;
  p->t0.blend = 0;
  p->t0.blend_fx = 0;
  p->t1.blend = 0;
  p->t1.blend_fx = 0;
  p->t0.pixel_lod = 0;
  p->t1.pixel_lod = 0;
  p->t0.mip_linear = 0;
  p->t1.mip_linear = 0;
  p->t0.mip_blend = 0;
  p->t1.mip_blend = 0;
  p->t0.mag_linear = 0;
  p->t1.mag_linear = 0;
  p->t0.lod_lo = p->t0.lod_hi = 0;
  p->t1.lod_lo = p->t1.lod_hi = 0;
  p->t0.tex_id = p->t1.tex_id = 0;
  p->fog_en = c->enable_fog;
  p->early_z = !c->enable_alpha &&
               (c->enable_depth || (c->enable_stencil && c->target.stencil));
  p->needs_frag = c->enable_alpha || c->enable_depth ||
                  (c->enable_stencil && c->target.stencil);
  p->cmask = c->color_mask;
}

/* Initialize stage metadata and per-level samplers for a mipmapped texture
 * with more than one valid level.  Returns 1 when per-pixel LOD is active;
 * returns 0 for the legacy single/constant-LOD path (fields still reset). */
static int tex_stage_init_mipped(const gfx_core_t *c, uint32_t id, int unit,
                                 gfx_tex_stage_t *s) {
  uint32_t f = (id < GFX_TEX_MAX) ? c->tex_min[id] : 0;
  int l;
  s->identity = mat_is_identity(unit ? &c->tex1 : &c->tex0);
  s->blend = 0;
  s->blend_fx = 0;
  s->pixel_lod = 0;
  s->mip_linear = 0;
  s->mip_blend = 0;
  s->mag_linear = 0;
  s->tex_id = id;
  s->lod_lo = (id < GFX_TEX_MAX) ? tex_base_valid_level(c, id) : 0;
  s->lod_hi = (id < GFX_TEX_MAX) ? tex_max_valid_level(c, id) : 0;
  if (id < GFX_TEX_MAX && c->texture_valid[id]) {
    int is_mip = f == GL_NEAREST_MIPMAP_NEAREST ||
                 f == GL_LINEAR_MIPMAP_NEAREST ||
                 f == GL_NEAREST_MIPMAP_LINEAR ||
                 f == GL_LINEAR_MIPMAP_LINEAR;
    s->mag_linear = c->tex_mag[id] == GL_LINEAR;
    if (is_mip && s->lod_hi > s->lod_lo) {
      s->pixel_lod = 1;
      s->mip_linear = f == GL_LINEAR_MIPMAP_NEAREST ||
                      f == GL_LINEAR_MIPMAP_LINEAR;
      s->mip_blend = f == GL_NEAREST_MIPMAP_LINEAR ||
                     f == GL_LINEAR_MIPMAP_LINEAR;
      s->linear = s->mip_linear;
      for (l = 0; l <= s->lod_hi && l < GFX_MAX_MIP_LEVELS; l++)
        sampler_init(c, id, l, &s->mips[l]);
      sampler_init(c, id, s->lod_lo, &s->samp);
      return 1;
    }
  }
  return 0;
}

/* Resolve texture LOD state for a triangle/unit.  Mipmapped textures with
 * multiple valid levels use per-pixel derivatives in tex_stage_sample_pixel;
 * other cases keep the precomputed per-triangle sampler. */
static void tex_stage_setup(const gfx_core_t *c, uint32_t id, int unit,
                            const gfx_out_vertex_t *v0,
                            const gfx_out_vertex_t *v1,
                            const gfx_out_vertex_t *v2, int64_t area,
                            gfx_tex_stage_t *s) {
  int32_t lod_fx;
  int lod;
  uint32_t f = (id < GFX_TEX_MAX) ? c->tex_min[id] : 0;
  if (tex_stage_init_mipped(c, id, unit, s))
    return;
  lod_fx = tex_lod_fx(c, id, unit, v0, v1, v2, area);
  lod = lod_fx >> 16;
  if ((lod_fx & 0xFFFF) &&
      (f == GL_LINEAR_MIPMAP_LINEAR || f == GL_NEAREST_MIPMAP_LINEAR)) {
    int hi = tex_max_valid_level(c, id);
    s->linear = (f == GL_LINEAR_MIPMAP_LINEAR);
    sampler_init(c, id, lod, &s->samp);
    if (lod + 1 <= hi) {
      sampler_init(c, id, lod + 1, &s->samp_hi);
      s->blend = 1;
      s->blend_fx = lod_fx & 0xFFFF;
    }
  } else {
    s->linear = tex_filter_linear(c, id, lod);
    sampler_init(c, id, lod, &s->samp);
  }
}

/* Per-pixel derivative helpers (Q16.16 texture coordinates per screen pixel). */
static int64_t tex_deriv_clamp(int64_t v) {
  const int64_t lim = 4ll << 16;
  if (v > lim) return lim;
  if (v < -lim) return -lim;
  return v;
}

static int64_t tex_deriv_axis(int64_t dn, int32_t uv, int64_t dqs, int64_t qs) {
  int64_t num;
  if (qs <= 0)
    return 0;
  num = sat_add64(dn, sat_mul64(-(int64_t)uv, dqs));
  return tex_deriv_clamp(num / qs);
}

static void tex_matrix_deriv(int64_t m0, int64_t m4, int64_t m1, int64_t m5,
                             int64_t *du, int64_t *dv) {
  int64_t x = sat_add64(sat_mul64(m0, *du), sat_mul64(m4, *dv));
  int64_t y = sat_add64(sat_mul64(m1, *du), sat_mul64(m5, *dv));
  *du = tex_deriv_clamp(x / 65536);
  *dv = tex_deriv_clamp(y / 65536);
}

static int32_t tex_pixel_lod_fx(const gfx_core_t *c, const gfx_tex_stage_t *s,
                                int unit, int32_t u, int32_t v,
                                const gfx_frag_deriv_t *d) {
  const gfx_texture_t *t = &c->textures[s->tex_id];
  int64_t dux, dvx, duy, dvy;
  int64_t gx, gy, sqx, sqy, msq;
  int64_t lo_fx = (int64_t)s->lod_lo << 16;
  int64_t hi_fx = (int64_t)s->lod_hi << 16;
  dux = tex_deriv_axis(d->dun[unit], u, d->dqs, d->qs);
  dvx = tex_deriv_axis(d->dvn[unit], v, d->dqs, d->qs);
  duy = tex_deriv_axis(d->duny[unit], u, d->dqsy, d->qs);
  dvy = tex_deriv_axis(d->dvny[unit], v, d->dqsy, d->qs);
  if (!s->identity) {
    const gfx_mat4_t *m = unit ? &c->tex1 : &c->tex0;
    tex_matrix_deriv(m->m[0], m->m[4], m->m[1], m->m[5], &dux, &dvx);
    tex_matrix_deriv(m->m[0], m->m[4], m->m[1], m->m[5], &duy, &dvy);
  }
  gx = dux * (int64_t)t->levels[0].width;
  gy = dvx * (int64_t)t->levels[0].height;
  sqx = sat_add64(sat_mul64(gx, gx), sat_mul64(gy, gy));
  gx = duy * (int64_t)t->levels[0].width;
  gy = dvy * (int64_t)t->levels[0].height;
  sqy = sat_add64(sat_mul64(gx, gx), sat_mul64(gy, gy));
  msq = sqx > sqy ? sqx : sqy;
  if (msq <= (int64_t)0x100000000ll)
    return -65536; /* magnification: use MAG_FILTER */
  {
    uint64_t r = (uint64_t)msq;
    unsigned k = bit_length_u64(r) - 1u;
    int64_t frac = tex_log2_frac_fx(r);
    int64_t lod_fx = (((int64_t)k << 16) + frac - ((int64_t)32 << 16)) / 2;
    if (lod_fx <= 0)
      return -65536;
    if (lod_fx < lo_fx)
      lod_fx = lo_fx;
    if (lod_fx > hi_fx)
      lod_fx = hi_fx;
    return (int32_t)lod_fx;
  }
}

static uint32_t tex_stage_sample_pixel(const gfx_core_t *c,
                                       const gfx_tex_stage_t *s, int unit,
                                       int32_t u_raw, int32_t v_raw,
                                       int32_t u, int32_t v,
                                       const gfx_frag_deriv_t *d) {
  int32_t lod_fx = tex_pixel_lod_fx(c, s, unit, u_raw, v_raw, d);
  if (lod_fx <= 0)
    return sample_texture(&s->mips[s->lod_lo], u, v, s->mag_linear);
  {
    int lod = lod_fx >> 16;
    int frac = lod_fx & 0xFFFF;
    uint32_t c0 = sample_texture(&s->mips[lod], u, v, s->mip_linear);
    if (s->mip_blend && frac && lod + 1 <= s->lod_hi) {
      uint32_t c1 = sample_texture(&s->mips[lod + 1], u, v, s->mip_linear);
      c0 = lerp_color(c0, c1, frac);
    }
    return c0;
  }
}

static uint32_t frag_shade(const gfx_core_t *c, const gfx_frag_pipe_t *p,
                           uint32_t primary, int32_t u0, int32_t v0,
                           int32_t u1, int32_t v1, int64_t fog_fd,
                           const gfx_frag_deriv_t *deriv) {
  uint32_t tex0c = 0, out = primary;
  if (p->t0.enabled) {
    int32_t u = u0, v = v0;
    if (!p->t0.identity)
      tex_matrix_apply(c, 0, &u, &v);
    if (p->t0.pixel_lod && deriv) {
      tex0c = tex_stage_sample_pixel(c, &p->t0, 0, u0, v0, u, v, deriv);
    } else {
      tex0c = sample_texture(&p->t0.samp, u, v, p->t0.linear);
      if (p->t0.blend) {
        uint32_t hi = sample_texture(&p->t0.samp_hi, u, v, p->t0.linear);
        tex0c = lerp_color(tex0c, hi, p->t0.blend_fx);
      }
    }
    out = apply_tex_env(&c->tex_env[0], tex0c, tex0c, primary, primary);
  }
  if (p->t1.enabled) {
    int32_t u = u1, v = v1;
    uint32_t tc;
    if (!p->t1.identity)
      tex_matrix_apply(c, 1, &u, &v);
    if (p->t1.pixel_lod && deriv) {
      tc = tex_stage_sample_pixel(c, &p->t1, 1, u1, v1, u, v, deriv);
    } else {
      tc = sample_texture(&p->t1.samp, u, v, p->t1.linear);
      if (p->t1.blend) {
        uint32_t hi = sample_texture(&p->t1.samp_hi, u, v, p->t1.linear);
        tc = lerp_color(tc, hi, p->t1.blend_fx);
      }
    }
    out = apply_tex_env(&c->tex_env[1], tc, tex0c, primary, out);
  }
  if (p->fog_en) {
    int32_t f = fog_factor(c, fog_fd);
    if (f < 0)
      f = 0;
    if (f > 65536)
      f = 65536;
    out = pack_rgba(
        (red_of(out) * f + red_of(c->fog_color) * (65536 - f)) >> 16,
        (green_of(out) * f + green_of(c->fog_color) * (65536 - f)) >> 16,
        (blue_of(out) * f + blue_of(c->fog_color) * (65536 - f)) >> 16,
        alpha_of(out));
  }
  return out;
}

static int frag_early_pass(gfx_core_t *c, const gfx_frag_pipe_t *p, int x,
                           uint32_t z, uint32_t *zrow, uint8_t *srow) {
  if (!p->early_z)
    return 1;
  return fragment_test_rows(c, x, z, 255, zrow, srow);
}

static int frag_late_pass(gfx_core_t *c, const gfx_frag_pipe_t *p, int x,
                          uint32_t z, uint32_t color, uint32_t *zrow,
                          uint8_t *srow) {
  if (!p->needs_frag || p->early_z)
    return 1;
  return fragment_test_rows(c, x, z, alpha_of(color), zrow, srow);
}

/* Returns 1 when a colour was written (cmask != 0). */
static int frag_write_row(gfx_core_t *c, gfx_frag_pipe_t *p, uint32_t *crow,
                          int x, uint32_t color) {
  if (!p->cmask)
    return 0;
  put_pixel_color_row(c, crow, x, color, NULL);
  return 1;
}

static int32_t fx_sqrt(int32_t x) {
  uint64_t v;
  if (x <= 0)
    return 0;
  v = (uint64_t)x << 16;
#if GFX_HOST_FP
  {
    /* Hardware sqrt + exact integer correction: bit-identical to the restoring
     * integer algorithm below (floor(sqrt(v))). */
    uint64_t r = (uint64_t)__builtin_sqrt((double)v);
    while ((r + 1u) * (r + 1u) <= v)
      r++;
    while (r * r > v)
      r--;
    return (int32_t)r;
  }
#else
  {
    uint64_t r = 0, bit;
    /* Start at the largest power of 4 <= v: same value the shift-down loop
     * produced, located in O(1). */
    unsigned bl = bit_length_u64(v); /* v > 0 */
    bit = (uint64_t)1 << ((bl - 1u) & ~1u);
    while (bit) {
      if (v >= r + bit) {
        v -= r + bit;
        r = (r >> 1) + bit;
      } else {
        r >>= 1;
      }
      bit >>= 2;
    }
    return (int32_t)r;
  }
#endif
}

static void normalize3(int32_t n[3]) {
  int64_t l2 = (int64_t)n[0] * n[0] + (int64_t)n[1] * n[1] +
               (int64_t)n[2] * n[2];
  int32_t len, inv;
  if (l2 <= 0)
    return;
  len = fx_sqrt((int32_t)(l2 >> 16));
  if (len <= 0)
    return;
#if GFX_HOST_FP
  {
    int64_t q = (int64_t)(4294967296.0 / (double)len);
    while ((q + 1) * (int64_t)len <= 4294967296LL)
      q++;
    while (q * (int64_t)len > 4294967296LL)
      q--;
    inv = (int32_t)q;
  }
#else
  inv = (int32_t)(((int64_t)65536 * 65536) / len);
#endif
  n[0] = gfx_mul16(n[0], inv);
  n[1] = gfx_mul16(n[1], inv);
  n[2] = gfx_mul16(n[2], inv);
}

static uint32_t color_mul(uint32_t a, uint32_t b) {
  return pack_rgba((red_of(a) * red_of(b) + 127) / 255,
                   (green_of(a) * green_of(b) + 127) / 255,
                   (blue_of(a) * blue_of(b) + 127) / 255,
                   (alpha_of(a) * alpha_of(b) + 127) / 255);
}

static uint32_t color_scale(uint32_t c, int32_t s) {
  if (s < 0) s = 0;
  if (s > 65536) s = 65536;
  return pack_rgba((red_of(c) * s) >> 16, (green_of(c) * s) >> 16,
                   (blue_of(c) * s) >> 16, (alpha_of(c) * s) >> 16);
}

static int32_t pow_fx(int32_t base, int exp) {
  int32_t r = 65536;
  if (exp <= 0)
    return 65536;
  if (exp > 128)
    exp = 128;
  while (exp) {
    if (exp & 1)
      r = gfx_mul16(r, base);
    base = gfx_mul16(base, base);
    exp >>= 1;
  }
  return r;
}

static int32_t dot3(const int32_t a[3], const int32_t b[3]) {
  return gfx_mul16(a[0], b[0]) + gfx_mul16(a[1], b[1]) +
         gfx_mul16(a[2], b[2]);
}

static uint32_t lighting_color(const gfx_core_t *c, const int32_t eye[3],
                               const int32_t n_in[3], uint32_t current) {
  int32_t n[3] = {n_in[0], n_in[1], n_in[2]};
  uint32_t ma = c->material.ambient;
  uint32_t md = c->material.diffuse;
  uint32_t ms = c->material.specular;
  uint32_t me = c->material.emission;
  int er = red_of(me), eg = green_of(me), eb = blue_of(me);
  int i;
  if (c->enable_color_material) {
    switch (c->color_material_mode) {
    case GL_AMBIENT: ma = current; break;
    case GL_DIFFUSE: md = current; break;
    case GL_SPECULAR: ms = current; break;
    case GL_EMISSION: me = current; er = red_of(me); eg = green_of(me); eb = blue_of(me); break;
    case GL_AMBIENT_AND_DIFFUSE:
    default:
      ma = current;
      md = current;
      break;
    }
  }
  normalize3(n);
  {
    uint32_t amb = color_mul(c->light_model_ambient, ma);
    er += red_of(amb);
    eg += green_of(amb);
    eb += blue_of(amb);
  }
  for (i = 0; i < 8; i++) {
    const gfx_light_t *l = &c->lights[i];
    int32_t dir[3], dist = 0;
    int32_t ndotl, spec, att = 65536;
    int32_t ln[3] = {n[0], n[1], n[2]};
    uint32_t la, ld, ls;
    if (!c->enable_light[i])
      continue;
    if (l->position[3] == 0) {
      /* Infinite light: the position vector points from the surface toward
       * the light (GL convention for w == 0). */
      dir[0] = l->position[0];
      dir[1] = l->position[1];
      dir[2] = l->position[2];
    } else {
      dir[0] = l->position[0] - eye[0];
      dir[1] = l->position[1] - eye[1];
      dir[2] = l->position[2] - eye[2];
      {
        int64_t d2 = (int64_t)dir[0] * dir[0] + (int64_t)dir[1] * dir[1] +
                     (int64_t)dir[2] * dir[2];
        dist = fx_sqrt((int32_t)(d2 >> 16));
      }
    }
    normalize3(dir);
    ndotl = dot3(ln, dir);
    if (ndotl < 0) {
      if (c->light_two_side) {
        /* Two-sided lighting reverses the normal before computing both the
         * diffuse and the specular terms (GL 1.x semantics), not just N.L. */
        ndotl = -ndotl;
        ln[0] = -ln[0];
        ln[1] = -ln[1];
        ln[2] = -ln[2];
      } else {
        ndotl = 0;
      }
    }
    if (ndotl > 65536) ndotl = 65536;
    if (l->position[3] == 0) {
      /* Directional light: dist == 0, so the attenuation is the state-level
       * constant cached in att_dir (same expression, no divide per vertex). */
      att = l->att_dir;
    } else {
      int32_t den = l->constant_att + gfx_mul16(l->linear_att, dist) +
                    gfx_mul16(l->quadratic_att, gfx_mul16(dist, dist));
      if (den > 0)
        att = (int32_t)(((int64_t)65536 * 65536) / den);
      if (att < 0) att = 0;
      if (att > 65536) att = 65536;
    }
    la = color_scale(color_mul(l->ambient, ma), att);
    ld = color_scale(color_mul(l->diffuse, md), att);
    ls = color_scale(color_mul(l->specular, ms), att);
    {
      int32_t view[3] = {0, 0, 65536};
      int32_t h[3] = {dir[0] + view[0], dir[1] + view[1], dir[2] + view[2]};
      int32_t ndoth;
      normalize3(h);
      ndoth = dot3(ln, h);
      if (ndoth < 0) ndoth = 0;
      if (ndoth > 65536) ndoth = 65536;
      spec = pow_fx(ndoth, (int)(c->material.shininess >> 16));
    }
    {
      uint32_t dcol = color_scale(ld, ndotl);
      uint32_t scol = color_scale(ls, spec);
      er += red_of(la) + red_of(dcol) + red_of(scol);
      eg += green_of(la) + green_of(dcol) + green_of(scol);
      eb += blue_of(la) + blue_of(dcol) + blue_of(scol);
    }
  }
  return pack_rgba(er, eg, eb, alpha_of(md));
}

/* Top-left fill rule in the engine's y-down screen space.  The exact choice of
 * "top" vs "bottom" is not observable for watertightness as long as opposite
 * directed shared edges disagree; this is the D3D-style top-left predicate. */
static int edge_is_top_left(int64_t dx, int64_t dy) {
  return dy < 0 || (dy == 0 && dx > 0);
}

static int32_t lerp_fx(int32_t a, int32_t b, int64_t t) {
  return (int32_t)((int64_t)a + ((int64_t)b - a) * t / 65536);
}

static uint8_t lerp_u8(uint8_t a, uint8_t b, int64_t t) {
  return (uint8_t)((int64_t)a + ((int64_t)b - a) * t / 65536);
}

#define GFX_CLIP_W_EPS 1 /* 1/65536: fallback w clip for degenerate matrices */

static void interp_vertex(const gfx_out_vertex_t *a, const gfx_out_vertex_t *b,
                          int64_t t, gfx_out_vertex_t *out) {
  int k;
  *out = *a;
  for (k = 0; k < 4; k++)
    out->clip[k] = lerp_fx(a->clip[k], b->clip[k], t);
  for (k = 0; k < 3; k++) {
    out->eye[k] = lerp_fx(a->eye[k], b->eye[k], t);
    out->normal[k] = lerp_fx(a->normal[k], b->normal[k], t);
  }
  out->fog = lerp_fx(a->fog, b->fog, t);
  out->u0 = lerp_fx(a->u0, b->u0, t);
  out->v0 = lerp_fx(a->v0, b->v0, t);
  out->u1 = lerp_fx(a->u1, b->u1, t);
  out->v1 = lerp_fx(a->v1, b->v1, t);
  for (k = 0; k < GFX_MAX_CLIP_PLANES; k++)
    out->cdist[k] = lerp_fx(a->cdist[k], b->cdist[k], t);
  out->color = pack_rgba(lerp_u8((uint8_t)red_of(a->color),
                                 (uint8_t)red_of(b->color), t),
                         lerp_u8((uint8_t)green_of(a->color),
                                 (uint8_t)green_of(b->color), t),
                         lerp_u8((uint8_t)blue_of(a->color),
                                 (uint8_t)blue_of(b->color), t),
                         lerp_u8((uint8_t)alpha_of(a->color),
                                 (uint8_t)alpha_of(b->color), t));
  out->valid = 0;
  out->inv_w = 0;
}

/* Clip a convex polygon against one homogeneous GL frustum plane. */
static int clip_poly_plane(const gfx_out_vertex_t *in, int n_in,
                           gfx_out_vertex_t *out, int out_cap,
                           gfx_clip_plane_t plane) {
  int i, n = 0;
  int64_t fa;
  if (n_in <= 0)
    return 0;
  fa = clip_plane_distance(in[0].clip, plane);
  for (i = 0; i < n_in; i++) {
    const gfx_out_vertex_t *a = &in[i];
    const gfx_out_vertex_t *b = &in[(i + 1) % n_in];
    int64_t fb = clip_plane_distance(b->clip, plane);
    int ain = fa >= 0;
    int bin = fb >= 0;
    if (ain) {
      if (n >= out_cap)
        return 0;
      out[n++] = *a;
    }
    if (ain != bin) {
      int64_t t = (-fa) * 65536 / (fb - fa);
      if (t < 0) t = 0;
      if (t > 65536) t = 65536;
      if (n >= out_cap)
        return 0;
      interp_vertex(a, b, t, &out[n]);
      set_clip_plane_boundary(out[n].clip, plane);
      n++;
    }
    fa = fb;
  }
  return n;
}

/* Clip a convex polygon against w > 0.  The near and far clips together
 * guarantee w >= 0; this handles degenerate projections that reach w == 0. */
static int clip_poly_w(const gfx_out_vertex_t *in, int n_in,
                       gfx_out_vertex_t *out, int out_cap) {
  int i, n = 0;
  for (i = 0; i < n_in; i++) {
    const gfx_out_vertex_t *a = &in[i];
    const gfx_out_vertex_t *b = &in[(i + 1) % n_in];
    int64_t wa = a->clip[3];
    int64_t wb = b->clip[3];
    int ain = wa >= GFX_CLIP_W_EPS;
    int bin = wb >= GFX_CLIP_W_EPS;
    if (ain) {
      if (n >= out_cap)
        return 0;
      out[n++] = *a;
    }
    if (ain != bin) {
      int64_t t = ((int64_t)GFX_CLIP_W_EPS - wa) * 65536 / (wb - wa);
      if (t < 0) t = 0;
      if (t > 65536) t = 65536;
      if (n >= out_cap)
        return 0;
      interp_vertex(a, b, t, &out[n]);
      out[n].clip[3] = GFX_CLIP_W_EPS;
      n++;
    }
  }
  return n;
}

/* Clip a convex polygon against one enabled user clip plane using the
 * per-vertex signed eye-space distance with boundary at 0. */
static int clip_poly_user_plane(const gfx_out_vertex_t *in, int n_in,
                                gfx_out_vertex_t *out, int out_cap, int p) {
  int i, n = 0;
  int64_t fa;
  if (n_in <= 0)
    return 0;
  fa = in[0].cdist[p];
  for (i = 0; i < n_in; i++) {
    const gfx_out_vertex_t *a = &in[i];
    const gfx_out_vertex_t *b = &in[(i + 1) % n_in];
    int64_t fb = b->cdist[p];
    int ain = fa >= 0;
    int bin = fb >= 0;
    if (ain) {
      if (n >= out_cap)
        return 0;
      out[n++] = *a;
    }
    if (ain != bin) {
      int64_t t = (-fa) * 65536 / (fb - fa);
      if (t < 0)
        t = 0;
      if (t > 65536)
        t = 65536;
      if (n >= out_cap)
        return 0;
      interp_vertex(a, b, t, &out[n]);
      out[n].cdist[p] = 0;
      n++;
    }
    fa = fb;
  }
  return n;
}

/* Clip a triangle against the full GL frustum before projecting any new
 * vertices, then triangulate the resulting polygon in screen space. */
static int clip_frustum_triangle(gfx_core_t *c,
                                const gfx_out_vertex_t *in[3],
                                gfx_out_vertex_t out[GFX_CLIP_POLY_MAX]) {
  gfx_out_vertex_t tri[3];
  gfx_out_vertex_t tmp[GFX_CLIP_POLY_MAX];
  gfx_out_vertex_t tmp2[GFX_CLIP_POLY_MAX];
  const gfx_out_vertex_t *src = tri;
  gfx_out_vertex_t *dst = tmp;
  int n = 3;
  int plane, i, p;
  tri[0] = *in[0];
  tri[1] = *in[1];
  tri[2] = *in[2];
  for (plane = 0; plane < GFX_CLIP_PLANE_COUNT; plane++) {
    n = clip_poly_plane(src, n, dst, GFX_CLIP_POLY_MAX,
                        (gfx_clip_plane_t)plane);
    if (n < 3)
      return 0;
    src = dst;
    dst = dst == tmp ? tmp2 : tmp;
  }
  if (c->clip_enable_mask) {
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
      if (!(c->clip_enable_mask & (1u << p)))
        continue;
      n = clip_poly_user_plane(src, n, dst, GFX_CLIP_POLY_MAX, p);
      if (n < 3)
        return 0;
      src = dst;
      dst = dst == tmp ? tmp2 : tmp;
    }
  }
  n = clip_poly_w(src, n, out, GFX_CLIP_POLY_MAX);
  if (n < 3)
    return 0;
  for (i = 0; i < n; i++) {
    project_vertex(c, &out[i]);
    if (!out[i].valid)
      return 0;
  }
  return n;
}

/* Clip a line segment against one homogeneous GL frustum plane.  Unlike the
 * polygon clipper this keeps exactly two endpoints (no duplicate intersection
 * vertex); the outside endpoint is replaced by the boundary crossing. */
static int clip_line_plane(gfx_out_vertex_t *a, gfx_out_vertex_t *b,
                           gfx_clip_plane_t plane) {
  int64_t fa = clip_plane_distance(a->clip, plane);
  int64_t fb = clip_plane_distance(b->clip, plane);
  gfx_out_vertex_t cut;
  int64_t t;
  if (fa < 0 && fb < 0)
    return 0;
  if (fa >= 0 && fb >= 0)
    return 1;
  if (fa < 0) {
    t = (-fa) * 65536 / (fb - fa);
    if (t < 0) t = 0;
    if (t > 65536) t = 65536;
    interp_vertex(a, b, t, &cut);
    set_clip_plane_boundary(cut.clip, plane);
    *a = cut;
  } else {
    t = (-fb) * 65536 / (fa - fb);
    if (t < 0) t = 0;
    if (t > 65536) t = 65536;
    interp_vertex(b, a, t, &cut);
    set_clip_plane_boundary(cut.clip, plane);
    *b = cut;
  }
  return 1;
}

/* Clip a line segment against one enabled user clip plane. */
static int clip_line_user_plane(gfx_out_vertex_t *a, gfx_out_vertex_t *b,
                                int p) {
  int64_t fa = a->cdist[p];
  int64_t fb = b->cdist[p];
  gfx_out_vertex_t cut;
  int64_t t;
  if (fa < 0 && fb < 0)
    return 0;
  if (fa >= 0 && fb >= 0)
    return 1;
  if (fa < 0) {
    t = (-fa) * 65536 / (fb - fa);
    if (t < 0)
      t = 0;
    if (t > 65536)
      t = 65536;
    interp_vertex(a, b, t, &cut);
    cut.cdist[p] = 0;
    *a = cut;
  } else {
    t = (-fb) * 65536 / (fa - fb);
    if (t < 0)
      t = 0;
    if (t > 65536)
      t = 65536;
    interp_vertex(b, a, t, &cut);
    cut.cdist[p] = 0;
    *b = cut;
  }
  return 1;
}

/* Clip a line segment against the six GL frustum planes plus the w > 0
 * fallback, then project both endpoints.  Returns 0 when nothing is visible;
 * colours are interpolated along the original clip-space segment. */
static int clip_frustum_segment(gfx_core_t *c, const gfx_out_vertex_t *in0,
                                const gfx_out_vertex_t *in1,
                                gfx_out_vertex_t *out0,
                                gfx_out_vertex_t *out1) {
  gfx_out_vertex_t a = *in0, b = *in1, cut;
  int plane, p;
  int64_t wa, wb, t;
  int ain, bin;
  for (plane = 0; plane < GFX_CLIP_PLANE_COUNT; plane++) {
    if (!clip_line_plane(&a, &b, (gfx_clip_plane_t)plane))
      return 0;
  }
  if (c->clip_enable_mask) {
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
      if (!(c->clip_enable_mask & (1u << p)))
        continue;
      if (!clip_line_user_plane(&a, &b, p))
        return 0;
    }
  }
  wa = a.clip[3];
  wb = b.clip[3];
  ain = wa >= GFX_CLIP_W_EPS;
  bin = wb >= GFX_CLIP_W_EPS;
  if (!ain && !bin)
    return 0;
  if (!ain) {
    t = ((int64_t)GFX_CLIP_W_EPS - wa) * 65536 / (wb - wa);
    if (t < 0) t = 0;
    if (t > 65536) t = 65536;
    interp_vertex(&a, &b, t, &cut);
    cut.clip[3] = GFX_CLIP_W_EPS;
    a = cut;
  } else if (!bin) {
    t = ((int64_t)GFX_CLIP_W_EPS - wb) * 65536 / (wa - wb);
    if (t < 0) t = 0;
    if (t > 65536) t = 65536;
    interp_vertex(&b, &a, t, &cut);
    cut.clip[3] = GFX_CLIP_W_EPS;
    b = cut;
  }
  project_vertex(c, &a);
  project_vertex(c, &b);
  if (!a.valid || !b.valid)
    return 0;
  *out0 = a;
  *out1 = b;
  return 1;
}

/* Select the polygon rasterisation mode for a projected polygon; returns 0
 * when it is degenerate or culled by GL_CULL_FACE. */
static int polygon_mode_select(gfx_core_t *c, const gfx_out_vertex_t *v,
                               int n) {
  int64_t area = 0;
  int i, front;
  for (i = 0; i < n; i++) {
    const gfx_out_vertex_t *a = &v[i];
    const gfx_out_vertex_t *b = &v[(i + 1) % n];
    area += (int64_t)(a->x >> 16) * (b->y >> 16) -
            (int64_t)(b->x >> 16) * (a->y >> 16);
  }
  if (area == 0)
    return 0;
  front = (area < 0) ? (c->front_face == GL_CCW)
                     : (c->front_face == GL_CW);
  if (c->enable_cull) {
    if (c->cull_face == GL_FRONT_AND_BACK ||
        (c->cull_face == GL_FRONT && front) ||
        (c->cull_face == GL_BACK && !front))
      return 0;
  }
  return (int)(front ? c->polygon_mode_front : c->polygon_mode_back);
}

static void line3d_raster(gfx_core_t *c, const gfx_out_vertex_t *a,
                          const gfx_out_vertex_t *b, uint32_t flat_color,
                          int px, gfx_stats_t *st);

/* Draw a projected convex polygon in GL_LINE / GL_POINT mode through the
 * shared 3D line/point fragment path so depth/blend/stencil/texture/fog still
 * apply. */
static void polygon_mode_draw_outline(gfx_core_t *c,
                                      const gfx_out_vertex_t *verts, int n,
                                      uint32_t mode, uint32_t flat_color,
                                      gfx_stats_t *st) {
  int i;
  if (mode == GL_LINE) {
    int px = width_px(c->line_width, GFX_MAX_LINE_WIDTH);
    for (i = 0; i < n; i++)
      line3d_raster(c, &verts[i], &verts[(i + 1) % n], flat_color, px, st);
  } else if (mode == GL_POINT) {
    int px = width_px(c->point_size, GFX_MAX_POINT_SIZE);
    for (i = 0; i < n; i++)
      line3d_raster(c, &verts[i], &verts[i], flat_color, px, st);
  }
}

static void draw_triangle(gfx_core_t *c, const gfx_out_vertex_t *v0,
                          const gfx_out_vertex_t *v1,
                          const gfx_out_vertex_t *v2, uint32_t flat_color,
                          gfx_stats_t *st) {
  int x0, y0, x1, y1, x2, y2, xmin, ymin, xmax, ymax, x, y;
  int64_t area;
  int front;
  int flip;
  int need_persp, need_z;
  gfx_frag_pipe_t pipe;
  int clip_idx[GFX_MAX_CLIP_PLANES], clip_n = 0;
  int32_t poly_bias = 0;
  int64_t a;
  gfx_magic_t mag_a;
  int64_t ax0, ay0, ax1, ay1, ax2, ay2;
  int64_t A0, B0, C0, A1, B1, C1, A2, B2, C2;
  int64_t stepx0, stepy0, stepx1, stepy1, stepx2, stepy2;
  int tl0, tl1, tl2;
  {
    int need_clip = !v0->valid || !v1->valid || !v2->valid;
    int cp;
    if (!need_clip && c->clip_enable_mask) {
      for (cp = 0; cp < GFX_MAX_CLIP_PLANES; cp++) {
        if ((c->clip_enable_mask & (1u << cp)) &&
            (v0->cdist[cp] < 0 || v1->cdist[cp] < 0 || v2->cdist[cp] < 0)) {
          need_clip = 1;
          break;
        }
      }
    }
    if (need_clip) {
      const gfx_out_vertex_t *in[3] = {v0, v1, v2};
      gfx_out_vertex_t clipped[GFX_CLIP_POLY_MAX];
      int n = clip_frustum_triangle(c, in, clipped);
      int i;
      if (n >= 3 &&
          (c->polygon_mode_front != GL_FILL ||
           c->polygon_mode_back != GL_FILL)) {
        int pm = polygon_mode_select(c, clipped, n);
        if (pm == 0)
          return;
        if (pm != GL_FILL) {
          polygon_mode_draw_outline(c, clipped, n, (uint32_t)pm, flat_color,
                                    st);
          return;
        }
      }
      for (i = 1; i + 1 < n; i++)
        draw_triangle(c, &clipped[0], &clipped[i], &clipped[i + 1],
                      flat_color, st);
      return;
    }
  }
  x0 = v0->x >> 16; y0 = v0->y >> 16;
  x1 = v1->x >> 16; y1 = v1->y >> 16;
  x2 = v2->x >> 16; y2 = v2->y >> 16;
  area = (int64_t)(x1 - x0) * (y2 - y0) - (int64_t)(x2 - x0) * (y1 - y0);
  if (area == 0)
    return;
  flip = area < 0;
  /* Target rows are top-down while GL NDC Y points up, so an NDC-CCW
   * triangle has negative signed area in screen coordinates. */
  front = (area < 0) ? (c->front_face == GL_CCW)
                     : (c->front_face == GL_CW);
  if (c->enable_cull) {
    if (c->cull_face == GL_FRONT_AND_BACK ||
        (c->cull_face == GL_FRONT && front) ||
        (c->cull_face == GL_BACK && !front))
      return;
  }
  /* Whole-triangle rejection against user clip planes: all three vertices on
   * the negative side of one plane means every interpolated fragment is too. */
  if (c->clip_enable_mask) {
    int p;
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
      if (!(c->clip_enable_mask & (1u << p)))
        continue;
      if (v0->cdist[p] < 0 && v1->cdist[p] < 0 && v2->cdist[p] < 0)
        return;
      clip_idx[clip_n++] = p;
    }
  }
  {
    uint32_t pm = front ? c->polygon_mode_front : c->polygon_mode_back;
    if (pm != GL_FILL) {
      gfx_out_vertex_t tri[3];
      tri[0] = *v0;
      tri[1] = *v1;
      tri[2] = *v2;
      polygon_mode_draw_outline(c, tri, 3, pm, flat_color, st);
      return;
    }
  }
  if (c->enable_polygon_offset) {
    /* GL: offset = factor * max(|dz/dx|, |dz/dy|) + r * units.  z is in
     * 24-bit depth units here; gradients are computed in 16.16 per pixel. */
    int64_t dzdx_num =
        ((int64_t)v1->z - v0->z) * (y2 - y0) -
        ((int64_t)v2->z - v0->z) * (y1 - y0);
    int64_t dzdy_num =
        ((int64_t)v2->z - v0->z) * (x1 - x0) -
        ((int64_t)v1->z - v0->z) * (x2 - x0);
    int64_t dzdx = dzdx_num * 65536 / area;
    int64_t dzdy = dzdy_num * 65536 / area;
    int64_t slope = dzdx < 0 ? -dzdx : dzdx;
    int64_t ady = dzdy < 0 ? -dzdy : dzdy;
    int64_t bias_fx;
    if (ady > slope)
      slope = ady;
    bias_fx = (int64_t)c->polygon_units +
              sat_mul64((int64_t)c->polygon_factor, slope) / 65536;
    bias_fx /= 65536;
    if (bias_fx < INT32_MIN) bias_fx = INT32_MIN;
    if (bias_fx > INT32_MAX) bias_fx = INT32_MAX;
    poly_bias = (int32_t)bias_fx;
  }
  frag_pipe_init(c, &pipe);
  if (pipe.t0.enabled)
    tex_stage_setup(c, core_active_tex(c, 0), 0, v0, v1, v2, area,
                    &pipe.t0);
  if (pipe.t1.enabled)
    tex_stage_setup(c, core_active_tex(c, 1), 1, v0, v1, v2, area,
                    &pipe.t1);
  need_persp = c->enable_texture0 || c->enable_texture1 || c->enable_fog ||
               clip_n > 0;
  need_z = c->enable_depth;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  {
    int bx0 = x0 < x1 ? (x0 < x2 ? x0 : x2) : (x1 < x2 ? x1 : x2);
    int bx1 = x0 > x1 ? (x0 > x2 ? x0 : x2) : (x1 > x2 ? x1 : x2);
    int by0 = y0 < y1 ? (y0 < y2 ? y0 : y2) : (y1 < y2 ? y1 : y2);
    int by1 = y0 > y1 ? (y0 > y2 ? y0 : y2) : (y1 > y2 ? y1 : y2);
    if (bx0 > xmin) xmin = bx0;
    if (by0 > ymin) ymin = by0;
    if (bx1 < xmax) xmax = bx1;
    if (by1 < ymax) ymax = by1;
  }
  if (xmin >= xmax || ymin >= ymax)
    return;

  /* Edge functions in 2x screen space are affine in (x,y).  Precompute their
   * coefficients and step them incrementally: one add per edge per pixel
   * instead of six 64-bit multiplies. */
  ax0 = 2 * (int64_t)x0; ay0 = 2 * (int64_t)y0;
  ax1 = 2 * (int64_t)x1; ay1 = 2 * (int64_t)y1;
  ax2 = 2 * (int64_t)x2; ay2 = 2 * (int64_t)y2;
  A0 = -(ay2 - ay1); B0 = ax2 - ax1;
  C0 = (ay2 - ay1) * ax1 - (ax2 - ax1) * ay1;
  A1 = -(ay0 - ay2); B1 = ax0 - ax2;
  C1 = (ay0 - ay2) * ax2 - (ax0 - ax2) * ay2;
  A2 = -(ay1 - ay0); B2 = ax1 - ax0;
  C2 = (ay1 - ay0) * ax0 - (ax1 - ax0) * ay0;
  if (flip) {
    A0 = -A0; B0 = -B0; C0 = -C0;
    A1 = -A1; B1 = -B1; C1 = -C1;
    A2 = -A2; B2 = -B2; C2 = -C2;
  }
  stepx0 = 2 * A0; stepy0 = 2 * B0;
  stepx1 = 2 * A1; stepy1 = 2 * B1;
  stepx2 = 2 * A2; stepy2 = 2 * B2;
  tl0 = edge_is_top_left(flip ? (ax1 - ax2) : (ax2 - ax1),
                         flip ? (ay1 - ay2) : (ay2 - ay1));
  tl1 = edge_is_top_left(flip ? (ax2 - ax0) : (ax0 - ax2),
                         flip ? (ay2 - ay0) : (ay0 - ay2));
  tl2 = edge_is_top_left(flip ? (ax0 - ax1) : (ax1 - ax0),
                         flip ? (ay0 - ay1) : (ay1 - ay0));
  a = area * 4;
  if (a < 0)
    a = -a;
  /* Exact reciprocal for the per-pixel /a divides: barycentric weights sum to
   * a, so every numerator (rgba <= 255*a, z <= 65535*a) is <= 65535*a. */
  gfx_magic_init(&mag_a, (uint64_t)a, (uint64_t)GFX_DEPTH_MAX * (uint64_t)a);
  {
    int64_t px0 = 2 * (int64_t)xmin + 1;
    int64_t py0 = 2 * (int64_t)ymin + 1;
    int64_t r0 = A0 * px0 + B0 * py0 + C0;
    int64_t r1 = A1 * px0 + B1 * py0 + C1;
    int64_t r2 = A2 * px0 + B2 * py0 + C2;
    /* Interpolation numerators are affine in x, so precompute their x-step
     * once per triangle (integer distributivity -> bit-identical to
     * recomputing the sum of products at every pixel). */
    int64_t dq0 = 0, dq1 = 0, dq2 = 0, dqsum = 0;
    int64_t dq0y = 0, dq1y = 0, dq2y = 0, dqsumy = 0;
    int64_t dcr = 0, dcg = 0, dcb = 0, dca = 0, dz = 0;
    int64_t du0 = 0, dv0 = 0, du1 = 0, dv1 = 0, dfog = 0;
    int64_t du0y = 0, dv0y = 0, du1y = 0, dv1y = 0;
    int pixel_lod_on = pipe.t0.pixel_lod || pipe.t1.pixel_lod;
    int do_color = (c->shade_model != GL_FLAT);
    int do_tex0 = pipe.t0.enabled;
    int do_tex1 = pipe.t1.enabled;
    int do_fog = pipe.fog_en;
    int do_offset = c->enable_polygon_offset;
    uint32_t pixels_written = 0;
    int64_t rw0 = 0, rw1 = 0, rw2 = 0;
    int qshift = 0;
    if (need_persp) {
      int64_t raw0 = v0->inv_w, raw1 = v1->inv_w, raw2 = v2->inv_w;
      int64_t max_raw = raw0 > raw1 ? raw0 : raw1;
      uint64_t mr, umax = 0;
      int rs = 0, bq, bu;
      if (raw2 > max_raw)
        max_raw = raw2;
      /* Normalise the reciprocal range per triangle: geometry clipped at the
       * near plane can have w ~ 0 (1/w huge).  Keep e_i * inv_w_i inside
       * int64 without losing meaningful relative precision. */
      {
        int ba = bit_length_u64((uint64_t)a);
        int bm = max_raw > 0 ? bit_length_u64((uint64_t)max_raw) : 0;
        if (ba + bm > 62)
          rs = ba + bm - 62;
      }
      if (rs) {
        int64_t rnd = (int64_t)1 << (rs - 1);
        rw0 = raw0 > 0 ? (raw0 + rnd) >> rs : 0;
        rw1 = raw1 > 0 ? (raw1 + rnd) >> rs : 0;
        rw2 = raw2 > 0 ? (raw2 + rnd) >> rs : 0;
        if (rw0 < 1 && raw0 > 0) rw0 = 1;
        if (rw1 < 1 && raw1 > 0) rw1 = 1;
        if (rw2 < 1 && raw2 > 0) rw2 = 1;
      } else {
        rw0 = raw0;
        rw1 = raw1;
        rw2 = raw2;
      }
      /* Perspective numerators are ui * e_i * inv_w_i; shift the weights down
       * only when the product could exceed the int64 accumulation range. */
      mr = (uint64_t)(rw0 > rw1 ? rw0 : rw1);
      if ((uint64_t)rw2 > mr)
        mr = (uint64_t)rw2;
      if (do_tex0) {
        uint64_t t;
        t = (uint64_t)(v0->u0 < 0 ? -(int64_t)v0->u0 : (int64_t)v0->u0);
        if (t > umax) umax = t;
        t = (uint64_t)(v1->u0 < 0 ? -(int64_t)v1->u0 : (int64_t)v1->u0);
        if (t > umax) umax = t;
        t = (uint64_t)(v2->u0 < 0 ? -(int64_t)v2->u0 : (int64_t)v2->u0);
        if (t > umax) umax = t;
        t = (uint64_t)(v0->v0 < 0 ? -(int64_t)v0->v0 : (int64_t)v0->v0);
        if (t > umax) umax = t;
        t = (uint64_t)(v1->v0 < 0 ? -(int64_t)v1->v0 : (int64_t)v1->v0);
        if (t > umax) umax = t;
        t = (uint64_t)(v2->v0 < 0 ? -(int64_t)v2->v0 : (int64_t)v2->v0);
        if (t > umax) umax = t;
      }
      if (do_tex1) {
        uint64_t t;
        t = (uint64_t)(v0->u1 < 0 ? -(int64_t)v0->u1 : (int64_t)v0->u1);
        if (t > umax) umax = t;
        t = (uint64_t)(v1->u1 < 0 ? -(int64_t)v1->u1 : (int64_t)v1->u1);
        if (t > umax) umax = t;
        t = (uint64_t)(v2->u1 < 0 ? -(int64_t)v2->u1 : (int64_t)v2->u1);
        if (t > umax) umax = t;
        t = (uint64_t)(v0->v1 < 0 ? -(int64_t)v0->v1 : (int64_t)v0->v1);
        if (t > umax) umax = t;
        t = (uint64_t)(v1->v1 < 0 ? -(int64_t)v1->v1 : (int64_t)v1->v1);
        if (t > umax) umax = t;
        t = (uint64_t)(v2->v1 < 0 ? -(int64_t)v2->v1 : (int64_t)v2->v1);
        if (t > umax) umax = t;
      }
      if (do_fog) {
        uint64_t t;
        t = (uint64_t)(v0->fog < 0 ? -(int64_t)v0->fog : (int64_t)v0->fog);
        if (t > umax) umax = t;
        t = (uint64_t)(v1->fog < 0 ? -(int64_t)v1->fog : (int64_t)v1->fog);
        if (t > umax) umax = t;
        t = (uint64_t)(v2->fog < 0 ? -(int64_t)v2->fog : (int64_t)v2->fog);
        if (t > umax) umax = t;
      }
      if (clip_n) {
        int ci;
        for (ci = 0; ci < clip_n; ci++) {
          int p = clip_idx[ci];
          int64_t t;
          uint64_t au;
          t = (int64_t)v0->cdist[p];
          au = (uint64_t)(t < 0 ? -t : t);
          if (au > umax) umax = au;
          t = (int64_t)v1->cdist[p];
          au = (uint64_t)(t < 0 ? -t : t);
          if (au > umax) umax = au;
          t = (int64_t)v2->cdist[p];
          au = (uint64_t)(t < 0 ? -t : t);
          if (au > umax) umax = au;
        }
      }
      bq = (a > 0 && mr > 0)
               ? (int)(bit_length_u64((uint64_t)a) +
                       bit_length_u64(mr))
               : 0;
      bu = umax ? (int)bit_length_u64(umax) : 0;
      if (bq + bu + 2 > 63)
        qshift = bq + bu + 2 - 63;
      dq0 = (stepx0 * rw0) >> qshift;
      dq1 = (stepx1 * rw1) >> qshift;
      dq2 = (stepx2 * rw2) >> qshift;
      dqsum = dq0 + dq1 + dq2;
      dq0y = (stepy0 * rw0) >> qshift;
      dq1y = (stepy1 * rw1) >> qshift;
      dq2y = (stepy2 * rw2) >> qshift;
      dqsumy = dq0y + dq1y + dq2y;
      if (do_tex0) {
        du0 = (int64_t)v0->u0 * dq0 + (int64_t)v1->u0 * dq1 +
              (int64_t)v2->u0 * dq2;
        dv0 = (int64_t)v0->v0 * dq0 + (int64_t)v1->v0 * dq1 +
              (int64_t)v2->v0 * dq2;
        du0y = (int64_t)v0->u0 * dq0y + (int64_t)v1->u0 * dq1y +
               (int64_t)v2->u0 * dq2y;
        dv0y = (int64_t)v0->v0 * dq0y + (int64_t)v1->v0 * dq1y +
               (int64_t)v2->v0 * dq2y;
      }
      if (do_tex1) {
        du1 = (int64_t)v0->u1 * dq0 + (int64_t)v1->u1 * dq1 +
              (int64_t)v2->u1 * dq2;
        dv1 = (int64_t)v0->v1 * dq0 + (int64_t)v1->v1 * dq1 +
              (int64_t)v2->v1 * dq2;
        du1y = (int64_t)v0->u1 * dq0y + (int64_t)v1->u1 * dq1y +
               (int64_t)v2->u1 * dq2y;
        dv1y = (int64_t)v0->v1 * dq0y + (int64_t)v1->v1 * dq1y +
               (int64_t)v2->v1 * dq2y;
      }
      if (do_fog) {
        dfog = (int64_t)v0->fog * dq0 + (int64_t)v1->fog * dq1 +
               (int64_t)v2->fog * dq2;
      }
    }
    if (do_color) {
      dcr = (int64_t)red_of(v0->color) * stepx0 +
            (int64_t)red_of(v1->color) * stepx1 +
            (int64_t)red_of(v2->color) * stepx2;
      dcg = (int64_t)green_of(v0->color) * stepx0 +
            (int64_t)green_of(v1->color) * stepx1 +
            (int64_t)green_of(v2->color) * stepx2;
      dcb = (int64_t)blue_of(v0->color) * stepx0 +
            (int64_t)blue_of(v1->color) * stepx1 +
            (int64_t)blue_of(v2->color) * stepx2;
      dca = (int64_t)alpha_of(v0->color) * stepx0 +
            (int64_t)alpha_of(v1->color) * stepx1 +
            (int64_t)alpha_of(v2->color) * stepx2;
    }
    if (need_z) {
      dz = (int64_t)v0->z * stepx0 + (int64_t)v1->z * stepx1 +
           (int64_t)v2->z * stepx2;
    }
    for (y = ymin; y < ymax; y++) {
      int64_t e0 = r0, e1 = r1, e2 = r2;
      int64_t q0 = 0, q1 = 0, q2 = 0, qsum = 0;
      int64_t cr = 0, cg = 0, cb = 0, ca = 0, znum = 0;
      int64_t u0n = 0, v0n = 0, u1n = 0, v1n = 0, fogn = 0;
      uint32_t *crow = color_row(c, y);
      uint32_t *zrow = c->target.depth ? depth_row(c, y) : NULL;
      uint8_t *srow = (c->enable_stencil && c->target.stencil)
                          ? stencil_row(c, y) : NULL;
      if (need_persp) {
        q0 = (e0 * rw0) >> qshift;
        q1 = (e1 * rw1) >> qshift;
        q2 = (e2 * rw2) >> qshift;
        qsum = q0 + q1 + q2;
        if (do_tex0) {
          u0n = (int64_t)v0->u0 * q0 + (int64_t)v1->u0 * q1 +
                (int64_t)v2->u0 * q2;
          v0n = (int64_t)v0->v0 * q0 + (int64_t)v1->v0 * q1 +
                (int64_t)v2->v0 * q2;
        }
        if (do_tex1) {
          u1n = (int64_t)v0->u1 * q0 + (int64_t)v1->u1 * q1 +
                (int64_t)v2->u1 * q2;
          v1n = (int64_t)v0->v1 * q0 + (int64_t)v1->v1 * q1 +
                (int64_t)v2->v1 * q2;
        }
        if (do_fog) {
          fogn = (int64_t)v0->fog * q0 + (int64_t)v1->fog * q1 +
                 (int64_t)v2->fog * q2;
        }
      }
      if (do_color) {
        cr = (int64_t)red_of(v0->color) * e0 +
             (int64_t)red_of(v1->color) * e1 +
             (int64_t)red_of(v2->color) * e2;
        cg = (int64_t)green_of(v0->color) * e0 +
             (int64_t)green_of(v1->color) * e1 +
             (int64_t)green_of(v2->color) * e2;
        cb = (int64_t)blue_of(v0->color) * e0 +
             (int64_t)blue_of(v1->color) * e1 +
             (int64_t)blue_of(v2->color) * e2;
        ca = (int64_t)alpha_of(v0->color) * e0 +
             (int64_t)alpha_of(v1->color) * e1 +
             (int64_t)alpha_of(v2->color) * e2;
      }
      if (need_z) {
        znum = (int64_t)v0->z * e0 + (int64_t)v1->z * e1 +
               (int64_t)v2->z * e2;
      }
      for (x = xmin; x < xmax;
           x++, e0 += stepx0, e1 += stepx1, e2 += stepx2,
           q0 += dq0, q1 += dq1, q2 += dq2, qsum += dqsum,
           cr += dcr, cg += dcg, cb += dcb, ca += dca, znum += dz,
           u0n += du0, v0n += dv0, u1n += du1, v1n += dv1, fogn += dfog) {
        int64_t w0, w1, w2;
        int64_t qs;
        int32_t z = 0;
        uint32_t color;
        if (e0 < 0 || e1 < 0 || e2 < 0)
          continue;
        if ((e0 == 0 && !tl0) || (e1 == 0 && !tl1) || (e2 == 0 && !tl2))
          continue;
        if (c->enable_polygon_stipple && !polygon_stipple_on(c, x, y))
          continue;
        w0 = e0; w1 = e1; w2 = e2;
        if (clip_n) {
          int ci;
          for (ci = 0; ci < clip_n; ci++) {
            int p = clip_idx[ci];
            int64_t num;
            if (need_persp && qsum > 0) {
              /* Eye-space plane distance is linear in eye space, so it needs
               * perspective-correct weights rather than screen-linear edges. */
              num = (int64_t)v0->cdist[p] * q0 +
                    (int64_t)v1->cdist[p] * q1 +
                    (int64_t)v2->cdist[p] * q2;
              if (num < 0)
                break;
            } else {
              num = (int64_t)v0->cdist[p] * w0 +
                    (int64_t)v1->cdist[p] * w1 +
                    (int64_t)v2->cdist[p] * w2;
              /* cd = num / a with a > 0, so cd < 0 iff num <= -a. */
              if (num <= -a)
                break;
            }
          }
          if (ci < clip_n)
            continue;
        }
        /* Perspective-correct weights for attributes that live in object/eye
         * space (UV and fog distance).  Colour and depth stay screen-linear,
         * matching the fixed-function GL rules. */
        qs = qsum;
        if (need_persp && qs <= 0)
          qs = a;
        if (need_z) {
          z = (int32_t)gfx_magic_div_pos(&mag_a, znum);
          if (do_offset) {
            int64_t zb = (int64_t)z + poly_bias;
            if (zb < 0) zb = 0;
            if (zb > (int64_t)GFX_DEPTH_MAX) zb = (int64_t)GFX_DEPTH_MAX;
            z = (int32_t)zb;
          }
        }
        if (!frag_early_pass(c, &pipe, x, (uint32_t)z, zrow, srow))
          continue;
        if (!do_color) {
          color = flat_color;
        } else {
          int r = (int)gfx_magic_div_pos(&mag_a, cr);
          int g = (int)gfx_magic_div_pos(&mag_a, cg);
          int b = (int)gfx_magic_div_pos(&mag_a, cb);
          int al = (int)gfx_magic_div_pos(&mag_a, ca);
          color = pack_rgba(r, g, b, al);
        }
        {
          uint32_t primary = color;
          int32_t u0 = 0, v0 = 0, u1 = 0, v1 = 0;
          int64_t fd = 0;
          if (do_tex0) {
            u0 = (int32_t)(u0n / qs);
            v0 = (int32_t)(v0n / qs);
          }
          if (do_tex1) {
            u1 = (int32_t)(u1n / qs);
            v1 = (int32_t)(v1n / qs);
          }
          if (do_fog)
            fd = fogn / qs;
          if (pixel_lod_on) {
            gfx_frag_deriv_t deriv;
            deriv.qs = qs;
            deriv.dqs = dqsum;
            deriv.dqsy = dqsumy;
            deriv.dun[0] = du0;
            deriv.dvn[0] = dv0;
            deriv.duny[0] = du0y;
            deriv.dvny[0] = dv0y;
            deriv.dun[1] = du1;
            deriv.dvn[1] = dv1;
            deriv.duny[1] = du1y;
            deriv.dvny[1] = dv1y;
            color = frag_shade(c, &pipe, primary, u0, v0, u1, v1, fd,
                               &deriv);
          } else {
            color = frag_shade(c, &pipe, primary, u0, v0, u1, v1, fd, NULL);
          }
        }
        if (!frag_late_pass(c, &pipe, x, (uint32_t)z, color, zrow, srow))
          continue;
        if (frag_write_row(c, &pipe, crow, x, color))
          pixels_written++;
      }
      r0 += stepy0;
      r1 += stepy1;
      r2 += stepy2;
    }
    if (st)
      st->pixels += pixels_written;
  }
}

typedef struct {
  const uint32_t *w;
  uint32_t vertex_base; /* word index of first vertex */
  uint32_t layout;
  uint32_t stride_words;
  uint32_t count;       /* vertices in the inline vertex array */
  const uint32_t *indices; /* inline index payload, NULL for sequential */
  uint32_t index_count;
  uint32_t index_u16;   /* 1: packed little-endian u16 pairs; 0: u32 words */
} gfx_vertex_reader_t;

static uint32_t reader_len(const gfx_vertex_reader_t *r) {
  return r->indices ? r->index_count : r->count;
}

static uint32_t reader_decode_index(const uint32_t *idx_words, int u16,
                                    uint32_t k) {
  if (!u16)
    return idx_words[k];
  {
    uint32_t w = idx_words[k >> 1];
    return (k & 1u) ? (w >> 16) : (w & 0xFFFFu);
  }
}

static uint32_t layout_stride_words(uint32_t layout) {
  uint32_t n = 0;
  if (layout & TCM_GFX_LAYOUT_POS2) n += 2;
  if (layout & TCM_GFX_LAYOUT_POS3) n += 3;
  if (layout & TCM_GFX_LAYOUT_POS4) n += 4;
  if (layout & TCM_GFX_LAYOUT_NORMAL3) n += 3;
  if (layout & TCM_GFX_LAYOUT_COLOR4) n += 1;
  if (layout & TCM_GFX_LAYOUT_TEX0_2) n += 2;
  if (layout & TCM_GFX_LAYOUT_TEX1_2) n += 2;
  if (layout & TCM_GFX_LAYOUT_FOG1) n += 1;
  return n;
}

static int layout_valid(uint32_t layout, uint32_t *stride) {
  int pos = 0;
  if (layout & TCM_GFX_LAYOUT_POS2) pos++;
  if (layout & TCM_GFX_LAYOUT_POS3) pos++;
  if (layout & TCM_GFX_LAYOUT_POS4) pos++;
  if (pos != 1)
    return 0;
  *stride = layout_stride_words(layout);
  return *stride > 0;
}

static int read_vertex_raw(gfx_core_t *c, const gfx_vertex_reader_t *r,
                           uint32_t idx, gfx_out_vertex_t *out,
                           int allow_clipped) {
  const uint32_t *p;
  int32_t pos[4] = {0, 0, 0, 65536};
  int32_t u0 = c->current_tex0[0], v0 = c->current_tex0[1];
  int32_t u1 = c->current_tex1[0], v1 = c->current_tex1[1];
  int32_t nrm[3] = {c->current_normal[0], c->current_normal[1],
                    c->current_normal[2]};
  uint32_t color = c->current_color;
  uint32_t o = 0;
  if (idx >= r->count)
    return TCM_GFX_E_RANGE;
  p = r->w + r->vertex_base + idx * r->stride_words;
  if (r->layout & TCM_GFX_LAYOUT_POS2) {
    pos[0] = (int32_t)p[o++];
    pos[1] = (int32_t)p[o++];
  } else if (r->layout & TCM_GFX_LAYOUT_POS3) {
    pos[0] = (int32_t)p[o++];
    pos[1] = (int32_t)p[o++];
    pos[2] = (int32_t)p[o++];
  } else {
    pos[0] = (int32_t)p[o++];
    pos[1] = (int32_t)p[o++];
    pos[2] = (int32_t)p[o++];
    pos[3] = (int32_t)p[o++];
  }
  if (r->layout & TCM_GFX_LAYOUT_COLOR4)
    color = p[o++];
  if (r->layout & TCM_GFX_LAYOUT_NORMAL3) {
    nrm[0] = (int16_t)p[o++];
    nrm[1] = (int16_t)p[o++];
    nrm[2] = (int16_t)p[o++];
  }
  if (r->layout & TCM_GFX_LAYOUT_TEX0_2) {
    u0 = (int32_t)p[o++];
    v0 = (int32_t)p[o++];
  }
  if (r->layout & TCM_GFX_LAYOUT_TEX1_2) {
    u1 = (int32_t)p[o++];
    v1 = (int32_t)p[o++];
  }
  {
    int has_fog_coord = 0;
    int32_t fog_coord = 0;
    if (r->layout & TCM_GFX_LAYOUT_FOG1) {
      fog_coord = (int32_t)p[o++];
      has_fog_coord = 1;
    }
    transform_vertex(c, pos, color, out);
    /* An explicit per-vertex fog coordinate overrides the eye-distance
     * derived in transform_vertex (GL_FOG_COORDINATE semantics). */
    if (has_fog_coord)
      out->fog = fog_coord < 0 ? 0 : fog_coord;
  }
  out->u0 = u0;
  out->v0 = v0;
  out->u1 = u1;
  out->v1 = v1;
  /* Lighting is evaluated per vertex before clipping: clipped triangles and
   * lines interpolate these colours, so out-of-frustum vertices still need
   * lit colours on the clipping path (allow_clipped). */
  if (out->valid || allow_clipped) {
    if (c->enable_lighting) {
      /* Multiply, not `<< 1`: nrm can be negative and shifting it is UB. */
      int32_t x = nrm[0] * 2, y = nrm[1] * 2, z = nrm[2] * 2;
      const gfx_mat3_t *m = &c->normal_matrix;
      if (c->normal_matrix_dirty)
        normal_matrix_update(c);
      out->normal[0] = (int32_t)(((int64_t)m->m[0] * x + (int64_t)m->m[3] * y +
                                  (int64_t)m->m[6] * z + 0x8000) >> 16);
      out->normal[1] = (int32_t)(((int64_t)m->m[1] * x + (int64_t)m->m[4] * y +
                                  (int64_t)m->m[7] * z + 0x8000) >> 16);
      out->normal[2] = (int32_t)(((int64_t)m->m[2] * x + (int64_t)m->m[5] * y +
                                  (int64_t)m->m[8] * z + 0x8000) >> 16);
      normalize3(out->normal);
      out->color = lighting_color(c, out->eye, out->normal, out->color);
    }
    /* Unlit vertices never expose a normal to the rasteriser (it only feeds
     * lighting_color), so the normal transform + normalize is skipped. */
  }
  return (out->valid || allow_clipped) ? TCM_GFX_OK : TCM_GFX_E_RANGE;
}

static int read_vertex_at(gfx_core_t *c, const gfx_vertex_reader_t *r,
                           uint32_t k, gfx_out_vertex_t *out,
                           int allow_clipped) {
  uint32_t idx;
  if (r->indices) {
    if (k >= r->index_count)
      return TCM_GFX_E_RANGE;
    idx = reader_decode_index(r->indices, (int)r->index_u16, k);
  } else {
    if (k >= r->count)
      return TCM_GFX_E_RANGE;
    idx = k;
  }
  return read_vertex_raw(c, r, idx, out, allow_clipped);
}

static int read_vertex(gfx_core_t *c, const gfx_vertex_reader_t *r,
                       uint32_t k, gfx_out_vertex_t *out) {
  return read_vertex_at(c, r, k, out, 0);
}

static int read_vertex_clip(gfx_core_t *c, const gfx_vertex_reader_t *r,
                            uint32_t k, gfx_out_vertex_t *out) {
  return read_vertex_at(c, r, k, out, 1);
}

/* Install both texture units for primitives without screen-space UV
 * derivatives (points, lines): constant-LOD samplers plus mip metadata. */
static void frag_tex_stages(const gfx_core_t *c, gfx_frag_pipe_t *pipe) {
  int unit;
  for (unit = 0; unit < 2; unit++) {
    gfx_tex_stage_t *s = unit ? &pipe->t1 : &pipe->t0;
    uint32_t id;
    int lod;
    if (!s->enabled)
      continue;
    id = core_active_tex(c, unit);
    if (tex_stage_init_mipped(c, id, unit, s))
      continue;
    lod = (id < GFX_TEX_MAX && c->texture_valid[id])
              ? tex_base_valid_level(c, id) : 0;
    s->linear = tex_filter_linear(c, id, lod);
    sampler_init(c, id, lod, &s->samp);
  }
}

/* One stamped pixel of a 3D line: same fragment stage as triangles (early or
 * late depth/stencil, shaded alpha, blend, colour mask). */
static void line3d_pixel(gfx_core_t *c, gfx_frag_pipe_t *pipe, int x, int y,
                         uint32_t z, uint32_t primary, int32_t u0, int32_t v0,
                         int32_t u1, int32_t v1, int64_t fog_fd,
                         const gfx_frag_deriv_t *deriv, gfx_stats_t *st) {
  uint32_t *crow = color_row(c, y);
  uint32_t *zrow = c->target.depth ? depth_row(c, y) : NULL;
  uint8_t *srow = (c->enable_stencil && c->target.stencil)
                      ? stencil_row(c, y) : NULL;
  uint32_t color;
  if (!frag_early_pass(c, pipe, x, z, zrow, srow))
    return;
  color = frag_shade(c, pipe, primary, u0, v0, u1, v1, fog_fd, deriv);
  if (!frag_late_pass(c, pipe, x, z, color, zrow, srow))
    return;
  if (frag_write_row(c, pipe, crow, x, color) && st)
    st->pixels++;
}

static void line3d_stamp(gfx_core_t *c, gfx_frag_pipe_t *pipe, int xmin,
                         int ymin, int xmax, int ymax, int x, int y, int px,
                         uint32_t z, uint32_t primary, int32_t u0, int32_t v0,
                         int32_t u1, int32_t v1, int64_t fog_fd,
                         const gfx_frag_deriv_t *deriv, gfx_stats_t *st) {
  int half, dx, dy;
  if (px <= 1) {
    if (x >= xmin && x < xmax && y >= ymin && y < ymax)
      line3d_pixel(c, pipe, x, y, z, primary, u0, v0, u1, v1, fog_fd, deriv,
                   st);
    return;
  }
  half = px / 2;
  for (dy = -half; dy < px - half; dy++) {
    int yy = y + dy;
    if (yy < ymin || yy >= ymax)
      continue;
    for (dx = -half; dx < px - half; dx++) {
      int xx = x + dx;
      if (xx >= xmin && xx < xmax)
        line3d_pixel(c, pipe, xx, yy, z, primary, u0, v0, u1, v1, fog_fd,
                     deriv, st);
    }
  }
}

/* GL point sprite through the shared fragment pipeline: one texture
 * coordinate pair and one fog factor per point. */
static void draw_points(gfx_core_t *c, const gfx_vertex_reader_t *r,
                        gfx_stats_t *st) {
  uint32_t i, len = reader_len(r);
  int px = width_px(c->point_size, GFX_MAX_POINT_SIZE);
  gfx_frag_pipe_t pipe;
  gfx_frag_deriv_t deriv;
  int xmin, ymin, xmax, ymax;
  frag_pipe_init(c, &pipe);
  frag_tex_stages(c, &pipe);
  memset(&deriv, 0, sizeof(deriv));
  deriv.qs = 1;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  for (i = 0; i < len; i++) {
    gfx_out_vertex_t v;
    if (read_vertex(c, r, i, &v) == TCM_GFX_OK) {
      int cx = v.x >> 16, cy = v.y >> 16;
      int clipped = 0;
      int32_t z = v.z;
      if (c->clip_enable_mask) {
        int p;
        for (p = 0; p < GFX_MAX_CLIP_PLANES; p++)
          if ((c->clip_enable_mask & (1u << p)) && v.cdist[p] < 0) {
            clipped = 1;
            break;
          }
      }
      if (z < 0)
        z = 0;
      if (z > (int32_t)GFX_DEPTH_MAX)
        z = (int32_t)GFX_DEPTH_MAX;
      if (!clipped)
        line3d_stamp(c, &pipe, xmin, ymin, xmax, ymax, cx, cy, px,
                     (uint32_t)z, v.color, v.u0, v.v0, v.u1, v.v1,
                     pipe.fog_en ? v.fog : 0, &deriv, st);
    }
    st->verts++;
  }
}

/* Rasterise a projected 3D line through the shared fragment pipeline.
 * Colour and depth interpolate in screen space like triangles; UV and fog
 * interpolate along the clipped segment parameter (preserving the original
 * parameter interval across clipping, as the 2D line path does). */
static void line3d_raster(gfx_core_t *c, const gfx_out_vertex_t *a,
                          const gfx_out_vertex_t *b, uint32_t flat_color,
                          int px, gfx_stats_t *st) {
  gfx_segment_t seg;
  gfx_frag_pipe_t pipe;
  gfx_frag_deriv_t deriv;
  int64_t dx, dy, err, e2, steps, step, span;
  gfx_magic_t tmag;
  int sx, sy, xmin, ymin, xmax, ymax, smooth;
  uint32_t c0, c1;
  seg.x0 = a->x >> 16;
  seg.y0 = a->y >> 16;
  seg.x1 = b->x >> 16;
  seg.y1 = b->y >> 16;
  if (!clip_segment(c, &seg))
    return;
  clip_bounds(c, &xmin, &ymin, &xmax, &ymax);
  if (xmin >= xmax || ymin >= ymax)
    return;
  frag_pipe_init(c, &pipe);
  frag_tex_stages(c, &pipe);
  smooth = (c->shade_model == GL_SMOOTH);
  c0 = smooth ? a->color : flat_color;
  c1 = smooth ? b->color : flat_color;
  dx = (int64_t)seg.x1 - seg.x0;
  dy = (int64_t)seg.y1 - seg.y0;
  sx = dx < 0 ? -1 : 1;
  sy = dy < 0 ? -1 : 1;
  dx = dx < 0 ? -dx : dx;
  dy = dy < 0 ? -dy : dy;
  steps = dx > dy ? dx : dy;
  span = seg.t1 - seg.t0;
  memset(&deriv, 0, sizeof(deriv));
  deriv.qs = 1;
  {
    int64_t sdx = (int64_t)seg.x1 - seg.x0;
    int64_t sdy = (int64_t)seg.y1 - seg.y0;
    int64_t sfx = span;
    if (pipe.t0.enabled) {
      int64_t du = ((int64_t)b->u0 - (int64_t)a->u0) * sfx / 65536;
      int64_t dv = ((int64_t)b->v0 - (int64_t)a->v0) * sfx / 65536;
      if (sdx) {
        deriv.dun[0] = tex_deriv_clamp(du / sdx);
        deriv.dvn[0] = tex_deriv_clamp(dv / sdx);
      }
      if (sdy) {
        deriv.duny[0] = tex_deriv_clamp(du / sdy);
        deriv.dvny[0] = tex_deriv_clamp(dv / sdy);
      }
    }
    if (pipe.t1.enabled) {
      int64_t du = ((int64_t)b->u1 - (int64_t)a->u1) * sfx / 65536;
      int64_t dv = ((int64_t)b->v1 - (int64_t)a->v1) * sfx / 65536;
      if (sdx) {
        deriv.dun[1] = tex_deriv_clamp(du / sdx);
        deriv.dvn[1] = tex_deriv_clamp(dv / sdx);
      }
      if (sdy) {
        deriv.duny[1] = tex_deriv_clamp(du / sdy);
        deriv.dvny[1] = tex_deriv_clamp(dv / sdy);
      }
    }
  }
  gfx_magic_init(&tmag, steps > 0 ? (uint64_t)steps : 1u, 1ULL << 50);
  err = dx - dy;
  for (step = 0;; step++) {
    int64_t t, fog_fd = 0;
    uint32_t primary;
    int32_t zz, u0 = 0, v0 = 0, u1 = 0, v1 = 0;
    if (steps == 0)
      t = seg.t1;
    else
      t = seg.t0 + gfx_magic_div_pos(&tmag, span * step + steps / 2);
    primary = smooth ? lerp_color(c0, c1, t) : flat_color;
    zz = lerp_fx((int32_t)a->z, (int32_t)b->z, t);
    if (zz < 0) zz = 0;
    if (zz > (int32_t)GFX_DEPTH_MAX) zz = (int32_t)GFX_DEPTH_MAX;
    if (pipe.t0.enabled) {
      u0 = lerp_fx(a->u0, b->u0, t);
      v0 = lerp_fx(a->v0, b->v0, t);
    }
    if (pipe.t1.enabled) {
      u1 = lerp_fx(a->u1, b->u1, t);
      v1 = lerp_fx(a->v1, b->v1, t);
    }
    if (pipe.fog_en)
      fog_fd = lerp_fx(a->fog, b->fog, t);
    {
      int clip_ok = 1;
      if (c->clip_enable_mask) {
        int p;
        int32_t tab = steps == 0 ? 0
                                 : (int32_t)((int64_t)step * 65536 / steps);
        for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
          if (c->clip_enable_mask & (1u << p)) {
            if (lerp_fx((int32_t)a->cdist[p], (int32_t)b->cdist[p], tab) < 0) {
              clip_ok = 0;
              break;
            }
          }
        }
      }
      if (clip_ok && (!c->enable_line_stipple || line_stipple_on(c, step)))
        line3d_stamp(c, &pipe, xmin, ymin, xmax, ymax, seg.x0, seg.y0, px,
                     (uint32_t)zz, primary, u0, v0, u1, v1, fog_fd, &deriv,
                     st);
    }
    if (seg.x0 == seg.x1 && seg.y0 == seg.y1)
      break;
    e2 = 2 * err;
    if (e2 > -dy) { err -= dy; seg.x0 += sx; }
    if (e2 < dx) { err += dx; seg.y0 += sy; }
  }
}

/* GL line segment: clip against the frustum when either endpoint is outside,
 * then rasterise through the shared fragment pipeline.  Flat shading takes
 * the provoking (second) colour captured before clipping. */
static void draw_segment(gfx_core_t *c, const gfx_out_vertex_t *in0,
                         const gfx_out_vertex_t *in1, int px,
                         gfx_stats_t *st) {
  gfx_out_vertex_t ca, cb;
  const gfx_out_vertex_t *a = in0, *b = in1;
  uint32_t flat_color = in1->color;
  int need_clip = !a->valid || !b->valid;
  if (!need_clip && c->clip_enable_mask) {
    int p;
    for (p = 0; p < GFX_MAX_CLIP_PLANES; p++) {
      if ((c->clip_enable_mask & (1u << p)) &&
          (a->cdist[p] < 0 || b->cdist[p] < 0)) {
        need_clip = 1;
        break;
      }
    }
  }
  if (need_clip) {
    if (!clip_frustum_segment(c, in0, in1, &ca, &cb))
      return;
    a = &ca;
    b = &cb;
  }
  line3d_raster(c, a, b, flat_color, px, st);
}

static void draw_lines(gfx_core_t *c, const gfx_vertex_reader_t *r,
                       gfx_stats_t *st) {
  uint32_t i, len = reader_len(r);
  int px = width_px(c->line_width, GFX_MAX_LINE_WIDTH);
  if (len < 2)
    return;
  for (i = 0; i + 1 < len; i += 2) {
    gfx_out_vertex_t a, b;
    if (read_vertex_clip(c, r, i, &a) == TCM_GFX_OK &&
        read_vertex_clip(c, r, i + 1, &b) == TCM_GFX_OK)
      draw_segment(c, &a, &b, px, st);
    st->verts += 2;
  }
}

static void draw_strip_lines(gfx_core_t *c, const gfx_vertex_reader_t *r,
                             int loop, gfx_stats_t *st) {
  uint32_t i, len = reader_len(r);
  gfx_out_vertex_t prev, cur;
  int px = width_px(c->line_width, GFX_MAX_LINE_WIDTH);
  if (len < 2)
    return;
  /* Out-of-frustum vertices still carry clip coordinates and are clipped per
   * segment in draw_segment(); this never bridges a rejected vertex. */
  if (read_vertex_clip(c, r, 0, &prev) != TCM_GFX_OK)
    return;
  for (i = 1; i < len; i++) {
    if (read_vertex_clip(c, r, i, &cur) == TCM_GFX_OK) {
      draw_segment(c, &prev, &cur, px, st);
      prev = cur;
    }
    st->verts++;
  }
  if (loop && read_vertex_clip(c, r, 0, &cur) == TCM_GFX_OK)
    draw_segment(c, &prev, &cur, px, st);
}

static void draw_triangle_prim(gfx_core_t *c, const gfx_vertex_reader_t *r,
                               int prim, gfx_stats_t *st) {
  uint32_t i, len = reader_len(r);
  if (prim == TCM_GFX_PRIM_TRIANGLES) {
    for (i = 0; i + 2 < len; i += 3) {
      gfx_out_vertex_t a, b, d;
      if (read_vertex_clip(c, r, i, &a) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 1, &b) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 2, &d) == TCM_GFX_OK)
        draw_triangle(c, &a, &b, &d, d.color, st);
      st->verts += 3;
    }
  } else if (prim == TCM_GFX_PRIM_TRIANGLE_STRIP) {
    gfx_out_vertex_t a, b, d;
    if (len < 3)
      return;
    read_vertex_clip(c, r, 0, &a);
    read_vertex_clip(c, r, 1, &b);
    for (i = 2; i < len; i++) {
      if (read_vertex_clip(c, r, i, &d) == TCM_GFX_OK) {
        if ((i & 1u) == 0)
          draw_triangle(c, &a, &b, &d, d.color, st);
        else
          draw_triangle(c, &b, &a, &d, d.color, st);
      }
      a = b;
      b = d;
      st->verts++;
    }
  } else if (prim == TCM_GFX_PRIM_TRIANGLE_FAN) {
    gfx_out_vertex_t first, prev, cur;
    if (len < 3)
      return;
    read_vertex_clip(c, r, 0, &first);
    read_vertex_clip(c, r, 1, &prev);
    for (i = 2; i < len; i++) {
      if (read_vertex_clip(c, r, i, &cur) == TCM_GFX_OK)
        draw_triangle(c, &first, &prev, &cur, cur.color, st);
      prev = cur;
      st->verts++;
    }
  } else if (prim == TCM_GFX_PRIM_QUADS) {
    for (i = 0; i + 3 < len; i += 4) {
      gfx_out_vertex_t a, b, d, e;
      if (read_vertex_clip(c, r, i, &a) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 1, &b) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 2, &d) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 3, &e) == TCM_GFX_OK) {
        int drawn = 0;
        if ((c->polygon_mode_front != GL_FILL ||
             c->polygon_mode_back != GL_FILL) &&
            a.valid && b.valid && d.valid && e.valid) {
          gfx_out_vertex_t poly[4];
          int pm;
          poly[0] = a;
          poly[1] = b;
          poly[2] = d;
          poly[3] = e;
          pm = polygon_mode_select(c, poly, 4);
          if (pm == 0) {
            drawn = 1;
          } else if (pm != GL_FILL) {
            polygon_mode_draw_outline(c, poly, 4, (uint32_t)pm, e.color, st);
            drawn = 1;
          }
        }
        if (!drawn) {
          /* GL flat shading uses the last vertex of the original quad for
           * both split triangles, and clipping must not change it. */
          draw_triangle(c, &a, &b, &d, e.color, st);
          draw_triangle(c, &a, &d, &e, e.color, st);
        }
      }
      st->verts += 4;
    }
  } else if (prim == TCM_GFX_PRIM_QUAD_STRIP) {
    for (i = 0; i + 3 < len; i += 2) {
      gfx_out_vertex_t a, b, d, e;
      if (read_vertex_clip(c, r, i, &a) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 1, &b) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 2, &d) == TCM_GFX_OK &&
          read_vertex_clip(c, r, i + 3, &e) == TCM_GFX_OK) {
        int drawn = 0;
        if ((c->polygon_mode_front != GL_FILL ||
             c->polygon_mode_back != GL_FILL) &&
            a.valid && b.valid && d.valid && e.valid) {
          gfx_out_vertex_t poly[4];
          int pm;
          poly[0] = a;
          poly[1] = b;
          poly[2] = e;
          poly[3] = d;
          pm = polygon_mode_select(c, poly, 4);
          if (pm == 0) {
            drawn = 1;
          } else if (pm != GL_FILL) {
            polygon_mode_draw_outline(c, poly, 4, (uint32_t)pm, e.color, st);
            drawn = 1;
          }
        }
        if (!drawn) {
          draw_triangle(c, &a, &b, &d, e.color, st);
          draw_triangle(c, &b, &e, &d, e.color, st);
        }
      }
      st->verts += 2;
    }
  } else if (prim == TCM_GFX_PRIM_POLYGON) {
    gfx_out_vertex_t first, prev, cur;
    if (len < 3)
      return;
    if (len <= (uint32_t)GFX_CLIP_POLY_MAX &&
        (c->polygon_mode_front != GL_FILL ||
         c->polygon_mode_back != GL_FILL)) {
      gfx_out_vertex_t poly[GFX_CLIP_POLY_MAX];
      uint32_t k;
      int all_valid = 1;
      for (k = 0; k < len; k++) {
        if (read_vertex_clip(c, r, k, &poly[k]) != TCM_GFX_OK ||
            !poly[k].valid)
          all_valid = 0;
      }
      if (all_valid) {
        int pm = polygon_mode_select(c, poly, (int)len);
        if (pm != GL_FILL) {
          if (pm != 0)
            polygon_mode_draw_outline(c, poly, (int)len, (uint32_t)pm,
                                      poly[0].color, st);
          st->verts += len - 2;
          return;
        }
      }
    }
    /* GL flat shading takes the first polygon vertex as provoking colour. */
    if (read_vertex_clip(c, r, 0, &first) != TCM_GFX_OK)
      return;
    read_vertex_clip(c, r, 1, &prev);
    for (i = 2; i < len; i++) {
      if (read_vertex_clip(c, r, i, &cur) == TCM_GFX_OK)
        draw_triangle(c, &first, &prev, &cur, first.color, st);
      prev = cur;
      st->verts++;
    }
  }
}

static void draw_primitive(gfx_core_t *c, const gfx_vertex_reader_t *r,
                           uint32_t prim, gfx_stats_t *st) {
  switch (prim) {
  case TCM_GFX_PRIM_POINTS: draw_points(c, r, st); break;
  case TCM_GFX_PRIM_LINES: draw_lines(c, r, st); break;
  case TCM_GFX_PRIM_LINE_STRIP: draw_strip_lines(c, r, 0, st); break;
  case TCM_GFX_PRIM_LINE_LOOP: draw_strip_lines(c, r, 1, st); break;
  case TCM_GFX_PRIM_TRIANGLES:
  case TCM_GFX_PRIM_TRIANGLE_STRIP:
  case TCM_GFX_PRIM_TRIANGLE_FAN:
  case TCM_GFX_PRIM_QUADS:
  case TCM_GFX_PRIM_QUAD_STRIP:
  case TCM_GFX_PRIM_POLYGON:
    draw_triangle_prim(c, r, (int)prim, st);
    break;
  default:
    break;
  }
}

/* ── command dispatch ──────────────────────────────────────────────────── */

#define NEED(n)                                                               \
  do {                                                                        \
    if (off + (n) > words) {                                                  \
      err = TCM_GFX_E_OPCODE;                                                 \
      goto done;                                                              \
    }                                                                         \
  } while (0)

static void set_enable(gfx_core_t *c, uint32_t cap, int on) {
  switch (cap) {
  case GL_DEPTH_TEST: c->enable_depth = (uint32_t)on; break;
  case GL_BLEND: c->enable_blend = (uint32_t)on; break;
  case GL_ALPHA_TEST: c->enable_alpha = (uint32_t)on; break;
  case GL_CULL_FACE: c->enable_cull = (uint32_t)on; break;
  case GL_POLYGON_OFFSET_FILL: c->enable_polygon_offset = (uint32_t)on; break;
  case GL_SCISSOR_TEST: c->enable_scissor = (uint32_t)on; break;
  case GL_TEXTURE_2D:
  case GL_TEXTURE0:
    c->enable_tex_2d[0] = (uint32_t)on;
    c->enable_texture0 = c->enable_tex_2d[0] || c->enable_tex_1d[0];
    break;
  case GL_TEXTURE1:
    c->enable_tex_2d[1] = (uint32_t)on;
    c->enable_texture1 = c->enable_tex_2d[1] || c->enable_tex_1d[1];
    break;
  case GL_TEXTURE_1D:
    c->enable_tex_1d[0] = (uint32_t)on;
    c->enable_texture0 = c->enable_tex_2d[0] || c->enable_tex_1d[0];
    break;
  case GL_LIGHTING: c->enable_lighting = (uint32_t)on; break;
  case GL_COLOR_MATERIAL: c->enable_color_material = (uint32_t)on; break;
  case GL_FOG: c->enable_fog = (uint32_t)on; break;
  case GL_STENCIL_TEST: c->enable_stencil = (uint32_t)on; break;
  case GL_COLOR_LOGIC_OP: c->enable_logic = (uint32_t)on; break;
  case GL_LINE_STIPPLE: c->enable_line_stipple = (uint32_t)on; break;
  case GL_POLYGON_STIPPLE: c->enable_polygon_stipple = (uint32_t)on; break;
  default:
    if (cap >= GL_LIGHT0 && cap <= GL_LIGHT7) {
      c->enable_light[cap - GL_LIGHT0] = (uint32_t)on;
    } else if (cap >= GL_CLIP_PLANE0 && cap <= GL_CLIP_PLANE5) {
      uint32_t bit = 1u << (cap - GL_CLIP_PLANE0);
      if (on)
        c->clip_enable_mask |= bit;
      else
        c->clip_enable_mask &= ~bit;
    }
    break;
  }
}

static gfx_mat4_t *matrix_for_mode(gfx_core_t *c, uint32_t mode) {
  switch (mode) {
  case 1: return &c->proj;
  case 2: return &c->tex0;
  case 3: return &c->tex1;
  default: return &c->mv;
  }
}

int gfx_core_exec(gfx_core_t *c, const gfx_mem_t *cmd, uint32_t batch_off,
                  gfx_stats_t *stats) {
  uint32_t off, words, w, h, stride, format, i;
  const uint32_t *words_p;
  int err = TCM_GFX_OK;
  int first_op = 1;

  if (!c || !cmd || !cmd->base || !stats)
    return TCM_GFX_E_INVAL;
  memset(stats, 0, sizeof(*stats));
  c->target.last_exec_ok = 0;
#define GFX_EARLY_FAIL(e)                                                     \
  do {                                                                        \
    stats->error = (uint32_t)(e);                                             \
    stats->error_word = 0;                                                    \
    return (e);                                                               \
  } while (0)
  if (((uintptr_t)cmd->base & 3u) || (batch_off & 3u))
    GFX_EARLY_FAIL(TCM_GFX_E_INVAL);
  if ((uint64_t)batch_off + GFX_BH_WORDS_TOTAL * 4u > (uint64_t)cmd->size)
    GFX_EARLY_FAIL(TCM_GFX_E_RANGE);
  words_p = (const uint32_t *)((const uint8_t *)cmd->base + batch_off);
  off = 0;
  if (words_p[off + GFX_BH_MAGIC] != TCM_GFX_BATCH_MAGIC)
    GFX_EARLY_FAIL(TCM_GFX_E_MAGIC);
  words = words_p[off + GFX_BH_WORDS];
  if (words_p[off + GFX_BH_FLAGS] != 0)
    GFX_EARLY_FAIL(TCM_GFX_E_INVAL);
  if (words < GFX_BH_WORDS_TOTAL || words > TCM_GFX_MAX_BATCH_WORDS)
    GFX_EARLY_FAIL(TCM_GFX_E_OVERFLOW);
  if ((uint64_t)batch_off + (uint64_t)words * 4u > (uint64_t)cmd->size)
    GFX_EARLY_FAIL(TCM_GFX_E_RANGE);
  w = words_p[off + GFX_BH_WIDTH];
  h = words_p[off + GFX_BH_HEIGHT];
  stride = words_p[off + GFX_BH_STRIDE];
  format = words_p[off + GFX_BH_FORMAT];
  if (w == 0 || w > TCM_GFX_MAX_W || h == 0 || h > TCM_GFX_MAX_H)
    GFX_EARLY_FAIL(TCM_GFX_E_RANGE);
  if (format != 0)
    GFX_EARLY_FAIL(TCM_GFX_E_UNSUPPORTED);
  if (stride < w * 4u || stride > TCM_GFX_MAX_W * 4u || (stride & 3u))
    GFX_EARLY_FAIL(TCM_GFX_E_INVAL);

  err = target_ensure(c, w, h, stride, format);
  if (err != TCM_GFX_OK)
    GFX_EARLY_FAIL(err);
  c->target.last_exec_ok = 0;

  state_defaults(c);
  c->viewport_x = 0;
  c->viewport_y = 0;
  c->viewport_w = (int32_t)w << 16;
  c->viewport_h = (int32_t)h << 16;
  clip_set(c, (int32_t)words_p[off + GFX_BH_CLIP_X],
           (int32_t)words_p[off + GFX_BH_CLIP_Y],
           (int32_t)words_p[off + GFX_BH_CLIP_W],
           (int32_t)words_p[off + GFX_BH_CLIP_H]);

  off = GFX_BH_WORDS_TOTAL;
  while (off < words) {
    uint32_t op = words_p[off];
    if (first_op) {
      first_op = 0;
    }
    stats->ops++;
    switch (op) {
    case TCM_GFX_OP_END:
      off = words;
      break;

    case TCM_GFX_OP_CLEAR:
      NEED(2);
      cmd_clear(c, words_p[off + 1], stats);
      off += 2;
      break;

    case TCM_GFX_OP_MATRIX_MODE:
      NEED(2);
      c->matrix_mode = (int)words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_MATRIX_LOAD:
    case TCM_GFX_OP_MATRIX_MULT: {
      gfx_mat4_t *m;
      gfx_mat4_t tmp;
      NEED(18);
      m = matrix_for_mode(c, words_p[off + 1]);
      for (i = 0; i < 16; i++)
        tmp.m[i] = (int32_t)words_p[off + 2 + i];
      if (op == TCM_GFX_OP_MATRIX_LOAD)
        *m = tmp;
      else
        mat_mul(m, m, &tmp);
      if (m == &c->mv)
        c->normal_matrix_dirty = 1;
      off += 18;
      break;
    }

    case TCM_GFX_OP_MATRIX_PUSH: {
      gfx_mat4_t *m;
      NEED(2);
      m = matrix_for_mode(c, words_p[off + 1]);
      if (m == &c->mv && c->mv_sp < GFX_MATRIX_STACK)
        c->mv_stack[c->mv_sp++] = *m;
      else if (m == &c->proj && c->proj_sp < GFX_PROJ_STACK)
        c->proj_stack[c->proj_sp++] = *m;
      else if (m == &c->tex0 && c->tex0_sp < GFX_TEX_STACK)
        c->tex0_stack[c->tex0_sp++] = *m;
      else if (m == &c->tex1 && c->tex1_sp < GFX_TEX_STACK)
        c->tex1_stack[c->tex1_sp++] = *m;
      off += 2;
      break;
    }

    case TCM_GFX_OP_MATRIX_POP: {
      uint32_t mode;
      NEED(2);
      mode = words_p[off + 1];
      if (mode == 0 && c->mv_sp > 0) {
        c->mv = c->mv_stack[--c->mv_sp];
        c->normal_matrix_dirty = 1;
      } else if (mode == 1 && c->proj_sp > 0) {
        c->proj = c->proj_stack[--c->proj_sp];
      }
      else if (mode == 2 && c->tex0_sp > 0) c->tex0 = c->tex0_stack[--c->tex0_sp];
      else if (mode == 3 && c->tex1_sp > 0) c->tex1 = c->tex1_stack[--c->tex1_sp];
      off += 2;
      break;
    }

    case TCM_GFX_OP_VIEWPORT:
      NEED(5);
      c->viewport_x = (int32_t)words_p[off + 1];
      c->viewport_y = (int32_t)words_p[off + 2];
      c->viewport_w = (int32_t)words_p[off + 3];
      c->viewport_h = (int32_t)words_p[off + 4];
      off += 5;
      break;

    case TCM_GFX_OP_DEPTH_RANGE: {
      int32_t near_v, far_v;
      NEED(3);
      near_v = (int32_t)words_p[off + 1];
      far_v = (int32_t)words_p[off + 2];
      if (near_v < 0) near_v = 0;
      if (near_v > 65536) near_v = 65536;
      if (far_v < 0) far_v = 0;
      if (far_v > 65536) far_v = 65536;
      c->depth_near = near_v;
      c->depth_far = far_v;
      off += 3;
      break;
    }

    case TCM_GFX_OP_NORMAL_MATRIX:
      NEED(10);
      for (i = 0; i < 9; i++)
        c->normal_matrix.m[i] = (int32_t)words_p[off + 1 + i];
      c->normal_matrix_dirty = 0;
      off += 10;
      break;

    case TCM_GFX_OP_ENABLE:
      NEED(2);
      set_enable(c, words_p[off + 1], 1);
      off += 2;
      break;

    case TCM_GFX_OP_DISABLE:
      NEED(2);
      set_enable(c, words_p[off + 1], 0);
      off += 2;
      break;

    case TCM_GFX_OP_BLEND_FUNC:
      NEED(3);
      c->blend_src = words_p[off + 1];
      c->blend_dst = words_p[off + 2];
      off += 3;
      break;

    case TCM_GFX_OP_BLEND_EQUATION:
      NEED(2);
      c->blend_eq = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_DEPTH_FUNC:
      NEED(2);
      c->depth_func = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_DEPTH_MASK:
      NEED(2);
      c->depth_mask = words_p[off + 1] ? 1u : 0u;
      off += 2;
      break;

    case TCM_GFX_OP_ALPHA_FUNC:
      NEED(3);
      c->alpha_func = words_p[off + 1];
      c->alpha_ref = words_p[off + 2];
      off += 3;
      break;

    case TCM_GFX_OP_CULL_FACE:
      NEED(2);
      c->cull_face = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_FRONT_FACE:
      NEED(2);
      c->front_face = words_p[off + 1] ? GL_CW : GL_CCW;
      off += 2;
      break;

    case TCM_GFX_OP_SCISSOR: {
      int32_t sy, sh;
      NEED(5);
      sy = (int32_t)words_p[off + 2];
      sh = (int32_t)words_p[off + 4];
      c->scissor_x = (int32_t)words_p[off + 1];
      c->scissor_y = (int32_t)c->target.height - sy - sh;
      c->scissor_w = (int32_t)words_p[off + 3];
      c->scissor_h = sh;
      off += 5;
      break;
    }

    case TCM_GFX_OP_SHADE_MODEL:
      NEED(2);
      c->shade_model = words_p[off + 1] ? GL_SMOOTH : GL_FLAT;
      off += 2;
      break;

    case TCM_GFX_OP_COLOR_MASK:
      NEED(2);
      c->color_mask = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_POLYGON_MODE: {
      uint32_t face, mode;
      NEED(3);
      face = words_p[off + 1];
      mode = words_p[off + 2];
      if (mode == GL_POINT || mode == GL_LINE || mode == GL_FILL) {
        if (face == GL_FRONT || face == GL_FRONT_AND_BACK)
          c->polygon_mode_front = mode;
        if (face == GL_BACK || face == GL_FRONT_AND_BACK)
          c->polygon_mode_back = mode;
      }
      off += 3;
      break;
    }

    case TCM_GFX_OP_POLYGON_OFFSET:
      NEED(3);
      c->polygon_factor = (int32_t)words_p[off + 1];
      c->polygon_units = (int32_t)words_p[off + 2];
      off += 3;
      break;

    case TCM_GFX_OP_CLEAR_COLOR:
      NEED(2);
      c->clear_color = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_CLEAR_DEPTH: {
      uint32_t v;
      NEED(2);
      v = words_p[off + 1] & 0xFFFFu;
      /* 16-bit clear value scaled into the 24-bit depth buffer. */
      c->clear_depth = (v >= 0xFFFFu)
                           ? GFX_DEPTH_MAX
                           : (uint32_t)(((uint64_t)v * GFX_DEPTH_MAX +
                                         32767u) /
                                        65535u);
      off += 2;
      break;
    }

    case TCM_GFX_OP_CLEAR_DEPTH24: {
      uint32_t v;
      NEED(2);
      v = words_p[off + 1];
      c->clear_depth = v > GFX_DEPTH_MAX ? GFX_DEPTH_MAX : v;
      off += 2;
      break;
    }

    case TCM_GFX_OP_LINE_WIDTH:
      NEED(2);
      c->line_width = (int32_t)words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_POINT_SIZE:
      NEED(2);
      c->point_size = (int32_t)words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_FOG_MODE:
      NEED(2);
      c->fog_mode = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_FOG_COLOR:
      NEED(2);
      c->fog_color = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_FOG_RANGE:
      NEED(3);
      c->fog_start = (int32_t)words_p[off + 1];
      c->fog_end = (int32_t)words_p[off + 2];
      fog_magic_update(c);
      off += 3;
      break;

    case TCM_GFX_OP_FOG_DENSITY:
      NEED(2);
      c->fog_density = (int32_t)words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_CLIP_PLANE:
      NEED(6);
      if (words_p[off + 1] < GFX_MAX_CLIP_PLANES) {
        uint32_t p = words_p[off + 1];
        int k;
        for (k = 0; k < 4; k++)
          c->clip_planes[p][k] = (int32_t)words_p[off + 2 + k];
      }
      off += 6;
      break;

    case TCM_GFX_OP_STENCIL_FUNC:
      NEED(4);
      c->stencil_func = words_p[off + 1];
      c->stencil_ref = words_p[off + 2] & 0xFFu;
      c->stencil_value_mask = words_p[off + 3] & 0xFFu;
      off += 4;
      break;

    case TCM_GFX_OP_STENCIL_OP:
      NEED(4);
      c->stencil_sfail = words_p[off + 1];
      c->stencil_dpfail = words_p[off + 2];
      c->stencil_dppass = words_p[off + 3];
      off += 4;
      break;

    case TCM_GFX_OP_STENCIL_MASK:
      NEED(2);
      c->stencil_write_mask = words_p[off + 1] & 0xFFu;
      off += 2;
      break;

    case TCM_GFX_OP_CLEAR_STENCIL:
      NEED(2);
      c->clear_stencil = words_p[off + 1] & 0xFFu;
      off += 2;
      break;

    case TCM_GFX_OP_LOGIC_OP:
      NEED(2);
      c->logic_op = words_p[off + 1];
      off += 2;
      break;

    case TCM_GFX_OP_LINE_STIPPLE:
      NEED(3);
      c->line_stipple_factor = words_p[off + 1] ? words_p[off + 1] : 1u;
      c->line_stipple_pattern = words_p[off + 2] & 0xFFFFu;
      off += 3;
      break;

    case TCM_GFX_OP_POLYGON_STIPPLE: {
      uint32_t k;
      NEED(33);
      for (k = 0; k < 32u; k++) {
        uint32_t v = words_p[off + 1u + k];
        c->polygon_stipple[k * 4u + 0u] = (uint8_t)(v & 0xFFu);
        c->polygon_stipple[k * 4u + 1u] = (uint8_t)((v >> 8) & 0xFFu);
        c->polygon_stipple[k * 4u + 2u] = (uint8_t)((v >> 16) & 0xFFu);
        c->polygon_stipple[k * 4u + 3u] = (uint8_t)((v >> 24) & 0xFFu);
      }
      off += 33;
      break;
    }

    case TCM_GFX_OP_LIGHT: {
      uint32_t index, pname, count;
      NEED(4);
      index = words_p[off + 1];
      pname = words_p[off + 2];
      count = words_p[off + 3];
      if ((uint64_t)off + 4u + (uint64_t)count > words) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      if (index < 8 && count) {
        gfx_light_t *l = &c->lights[index];
        switch (pname) {
        case GL_POSITION:
          if (count >= 4) {
            l->position[0] = (int32_t)words_p[off + 4];
            l->position[1] = (int32_t)words_p[off + 5];
            l->position[2] = (int32_t)words_p[off + 6];
            l->position[3] = (int32_t)words_p[off + 7];
          }
          break;
        case GL_AMBIENT: l->ambient = words_p[off + 4]; break;
        case GL_DIFFUSE: l->diffuse = words_p[off + 4]; break;
        case GL_SPECULAR: l->specular = words_p[off + 4]; break;
        case GL_CONSTANT_ATTENUATION:
          l->constant_att = (int32_t)words_p[off + 4];
          l->att_dir = light_att_dir(l);
          break;
        case GL_LINEAR_ATTENUATION: l->linear_att = (int32_t)words_p[off + 4]; break;
        case GL_QUADRATIC_ATTENUATION: l->quadratic_att = (int32_t)words_p[off + 4]; break;
        default: break;
        }
      }
      off += 4u + count;
      break;
    }

    case TCM_GFX_OP_MATERIAL: {
      uint32_t pname, count;
      NEED(4);
      pname = words_p[off + 2];
      count = words_p[off + 3];
      if ((uint64_t)off + 4u + (uint64_t)count > words) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      if (count) {
        switch (pname) {
        case GL_AMBIENT: c->material.ambient = words_p[off + 4]; break;
        case GL_DIFFUSE: c->material.diffuse = words_p[off + 4]; break;
        case GL_SPECULAR: c->material.specular = words_p[off + 4]; break;
        case GL_EMISSION: c->material.emission = words_p[off + 4]; break;
        case GL_AMBIENT_AND_DIFFUSE:
          c->material.ambient = words_p[off + 4];
          c->material.diffuse = words_p[off + 4];
          break;
        case GL_SHININESS: c->material.shininess = (int32_t)words_p[off + 4]; break;
        default: break;
        }
      }
      off += 4u + count;
      break;
    }

    case TCM_GFX_OP_LIGHT_MODEL: {
      uint32_t pname, count;
      NEED(3);
      pname = words_p[off + 1];
      count = words_p[off + 2];
      if ((uint64_t)off + 3u + (uint64_t)count > words) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      if (count) {
        if (pname == GL_LIGHT_MODEL_AMBIENT)
          c->light_model_ambient = words_p[off + 3];
        else if (pname == GL_LIGHT_MODEL_TWO_SIDE)
          c->light_two_side = words_p[off + 3] ? 1u : 0u;
      }
      off += 3u + count;
      break;
    }

    case TCM_GFX_OP_COLOR_MATERIAL:
      NEED(3);
      c->color_material_face = words_p[off + 1];
      c->color_material_mode = words_p[off + 2];
      off += 3;
      break;

    case TCM_GFX_OP_TEXTURE_ENV: {
      uint32_t unit, pname, count, v0;
      NEED(4);
      unit = words_p[off + 1];
      pname = words_p[off + 2];
      count = words_p[off + 3];
      if ((uint64_t)off + 4u + (uint64_t)count > words || unit >= 2) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      v0 = count ? words_p[off + 4] : 0;
      {
        gfx_tex_env_t *e = &c->tex_env[unit];
        switch (pname) {
        case GL_TEXTURE_ENV_MODE: e->mode = v0; break;
        case GL_COMBINE_RGB: e->combine_rgb = v0; break;
        case GL_COMBINE_ALPHA: e->combine_alpha = v0; break;
        case GL_SOURCE0_RGB: e->source_rgb[0] = v0; break;
        case GL_SOURCE1_RGB: e->source_rgb[1] = v0; break;
        case GL_SOURCE2_RGB: e->source_rgb[2] = v0; break;
        case GL_SOURCE0_ALPHA: e->source_alpha[0] = v0; break;
        case GL_SOURCE1_ALPHA: e->source_alpha[1] = v0; break;
        case GL_SOURCE2_ALPHA: e->source_alpha[2] = v0; break;
        case GL_OPERAND0_RGB: e->operand_rgb[0] = v0; break;
        case GL_OPERAND1_RGB: e->operand_rgb[1] = v0; break;
        case GL_OPERAND2_RGB: e->operand_rgb[2] = v0; break;
        case GL_OPERAND0_ALPHA: e->operand_alpha[0] = v0; break;
        case GL_OPERAND1_ALPHA: e->operand_alpha[1] = v0; break;
        case GL_OPERAND2_ALPHA: e->operand_alpha[2] = v0; break;
        case GL_RGB_SCALE: e->rgb_scale = v0; break;
        case GL_ALPHA_SCALE: e->alpha_scale = v0; break;
        case GL_TEXTURE_ENV_COLOR: e->color = v0; break;
        default: break;
        }
      }
      off += 4u + count;
      break;
    }

    case TCM_GFX_OP_TEXTURE_BIND: {
      uint32_t raw;
      NEED(3);
      raw = words_p[off + 1];
      if ((raw & ~3u) == 0 && words_p[off + 2] < GFX_TEX_MAX) {
        uint32_t unit = raw & 1u;
        if (raw & 2u)
          c->bound_tex_1d[unit] = words_p[off + 2];
        else
          c->bound_tex[unit] = words_p[off + 2];
      }
      off += 3;
      break;
    }

    case TCM_GFX_OP_TEXTURE_ENABLE: {
      uint32_t raw;
      NEED(3);
      raw = words_p[off + 1];
      if ((raw & ~3u) == 0) {
        uint32_t unit = raw & 1u;
        int on = words_p[off + 2] != 0;
        if (raw & 2u)
          c->enable_tex_1d[unit] = (uint32_t)on;
        else
          c->enable_tex_2d[unit] = (uint32_t)on;
        if (unit == 0)
          c->enable_texture0 = c->enable_tex_2d[0] || c->enable_tex_1d[0];
        else
          c->enable_texture1 = c->enable_tex_2d[1] || c->enable_tex_1d[1];
      }
      off += 3;
      break;
    }

    case TCM_GFX_OP_TEXTURE_PARAM:
      NEED(4);
      if (words_p[off + 1] < GFX_TEX_MAX) {
        uint32_t id = words_p[off + 1];
        switch (words_p[off + 2]) {
        case GL_TEXTURE_WRAP_S: c->tex_wrap_s[id] = words_p[off + 3]; break;
        case GL_TEXTURE_WRAP_T: c->tex_wrap_t[id] = words_p[off + 3]; break;
        case GL_TEXTURE_MIN_FILTER: c->tex_min[id] = words_p[off + 3]; break;
        case GL_TEXTURE_MAG_FILTER: c->tex_mag[id] = words_p[off + 3]; break;
        case GL_TEXTURE_BASE_LEVEL:
          c->tex_base_level[id] = words_p[off + 3];
          break;
        case GL_TEXTURE_MAX_LEVEL: c->tex_max_level[id] = words_p[off + 3]; break;
        default: break;
        }
      }
      off += 4;
      break;

    case TCM_GFX_OP_TEXTURE_MATRIX: {
      uint32_t unit, op;
      gfx_mat4_t tmp;
      NEED(19);
      unit = words_p[off + 1];
      op = words_p[off + 2];
      for (i = 0; i < 16; i++)
        tmp.m[i] = (int32_t)words_p[off + 3 + i];
      if (unit < 2) {
        gfx_mat4_t *m = unit ? &c->tex1 : &c->tex0;
        if (op == 0)
          *m = tmp;
        else
          mat_mul(m, m, &tmp);
      }
      off += 19;
      break;
    }

    case TCM_GFX_OP_TEXGEN:
      /* TexGen is evaluated by the guest shim while packing vertices; the
       * core only validates the recorded command so display lists stay
       * self-contained. */
      NEED(8);
      off += 8;
      break;

    case TCM_GFX_OP_CURRENT:
      /* Shim-side current vertex attributes for display list replay; the
       * core consumes explicit per-vertex attributes only. */
      NEED(6);
      off += 6;
      break;

    case TCM_GFX_OP_CLIP_RAW:
      /* Display-list raw clip equation; rewritten to CLIP_PLANE with the
       * caller's modelview when glCallList replays. */
      NEED(6);
      off += 6;
      break;

    case TCM_GFX_OP_LIGHT_RAW:
      /* Display-list raw light position; rewritten to LIGHT at replay. */
      NEED(8);
      off += 8;
      break;

    case TCM_GFX_OP_DRAW_ARRAYS: {
      uint32_t prim, layout, count, vstride;
      gfx_vertex_reader_t r;
      NEED(4);
      prim = words_p[off + 1];
      layout = words_p[off + 2];
      count = words_p[off + 3];
      if (prim > TCM_GFX_PRIM_POLYGON || !layout_valid(layout, &vstride)) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      if (count > TCM_GFX_MAX_DRAW_VERTICES ||
          count > TCM_GFX_MAX_VERTICES) {
        err = TCM_GFX_E_OVERFLOW;
        goto done;
      }
      if (off + 4u + (size_t)count * vstride > words) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      r.w = words_p;
      r.vertex_base = off + 4u;
      r.layout = layout;
      r.stride_words = vstride;
      r.count = count;
      r.indices = NULL;
      r.index_count = 0;
      r.index_u16 = 0;
      draw_primitive(c, &r, prim, stats);
      off += 4u + (size_t)count * vstride;
      break;
    }

    case TCM_GFX_OP_DRAW_ELEMENTS: {
      uint32_t prim, layout, itype, icount, vcount, vstride;
      uint32_t idx_off, idx_words, k;
      gfx_vertex_reader_t r;
      NEED(6);
      prim = words_p[off + 1];
      layout = words_p[off + 2];
      itype = words_p[off + 3];
      icount = words_p[off + 4];
      vcount = words_p[off + 5];
      if (prim > TCM_GFX_PRIM_POLYGON || !layout_valid(layout, &vstride) ||
          (itype != 0 && itype != 1)) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      if (icount > TCM_GFX_MAX_DRAW_VERTICES ||
          vcount > TCM_GFX_MAX_VERTICES) {
        err = TCM_GFX_E_OVERFLOW;
        goto done;
      }
      idx_off = off + 6u;
      idx_words = (itype == 0) ? (icount + 1u) / 2u : icount;
      if ((size_t)idx_off + idx_words > words) {
        err = TCM_GFX_E_OPCODE;
        goto done;
      }
      {
        uint32_t vb = idx_off + idx_words;
        if ((size_t)vb + (size_t)vcount * vstride > words) {
          err = TCM_GFX_E_OPCODE;
          goto done;
        }
        r.w = words_p;
        r.vertex_base = vb;
        r.layout = layout;
        r.stride_words = vstride;
        r.count = vcount;
        r.indices = words_p + idx_off;
        r.index_count = icount;
        r.index_u16 = (itype == 0) ? 1u : 0u;
        for (k = 0; k < icount; k++) {
          if (reader_decode_index(r.indices, (int)r.index_u16, k) >= vcount) {
            err = TCM_GFX_E_RANGE;
            goto done;
          }
        }
        draw_primitive(c, &r, prim, stats);
      }
      off = idx_off + idx_words + (size_t)vcount * vstride;
      break;
    }

    case TCM_GFX_OP_FILL_RECT:
      NEED(6);
      cmd_fill_rect(c, (int)words_p[off + 1], (int)words_p[off + 2],
                    (int)words_p[off + 3], (int)words_p[off + 4],
                    words_p[off + 5], stats);
      off += 6;
      break;

    case TCM_GFX_OP_LINE:
      NEED(6);
      cmd_line(c, (int)words_p[off + 1], (int)words_p[off + 2],
               (int)words_p[off + 3], (int)words_p[off + 4],
               words_p[off + 5], stats);
      off += 6;
      break;

    case TCM_GFX_OP_BLIT: {
      uint64_t inline_words = 0;
      gfx_mem_t bmem = *cmd;
      NEED(10);
      bmem.base += batch_off;
      bmem.size -= batch_off;
      err = cmd_blit(c, &bmem, words_p[off + 1], words_p[off + 2],
                     words_p[off + 3], words_p[off + 4], words_p[off + 5],
                     (int)words_p[off + 6], (int)words_p[off + 7],
                     words_p[off + 8], words_p[off + 9], 0, 0, stats);
      if (err != TCM_GFX_OK)
        goto done;
      inline_words = gfx_blit_inline_words(
          words_p[off + 1], words_p[off + 5], words_p[off + 3],
          words_p[off + 4], off, 10u);
      if ((uint64_t)off + 10u + inline_words > words) {
        err = TCM_GFX_E_RANGE;
        goto done;
      }
      off += 10u + (uint32_t)inline_words;
      break;
    }

    case TCM_GFX_OP_BLIT_SCALED: {
      uint64_t inline_words = 0;
      gfx_mem_t bmem = *cmd;
      NEED(12);
      bmem.base += batch_off;
      bmem.size -= batch_off;
      err = cmd_blit(c, &bmem, words_p[off + 1], words_p[off + 2],
                     words_p[off + 3], words_p[off + 4], words_p[off + 5],
                     (int)words_p[off + 6], (int)words_p[off + 7],
                     words_p[off + 8], words_p[off + 9],
                     (int)words_p[off + 10], (int)words_p[off + 11], stats);
      if (err != TCM_GFX_OK)
        goto done;
      inline_words = gfx_blit_inline_words(
          words_p[off + 1], words_p[off + 5], words_p[off + 3],
          words_p[off + 4], off, 12u);
      if ((uint64_t)off + 12u + inline_words > words) {
        err = TCM_GFX_E_RANGE;
        goto done;
      }
      off += 12u + (uint32_t)inline_words;
      break;
    }

    case TCM_GFX_OP_BLIT_1BPP: {
      gfx_mem_t bmem = *cmd;
      NEED(9);
      bmem.base += batch_off;
      bmem.size -= batch_off;
      err = cmd_blit_1bpp(c, &bmem, words_p[off + 1], words_p[off + 2],
                          words_p[off + 3], words_p[off + 4],
                          (int)words_p[off + 5], (int)words_p[off + 6],
                          words_p[off + 7], words_p[off + 8], stats);
      if (err != TCM_GFX_OK)
        goto done;
      off += 9;
      break;
    }

    case TCM_GFX_OP_SET_CLIP:
      NEED(5);
      clip_set(c, (int32_t)words_p[off + 1], (int32_t)words_p[off + 2],
               (int32_t)words_p[off + 3], (int32_t)words_p[off + 4]);
      off += 5;
      break;

    default:
      err = TCM_GFX_E_OPCODE;
      goto done;
    }
    if (stats->pixels > TCM_GFX_MAX_PIXELS) {
      err = TCM_GFX_E_OVERFLOW;
      goto done;
    }
  }

done:
  stats->error = (uint32_t)err;
  stats->error_word = (uint32_t)off;
  c->target.last_exec_ok = (err == TCM_GFX_OK);
  return err;
}
