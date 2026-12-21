/*
 * gfx_core — pure fixed-function batch interpreter.
 *
 * The core owns only its private color/depth buffers; callers provide the
 * command memory and the present destination.  It has no component/board or
 * hardware knowledge.  Shared by guest, emulator and MOD.
 */
#ifndef TCM_GFX_CORE_H
#define TCM_GFX_CORE_H

#include <stdint.h>
#include <stddef.h>

#include <tcm_gfx.h>
#include "gfx_gl_enums.h"

typedef struct {
  const uint8_t *base;
  uint32_t size;
} gfx_mem_t;

/* BLIT/BLIT_SCALED RGBA8888 payloads are inline directly after the command
 * header.  Both the MMIO scanner and core exec use this single predicate so
 * command length validation cannot drift between the two. */
static inline uint64_t gfx_blit_inline_words(uint32_t src_off,
                                             uint32_t src_fmt,
                                             uint32_t src_w, uint32_t src_h,
                                             uint32_t off,
                                             uint32_t header_words) {
  if (src_fmt != TCM_GFX_FMT_RGBA8888)
    return 0;
  if ((uint64_t)src_off != ((uint64_t)off + header_words) * 4u)
    return 0;
  return (uint64_t)src_w * src_h;
}

#define GFX_MAX_MIP_LEVELS 12
/* Upper bounds for the square-brush approximation of GL_POINT_SIZE /
 * GL_LINE_WIDTH; wider requests are clamped (GL allows a MAX range clamp). */
#define GFX_MAX_POINT_SIZE 16
#define GFX_MAX_LINE_WIDTH 16

/* One mip level's pixel view.  `bytes` is the caller's buffer extent and must
 * cover stride * height; the core validates the whole chain once at install
 * time instead of trusting raw pointers inside the sampler. */
typedef struct {
  const uint8_t *data;
  uint16_t width, height;
  uint16_t stride; /* bytes per row */
  uint32_t bytes;  /* bytes available at data (>= stride * height) */
} gfx_tex_level_t;

typedef struct {
  uint8_t format;    /* TCM_GFX_FMT_RGBA8888/RGB888/RGB332 */
  uint8_t mip_count; /* 1 = base only; levels 0..mip_count-1 must be valid */
  gfx_tex_level_t levels[GFX_MAX_MIP_LEVELS];
} gfx_texture_t;

typedef struct {
  uint32_t ops, verts, pixels;
  uint32_t error;
  uint32_t error_word;
} gfx_stats_t;

#define GFX_MATRIX_STACK 32
#define GFX_PROJ_STACK 2
#define GFX_TEX_STACK 2
#define GFX_TEX_MAX TCM_GFX_MAX_TEXTURES
#define GFX_MAX_CLIP_PLANES 6
#define GFX_DEPTH_MAX 0xFFFFFFu /* 24-bit depth stored in uint32_t */

typedef struct {
  int32_t m[16]; /* column-major */
} gfx_mat4_t;

typedef struct {
  int32_t m[9]; /* column-major 3x3 */
} gfx_mat3_t;

typedef struct {
  uint32_t width, height, stride, format;
  uint32_t *color;
  uint32_t *depth; /* 24-bit depth stored in uint32_t (0..0xFFFFFF) */
  uint8_t *stencil;
  int have_target;
  int last_exec_ok;
} gfx_private_target_t;

/* Exact integer division by a per-draw constant:
 *   floor(n / d) = (n * m) >> s  for 0 <= n <= nmax
 * Precomputed with 128-bit arithmetic where available; falls back to `/` when
 * invalid (e.g. RV32 builds without __int128, or inputs beyond nmax). */
typedef struct {
  uint64_t m;
  uint64_t d;
  uint64_t nmax;
  uint32_t s;
  uint32_t valid;
} gfx_magic_t;

typedef struct {
  uint32_t mode;
  uint32_t combine_rgb, combine_alpha;
  uint32_t source_rgb[3], source_alpha[3];
  uint32_t operand_rgb[3], operand_alpha[3];
  uint32_t rgb_scale, alpha_scale; /* 16.16 */
  uint32_t color;                  /* 0xAARRGGBB */
} gfx_tex_env_t;

typedef struct {
  uint32_t enabled;
  int32_t position[4];             /* 16.16 */
  uint32_t ambient, diffuse, specular; /* 0xAARRGGBB */
  int32_t constant_att, linear_att, quadratic_att; /* 16.16 */
  int32_t att_dir; /* cached att for directional lights (dist == 0) */
} gfx_light_t;

typedef struct {
  uint32_t ambient, diffuse, specular, emission;
  int32_t shininess;               /* 16.16 */
} gfx_material_t;

typedef struct {
  gfx_private_target_t target;
  int32_t last_width, last_height, last_stride, last_format;

  gfx_texture_t textures[GFX_TEX_MAX];
  uint8_t texture_valid[GFX_TEX_MAX];
  uint32_t bound_tex[2];
  uint32_t bound_tex_1d[2];
  uint32_t tex_wrap_s[GFX_TEX_MAX];
  uint32_t tex_wrap_t[GFX_TEX_MAX];
  uint32_t tex_min[GFX_TEX_MAX];
  uint32_t tex_mag[GFX_TEX_MAX];
  uint32_t tex_base_level[GFX_TEX_MAX]; /* GL_TEXTURE_BASE_LEVEL */
  uint32_t tex_max_level[GFX_TEX_MAX];  /* GL_TEXTURE_MAX_LEVEL */
  gfx_tex_env_t tex_env[2];

  uint32_t enable_lighting, enable_color_material;
  uint32_t enable_light[8];
  gfx_light_t lights[8];
  uint32_t light_model_ambient;
  uint32_t light_two_side;
  gfx_material_t material;
  uint32_t color_material_mode;
  uint32_t color_material_face;

  uint32_t enable_fog;
  uint32_t fog_mode;
  uint32_t fog_color;
  int32_t fog_start, fog_end, fog_density;
  gfx_magic_t fog_lin_magic; /* exact divide by (fog_end - fog_start) */

  uint32_t clip_enable_mask;
  int32_t clip_planes[GFX_MAX_CLIP_PLANES][4]; /* eye-space equation */

  uint32_t enable_stencil;
  uint32_t stencil_func;
  uint32_t stencil_ref;
  uint32_t stencil_value_mask;
  uint32_t stencil_sfail, stencil_dpfail, stencil_dppass;
  uint32_t stencil_write_mask;
  uint32_t clear_stencil;

  int matrix_mode; /* 0 MV, 1 P, 2 TEX0, 3 TEX1 */
  gfx_mat4_t mv, proj, tex0, tex1;
  gfx_mat4_t mv_stack[GFX_MATRIX_STACK];
  gfx_mat4_t proj_stack[GFX_PROJ_STACK];
  gfx_mat4_t tex0_stack[GFX_TEX_STACK];
  gfx_mat4_t tex1_stack[GFX_TEX_STACK];
  int mv_sp, proj_sp, tex0_sp, tex1_sp;
  gfx_mat3_t normal_matrix;
  int normal_matrix_dirty; /* recompute from mv on next lit vertex */

  int32_t viewport_x, viewport_y, viewport_w, viewport_h;
  int32_t depth_near, depth_far;
  int32_t scissor_x, scissor_y, scissor_w, scissor_h;
  int32_t clip_x, clip_y, clip_w, clip_h;

  uint32_t enable_depth, enable_blend, enable_alpha, enable_cull;
  uint32_t enable_scissor, enable_texture0, enable_texture1;
  uint32_t enable_tex_2d[2], enable_tex_1d[2];
  uint32_t enable_polygon_offset;
  uint32_t blend_src, blend_dst, blend_eq;
  uint32_t depth_func, depth_mask;
  uint32_t alpha_func, alpha_ref;
  uint32_t cull_face, front_face;
  uint32_t shade_model;
  uint32_t color_mask;
  uint32_t clear_color, clear_depth;
  int32_t line_width, point_size;
  int32_t polygon_factor, polygon_units;
  uint32_t polygon_mode_front, polygon_mode_back; /* GL_FILL/LINE/POINT */
  uint32_t enable_logic;
  uint32_t logic_op;
  uint32_t enable_line_stipple;
  uint32_t line_stipple_factor;
  uint32_t line_stipple_pattern;
  uint32_t enable_polygon_stipple;
  uint8_t polygon_stipple[128];

  uint32_t current_color;
  int32_t current_normal[3];
  int32_t current_tex0[2], current_tex1[2];
} gfx_core_t;

int gfx_core_init(gfx_core_t *core);
void gfx_core_reset(gfx_core_t *core);
/* Validate a texture descriptor: format, contiguous mip dimensions (GL
 * max(1, base >> level) rule), row stride and buffer extent for every level
 * below mip_count.  Returns TCM_GFX_E_INVAL on any inconsistency. */
int gfx_texture_validate(const gfx_texture_t *tex);
int gfx_core_set_texture(gfx_core_t *core, uint32_t id,
                         const gfx_texture_t *tex);
int gfx_core_delete_texture(gfx_core_t *core, uint32_t id);
int gfx_core_exec(gfx_core_t *core, const gfx_mem_t *cmd, uint32_t batch_off,
                  gfx_stats_t *stats);
int gfx_core_present(gfx_core_t *core, void *dst, uint32_t dst_stride,
                     uint32_t dst_format);
/* Convert a core colour (0xAARRGGBB) to the guest framebuffer layout that
 * gfx_core_present writes (bytes R,G,B,A).  Exposed so a transport can freeze
 * a finished frame in core format and convert it at present time. */
uint32_t gfx_color_to_hw(uint32_t colour);
/* Row-wise conversion with the same byte layout as gfx_color_to_hw; the host
 * build uses SSE2/NEON when available.  `src` is byte-addressable and may be
 * unaligned; `dst` must be 4-byte aligned. */
void gfx_color_row_to_hw(uint32_t *dst, const void *src, uint32_t count);

/* batch header layout (16 words) */
enum {
  GFX_BH_MAGIC = 0,
  GFX_BH_WORDS = 1,
  GFX_BH_FLAGS = 2,
  GFX_BH_WIDTH = 3,
  GFX_BH_HEIGHT = 4,
  GFX_BH_STRIDE = 5,
  GFX_BH_FORMAT = 6,
  GFX_BH_CLIP_X = 7,
  GFX_BH_CLIP_Y = 8,
  GFX_BH_CLIP_W = 9,
  GFX_BH_CLIP_H = 10,
  GFX_BH_RESERVED = 11, /* 11..15 */
  GFX_BH_WORDS_TOTAL = 16
};

static inline int32_t gfx_mul16(int32_t a, int32_t b) {
  return (int32_t)(((int64_t)a * (int64_t)b + 0x8000) >> 16);
}

#endif /* TCM_GFX_CORE_H */
