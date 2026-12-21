# TCRV gfx protocol constants — single source of truth.
#
# Included at the end of cmake/config.cmake, after semihost.cmake/mmiort.cmake.
# The generated guest/emulator/MOD header is core/include/tcm_gfx.h.in.
#
# This file intentionally contains no board/framebuffer addresses: gfx is a
# pure computation module and the client supplies the memory region and the
# present target.  See docs/design-docs/active/2026-12-14-gfx-*.md.

# ── Aperture ─────────────────────────────────────────────────────────────
set(TCM_MMIO_GFX_BASE "0xFFFF0060")
set(TCM_MMIO_GFX_END  "0xFFFF00A0")

math(EXPR TCM_MMIO_GFX_MAGIC  "${TCM_MMIO_GFX_BASE} + 0x00" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_CAPS   "${TCM_MMIO_GFX_BASE} + 0x04" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_STATUS "${TCM_MMIO_GFX_BASE} + 0x08" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_CMD    "${TCM_MMIO_GFX_BASE} + 0x0C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_ARG0   "${TCM_MMIO_GFX_BASE} + 0x10" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_ARG1   "${TCM_MMIO_GFX_BASE} + 0x14" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_ARG2   "${TCM_MMIO_GFX_BASE} + 0x18" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_ARG3   "${TCM_MMIO_GFX_BASE} + 0x1C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES0   "${TCM_MMIO_GFX_BASE} + 0x20" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES1   "${TCM_MMIO_GFX_BASE} + 0x24" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES2   "${TCM_MMIO_GFX_BASE} + 0x28" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES3   "${TCM_MMIO_GFX_BASE} + 0x2C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES4   "${TCM_MMIO_GFX_BASE} + 0x30" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES5   "${TCM_MMIO_GFX_BASE} + 0x34" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES6   "${TCM_MMIO_GFX_BASE} + 0x38" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_GFX_RES7   "${TCM_MMIO_GFX_BASE} + 0x3C" OUTPUT_FORMAT HEXADECIMAL)

# ── Identity / ABI ───────────────────────────────────────────────────────
set(TCM_GFX_MAGIC       "0x58464754") # 'TGFX' little-endian
set(TCM_GFX_ABI_VERSION "1")
set(TCM_GFX_BATCH_MAGIC "0x31424754") # 'TGB1' little-endian

# ── Capability bits (high byte is ABI version) ───────────────────────────
set(TCM_GFX_CAP_2D_FILL          "0x00000001")
set(TCM_GFX_CAP_LINE             "0x00000002")
set(TCM_GFX_CAP_BLIT32           "0x00000004")
set(TCM_GFX_CAP_BLIT1            "0x00000008")
set(TCM_GFX_CAP_TRIANGLES        "0x00000010")
set(TCM_GFX_CAP_DEPTH16          "0x00000020")
set(TCM_GFX_CAP_BLEND            "0x00000040")
set(TCM_GFX_CAP_ALPHA_TEST       "0x00000080")
set(TCM_GFX_CAP_TEXTURE2D        "0x00000100")
set(TCM_GFX_CAP_MULTITEX2        "0x00000200")
set(TCM_GFX_CAP_GL_COMBINE       "0x00000400")
set(TCM_GFX_CAP_LIGHTING         "0x00000800")
set(TCM_GFX_CAP_TEXTURE_MATRIX   "0x00001000")
set(TCM_GFX_CAP_SCISSOR          "0x00002000")
set(TCM_GFX_CAP_CULL             "0x00004000")
set(TCM_GFX_CAP_PRESENT          "0x00008000")
set(TCM_GFX_CAP_READ_PIXELS      "0x00010000")
set(TCM_GFX_CAP_FOG              "0x00020000")
set(TCM_GFX_CAP_MIPMAP           "0x00040000")
set(TCM_GFX_CAP_STENCIL          "0x00080000")
set(TCM_GFX_CAP_CLIP_PLANES      "0x00100000")
set(TCM_GFX_CAP_DRAW_ELEMENTS_U32 "0x00200000")
set(TCM_GFX_CAP_GL_COMBINE_DOT3  "0x00400000")
# Extended feature bits reported through TCM_GFX_CAPS_F_FEATURES.  The V1
# MMIO CAPS word has only 24 capability bits (high byte is ABI version), so
# newer pipeline capabilities live in this queried field instead.
set(TCM_GFX_CAP_EXT_POLYGON_MODE  "0x00000001")
set(TCM_GFX_CAP_EXT_LOGIC_OP      "0x00000002")
set(TCM_GFX_CAP_EXT_STIPPLE       "0x00000004")
set(TCM_GFX_CAP_EXT_TEXTURE1D     "0x00000008")
set(TCM_GFX_CAP_EXT_TEXGEN        "0x00000010")
set(TCM_GFX_CAP_EXT_PIXEL_PATH    "0x00000020")

# ── Error codes ──────────────────────────────────────────────────────────
set(TCM_GFX_OK          "0")
set(TCM_GFX_E_INVAL     "1")
set(TCM_GFX_E_RANGE     "2")
set(TCM_GFX_E_MAGIC     "3")
set(TCM_GFX_E_VERSION   "4")
set(TCM_GFX_E_OPCODE    "5")
set(TCM_GFX_E_OVERFLOW  "6")
set(TCM_GFX_E_BUSY      "7")
set(TCM_GFX_E_TIMEOUT   "8")
set(TCM_GFX_E_UNSUPPORTED "9")
set(TCM_GFX_E_NOMEM     "10")
set(TCM_GFX_E_STATE     "11")
set(TCM_GFX_E_INTERNAL  "12")

# ── Limits ───────────────────────────────────────────────────────────────
set(TCM_GFX_MAX_W              "1024")
set(TCM_GFX_MAX_H              "768")
set(TCM_GFX_MAX_DRAW_VERTICES  "1048576")
set(TCM_GFX_MAX_VERTICES       "1048576")
set(TCM_GFX_MAX_PIXELS         "33554432")
set(TCM_GFX_MAX_TEXTURES       "256")
set(TCM_GFX_MAX_TEX_DIM        "1024")
set(TCM_GFX_QUEUE_DEPTH        "2")

# Capacity knobs.  Guest and host must agree on BATCH_WORDS (it bounds the
# submitted command stream); TEX_CACHE is a host-side residency budget and
# FRAME_REFS a guest-side bookkeeping bound.
#
# NOTE: in this repository the gfx path runs only in the host emulator, where
# memory is not a scarce resource.  The defaults are therefore sized for
# desktop-class assets rather than for the game MOD:
#   4M words (16 MB) per batch  -> ~381k vertices / ~127k triangles per frame
#   256 MB texture residency
# A MOD port must lower both and re-derive them from its VRAM budget.
#
# These are repo-wide single-source values: the generated tcm_gfx.h is synced
# into the SHARED sysroot, so a per-build-directory override (-D) would leak
# into every other build tree.  Change them here, then rebuild guest AND
# emulator.  FORCE keeps a stale cache entry from silently winning.
set(TCM_GFX_MAX_BATCH_WORDS "4194304" CACHE STRING
    "Max 32-bit words in one submitted batch (guest and host must match)" FORCE)
set(TCM_GFX_MAX_TEX_CACHE "268435456" CACHE STRING
    "Host-side texture residency budget in bytes (0 = unlimited)" FORCE)
set(TCM_GFX_MAX_FRAME_REFS "256" CACHE STRING
    "Max resource references pinned by a single submitted frame" FORCE)

# ── CMD values ───────────────────────────────────────────────────────────
set(TCM_GFX_CTL_NOOP       "0")
set(TCM_GFX_CTL_SUBMIT     "2")
set(TCM_GFX_CTL_PRESENT    "3")
set(TCM_GFX_CTL_WAIT       "4")
set(TCM_GFX_CTL_UPLOAD     "5")
set(TCM_GFX_CTL_TEX_DELETE "6")
set(TCM_GFX_CTL_RESET      "7")
# CTL_CAPS: ARG0 = field index, RES0 = value, RES1 = 1 when the field is
# implemented (0 for unknown indices).  Pure read: no batch, no memory write.
set(TCM_GFX_CTL_CAPS       "8")

# ── CAPS query fields (see CTL_CAPS) ─────────────────────────────────────
set(TCM_GFX_CAPS_F_ABI_VERSION     "0")
set(TCM_GFX_CAPS_F_BATCH_WORDS     "1")
set(TCM_GFX_CAPS_F_FRAME_REFS      "2")
set(TCM_GFX_CAPS_F_TEX_CACHE_TOTAL "3")
set(TCM_GFX_CAPS_F_TEX_CACHE_USED  "4")
set(TCM_GFX_CAPS_F_QUEUE_DEPTH     "5")
set(TCM_GFX_CAPS_F_QUEUE_USED      "6")
set(TCM_GFX_CAPS_F_DROPPED_FRAMES  "7")
set(TCM_GFX_CAPS_F_PIPELINE_DEPTH  "8")
set(TCM_GFX_CAPS_F_MAX_TEXTURES    "9")
set(TCM_GFX_CAPS_F_TEX_CACHE_ACTIVE  "10")
set(TCM_GFX_CAPS_F_TEX_CACHE_RETIRED "11")
set(TCM_GFX_CAPS_F_FEATURES        "12")
set(TCM_GFX_CAPS_F_MAX            "13")

# ── Batch opcodes ────────────────────────────────────────────────────────
set(TCM_GFX_OP_END          "0x0000")
set(TCM_GFX_OP_CLEAR        "0x0001")
set(TCM_GFX_OP_MATRIX_MODE  "0x0010")
set(TCM_GFX_OP_MATRIX_LOAD  "0x0011")
set(TCM_GFX_OP_MATRIX_MULT  "0x0012")
set(TCM_GFX_OP_MATRIX_PUSH  "0x0013")
set(TCM_GFX_OP_MATRIX_POP   "0x0014")
set(TCM_GFX_OP_VIEWPORT     "0x0015")
set(TCM_GFX_OP_DEPTH_RANGE  "0x0016")
set(TCM_GFX_OP_NORMAL_MATRIX "0x0017")
set(TCM_GFX_OP_ENABLE       "0x0020")
set(TCM_GFX_OP_DISABLE      "0x0021")
set(TCM_GFX_OP_BLEND_FUNC   "0x0022")
set(TCM_GFX_OP_BLEND_EQUATION "0x0023")
set(TCM_GFX_OP_DEPTH_FUNC   "0x0024")
set(TCM_GFX_OP_DEPTH_MASK   "0x0025")
set(TCM_GFX_OP_ALPHA_FUNC   "0x0026")
set(TCM_GFX_OP_CULL_FACE    "0x0027")
set(TCM_GFX_OP_FRONT_FACE   "0x0028")
set(TCM_GFX_OP_SCISSOR      "0x0029")
set(TCM_GFX_OP_SHADE_MODEL  "0x002A")
set(TCM_GFX_OP_COLOR_MASK   "0x002B")
set(TCM_GFX_OP_POLYGON_MODE "0x002C")
set(TCM_GFX_OP_POLYGON_OFFSET "0x002D")
set(TCM_GFX_OP_CLEAR_COLOR  "0x002E")
set(TCM_GFX_OP_CLEAR_DEPTH  "0x002F")
set(TCM_GFX_OP_CLEAR_DEPTH24 "0x003E")
set(TCM_GFX_OP_LINE_WIDTH   "0x0030")
set(TCM_GFX_OP_POINT_SIZE   "0x0031")
set(TCM_GFX_OP_FOG_MODE     "0x0032")
set(TCM_GFX_OP_FOG_COLOR    "0x0033")
set(TCM_GFX_OP_FOG_RANGE    "0x0034")
set(TCM_GFX_OP_FOG_DENSITY  "0x0035")
set(TCM_GFX_OP_CLIP_PLANE   "0x0036")
set(TCM_GFX_OP_STENCIL_FUNC "0x0037")
set(TCM_GFX_OP_STENCIL_OP   "0x0038")
set(TCM_GFX_OP_STENCIL_MASK "0x0039")
set(TCM_GFX_OP_CLEAR_STENCIL "0x003A")
set(TCM_GFX_OP_LOGIC_OP     "0x003B")
set(TCM_GFX_OP_LINE_STIPPLE "0x003C")
set(TCM_GFX_OP_POLYGON_STIPPLE "0x003D")
set(TCM_GFX_OP_LIGHT        "0x0040")
set(TCM_GFX_OP_LIGHT_MODEL  "0x0041")
set(TCM_GFX_OP_MATERIAL     "0x0042")
set(TCM_GFX_OP_COLOR_MATERIAL "0x0043")
set(TCM_GFX_OP_TEXTURE_BIND "0x0050")
set(TCM_GFX_OP_TEXTURE_ENV  "0x0051")
set(TCM_GFX_OP_TEXTURE_PARAM "0x0052")
set(TCM_GFX_OP_TEXTURE_MATRIX "0x0053")
set(TCM_GFX_OP_TEXGEN       "0x0054")
set(TCM_GFX_OP_TEXTURE_ENABLE "0x0055")
set(TCM_GFX_OP_CURRENT      "0x0056")
set(TCM_GFX_OP_CLIP_RAW     "0x0057")
set(TCM_GFX_OP_LIGHT_RAW    "0x0058")
set(TCM_GFX_OP_DRAW_ARRAYS  "0x0080")
set(TCM_GFX_OP_DRAW_ELEMENTS "0x0081")
set(TCM_GFX_OP_FILL_RECT    "0x00A0")
set(TCM_GFX_OP_LINE         "0x00A1")
set(TCM_GFX_OP_BLIT         "0x00A2")
set(TCM_GFX_OP_BLIT_SCALED  "0x00A3")
set(TCM_GFX_OP_BLIT_1BPP    "0x00A4")
set(TCM_GFX_OP_SET_CLIP     "0x00A5")

# ── Primitives / layouts / formats ───────────────────────────────────────
set(TCM_GFX_PRIM_POINTS         "0")
set(TCM_GFX_PRIM_LINES          "1")
set(TCM_GFX_PRIM_LINE_STRIP     "2")
set(TCM_GFX_PRIM_LINE_LOOP      "3")
set(TCM_GFX_PRIM_TRIANGLES      "4")
set(TCM_GFX_PRIM_TRIANGLE_STRIP "5")
set(TCM_GFX_PRIM_TRIANGLE_FAN   "6")
set(TCM_GFX_PRIM_QUADS          "7")
set(TCM_GFX_PRIM_QUAD_STRIP     "8")
set(TCM_GFX_PRIM_POLYGON        "9")

set(TCM_GFX_LAYOUT_POS2   "0x0001")
set(TCM_GFX_LAYOUT_POS3   "0x0002")
set(TCM_GFX_LAYOUT_POS4   "0x0004")
set(TCM_GFX_LAYOUT_NORMAL3 "0x0008")
set(TCM_GFX_LAYOUT_COLOR4 "0x0010")
set(TCM_GFX_LAYOUT_TEX0_2 "0x0020")
set(TCM_GFX_LAYOUT_TEX1_2 "0x0040")
set(TCM_GFX_LAYOUT_FOG1   "0x0080")

set(TCM_GFX_FMT_RGBA8888 "0")
set(TCM_GFX_FMT_RGB888   "1")
set(TCM_GFX_FMT_RGB332   "2")
set(TCM_GFX_FMT_1BPP     "3")
