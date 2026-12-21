# TCRV semihost protocol — single source of truth.
#
# Included at the end of cmake/config.cmake, so both build paths see it:
#   * guest cross-build  : CMakeLists.txt -> include(cmake/config.cmake)
#   * host emulator build: emulator/CMakeLists.txt -> include(../cmake/config.cmake)
#
# Values are C tokens (including the `u` suffix and `0x` prefix) and are
# substituted verbatim by configure_file().  They are deliberately NOT CACHE
# variables: changing them changes the guest<->host ABI and must be an explicit
# source edit, not a build option.
#
# The macro text lives in core/include/tcm_semihost.h.in (shared by guest and
# emulator).  Keep the values in sync with the game MOD copy (separate repo):
#   tc-compiler/mods/ffff0000-ffff0020-semihost/semihost.h

# ── Semihost aperture ────────────────────────────────────────────────────
#   +0x00 MAGIC   (read-only)  'EMUS' = emulator, 'MODS' = game MOD
#   +0x04 RESULT
#   +0x08 CMD     (write triggers)
#   +0x0C ARG0 .. +0x1C ARG4
set(TCM_MMIO_SEMIHOST_BASE "0xFFFF0000")
set(TCM_MMIO_SEMIHOST_END  "0xFFFF0020")

math(EXPR TCM_MMIO_SEMIHOST_MAGIC  "${TCM_MMIO_SEMIHOST_BASE} + 0x00" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_RESULT "${TCM_MMIO_SEMIHOST_BASE} + 0x04" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_CMD    "${TCM_MMIO_SEMIHOST_BASE} + 0x08" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_ARG0   "${TCM_MMIO_SEMIHOST_BASE} + 0x0C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_ARG1   "${TCM_MMIO_SEMIHOST_BASE} + 0x10" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_ARG2   "${TCM_MMIO_SEMIHOST_BASE} + 0x14" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_ARG3   "${TCM_MMIO_SEMIHOST_BASE} + 0x18" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_SEMIHOST_ARG4   "${TCM_MMIO_SEMIHOST_BASE} + 0x1C" OUTPUT_FORMAT HEXADECIMAL)

# ── Host identifier ──────────────────────────────────────────────────────
set(TCM_SEMIHOST_MAGIC_EMU "0x454D5553u") # 'EMUS' = TCRV emulator
set(TCM_SEMIHOST_MAGIC_MOD "0x4D4F4453u") # 'MODS' = game MOD

# ── Command opcodes (written to SEMIHOST_CMD) ────────────────────────────
set(TCM_SEMIHOST_OP_NOOP   "0u")
set(TCM_SEMIHOST_OP_STDIN  "1u")
set(TCM_SEMIHOST_OP_STDOUT "2u")
set(TCM_SEMIHOST_OP_STDERR "3u")
set(TCM_SEMIHOST_OP_EXIT   "4u")
set(TCM_SEMIHOST_OP_SOUND  "5u")
set(TCM_SEMIHOST_OP_NETWORK "6u")

# ── SOUND subcommands (ARG0) ─────────────────────────────────────────────
set(TCM_SEMIHOST_SOUND_SUB_NOOP           "0u")
set(TCM_SEMIHOST_SOUND_SUB_PLAY           "1u")
set(TCM_SEMIHOST_SOUND_SUB_RESET_AND_PLAY "2u")
set(TCM_SEMIHOST_SOUND_SUB_STOP           "3u")

# ── NETWORK subcommands (ARG0) ───────────────────────────────────────────
set(TCM_SEMIHOST_NETWORK_SUB_NOOP      "0u")
set(TCM_SEMIHOST_NETWORK_SUB_OPEN      "1u")
set(TCM_SEMIHOST_NETWORK_SUB_CLOSE     "2u")
set(TCM_SEMIHOST_NETWORK_SUB_BIND      "3u")
set(TCM_SEMIHOST_NETWORK_SUB_LISTEN    "4u")
set(TCM_SEMIHOST_NETWORK_SUB_CONNECT   "5u")
set(TCM_SEMIHOST_NETWORK_SUB_ACCEPT    "6u")
set(TCM_SEMIHOST_NETWORK_SUB_SEND      "7u")
set(TCM_SEMIHOST_NETWORK_SUB_RECV      "8u")
set(TCM_SEMIHOST_NETWORK_SUB_RESET_ALL "9u")

# ── NETWORK arguments / results ──────────────────────────────────────────
set(TCM_SEMIHOST_IP_LOOPBACK      "0x7F000001u")
set(TCM_SEMIHOST_BUDGET_IMMEDIATE "0xFFFFFFFFu")
set(TCM_SEMIHOST_NO_STDIN         "0xFFFFFFFFu")

# ── Error codes (RESULT >= 0xFFFF0000) ───────────────────────────────────
set(TCM_SEMIHOST_ERROR_BASE "0xFFFF0000u")

set(TCM_SEMIHOST_E_GENERIC   "0xFFFF0001u")
set(TCM_SEMIHOST_E_PERM      "0xFFFF0002u")
set(TCM_SEMIHOST_E_NOENT     "0xFFFF0003u")
set(TCM_SEMIHOST_E_NOMEM     "0xFFFF0004u")
set(TCM_SEMIHOST_E_INVAL     "0xFFFF0005u")
set(TCM_SEMIHOST_E_TIMEOUT   "0xFFFF0006u")
set(TCM_SEMIHOST_E_REFUSED   "0xFFFF0007u")
set(TCM_SEMIHOST_E_RESET     "0xFFFF0008u")
set(TCM_SEMIHOST_E_ADDRINUSE "0xFFFF0009u")
set(TCM_SEMIHOST_E_NOTCONN   "0xFFFF000Au")
set(TCM_SEMIHOST_E_UNREACH   "0xFFFF000Bu")
set(TCM_SEMIHOST_E_TOOBIG    "0xFFFF000Cu")
set(TCM_SEMIHOST_E_NOSYS     "0xFFFF000Du")
set(TCM_SEMIHOST_E_NOSUPPORT "0xFFFF000Eu")