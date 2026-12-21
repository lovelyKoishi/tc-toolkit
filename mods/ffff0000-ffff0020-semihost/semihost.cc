#include "semihost.hh"
#include "mods_abi.h"

#include "audio.hh"
#include "network.hh"

#include <cstdint>
#include <cstdio>

namespace {

constexpr std::uint32_t kBase = TCM_MMIO_SEMIHOST_BASE;
constexpr std::uint32_t kSlots = 8;

enum Reg {
  kRegMagic = 0,
  kRegResult = 1,
  kRegCmd = 2,
  kRegArg0 = 3,
  kRegArg1 = 4,
  kRegArg2 = 5,
  kRegArg3 = 6,
  kRegArg4 = 7,
};

const TcModsEngine *g_engine = nullptr;
std::uint32_t g_reg[kSlots];

void mod_write(std::uint64_t ram_base, std::uint64_t ram_size,
               std::uint32_t off, std::uint32_t value) {
  const std::uint32_t local = off - (kBase - TC_MODS_WINDOW_BASE) / 4u;
  if (local >= kSlots)
    return;

  g_reg[local] = value;

  if (local != kRegCmd)
    return;

  const std::uint32_t op = value;
  std::uint32_t result = 0;

  switch (op) {
  case TCM_SEMIHOST_OP_NOOP:
    break;

  case TCM_SEMIHOST_OP_STDIN:
    result = TCM_SEMIHOST_NO_STDIN;
    break;

  case TCM_SEMIHOST_OP_STDOUT:
  case TCM_SEMIHOST_OP_STDERR: {
    const std::uint64_t len = g_reg[kRegArg1];
    if (len != 0u) {
      /* Bounds check in 64-bit: u32 buf+len wrap would bypass it (same rule as
       * SEND/RECV); out-of-range reads return TOOBIG. */
      const std::uint64_t buf = g_reg[kRegArg0];
      if (buf + len > ram_size) {
        result = TCM_SEMIHOST_E_TOOBIG;
      } else {
        FILE *out = (op == TCM_SEMIHOST_OP_STDOUT) ? stdout : stderr;
        const std::uint8_t *src =
            reinterpret_cast<std::uint8_t *>(ram_base) + g_reg[kRegArg0];
        result = static_cast<std::uint32_t>(std::fwrite(src, 1, len, out));
        std::fflush(out);
      }
    }
    break;
  }

  case TCM_SEMIHOST_OP_EXIT:
    if (g_engine != nullptr) {
      char buf[96];
      std::snprintf(buf, sizeof buf,
                    "semihost EXIT reason=%u status=%u (no-op)",
                    g_reg[kRegArg0], g_reg[kRegArg1] & 0x7Fu);
      g_engine->log(buf);
    }
    break;

  case TCM_SEMIHOST_OP_SOUND: {
    /* No return value: play/reset_and_play enqueue (id, vol, pitch) into the
         * lock-free audio queue; worker handles stop too, never blocking simulation.
         * ARG0 is the subcommand, ARG1..ARG3 follow. */
    switch (g_reg[kRegArg0]) {
    case TCM_SEMIHOST_SOUND_SUB_NOOP:
      break;
    case TCM_SEMIHOST_SOUND_SUB_PLAY:
      (void)tcm::audio_play(g_reg[kRegArg1], g_reg[kRegArg2], g_reg[kRegArg3]);
      break;
    case TCM_SEMIHOST_SOUND_SUB_RESET_AND_PLAY:
      (void)tcm::audio_reset_and_play(g_reg[kRegArg1], g_reg[kRegArg2],
                                      g_reg[kRegArg3]);
      break;
    case TCM_SEMIHOST_SOUND_SUB_STOP:
      (void)tcm::audio_stop();
      break;
    default:
      break;
    }
    break;
  }

  case TCM_SEMIHOST_OP_NETWORK:
    result = tcm::network_dispatch(ram_base, ram_size, g_reg[kRegArg0],
                                   g_reg[kRegArg1], g_reg[kRegArg2],
                                   g_reg[kRegArg3], g_reg[kRegArg4]);
    break;

  default:
    /* Unknown op: 0 would look like success to the probe protocol; always
     * -NOSUPPORT so CMD=6/ARG0=NOOP probing works. */
    result = TCM_SEMIHOST_E_NOSUPPORT;
    break;
  }

  g_reg[kRegResult] = result;
}

std::uint32_t mod_read(std::uint64_t ram_base, std::uint64_t ram_size,
                       std::uint32_t off) {
  (void)ram_base;
  (void)ram_size;
  const std::uint32_t local = off - (kBase - TC_MODS_WINDOW_BASE) / 4u;
  if (local == kRegMagic)
    return TCM_SEMIHOST_MAGIC_MOD;
  return local < kSlots ? g_reg[local] : 0u;
}

const TcModsDesc kDesc = {
    "semihost",
    TCM_AUTHOR_STRING,
    "MMIO bridge + sound player",
    TCM_VERSION_STRING,
    kBase,
    kBase + kSlots * 4u,
    &mod_write,
    &mod_read,
};

} // namespace

/* No extern "C" / TC_MODS_EXPORT here: inherited from the mods_abi.h declaration. */
const TcModsDesc *tc_mods_desc_v1(const TcModsEngine *engine) {
  g_engine = engine;
  tcm::audio_init(engine);   /* resolve asset dir only, no thread */
  tcm::network_init(engine); /* read network policy once + log */
  return &kDesc;
}
