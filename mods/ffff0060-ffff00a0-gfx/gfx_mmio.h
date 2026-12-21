/*
 * gfx aperture register layer.
 *
 * emulator and MOD each provide a gfx_transport_t; this file only parses the
 * 16-word aperture window and dispatches to the callbacks.  It performs no
 * rasterisation and owns no worker/ring state.
 */
#ifndef TCM_GFX_MMIO_H
#define TCM_GFX_MMIO_H

#include <stdbool.h>
#include <stdint.h>

#include "gfx.h"

typedef struct {
  int (*submit)(void *ctx, const gfx_mem_t *mem, uint32_t list_off,
                uint32_t flags, uint32_t *seq);
  int (*present)(void *ctx, uint32_t seq, const gfx_mem_t *mem,
                 uint32_t fb_off, uint32_t *completed);
  int (*wait)(void *ctx, uint32_t seq, uint32_t *completed);
  int (*get_stats)(void *ctx, uint32_t seq, gfx_stats_t *stats);
  int (*get_status)(void *ctx, uint32_t *busy, uint32_t *queue_depth);
  int (*upload)(void *ctx, const gfx_mem_t *mem, uint32_t tex_id,
                uint32_t src_off, uint32_t width, uint32_t height,
                uint32_t format);
  int (*tex_delete)(void *ctx, uint32_t tex_id);
  int (*reset)(void *ctx);
  /* Pure query: writes *value for `field`, or returns TCM_GFX_E_INVAL for an
   * unknown index.  Must not touch guest memory or submit work. */
  int (*caps)(void *ctx, uint32_t field, uint32_t *value);
  /* Optional: notified whenever the aperture memory window changes, so a
   * transport can reject a pending trailing-frame publish aimed at an old
   * base instead of writing stale host/guest memory. */
  void (*set_mem)(void *ctx, const gfx_mem_t *mem);
} gfx_transport_t;

typedef struct {
  const gfx_transport_t *tr;
  void *ctx;
  gfx_mem_t mem;
  uint32_t arg[4];
  uint32_t res[8];
  uint32_t last_seq; /* last successful SUBMIT; RES0 is writable by CTL_CAPS */
  uint32_t frame;
  const uint8_t *submit_base;
  int submit_base_set;
  int enabled;
} gfx_mmio_t;

void gfx_mmio_init(gfx_mmio_t *m, const gfx_transport_t *tr, void *ctx,
                   bool enabled);
void gfx_mmio_set_mem(gfx_mmio_t *m, gfx_mem_t mem);
void gfx_mmio_set_enabled(gfx_mmio_t *m, bool enabled);
uint32_t gfx_mmio_read(gfx_mmio_t *m, uint32_t addr);
void gfx_mmio_write(gfx_mmio_t *m, uint32_t addr, uint32_t value);

#endif /* TCM_GFX_MMIO_H */
