#include "gfx_mmio.h"

#include <string.h>

/* Explicit little-endian load: batches may start at any guest address and the
 * host can be either endianness, so never dereference a raw uint32_t pointer. */
static uint32_t rd32(const uint8_t *p) {
  uint8_t b[4];
  memcpy(b, p, sizeof(b));
  return (uint32_t)b[0] | ((uint32_t)b[1] << 8) |
         ((uint32_t)b[2] << 16) | ((uint32_t)b[3] << 24);
}

static uint32_t layout_stride(uint32_t layout) {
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

static int layout_ok(uint32_t layout, uint32_t *stride) {
  int pos = 0;
  if (layout & TCM_GFX_LAYOUT_POS2) pos++;
  if (layout & TCM_GFX_LAYOUT_POS3) pos++;
  if (layout & TCM_GFX_LAYOUT_POS4) pos++;
  if (pos != 1)
    return 0;
  *stride = layout_stride(layout);
  return *stride != 0;
}

/* Walk the batch and reject accelerated BLIT before the adapter copies it. */
static int scan_batch(const uint8_t *p, uint32_t words) {
  uint32_t off = 16;
  while (off < words) {
    uint32_t op = rd32(p + (size_t)off * 4u);
    uint64_t len = 0;
    switch (op) {
    case TCM_GFX_OP_END: return TCM_GFX_OK;
    case TCM_GFX_OP_CLEAR: len = 2; break;
    case TCM_GFX_OP_MATRIX_MODE: len = 2; break;
    case TCM_GFX_OP_MATRIX_LOAD:
    case TCM_GFX_OP_MATRIX_MULT: len = 18; break;
    case TCM_GFX_OP_MATRIX_PUSH:
    case TCM_GFX_OP_MATRIX_POP: len = 2; break;
    case TCM_GFX_OP_VIEWPORT:
    case TCM_GFX_OP_SCISSOR:
    case TCM_GFX_OP_SET_CLIP: len = 5; break;
    case TCM_GFX_OP_DEPTH_RANGE: len = 3; break;
    case TCM_GFX_OP_NORMAL_MATRIX: len = 10; break;
    case TCM_GFX_OP_ENABLE:
    case TCM_GFX_OP_DISABLE: len = 2; break;
    case TCM_GFX_OP_BLEND_FUNC: len = 3; break;
    case TCM_GFX_OP_BLEND_EQUATION: len = 2; break;
    case TCM_GFX_OP_DEPTH_FUNC: len = 2; break;
    case TCM_GFX_OP_DEPTH_MASK: len = 2; break;
    case TCM_GFX_OP_ALPHA_FUNC: len = 3; break;
    case TCM_GFX_OP_CULL_FACE: len = 2; break;
    case TCM_GFX_OP_FRONT_FACE: len = 2; break;
    case TCM_GFX_OP_SHADE_MODEL: len = 2; break;
    case TCM_GFX_OP_COLOR_MASK: len = 2; break;
    case TCM_GFX_OP_POLYGON_MODE: len = 3; break;
    case TCM_GFX_OP_POLYGON_OFFSET: len = 3; break;
    case TCM_GFX_OP_CLEAR_COLOR:
    case TCM_GFX_OP_CLEAR_DEPTH:
    case TCM_GFX_OP_CLEAR_DEPTH24: len = 2; break;
    case TCM_GFX_OP_LINE_WIDTH:
    case TCM_GFX_OP_POINT_SIZE:
    case TCM_GFX_OP_FOG_MODE:
    case TCM_GFX_OP_FOG_COLOR:
    case TCM_GFX_OP_FOG_DENSITY: len = 2; break;
    case TCM_GFX_OP_FOG_RANGE: len = 3; break;
    case TCM_GFX_OP_CLIP_PLANE: len = 6; break;
    case TCM_GFX_OP_STENCIL_FUNC:
    case TCM_GFX_OP_STENCIL_OP: len = 4; break;
    case TCM_GFX_OP_STENCIL_MASK:
    case TCM_GFX_OP_CLEAR_STENCIL:
    case TCM_GFX_OP_LOGIC_OP: len = 2; break;
    case TCM_GFX_OP_LINE_STIPPLE: len = 3; break;
    case TCM_GFX_OP_POLYGON_STIPPLE: len = 33; break;
    case TCM_GFX_OP_LIGHT:
    case TCM_GFX_OP_MATERIAL:
      if (off + 4 > words) return TCM_GFX_E_OPCODE;
      len = 4u + (uint64_t)rd32(p + (size_t)(off + 3) * 4u);
      break;
    case TCM_GFX_OP_LIGHT_MODEL:
      if (off + 3 > words) return TCM_GFX_E_OPCODE;
      len = 3u + (uint64_t)rd32(p + (size_t)(off + 2) * 4u);
      break;
    case TCM_GFX_OP_COLOR_MATERIAL: len = 3; break;
    case TCM_GFX_OP_TEXTURE_BIND: len = 3; break;
    case TCM_GFX_OP_TEXTURE_ENV:
      if (off + 4 > words) return TCM_GFX_E_OPCODE;
      len = 4u + (uint64_t)rd32(p + (size_t)(off + 3) * 4u);
      break;
    case TCM_GFX_OP_TEXTURE_PARAM: len = 4; break;
    case TCM_GFX_OP_TEXTURE_MATRIX: len = 19; break;
    case TCM_GFX_OP_TEXGEN: len = 8; break;
    case TCM_GFX_OP_TEXTURE_ENABLE: len = 3; break;
    case TCM_GFX_OP_CURRENT: len = 6; break;
    case TCM_GFX_OP_CLIP_RAW: len = 6; break;
    case TCM_GFX_OP_LIGHT_RAW: len = 8; break;
    case TCM_GFX_OP_DRAW_ARRAYS: {
      uint32_t prim, layout, count, stride;
      if (off + 4 > words) return TCM_GFX_E_OPCODE;
      prim = rd32(p + (size_t)(off + 1) * 4u);
      layout = rd32(p + (size_t)(off + 2) * 4u);
      count = rd32(p + (size_t)(off + 3) * 4u);
      if (prim > TCM_GFX_PRIM_POLYGON || !layout_ok(layout, &stride))
        return TCM_GFX_E_OPCODE;
      len = 4u + (uint64_t)count * stride;
      break;
    }
    case TCM_GFX_OP_DRAW_ELEMENTS: {
      uint32_t prim, layout, itype, icount, vcount, stride;
      uint64_t idx_words;
      if (off + 6 > words) return TCM_GFX_E_OPCODE;
      prim = rd32(p + (size_t)(off + 1) * 4u);
      layout = rd32(p + (size_t)(off + 2) * 4u);
      itype = rd32(p + (size_t)(off + 3) * 4u);
      icount = rd32(p + (size_t)(off + 4) * 4u);
      vcount = rd32(p + (size_t)(off + 5) * 4u);
      if (prim > TCM_GFX_PRIM_POLYGON || !layout_ok(layout, &stride) ||
          (itype != 0 && itype != 1))
        return TCM_GFX_E_OPCODE;
      idx_words = (itype == 0) ? ((uint64_t)icount + 1u) / 2u : icount;
      len = 6u + idx_words + (uint64_t)vcount * stride;
      break;
    }
    case TCM_GFX_OP_FILL_RECT:
    case TCM_GFX_OP_LINE: len = 6; break;
    case TCM_GFX_OP_BLIT:
      if (off + 10 > words) return TCM_GFX_E_OPCODE;
      len = 10;
      len += gfx_blit_inline_words(
          rd32(p + (size_t)(off + 1) * 4u),
          rd32(p + (size_t)(off + 5) * 4u),
          rd32(p + (size_t)(off + 3) * 4u),
          rd32(p + (size_t)(off + 4) * 4u), off, 10u);
      break;
    case TCM_GFX_OP_BLIT_SCALED:
      if (off + 12 > words) return TCM_GFX_E_OPCODE;
      len = 12;
      len += gfx_blit_inline_words(
          rd32(p + (size_t)(off + 1) * 4u),
          rd32(p + (size_t)(off + 5) * 4u),
          rd32(p + (size_t)(off + 3) * 4u),
          rd32(p + (size_t)(off + 4) * 4u), off, 12u);
      break;
    case TCM_GFX_OP_BLIT_1BPP: len = 9; break;
    default: return TCM_GFX_E_OPCODE;
    }
    if (len == 0 || (uint64_t)off + len > words)
      return TCM_GFX_E_OPCODE;
    off += (uint32_t)len;
  }
  return TCM_GFX_OK;
}

void gfx_mmio_init(gfx_mmio_t *m, const gfx_transport_t *tr, void *ctx,
                   bool enabled) {
  if (!m)
    return;
  memset(m, 0, sizeof(*m));
  m->tr = tr;
  m->ctx = ctx;
  m->enabled = enabled ? 1 : 0;
}

void gfx_mmio_set_mem(gfx_mmio_t *m, gfx_mem_t mem) {
  if (!m)
    return;
  /* A new base means the previously submitted batch no longer lives where the
   * transport recorded it, so drop the guard instead of failing every later
   * PRESENT/UPLOAD against a stale pointer. */
  if (m->mem.base != mem.base) {
    m->submit_base = NULL;
    m->submit_base_set = 0;
  }
  m->mem = mem;
  if (m->tr && m->tr->set_mem)
    m->tr->set_mem(m->ctx, &m->mem);
}

void gfx_mmio_set_enabled(gfx_mmio_t *m, bool enabled) {
  if (!m)
    return;
  m->enabled = enabled ? 1 : 0;
  if (!enabled)
    memset(m->res, 0, sizeof(m->res));
}

static void stats_read(gfx_mmio_t *m, uint32_t seq) {
  gfx_stats_t st;
  if (m->tr && m->tr->get_stats &&
      m->tr->get_stats(m->ctx, seq, &st) == TCM_GFX_OK) {
    m->res[3] = st.error_word;
    m->res[4] = st.ops;
    m->res[5] = st.verts;
    m->res[6] = st.pixels;
  } else {
    m->res[3] = 0;
    m->res[4] = 0;
    m->res[5] = 0;
    m->res[6] = 0;
  }
}

static uint32_t status_value(gfx_mmio_t *m) {
  uint32_t st = m->enabled ? 1u : 0u; /* READY */
  uint32_t busy = 0, depth = 0;
  if (m->enabled && m->tr && m->tr->get_status)
    (void)m->tr->get_status(m->ctx, &busy, &depth);
  if (busy)
    st |= 2u;
  if (m->res[2])
    st |= 4u;
  st |= (depth & 0xFu) << 4;
  st |= (m->res[2] & 0xFFu) << 8;
  return st;
}

uint32_t gfx_mmio_read(gfx_mmio_t *m, uint32_t addr) {
  uint32_t off;
  if (!m || !m->enabled || addr < TCM_MMIO_GFX_BASE ||
      addr >= TCM_MMIO_GFX_END || (addr & 3u))
    return 0;
  off = addr - TCM_MMIO_GFX_BASE;
  if (off == (TCM_MMIO_GFX_MAGIC - TCM_MMIO_GFX_BASE))
    return TCM_GFX_MAGIC;
  if (off == (TCM_MMIO_GFX_CAPS - TCM_MMIO_GFX_BASE))
    return ((uint32_t)TCM_GFX_ABI_VERSION << 24) | (uint32_t)TCM_GFX_CAPS_V1;
  if (off == (TCM_MMIO_GFX_STATUS - TCM_MMIO_GFX_BASE))
    return status_value(m);
  if (off >= (TCM_MMIO_GFX_RES0 - TCM_MMIO_GFX_BASE) &&
      off < (TCM_MMIO_GFX_RES0 - TCM_MMIO_GFX_BASE) + 32u)
    return m->res[(off - (TCM_MMIO_GFX_RES0 - TCM_MMIO_GFX_BASE)) / 4u];
  return 0;
}

static int cmd_submit(gfx_mmio_t *m, uint32_t list_off, uint32_t flags) {
  const uint8_t *p;
  uint32_t words, magic, width, height, stride, format;
  uint32_t seq = 0;
  int rc;
  /* Protocol: RES0 reports 0 until a SUBMIT succeeds.  CTL_CAPS also uses
   * RES0, so a stale value here must never be mistaken for a new sequence. */
  m->res[0] = 0;
  if (flags != 0)
    return TCM_GFX_E_INVAL;
  if (!m->mem.base)
    return TCM_GFX_E_INVAL;
  if ((list_off & 3u) || (uint64_t)list_off + 64u > (uint64_t)m->mem.size)
    return TCM_GFX_E_RANGE;
  p = m->mem.base + list_off;
  magic = rd32(p + 0);
  words = rd32(p + 4);
  if (magic != TCM_GFX_BATCH_MAGIC)
    return TCM_GFX_E_MAGIC;
  if (words < 16 || words > TCM_GFX_MAX_BATCH_WORDS)
    return TCM_GFX_E_OVERFLOW;
  if ((uint64_t)list_off + (uint64_t)words * 4u > m->mem.size)
    return TCM_GFX_E_RANGE;
  if (rd32(p + 8) != 0)
    return TCM_GFX_E_INVAL;
  width = rd32(p + 12);
  height = rd32(p + 16);
  stride = rd32(p + 20);
  format = rd32(p + 24);
  if (width == 0 || width > TCM_GFX_MAX_W || height == 0 ||
      height > TCM_GFX_MAX_H || format != 0 || stride < width * 4u ||
      stride > TCM_GFX_MAX_W * 4u || (stride & 3u))
    return TCM_GFX_E_INVAL;
  rc = scan_batch(p, words);
  if (rc != TCM_GFX_OK)
    return rc;
  if (!m->tr || !m->tr->submit)
    return TCM_GFX_E_UNSUPPORTED;
  rc = m->tr->submit(m->ctx, &m->mem, list_off, flags, &seq);
  if (rc != TCM_GFX_OK)
    return rc;
  m->res[0] = seq;
  m->last_seq = seq;
  /* Remember the aperture window this submission referred to: PRESENT/UPLOAD
   * must reject work if the guest swapped guest memory in between. */
  m->submit_base = m->mem.base;
  m->submit_base_set = 1;
  stats_read(m, seq);
  return TCM_GFX_OK;
}

static int cmd_present(gfx_mmio_t *m, uint32_t seq, uint32_t fb_off) {
  uint32_t completed = 0;
  int rc;
  if (seq == 0)
    seq = m->last_seq;
  if (seq == 0 || seq != m->last_seq)
    return TCM_GFX_E_INVAL;
  if (fb_off & 3u)
    return TCM_GFX_E_INVAL;
  if (!m->mem.base)
    return TCM_GFX_E_INVAL;
  if (m->submit_base_set && m->mem.base != m->submit_base)
    return TCM_GFX_E_STATE;
  if (!m->tr || !m->tr->present)
    return TCM_GFX_E_UNSUPPORTED;
  rc = m->tr->present(m->ctx, seq, &m->mem, fb_off, &completed);
  if (rc != TCM_GFX_OK)
    return rc;
  m->res[1] = completed;
  m->frame++;
  /* RES7 counts successful CTL_PRESENT commands since RESET/init, including
   * repeated presents that publish no new frame.  CTL_RESET clears it. */
  m->res[7] = m->frame;
  stats_read(m, 0);
  return TCM_GFX_OK;
}

static int cmd_wait(gfx_mmio_t *m, uint32_t seq) {
  uint32_t completed = 0;
  int rc;
  if (!m->tr || !m->tr->wait)
    return TCM_GFX_E_UNSUPPORTED;
  rc = m->tr->wait(m->ctx, seq, &completed);
  if (rc != TCM_GFX_OK)
    return rc;
  m->res[1] = completed;
  stats_read(m, seq);
  return TCM_GFX_OK;
}

static int cmd_upload(gfx_mmio_t *m, uint32_t tex_id, uint32_t src_off,
                      uint32_t wh, uint32_t format) {
  uint32_t w = wh & 0xFFFFu, h = wh >> 16;
  uint32_t fmt = format & 0xFFu;
  uint32_t bpp;
  int rc;
  if (tex_id >= TCM_GFX_MAX_TEXTURES || w == 0 || h == 0 ||
      w > TCM_GFX_MAX_TEX_DIM || h > TCM_GFX_MAX_TEX_DIM ||
      (format >> 8) >= GFX_MAX_MIP_LEVELS)
    return TCM_GFX_E_INVAL;
  if (fmt == TCM_GFX_FMT_RGBA8888) bpp = 4;
  else if (fmt == TCM_GFX_FMT_RGB888) bpp = 3;
  else if (fmt == TCM_GFX_FMT_RGB332) bpp = 1;
  else return TCM_GFX_E_INVAL;
  if (!m->mem.base)
    return TCM_GFX_E_INVAL;
  if ((uint64_t)src_off + (uint64_t)w * h * bpp > m->mem.size)
    return TCM_GFX_E_RANGE;
  if (m->submit_base_set && m->mem.base != m->submit_base)
    return TCM_GFX_E_STATE;
  if (!m->tr || !m->tr->upload)
    return TCM_GFX_E_UNSUPPORTED;
  rc = m->tr->upload(m->ctx, &m->mem, tex_id, src_off, w, h, format);
  return rc;
}

static int cmd_tex_delete(gfx_mmio_t *m, uint32_t tex_id) {
  if (tex_id >= TCM_GFX_MAX_TEXTURES)
    return TCM_GFX_E_INVAL;
  if (!m->tr || !m->tr->tex_delete)
    return TCM_GFX_E_UNSUPPORTED;
  return m->tr->tex_delete(m->ctx, tex_id);
}

static int cmd_reset(gfx_mmio_t *m) {
  int rc = TCM_GFX_OK;
  if (m->tr && m->tr->reset)
    rc = m->tr->reset(m->ctx);
  /* Transactional reset: when the transport did not reset (e.g. E_BUSY on
   * timeout) keep our view intact so both sides stay in the same state. */
  if (rc != TCM_GFX_OK)
    return rc;
  m->submit_base_set = 0;
  m->submit_base = NULL;
  m->last_seq = 0;
  memset(m->res, 0, sizeof(m->res));
  m->frame = 0;
  return rc;
}

/* Pure read of one capacity/counter field.  Unknown indices are reported as
 * "not implemented" (RES1 = 0) rather than as an error, so older guests can
 * probe newer firmware without special-casing the failure. */
static int cmd_caps(gfx_mmio_t *m, uint32_t field) {
  uint32_t value = 0;
  m->res[0] = 0;
  m->res[1] = 0;
  if (!m->tr || !m->tr->caps)
    return TCM_GFX_E_UNSUPPORTED;
  {
    int rc = m->tr->caps(m->ctx, field, &value);
    if (rc != TCM_GFX_OK)
      /* Unknown field is "not implemented" (RES1 stays 0); any other backend
       * failure must be reported rather than disguised as a zero capability. */
      return rc == TCM_GFX_E_INVAL ? TCM_GFX_OK : rc;
  }
  m->res[0] = value;
  m->res[1] = 1;
  return TCM_GFX_OK;
}

void gfx_mmio_write(gfx_mmio_t *m, uint32_t addr, uint32_t value) {
  uint32_t off;
  int rc = TCM_GFX_OK;
  if (!m || !m->enabled || addr < TCM_MMIO_GFX_BASE ||
      addr >= TCM_MMIO_GFX_END || (addr & 3u))
    return;
  off = addr - TCM_MMIO_GFX_BASE;
  switch (off) {
  case (TCM_MMIO_GFX_ARG0 - TCM_MMIO_GFX_BASE):
    m->arg[0] = value;
    return;
  case (TCM_MMIO_GFX_ARG1 - TCM_MMIO_GFX_BASE):
    m->arg[1] = value;
    return;
  case (TCM_MMIO_GFX_ARG2 - TCM_MMIO_GFX_BASE):
    m->arg[2] = value;
    return;
  case (TCM_MMIO_GFX_ARG3 - TCM_MMIO_GFX_BASE):
    m->arg[3] = value;
    return;
  case (TCM_MMIO_GFX_CMD - TCM_MMIO_GFX_BASE):
    break;
  default:
    return;
  }
  switch (value) {
  case TCM_GFX_CTL_NOOP:
    break;
  case TCM_GFX_CTL_SUBMIT:
    rc = cmd_submit(m, m->arg[0], m->arg[1]);
    break;
  case TCM_GFX_CTL_PRESENT:
    rc = cmd_present(m, m->arg[0], m->arg[1]);
    break;
  case TCM_GFX_CTL_WAIT:
    rc = cmd_wait(m, m->arg[0]);
    break;
  case TCM_GFX_CTL_UPLOAD:
    rc = cmd_upload(m, m->arg[0], m->arg[1], m->arg[2], m->arg[3]);
    break;
  case TCM_GFX_CTL_TEX_DELETE:
    rc = cmd_tex_delete(m, m->arg[0]);
    break;
  case TCM_GFX_CTL_RESET:
    rc = cmd_reset(m);
    break;
  case TCM_GFX_CTL_CAPS:
    rc = cmd_caps(m, m->arg[0]);
    break;
  default:
    rc = TCM_GFX_E_INVAL;
    break;
  }
  m->res[2] = (uint32_t)rc;
  if (rc != TCM_GFX_OK) {
    m->res[3] = 0;
    m->res[4] = 0;
    m->res[5] = 0;
    m->res[6] = 0;
  }
}
