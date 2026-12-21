/* gfx_mod.cc - tc-compiler gfx mod shell (local; not vendored).
 * Wires the vendored tcmips-devkit gfx core to the mod engine, matching
 * emulator/gfx/gfx_emu.c (S2/S3): two slots + worker thread, SUBMIT copies the
 * batch and returns seq, textures versioned per frame with deferred release,
 * 1-frame pipeline (PRESENT(N) settles N-1, WAIT drains), CTL_CAPS query, and
 * a lock-free atomic STATUS read path.
 * Host differences: set the component window before each write and keep the
 * read path pure (no set_mem); log via engine->log (rate-limited); read
 * [mods] mods_gfx / mods_gfx_tex_cache_mb / mods_gfx_queue once; return NULL on
 * init failure so the engine skips this mod.
 * Bounded blocking in callbacks (PRESENT/WAIT/UPLOAD/RESET, kWaitMs) is a
 * deliberate exception. */
#include "mods_abi.h"

extern "C" {
#include "gfx.h"
#include "gfx_mmio.h"
#include "tcm_gfx.h"
}

#include "gfx_platform.h"

#include <atomic>
#include <cctype>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace {

constexpr std::uint32_t kSlotsMax = 2;
constexpr std::uint32_t kDefaultQueue = 2;
/* MOD wait budget (100 ms; emulator uses 5 s). */
constexpr std::uint32_t kWaitMs = 100;

const TcModsEngine *g_engine = nullptr;
int g_enabled = 1;
int g_async = 0;
std::uint32_t g_queue_depth = kDefaultQueue;
std::uint32_t g_tex_cache_budget =
    static_cast<std::uint32_t>(TCM_GFX_MAX_TEX_CACHE);

gfx_core_t g_core;
gfx_mmio_t g_mmio;

gfx_thread_t g_worker;
gfx_mutex_t g_lock;
gfx_cond_t g_work_cv;
gfx_cond_t g_done_cv;
int g_stop;

typedef struct {
  std::uint32_t width, height, stride, format;
} gfx_geometry_t;

typedef struct {
  std::uint8_t *data;
  std::uint32_t seq;
  std::uint32_t prev_seq; /* sequence whose frame this one settles on PRESENT */
  std::uint32_t words;
  std::uint32_t width, height, stride, format;
  gfx_stats_t stats;
  int rc;
  gfx_texture_t snap[TCM_GFX_MAX_TEXTURES];
  std::uint8_t *stage;
  std::uint32_t stage_bytes;
} gfx_slot_t;

gfx_slot_t g_slots[kSlotsMax];
std::atomic<std::uint32_t> g_submit_seq{0};
std::atomic<std::uint32_t> g_complete_seq{0};
std::atomic<std::uint32_t> g_worker_seq{0};
std::atomic<std::uint32_t> g_present_seq{0};
gfx_geometry_t g_complete_geometry;
gfx_stats_t g_complete_stats;

gfx_mem_t g_fb_mem;
std::uint32_t g_fb_off;
int g_fb_valid;
/* Current MMIO memory window, kept in sync by gfx_mmio_set_mem. */
gfx_mem_t g_active_mem;

std::uint8_t *g_tex_mem[TCM_GFX_MAX_TEXTURES][GFX_MAX_MIP_LEVELS];
gfx_texture_t g_tex_desc[TCM_GFX_MAX_TEXTURES];
std::uint32_t g_tex_bytes[TCM_GFX_MAX_TEXTURES][GFX_MAX_MIP_LEVELS];
std::atomic<std::uint32_t> g_tex_cache_used{0};
std::atomic<std::uint32_t> g_dropped_frames{0};
/* Earliest submitted sequence whose frame failed on host resources (E_NOMEM).
 * New submits are backpressured with E_NOMEM until the guest settles/drains
 * that sequence through PRESENT or WAIT. */
std::uint32_t g_nomem_seq;

typedef struct {
  std::uint8_t *data;
  std::uint32_t bytes;
  std::uint32_t last_use_seq; /* frame sequence after which the data is free */
} retired_t;

retired_t *g_retired = nullptr;
std::uint32_t g_retired_len = 0;
std::uint32_t g_retired_cap = 0;
/* Bytes parked in g_retired (not yet released); counted by the cache budget. */
std::uint64_t g_retired_bytes = 0;

#define TEX_POISON_BYTE 0x55u
int g_tex_poison = -1; /* -1 = not resolved yet */

int tex_poison_enabled(void) {
  if (g_tex_poison < 0) {
    const char *v = std::getenv("TCRV_GFX_TEX_POISON");
    g_tex_poison = (v && v[0] && v[0] != '0') ? 1 : 0;
  }
  return g_tex_poison;
}

void release_pixels(std::uint8_t *buf, std::uint32_t bytes) {
  if (!buf)
    return;
  if (tex_poison_enabled() && bytes)
    std::memset(buf, TEX_POISON_BYTE, bytes);
  std::free(buf);
}

std::uint32_t rd32(const std::uint8_t *p) {
  std::uint8_t b[4];
  std::memcpy(b, p, sizeof(b));
  return static_cast<std::uint32_t>(b[0]) |
         (static_cast<std::uint32_t>(b[1]) << 8) |
         (static_cast<std::uint32_t>(b[2]) << 16) |
         (static_cast<std::uint32_t>(b[3]) << 24);
}

std::uint32_t tex_bpp(std::uint32_t format) {
  switch (format) {
  case TCM_GFX_FMT_RGBA8888:
    return 4;
  case TCM_GFX_FMT_RGB888:
    return 3;
  case TCM_GFX_FMT_RGB332:
    return 1;
  default:
    return 0;
  }
}

/* GL mip dimensions clamp to 1 (max(1, base >> level)). */
std::uint32_t mip_dim(std::uint32_t base, std::uint32_t level) {
  std::uint32_t d = base >> level;
  return d ? d : 1u;
}

/* Wire sequence numbers wrap; 0 is reserved as "no frame" and 1 is skipped on
 * wrap so consecutive sequences stay on alternating slots. */
std::uint32_t seq_next(std::uint32_t s) {
  std::uint32_t n = s + 1u;
  if (n <= 1u)
    n = 2u;
  return n;
}

int seq_after(std::uint32_t a, std::uint32_t b) {
  return static_cast<std::int32_t>(a - b) > 0;
}

/* Number of issued sequence steps from `older` to `newer` (0 .. small). */
std::uint32_t seq_span(std::uint32_t newer, std::uint32_t older) {
  std::uint32_t d;
  if (older == 0)
    return newer ? 1u : 0u;
  d = newer - older;
  if (newer < older)
    d -= 2u;
  return d;
}

gfx_slot_t *slot_for(std::uint32_t seq) {
  return &g_slots[seq % (g_queue_depth ? g_queue_depth : 1u)];
}

/* ── frame pipeline: freeze on completion, publish on PRESENT ───────────── */

std::uint8_t *slot_stage(gfx_slot_t *s, std::uint32_t bytes) {
  std::uint8_t *grown;
  if (bytes == 0 ||
      bytes > static_cast<std::uint32_t>(TCM_GFX_MAX_W) * 4u * TCM_GFX_MAX_H)
    return nullptr;
  if (s->stage && s->stage_bytes >= bytes)
    return s->stage;
  grown = static_cast<std::uint8_t *>(std::realloc(s->stage, bytes));
  if (!grown)
    return nullptr;
  s->stage = grown;
  s->stage_bytes = bytes;
  return grown;
}

int publish_frame_locked(std::uint32_t frame_seq, const gfx_mem_t *mem,
                         std::uint32_t fb_off) {
  gfx_slot_t *s;
  std::uint64_t end;
  if (!mem || !mem->base)
    return TCM_GFX_E_INVAL;
  if (fb_off & 3u)
    return TCM_GFX_E_INVAL;
  if (frame_seq == 0 ||
      seq_after(frame_seq, g_complete_seq.load(std::memory_order_relaxed)) ||
      !seq_after(frame_seq, g_present_seq.load(std::memory_order_relaxed)))
    return TCM_GFX_OK; /* nothing newer to settle */
  s = slot_for(frame_seq);
  /* Settling/draining any frame at or after the failed sequence acknowledges
   * the host OOM backpressure and lets new submissions proceed. */
  if (g_nomem_seq != 0 && !seq_after(g_nomem_seq, frame_seq))
    g_nomem_seq = 0;
  /* A settled frame always advances present_seq, including frames that could
   * not be displayed, so one bad frame cannot wedge the queue. */
  if (s->seq != frame_seq) {
    g_present_seq.store(frame_seq, std::memory_order_relaxed);
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    return TCM_GFX_E_STATE;
  }
  if (s->stats.error != TCM_GFX_OK) {
    g_present_seq.store(frame_seq, std::memory_order_relaxed);
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    return static_cast<int>(s->stats.error);
  }
  if (!s->stage ||
      s->stage_bytes < static_cast<std::uint64_t>(s->stride) * s->height) {
    g_present_seq.store(frame_seq, std::memory_order_relaxed);
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    return TCM_GFX_E_STATE;
  }
  end = static_cast<std::uint64_t>(fb_off) +
        static_cast<std::uint64_t>(s->stride) * s->height;
  if (end > mem->size) {
    g_present_seq.store(frame_seq, std::memory_order_relaxed);
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    return TCM_GFX_E_RANGE;
  }
  {
    std::uint8_t *dst = reinterpret_cast<std::uint8_t *>(
                            const_cast<std::uint8_t *>(mem->base)) +
                        fb_off;
    std::uint32_t y;
    for (y = 0; y < s->height; y++) {
      const std::uint32_t *src = reinterpret_cast<const std::uint32_t *>(
          s->stage + static_cast<std::size_t>(y) * s->stride);
      std::uint32_t *out = reinterpret_cast<std::uint32_t *>(
          dst + static_cast<std::size_t>(y) * s->stride);
      gfx_color_row_to_hw(out, src, s->width);
    }
  }
  g_present_seq.store(frame_seq, std::memory_order_relaxed);
  return TCM_GFX_OK;
}

/* ── texture versions: apply / retire / drain ───────────────────────────── */

void drain_retired_locked(void) {
  std::uint32_t i;
  for (i = 0; i < g_retired_len; i++)
    release_pixels(g_retired[i].data, g_retired[i].bytes);
  g_retired_len = 0;
  g_retired_bytes = 0;
}

/* Free retired buffers whose last referencing frame has completed. */
void release_retired_locked(std::uint32_t done_seq) {
  std::uint32_t i, out = 0;
  for (i = 0; i < g_retired_len; i++) {
    retired_t r = g_retired[i];
    if (!seq_after(r.last_use_seq, done_seq)) {
      release_pixels(r.data, r.bytes);
      if (g_retired_bytes >= r.bytes)
        g_retired_bytes -= r.bytes;
      else
        g_retired_bytes = 0;
    } else {
      g_retired[out++] = r;
    }
  }
  g_retired_len = out;
}

int frame_in_flight_locked(void) {
  return g_async && (g_worker_seq.load(std::memory_order_relaxed) !=
                     g_submit_seq.load(std::memory_order_relaxed));
}

/* Release pixels the guest just replaced or deleted.  Callers must have
 * reserved table capacity with reserve_retired_locked() first. */
void retire_locked(std::uint8_t *buf, std::uint32_t bytes) {
  if (!buf)
    return;
  if (!frame_in_flight_locked()) {
    release_pixels(buf, bytes);
    return;
  }
  if (g_retired_len >= g_retired_cap)
    return;
  g_retired[g_retired_len].data = buf;
  g_retired[g_retired_len].bytes = bytes;
  g_retired[g_retired_len].last_use_seq =
      g_submit_seq.load(std::memory_order_relaxed);
  g_retired_bytes += bytes;
  g_retired_len++;
}

/* Install one frame's texture table into the core.  Installation is
 * transactional: an invalid descriptor removes the core's stale entry and the
 * first error is returned so the frame can report it. */
int apply_textures(const gfx_texture_t *snap) {
  std::uint32_t id;
  int err = TCM_GFX_OK;
  for (id = 0; id < TCM_GFX_MAX_TEXTURES; id++) {
    if (snap[id].mip_count != 0 || snap[id].levels[0].data) {
      int rc = gfx_core_set_texture(&g_core, id, &snap[id]);
      if (rc != TCM_GFX_OK) {
        (void)gfx_core_delete_texture(&g_core, id);
        if (err == TCM_GFX_OK)
          err = rc;
      }
    } else if (g_core.texture_valid[id]) {
      (void)gfx_core_delete_texture(&g_core, id);
    }
  }
  return err;
}

bool wait_until_locked(std::uint32_t target, std::uint32_t timeout_ms) {
  std::uint64_t deadline;
  if (!seq_after(target, g_complete_seq.load(std::memory_order_relaxed)))
    return true;
  deadline = gfx_platform_now_ns() +
             static_cast<std::uint64_t>(timeout_ms) * 1000000ull;
  for (;;) {
    std::uint64_t now;
    std::uint32_t remain_ms;
    if (!seq_after(target, g_complete_seq.load(std::memory_order_relaxed)))
      return true;
    now = gfx_platform_now_ns();
    if (now >= deadline)
      return false;
    remain_ms = static_cast<std::uint32_t>((deadline - now) / 1000000ull);
    if (remain_ms == 0)
      remain_ms = 1;
    gfx_cond_timedwait(&g_done_cv, &g_lock, remain_ms);
  }
}

/* Reserve retired-list capacity before changing texture ownership.  If
 * allocation fails, wait for the worker to drain and release synchronously. */
bool reserve_retired_locked(std::uint32_t count) {
  std::uint64_t required = static_cast<std::uint64_t>(g_retired_len) + count;
  retired_t *grown;
  std::uint32_t cap;
  if (!frame_in_flight_locked() || count == 0)
    return true;
  if (required <= g_retired_cap)
    return true;
  if (required <= UINT32_MAX) {
    cap = g_retired_cap ? g_retired_cap : 64u;
    while (cap < required) {
      std::uint64_t next = static_cast<std::uint64_t>(cap) * 2u;
      if (next > UINT32_MAX)
        next = required;
      cap = static_cast<std::uint32_t>(next);
    }
    grown = static_cast<retired_t *>(std::realloc(
        g_retired, static_cast<std::size_t>(cap) * sizeof(*grown)));
    if (grown) {
      g_retired = grown;
      g_retired_cap = cap;
      return true;
    }
  }
  for (;;) {
    std::uint32_t target = g_submit_seq.load(std::memory_order_relaxed);
    if (!wait_until_locked(target, kWaitMs))
      return false;
    if (!frame_in_flight_locked()) {
      drain_retired_locked();
      return true;
    }
  }
}

void gfx_worker(void *arg) {
  (void)arg;
  gfx_mutex_lock(&g_lock);
  for (;;) {
    gfx_slot_t *s;
    gfx_mem_t mem;
    gfx_stats_t stats;
    std::uint32_t seq;
    int rc, apply_err;

    while (!g_stop && g_worker_seq.load(std::memory_order_relaxed) ==
                          g_submit_seq.load(std::memory_order_relaxed))
      gfx_cond_wait(&g_work_cv, &g_lock);
    if (g_stop)
      break;

    seq = seq_next(g_worker_seq.load(std::memory_order_relaxed));
    s = slot_for(seq);
    apply_err = apply_textures(s->snap);
    mem.base = s->data;
    mem.size = s->words * 4u;
    gfx_mutex_unlock(&g_lock);

    std::memset(&stats, 0, sizeof(stats));
    rc = gfx_core_exec(&g_core, &mem, 0, &stats);

    gfx_mutex_lock(&g_lock);
    if (stats.error == TCM_GFX_OK && rc != TCM_GFX_OK)
      stats.error = static_cast<std::uint32_t>(rc);
    if (stats.error == TCM_GFX_OK && apply_err != TCM_GFX_OK)
      stats.error = static_cast<std::uint32_t>(apply_err);
    s->stats = stats;
    s->rc = rc;
    if (s->rc == TCM_GFX_OK && g_core.target.color &&
        g_core.target.stride == s->stride &&
        g_core.target.height == s->height) {
      std::uint8_t *stage = slot_stage(s, s->stride * s->height);
      if (stage) {
        std::memcpy(stage, g_core.target.color,
                    static_cast<std::size_t>(s->stride) * s->height);
      } else {
        stats.error = TCM_GFX_E_NOMEM;
        s->stats = stats;
      }
    }
    if (stats.error == TCM_GFX_E_NOMEM && g_nomem_seq == 0)
      g_nomem_seq = seq;
    g_complete_geometry.width = s->width;
    g_complete_geometry.height = s->height;
    g_complete_geometry.stride = s->stride;
    g_complete_geometry.format = s->format;
    g_complete_stats = stats;
    g_worker_seq.store(seq, std::memory_order_release);
    g_complete_seq.store(seq, std::memory_order_release);
    release_retired_locked(seq);
    gfx_cond_broadcast(&g_done_cv);
  }
  gfx_mutex_unlock(&g_lock);
}

int submit_sync(const gfx_mem_t *mem, std::uint32_t list_off,
                std::uint32_t flags, std::uint32_t *seq) {
  const std::uint8_t *p = mem->base + list_off;
  gfx_stats_t stats;
  int rc, apply_err;
  (void)flags;
  apply_err = apply_textures(g_tex_desc);
  std::memset(&stats, 0, sizeof(stats));
  rc = gfx_core_exec(&g_core, mem, list_off, &stats);
  if (stats.error == TCM_GFX_OK && rc != TCM_GFX_OK)
    stats.error = static_cast<std::uint32_t>(rc);
  if (stats.error == TCM_GFX_OK && apply_err != TCM_GFX_OK)
    stats.error = static_cast<std::uint32_t>(apply_err);
  g_complete_geometry.width = rd32(p + 12);
  g_complete_geometry.height = rd32(p + 16);
  g_complete_geometry.stride = rd32(p + 20);
  g_complete_geometry.format = rd32(p + 24);
  g_complete_stats = stats;
  std::uint32_t n = seq_next(g_submit_seq.load(std::memory_order_relaxed));
  g_submit_seq.store(n, std::memory_order_relaxed);
  g_complete_seq.store(n, std::memory_order_relaxed);
  g_worker_seq.store(n, std::memory_order_relaxed);
  *seq = n;
  return rc;
}

int gfx_submit(void *ctx, const gfx_mem_t *mem, std::uint32_t list_off,
               std::uint32_t flags, std::uint32_t *seq) {
  const std::uint8_t *p;
  std::uint32_t words, width, height, stride, format, next;
  gfx_slot_t *s;
  (void)ctx;
  if (!mem || !mem->base || !seq)
    return TCM_GFX_E_INVAL;
  if (static_cast<std::uint64_t>(list_off) + 64u > mem->size)
    return TCM_GFX_E_RANGE;
  p = mem->base + list_off;
  words = rd32(p + 4);
  if (words < 16u || words > TCM_GFX_MAX_BATCH_WORDS ||
      static_cast<std::uint64_t>(list_off) +
              static_cast<std::uint64_t>(words) * 4u >
          mem->size)
    return TCM_GFX_E_RANGE;
  width = rd32(p + 12);
  height = rd32(p + 16);
  stride = rd32(p + 20);
  format = rd32(p + 24);

  if (!g_async)
    return submit_sync(mem, list_off, flags, seq);

  gfx_mutex_lock(&g_lock);
  if (g_nomem_seq != 0) {
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    gfx_mutex_unlock(&g_lock);
    return TCM_GFX_E_NOMEM;
  }
  next = seq_next(g_submit_seq.load(std::memory_order_relaxed));
  s = slot_for(next);
  if (s->seq != 0 &&
      seq_after(s->seq, g_present_seq.load(std::memory_order_relaxed))) {
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    gfx_mutex_unlock(&g_lock);
    return TCM_GFX_E_BUSY;
  }
  std::memcpy(s->data, p, static_cast<std::size_t>(words) * 4u);
  std::memcpy(s->snap, g_tex_desc, sizeof(s->snap));
  s->prev_seq = g_submit_seq.load(std::memory_order_relaxed);
  s->seq = next;
  s->words = words;
  s->width = width;
  s->height = height;
  s->stride = stride;
  s->format = format;
  std::memset(&s->stats, 0, sizeof(s->stats));
  s->rc = TCM_GFX_OK;
  g_submit_seq.store(next, std::memory_order_release);
  *seq = next;
  gfx_cond_signal(&g_work_cv);
  gfx_mutex_unlock(&g_lock);
  return TCM_GFX_OK;
}

int gfx_present(void *ctx, std::uint32_t seq, const gfx_mem_t *mem,
                std::uint32_t fb_off, std::uint32_t *completed) {
  gfx_geometry_t geom;
  gfx_stats_t stats;
  std::uint64_t end;
  std::uint32_t target;
  int rc;
  (void)ctx;
  if (!mem || !mem->base || !completed || mem->base != g_active_mem.base ||
      mem->size != g_active_mem.size)
    return TCM_GFX_E_INVAL;
  if (seq == 0)
    seq = g_submit_seq.load(std::memory_order_relaxed);
  if (seq == 0)
    return TCM_GFX_E_STATE;

  if (g_async) {
    gfx_mutex_lock(&g_lock);
    if (seq_after(seq, g_submit_seq.load(std::memory_order_relaxed))) {
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_INVAL;
    }
    /* 1-frame pipeline: PRESENT(N) settles the frame submitted before N.
     * prev_seq comes from the slot (read under the lock) so sequence wrap
     * cannot alias the reserved 0 value. */
    target = slot_for(seq)->seq == seq ? slot_for(seq)->prev_seq : 0u;
    g_fb_mem = *mem;
    g_fb_off = fb_off;
    g_fb_valid = 1;
    if (target == 0u) {
      *completed = g_present_seq.load(std::memory_order_relaxed);
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_OK;
    }
    if (!wait_until_locked(target, kWaitMs)) {
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_TIMEOUT;
    }
    rc = publish_frame_locked(target, mem, fb_off);
    *completed = g_present_seq.load(std::memory_order_relaxed);
    gfx_mutex_unlock(&g_lock);
    return rc;
  }

  geom = g_complete_geometry;
  stats = g_complete_stats;
  if (stats.error != TCM_GFX_OK) {
    g_dropped_frames.fetch_add(1, std::memory_order_relaxed);
    return static_cast<int>(stats.error);
  }
  if (fb_off & 3u)
    return TCM_GFX_E_INVAL;
  end = static_cast<std::uint64_t>(fb_off) +
        static_cast<std::uint64_t>(geom.stride) * geom.height;
  if (end > mem->size)
    return TCM_GFX_E_RANGE;
  rc = gfx_core_present(
      &g_core,
      reinterpret_cast<void *>(const_cast<std::uint8_t *>(mem->base) + fb_off),
      geom.stride, geom.format);
  if (rc != TCM_GFX_OK)
    return rc;
  g_present_seq.store(g_complete_seq.load(std::memory_order_relaxed),
                      std::memory_order_relaxed);
  *completed = seq;
  return TCM_GFX_OK;
}

int gfx_wait(void *ctx, std::uint32_t seq, std::uint32_t *completed) {
  (void)ctx;
  if (!completed)
    return TCM_GFX_E_INVAL;
  if (g_async) {
    gfx_mutex_lock(&g_lock);
    if (seq == 0) {
      *completed = g_complete_seq.load(std::memory_order_relaxed);
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_OK;
    }
    if (seq_after(seq, g_submit_seq.load(std::memory_order_relaxed))) {
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_INVAL;
    }
    if (!wait_until_locked(seq, kWaitMs)) {
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_TIMEOUT;
    }
    if (g_fb_valid) {
      int rc;
      if (g_fb_mem.base != g_active_mem.base ||
          g_fb_mem.size != g_active_mem.size) {
        g_fb_valid = 0;
        gfx_mutex_unlock(&g_lock);
        return TCM_GFX_E_INVAL;
      }
      rc = publish_frame_locked(g_complete_seq.load(std::memory_order_relaxed),
                                &g_fb_mem, g_fb_off);
      if (rc != TCM_GFX_OK) {
        gfx_mutex_unlock(&g_lock);
        return rc;
      }
    }
    if (g_nomem_seq != 0 && !seq_after(g_nomem_seq, seq)) {
      g_nomem_seq = 0;
      *completed = seq;
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_NOMEM;
    }
    *completed = seq;
    gfx_mutex_unlock(&g_lock);
  } else {
    if (seq_after(seq, g_submit_seq.load(std::memory_order_relaxed)))
      return TCM_GFX_E_INVAL;
    *completed = seq ? seq : g_complete_seq.load(std::memory_order_relaxed);
  }
  return TCM_GFX_OK;
}

int gfx_get_stats(void *ctx, std::uint32_t seq, gfx_stats_t *stats) {
  (void)ctx;
  if (!stats)
    return TCM_GFX_E_INVAL;
  if (g_async) {
    gfx_mutex_lock(&g_lock);
    if (seq == 0) {
      *stats = g_complete_stats;
    } else if (!seq_after(seq,
                          g_complete_seq.load(std::memory_order_relaxed)) &&
               slot_for(seq)->seq == seq && slot_for(seq)->rc == TCM_GFX_OK) {
      *stats = slot_for(seq)->stats;
    } else if (seq == g_complete_seq.load(std::memory_order_relaxed)) {
      *stats = g_complete_stats;
    } else {
      std::memset(stats, 0, sizeof(*stats));
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_BUSY;
    }
    gfx_mutex_unlock(&g_lock);
  } else {
    if (seq != 0 && seq != g_complete_seq.load(std::memory_order_relaxed)) {
      std::memset(stats, 0, sizeof(*stats));
      return TCM_GFX_E_BUSY;
    }
    *stats = g_complete_stats;
  }
  return TCM_GFX_OK;
}

/* Pure read path for STATUS (gfx_mmio_read): lock-free atomic snapshot. */
int gfx_get_status(void *ctx, std::uint32_t *busy, std::uint32_t *queue_depth) {
  (void)ctx;
  if (g_async) {
    if (busy)
      *busy = (g_worker_seq.load(std::memory_order_acquire) !=
               g_submit_seq.load(std::memory_order_acquire))
                  ? 1u
                  : 0u;
    if (queue_depth)
      *queue_depth = seq_span(g_submit_seq.load(std::memory_order_relaxed),
                              g_present_seq.load(std::memory_order_relaxed));
  } else {
    if (busy)
      *busy = 0;
    if (queue_depth)
      *queue_depth = 0;
  }
  return TCM_GFX_OK;
}

bool wait_idle_locked(void) {
  return wait_until_locked(g_submit_seq.load(std::memory_order_relaxed),
                           kWaitMs);
}

int gfx_upload(void *ctx, const gfx_mem_t *mem, std::uint32_t tex_id,
               std::uint32_t src_off, std::uint32_t width, std::uint32_t height,
               std::uint32_t format) {
  std::uint32_t bpp, bytes, level, old_total = 0, old_count = 0, lvl;
  std::uint8_t *buf;
  gfx_texture_t tex;
  (void)ctx;
  if (!mem || !mem->base || tex_id >= TCM_GFX_MAX_TEXTURES)
    return TCM_GFX_E_INVAL;
  level = format >> 8;
  format &= 0xFFu;
  if (level >= GFX_MAX_MIP_LEVELS || width == 0 || height == 0 ||
      width > TCM_GFX_MAX_TEX_DIM || height > TCM_GFX_MAX_TEX_DIM)
    return TCM_GFX_E_INVAL;
  bpp = tex_bpp(format);
  if (!bpp)
    return TCM_GFX_E_INVAL;
  bytes = width * height * bpp;
  if (static_cast<std::uint64_t>(src_off) + bytes > mem->size)
    return TCM_GFX_E_RANGE;
  buf = static_cast<std::uint8_t *>(std::malloc(bytes));
  if (!buf)
    return TCM_GFX_E_NOMEM;
  std::memcpy(buf, mem->base + src_off, bytes);

  if (g_async)
    gfx_mutex_lock(&g_lock);
  /* A mip upload requires a resident base of the same format and matching
   * dimensions; otherwise it would create a chain the core must reject. */
  if (level > 0) {
    const gfx_texture_t *cur = &g_tex_desc[tex_id];
    if (!cur->levels[0].data ||
        cur->format != static_cast<std::uint8_t>(format) ||
        width != mip_dim(cur->levels[0].width, level) ||
        height != mip_dim(cur->levels[0].height, level)) {
      if (g_async)
        gfx_mutex_unlock(&g_lock);
      std::free(buf);
      return TCM_GFX_E_INVAL;
    }
  }
  /* Collect the buffers this upload replaces/removes.  A base-level upload
   * resets the whole mip chain so stale higher levels cannot linger. */
  if (level == 0) {
    for (lvl = 0; lvl < GFX_MAX_MIP_LEVELS; lvl++) {
      if (g_tex_mem[tex_id][lvl]) {
        old_total += g_tex_bytes[tex_id][lvl];
        old_count++;
      }
    }
  } else if (g_tex_mem[tex_id][level]) {
    old_total = g_tex_bytes[tex_id][level];
    old_count = 1;
  }
  /* Budget check before the swap; retired buffers stay billed until the frame
   * that may sample them completes. */
  if (g_tex_cache_budget != 0u) {
    std::uint64_t total = static_cast<std::uint64_t>(g_tex_cache_used.load(
                              std::memory_order_relaxed)) +
                          g_retired_bytes;
    std::uint64_t after =
        frame_in_flight_locked() ? total + bytes : total - old_total + bytes;
    if (after > static_cast<std::uint64_t>(g_tex_cache_budget)) {
      if (g_async)
        gfx_mutex_unlock(&g_lock);
      std::free(buf);
      return TCM_GFX_E_NOMEM;
    }
  }
  if (!reserve_retired_locked(old_count)) {
    if (g_async)
      gfx_mutex_unlock(&g_lock);
    std::free(buf);
    return TCM_GFX_E_TIMEOUT;
  }
  {
    std::uint32_t used = g_tex_cache_used.load(std::memory_order_relaxed);
    if (level == 0) {
      for (lvl = 0; lvl < GFX_MAX_MIP_LEVELS; lvl++) {
        if (g_tex_mem[tex_id][lvl]) {
          retire_locked(g_tex_mem[tex_id][lvl], g_tex_bytes[tex_id][lvl]);
          g_tex_mem[tex_id][lvl] = nullptr;
          used -= g_tex_bytes[tex_id][lvl];
          g_tex_bytes[tex_id][lvl] = 0;
        }
      }
      std::memset(&g_tex_desc[tex_id], 0, sizeof(g_tex_desc[tex_id]));
      g_tex_desc[tex_id].format = static_cast<std::uint8_t>(format);
    } else if (g_tex_mem[tex_id][level]) {
      retire_locked(g_tex_mem[tex_id][level], g_tex_bytes[tex_id][level]);
      g_tex_mem[tex_id][level] = nullptr;
      used -= g_tex_bytes[tex_id][level];
      g_tex_bytes[tex_id][level] = 0;
    }
    g_tex_mem[tex_id][level] = buf;
    g_tex_bytes[tex_id][level] = bytes;
    used += bytes;
    g_tex_cache_used.store(used, std::memory_order_relaxed);
  }
  tex = g_tex_desc[tex_id];
  tex.levels[level].data = buf;
  tex.levels[level].width = static_cast<std::uint16_t>(width);
  tex.levels[level].height = static_cast<std::uint16_t>(height);
  tex.levels[level].stride = static_cast<std::uint16_t>(width * bpp);
  tex.levels[level].bytes = bytes;
  /* Only the contiguous prefix from level 0 is exposed to the core. */
  {
    int n = 0;
    while (n < GFX_MAX_MIP_LEVELS && tex.levels[n].data != nullptr)
      n++;
    tex.mip_count = static_cast<std::uint8_t>(n);
  }
  g_tex_desc[tex_id] = tex;
  if (g_async) {
    gfx_mutex_unlock(&g_lock);
  } else {
    int arc = apply_textures(g_tex_desc);
    if (arc != TCM_GFX_OK)
      return arc;
  }
  return TCM_GFX_OK;
}

int gfx_tex_delete(void *ctx, std::uint32_t tex_id) {
  std::uint32_t level;
  (void)ctx;
  if (tex_id >= TCM_GFX_MAX_TEXTURES)
    return TCM_GFX_E_INVAL;
  if (g_async)
    gfx_mutex_lock(&g_lock);
  {
    std::uint32_t needed = 0;
    for (level = 0; level < GFX_MAX_MIP_LEVELS; level++)
      needed += g_tex_mem[tex_id][level] != nullptr;
    if (!reserve_retired_locked(needed)) {
      if (g_async)
        gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_TIMEOUT;
    }
  }
  {
    std::uint32_t used = g_tex_cache_used.load(std::memory_order_relaxed);
    for (level = 0; level < GFX_MAX_MIP_LEVELS; level++) {
      retire_locked(g_tex_mem[tex_id][level], g_tex_bytes[tex_id][level]);
      g_tex_mem[tex_id][level] = nullptr;
      used -= g_tex_bytes[tex_id][level];
      g_tex_bytes[tex_id][level] = 0;
    }
    g_tex_cache_used.store(used, std::memory_order_relaxed);
  }
  std::memset(&g_tex_desc[tex_id], 0, sizeof(g_tex_desc[tex_id]));
  /* Idle means the worker is not rasterising: drop the core entry now so it
   * cannot keep a pointer to pixels freed by retire_locked() above. */
  if (!frame_in_flight_locked())
    (void)gfx_core_delete_texture(&g_core, tex_id);
  if (g_async) {
    gfx_mutex_unlock(&g_lock);
  } else {
    int arc = apply_textures(g_tex_desc);
    if (arc != TCM_GFX_OK)
      return arc;
  }
  return TCM_GFX_OK;
}

int gfx_reset(void *ctx) {
  std::uint32_t i, level;
  (void)ctx;
  if (g_async) {
    gfx_mutex_lock(&g_lock);
    if (!wait_idle_locked()) {
      gfx_mutex_unlock(&g_lock);
      return TCM_GFX_E_BUSY;
    }
  }
  drain_retired_locked();
  for (i = 0; i < TCM_GFX_MAX_TEXTURES; i++) {
    for (level = 0; level < GFX_MAX_MIP_LEVELS; level++) {
      release_pixels(g_tex_mem[i][level], g_tex_bytes[i][level]);
      g_tex_mem[i][level] = nullptr;
      g_tex_bytes[i][level] = 0;
    }
    std::memset(&g_tex_desc[i], 0, sizeof(g_tex_desc[i]));
  }
  gfx_core_reset(&g_core);
  std::memset(&g_complete_stats, 0, sizeof(g_complete_stats));
  std::memset(&g_complete_geometry, 0, sizeof(g_complete_geometry));
  g_tex_cache_used.store(0, std::memory_order_relaxed);
  g_dropped_frames.store(0, std::memory_order_relaxed);
  g_nomem_seq = 0;
  g_submit_seq.store(0, std::memory_order_relaxed);
  g_complete_seq.store(0, std::memory_order_relaxed);
  g_worker_seq.store(0, std::memory_order_relaxed);
  g_present_seq.store(0, std::memory_order_relaxed);
  g_fb_valid = 0;
  for (i = 0; i < kSlotsMax; i++)
    g_slots[i].seq = 0;
  if (g_async)
    gfx_mutex_unlock(&g_lock);
  return TCM_GFX_OK;
}

int gfx_caps(void *ctx, std::uint32_t field, std::uint32_t *value) {
  std::uint32_t v;
  (void)ctx;
  if (!value)
    return TCM_GFX_E_INVAL;
  switch (field) {
  case TCM_GFX_CAPS_F_ABI_VERSION:
    v = TCM_GFX_ABI_VERSION;
    break;
  case TCM_GFX_CAPS_F_BATCH_WORDS:
    v = TCM_GFX_MAX_BATCH_WORDS;
    break;
  case TCM_GFX_CAPS_F_FRAME_REFS:
    v = TCM_GFX_MAX_FRAME_REFS;
    break;
  case TCM_GFX_CAPS_F_TEX_CACHE_TOTAL:
    v = g_tex_cache_budget;
    break;
  case TCM_GFX_CAPS_F_TEX_CACHE_USED: {
    std::uint64_t used;
    if (g_async) {
      gfx_mutex_lock(&g_lock);
      used = static_cast<std::uint64_t>(
                 g_tex_cache_used.load(std::memory_order_relaxed)) +
             g_retired_bytes;
      gfx_mutex_unlock(&g_lock);
    } else {
      used = static_cast<std::uint64_t>(
                 g_tex_cache_used.load(std::memory_order_relaxed)) +
             g_retired_bytes;
    }
    v = used > 0xFFFFFFFFull ? 0xFFFFFFFFu : static_cast<std::uint32_t>(used);
    break;
  }
  case TCM_GFX_CAPS_F_TEX_CACHE_ACTIVE:
    v = g_tex_cache_used.load(std::memory_order_relaxed);
    break;
  case TCM_GFX_CAPS_F_TEX_CACHE_RETIRED: {
    std::uint64_t retired;
    if (g_async) {
      gfx_mutex_lock(&g_lock);
      retired = g_retired_bytes;
      gfx_mutex_unlock(&g_lock);
    } else {
      retired = g_retired_bytes;
    }
    v = retired > 0xFFFFFFFFull ? 0xFFFFFFFFu
                                : static_cast<std::uint32_t>(retired);
    break;
  }
  case TCM_GFX_CAPS_F_QUEUE_DEPTH:
    v = g_queue_depth;
    break;
  case TCM_GFX_CAPS_F_QUEUE_USED:
    v = g_async ? seq_span(g_submit_seq.load(std::memory_order_relaxed),
                           g_worker_seq.load(std::memory_order_relaxed))
                : 0u;
    break;
  case TCM_GFX_CAPS_F_DROPPED_FRAMES:
    v = g_dropped_frames.load(std::memory_order_relaxed);
    break;
  case TCM_GFX_CAPS_F_PIPELINE_DEPTH:
    v = g_async ? 1u : 0u;
    break;
  case TCM_GFX_CAPS_F_MAX_TEXTURES:
    v = TCM_GFX_MAX_TEXTURES;
    break;
  case TCM_GFX_CAPS_F_FEATURES:
    v = TCM_GFX_CAPS_EXT_V1;
    break;
  default:
    return TCM_GFX_E_INVAL;
  }
  *value = v;
  return TCM_GFX_OK;
}

void gfx_set_mem(void *ctx, const gfx_mem_t *mem) {
  (void)ctx;
  if (mem)
    g_active_mem = *mem;
}

const gfx_transport_t g_transport = {
    gfx_submit, gfx_present,    gfx_wait,  gfx_get_stats, gfx_get_status,
    gfx_upload, gfx_tex_delete, gfx_reset, gfx_caps,      gfx_set_mem,
};

/* ── config / logging ────────────────────────────────────────────────────── */

void mod_log(const char *fmt, ...) {
  if (!g_engine || !g_engine->log)
    return;
  char buf[160];
  va_list ap;
  va_start(ap, fmt);
  std::vsnprintf(buf, sizeof(buf), fmt, ap);
  va_end(ap);
  g_engine->log(buf);
}

const char *cfg_get(const TcModsEngine *engine, const char *section,
                    const char *key) {
  if (!engine || !engine->get_config_string)
    return "";
  const char *v = engine->get_config_string(section, key);
  return v ? v : "";
}

bool eq_ci(const char *a, const char *b) {
  while (*a && *b) {
    if (std::tolower(static_cast<unsigned char>(*a)) !=
        std::tolower(static_cast<unsigned char>(*b)))
      return false;
    ++a;
    ++b;
  }
  return *a == '\0' && *b == '\0';
}

bool parse_enabled(const char *s) {
  if (!s || !*s)
    return true; /* missing key defaults to on */
  if (eq_ci(s, "off") || eq_ci(s, "0") || eq_ci(s, "false") || eq_ci(s, "no"))
    return false;
  return true;
}

std::uint32_t parse_tex_cache_mb(const char *s) {
  const std::uint32_t def = static_cast<std::uint32_t>(TCM_GFX_MAX_TEX_CACHE);
  if (!s || !*s)
    return def;
  char *end = nullptr;
  unsigned long long v = std::strtoull(s, &end, 10);
  if (end == s || (end && *end != '\0'))
    return def;
  if (v == 0)
    return 0u; /* 0 = unlimited (same as emulator TCM_GFX_EMU_TEX_CACHE_BYTES) */
  if (v > 0xFFFFFFFFull / (1024ull * 1024ull))
    return 0xFFFFFFFFu;
  return static_cast<std::uint32_t>(v * 1024ull * 1024ull);
}

std::uint32_t parse_queue(const char *s) {
  if (!s || !*s)
    return kDefaultQueue;
  char *end = nullptr;
  unsigned long long v = std::strtoull(s, &end, 10);
  if (end == s || (end && *end != '\0'))
    return kDefaultQueue;
  if (v < 1)
    return 1;
  if (v > kSlotsMax)
    return kSlotsMax;
  return static_cast<std::uint32_t>(v);
}

void set_current_mem(std::uint64_t comp_base, std::uint64_t comp_size) {
  gfx_mem_t mem;
  mem.base = comp_base ? reinterpret_cast<const std::uint8_t *>(
                             static_cast<std::uintptr_t>(comp_base))
                       : nullptr;
  std::uint64_t size = comp_size;
  if (size > 0xFFFFFFFFull)
    size = 0xFFFFFFFFull;
  mem.size = mem.base ? static_cast<std::uint32_t>(size) : 0u;
  gfx_mmio_set_mem(&g_mmio, mem);
}

std::uint32_t g_err_logged_mask = 0;

void mod_write(std::uint64_t comp_base, std::uint64_t comp_size,
               std::uint32_t off, std::uint32_t value) {
  const std::uint32_t addr =
      static_cast<std::uint32_t>(TC_MODS_WINDOW_BASE + off * 4u);
  set_current_mem(comp_base, comp_size);
  gfx_mmio_write(&g_mmio, addr, value);
  if (addr == TCM_MMIO_GFX_CMD && g_enabled) {
    const std::uint32_t rc = g_mmio.res[2];
    if (rc != TCM_GFX_OK && rc < 32u && (g_err_logged_mask & (1u << rc)) == 0) {
      g_err_logged_mask |= (1u << rc);
      mod_log("gfx err cmd=%u rc=%u", value, rc);
    }
  }
}

std::uint32_t mod_read(std::uint64_t comp_base, std::uint64_t comp_size,
                       std::uint32_t off) {
  (void)comp_base;
  (void)comp_size;
  /* Read stub must be pure: gfx_mmio_read only touches MAGIC/CAPS/STATUS/RES,
   * so no set_current_mem. */
  const std::uint32_t addr =
      static_cast<std::uint32_t>(TC_MODS_WINDOW_BASE + off * 4u);
  return gfx_mmio_read(&g_mmio, addr);
}

void reset_state(void) {
  std::memset(&g_core, 0, sizeof(g_core));
  std::memset(&g_mmio, 0, sizeof(g_mmio));
  std::memset(&g_complete_stats, 0, sizeof(g_complete_stats));
  std::memset(&g_complete_geometry, 0, sizeof(g_complete_geometry));
  std::memset(g_tex_mem, 0, sizeof(g_tex_mem));
  std::memset(g_tex_desc, 0, sizeof(g_tex_desc));
  std::memset(g_tex_bytes, 0, sizeof(g_tex_bytes));
  std::memset(g_slots, 0, sizeof(g_slots));
  g_tex_cache_used.store(0, std::memory_order_relaxed);
  g_dropped_frames.store(0, std::memory_order_relaxed);
  g_submit_seq.store(0, std::memory_order_relaxed);
  g_complete_seq.store(0, std::memory_order_relaxed);
  g_worker_seq.store(0, std::memory_order_relaxed);
  g_present_seq.store(0, std::memory_order_relaxed);
  g_fb_valid = 0;
  g_fb_off = 0;
  std::memset(&g_fb_mem, 0, sizeof(g_fb_mem));
  std::memset(&g_active_mem, 0, sizeof(g_active_mem));
  g_nomem_seq = 0;
  g_stop = 0;
  g_async = 0;
  g_retired = nullptr;
  g_retired_len = 0;
  g_retired_cap = 0;
  g_retired_bytes = 0;
  g_tex_poison = -1;
  g_err_logged_mask = 0;
  (void)gfx_core_init(&g_core);
}

void cleanup_resources(void) {
  std::uint32_t i;
  for (i = 0; i < kSlotsMax; i++) {
    std::free(g_slots[i].data);
    g_slots[i].data = nullptr;
    std::free(g_slots[i].stage);
    g_slots[i].stage = nullptr;
    g_slots[i].stage_bytes = 0;
  }
  gfx_cond_destroy(&g_work_cv);
  gfx_cond_destroy(&g_done_cv);
  gfx_mutex_destroy(&g_lock);
}

bool init_resources(void) {
  std::uint32_t i;
  bool ok = gfx_mutex_init(&g_lock) && gfx_cond_init(&g_work_cv) &&
            gfx_cond_init(&g_done_cv);
  if (ok) {
    for (i = 0; i < g_queue_depth; i++) {
      g_slots[i].data = static_cast<std::uint8_t *>(
          std::malloc(static_cast<std::size_t>(TCM_GFX_MAX_BATCH_WORDS) * 4u));
      if (!g_slots[i].data) {
        ok = false;
        break;
      }
    }
  }
  if (ok && !gfx_thread_create(&g_worker, gfx_worker, nullptr))
    ok = false;
  if (!ok) {
    cleanup_resources();
    return false;
  }
  g_async = 1;
  return true;
}

} // namespace

const TcModsDesc *tc_mods_desc_v1(const TcModsEngine *engine) {
  g_engine = engine;
  const bool enabled = parse_enabled(cfg_get(engine, "mods", "mods_gfx"));
  const std::uint32_t tex_bytes =
      parse_tex_cache_mb(cfg_get(engine, "mods", "mods_gfx_tex_cache_mb"));
  const std::uint32_t queue =
      parse_queue(cfg_get(engine, "mods", "mods_gfx_queue"));
  g_enabled = enabled ? 1 : 0;
  g_tex_cache_budget = tex_bytes;
  g_queue_depth = queue;

  reset_state();
  gfx_mmio_init(&g_mmio, &g_transport, nullptr, enabled);
  gfx_mmio_set_mem(&g_mmio, gfx_mem_t{nullptr, 0});

  if (!enabled) {
    mod_log("gfx disabled");
  } else if (!init_resources()) {
    mod_log("gfx init failed: worker/ring unavailable");
    return nullptr;
  } else {
    mod_log("gfx ready queue=%u tex_cache_mb=%u", g_queue_depth,
            g_tex_cache_budget / (1024u * 1024u));
  }

  static const TcModsDesc desc = {
      "gfx",           TCM_GFX_AUTHOR,    "GL 1.3 fixed-function accelerator",
      TCM_GFX_VERSION, TCM_MMIO_GFX_BASE, TCM_MMIO_GFX_END,
      &mod_write,      &mod_read,
  };
  return &desc;
}
