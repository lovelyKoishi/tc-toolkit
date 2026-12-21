# TCRV mmio-rt protocol — single source of truth.
#
# Included at the end of cmake/config.cmake, right after cmake/mmio/semihost.cmake,
# so both build paths see it:
#   * guest cross-build  : CMakeLists.txt -> include(cmake/config.cmake)
#   * host emulator build: emulator/CMakeLists.txt -> include(../cmake/config.cmake)
#
# The mmio-rt aperture offloads the compiler runtime builtins (soft-float,
# complex, 64-bit integer) to an MMIO accelerator.  It is the sibling of the
# semihost aperture and starts exactly at TCM_MMIO_SEMIHOST_END.
#
# Values are C tokens (including the `u` suffix and `0x` prefix) and are
# substituted verbatim by configure_file().  They are deliberately NOT CACHE
# variables: changing them changes the guest<->host ABI and must be an explicit
# source edit, not a build option.
#
# The macro text lives in core/include/tcm_mmio_rt.h.in (shared by guest and
# emulator).
#
# ── Aperture layout (all registers are 32-bit, little-endian words) ──────
#   +0x00 MAGIC  (read-only)   'TCRT' when the aperture is implemented
#   +0x04 FLAGS  (read-only)   exception flags of the last operation
#   +0x08 CMD    (write triggers; completes synchronously)
#   +0x0C ARG0 .. +0x28 ARG7   operand words
#   +0x2C RES0 .. +0x38 RES3   result words
#   +0x3C reserved (keeps the aperture 64 bytes / 16-byte aligned)
#
# There is deliberately no rounding-mode register: compiler-rt only exports
# __fe_getround (its default implementation pins IEEE round-to-nearest) and
# its float->int helpers do not consult the mode, so the accelerator computes
# with round-to-nearest throughout, exactly like the compiler-rt default.
#
# ── Argument convention ─────────────────────────────────────────────────
# The k-th 64-bit operand occupies ARG[2k] (low word) and ARG[2k+1] (high
# word); 32-bit operands use only the low word.  Which slots are meaningful
# depends on the opcode:
#   * unary  (neg / fix / float / bit ops)   arg0
#   * binary (add / sub / mul / div / cmp)   arg0, arg1
#   * shift  (shl / shr / ushr)              arg0, arg1 = shift count (low 32)
#   * complex (c32 / c64 mul / div)          arg0 = a.re, arg1 = a.im,
#                                            arg2 = b.re, arg3 = b.im
#
# ── Result convention ───────────────────────────────────────────────────
# One rule for every shape: the k-th result value occupies the k-th 64-bit
# slot — RES[2k] (low word) and RES[2k+1] (high word).  A 32-bit value fills
# only the low word; the high word reads back as zero.
#   * single 32-bit value (int, compare, ffs, ...)   slot 0 = RES0 (RES1 = 0)
#   * single 64-bit value (f64, i64, u64)            slot 0 = RES0, RES1
#   * division with remainder                        quotient in slot 0,
#                                                    remainder in slot 1
#                                                    (RES2, RES3)
#   * 32-bit complex                                 re = RES0, im = RES2
#   * 64-bit complex                                 re = RES0/1, im = RES2/3
#   * overflow-checked integer ops                   result + FLAGS.OVERFLOW
#
# ── Semantics ───────────────────────────────────────────────────────────
# A write to CMD performs the whole operation synchronously: when the store
# retires the RES registers and FLAGS are valid and a following load observes
# them.  There is no BUSY/READY handshake.  Guests need nothing beyond
# volatile accesses to these registers — C evaluates volatile accesses strictly
# in abstract-machine order, so the ARG stores cannot sink past the CMD store
# and the RES loads cannot rise above it.  No fence or compiler barrier is
# required on either side of CMD (TCRV implements no `fence` instruction
# anyway), and both are single-threaded, so there is no third agent to order
# against.  Software that finds MAGIC != 'TCRT' must treat the accelerator as
# absent (the library reports and aborts).
#
# Integer division with a zero divisor yields a zero quotient (and a zero
# remainder for the divmod forms).  This is a pin on the accelerator: it
# deliberately matches neither compiler-rt (whose d == 0 behavior is
# "unspecified", see int_div_impl.inc) nor RISC-V M-extension hardware
# semantics (div -> -1, rem -> dividend).  A divisor of -1 with dividend
# INT_MIN (or INT64_MIN) yields q = dividend, r = 0, matching the
# compiler-rt sign-correction result.

# ── Aperture ─────────────────────────────────────────────────────────────
set(TCM_MMIO_RT_BASE "0xFFFF0020") # == TCM_MMIO_SEMIHOST_END
set(TCM_MMIO_RT_END  "0xFFFF0060")

math(EXPR TCM_MMIO_RT_MAGIC "${TCM_MMIO_RT_BASE} + 0x00" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_FLAGS "${TCM_MMIO_RT_BASE} + 0x04" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_CMD   "${TCM_MMIO_RT_BASE} + 0x08" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG0  "${TCM_MMIO_RT_BASE} + 0x0C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG1  "${TCM_MMIO_RT_BASE} + 0x10" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG2  "${TCM_MMIO_RT_BASE} + 0x14" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG3  "${TCM_MMIO_RT_BASE} + 0x18" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG4  "${TCM_MMIO_RT_BASE} + 0x1C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG5  "${TCM_MMIO_RT_BASE} + 0x20" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG6  "${TCM_MMIO_RT_BASE} + 0x24" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_ARG7  "${TCM_MMIO_RT_BASE} + 0x28" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_RES0  "${TCM_MMIO_RT_BASE} + 0x2C" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_RES1  "${TCM_MMIO_RT_BASE} + 0x30" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_RES2  "${TCM_MMIO_RT_BASE} + 0x34" OUTPUT_FORMAT HEXADECIMAL)
math(EXPR TCM_MMIO_RT_RES3  "${TCM_MMIO_RT_BASE} + 0x38" OUTPUT_FORMAT HEXADECIMAL)

# ── Host identifier ──────────────────────────────────────────────────────
set(TCM_RT_MAGIC "0x54524354u") # 'TCRT' = TCRV MMIO runtime

# ── FLAGS register: exception flags of the last operation ────────────────
# Only OVERFLOW is produced today (by the overflow-checked integer ops and
# __mulodi4).  INEXACT / INVALID / DIVBYZERO / UNDERFLOW are defined for a
# future fenv implementation but are never set by the accelerator, so guests
# must not rely on them.
set(TCM_RT_FLAG_INEXACT    "0x01u")
set(TCM_RT_FLAG_INVALID    "0x02u")
set(TCM_RT_FLAG_DIVBYZERO  "0x04u")
set(TCM_RT_FLAG_OVERFLOW   "0x08u")
set(TCM_RT_FLAG_UNDERFLOW  "0x10u")

# ── Opcodes (written to CMD) ─────────────────────────────────────────────
# Flat enumeration, one opcode per compiler-runtime entry point.  The ranges
# roughly follow the builtin families; gaps are reserved.

set(TCM_RT_OP_NOOP "0x00u")

# 32-bit float: arithmetic (f32)
set(TCM_RT_OP_ADD_F32 "0x01u")
set(TCM_RT_OP_SUB_F32 "0x02u")
set(TCM_RT_OP_MUL_F32 "0x03u")
set(TCM_RT_OP_DIV_F32 "0x04u")
set(TCM_RT_OP_NEG_F32 "0x05u")

# 64-bit float: arithmetic (f64)
set(TCM_RT_OP_ADD_F64 "0x08u")
set(TCM_RT_OP_SUB_F64 "0x09u")
set(TCM_RT_OP_MUL_F64 "0x0Au")
set(TCM_RT_OP_DIV_F64 "0x0Bu")
set(TCM_RT_OP_NEG_F64 "0x0Cu")

# 32-bit float: comparisons (result: -1/0/1 as compiler-rt)
set(TCM_RT_OP_CMP_EQ_F32    "0x10u")
set(TCM_RT_OP_CMP_NE_F32    "0x11u")
set(TCM_RT_OP_CMP_LE_F32    "0x12u")
set(TCM_RT_OP_CMP_LT_F32    "0x13u")
set(TCM_RT_OP_CMP_GE_F32    "0x14u")
set(TCM_RT_OP_CMP_GT_F32    "0x15u")
set(TCM_RT_OP_CMP_UNORD_F32 "0x16u")
set(TCM_RT_OP_CMP_F32       "0x17u") # GCC-compatible alias (== __lesf2)

# 64-bit float: comparisons
set(TCM_RT_OP_CMP_EQ_F64    "0x18u")
set(TCM_RT_OP_CMP_NE_F64    "0x19u")
set(TCM_RT_OP_CMP_LE_F64    "0x1Au")
set(TCM_RT_OP_CMP_LT_F64    "0x1Bu")
set(TCM_RT_OP_CMP_GE_F64    "0x1Cu")
set(TCM_RT_OP_CMP_GT_F64    "0x1Du")
set(TCM_RT_OP_CMP_UNORD_F64 "0x1Eu")
set(TCM_RT_OP_CMP_F64       "0x1Fu") # GCC-compatible alias (== __ledf2)

# float <-> float / half conversions
set(TCM_RT_OP_SF2DF "0x20u") # __extendsfdf2
set(TCM_RT_OP_DF2SF "0x21u") # __truncdfsf2
set(TCM_RT_OP_HF2SF "0x22u") # __extendhfsf2
set(TCM_RT_OP_SF2HF "0x23u") # __truncsfhf2
set(TCM_RT_OP_DF2HF "0x24u") # __truncdfhf2

# float -> integer
set(TCM_RT_OP_FIX_F32_S32 "0x25u") # __fixsfsi
set(TCM_RT_OP_FIX_F32_S64 "0x26u") # __fixsfdi
set(TCM_RT_OP_FIX_F32_U32 "0x27u") # __fixunssfsi
set(TCM_RT_OP_FIX_F32_U64 "0x28u") # __fixunssfdi
set(TCM_RT_OP_FIX_F64_S32 "0x29u") # __fixdfsi
set(TCM_RT_OP_FIX_F64_S64 "0x2Au") # __fixdfdi
set(TCM_RT_OP_FIX_F64_U32 "0x2Bu") # __fixunsdfsi
set(TCM_RT_OP_FIX_F64_U64 "0x2Cu") # __fixunsdfdi

# integer -> float
set(TCM_RT_OP_FLOAT_S32_F32 "0x2Du") # __floatsisf
set(TCM_RT_OP_FLOAT_S64_F32 "0x2Eu") # __floatdisf
set(TCM_RT_OP_FLOAT_U32_F32 "0x2Fu") # __floatunsisf
set(TCM_RT_OP_FLOAT_U64_F32 "0x30u") # __floatundisf
set(TCM_RT_OP_FLOAT_S32_F64 "0x31u") # __floatsidf
set(TCM_RT_OP_FLOAT_S64_F64 "0x32u") # __floatdidf
set(TCM_RT_OP_FLOAT_U32_F64 "0x33u") # __floatunsidf
set(TCM_RT_OP_FLOAT_U64_F64 "0x34u") # __floatundidf

# powi (arg0 = base, arg1 = integer exponent)
set(TCM_RT_OP_POW_F32 "0x36u") # __powisf2
set(TCM_RT_OP_POW_F64 "0x37u") # __powidf2


# complex (arg0 = a.re, arg1 = a.im, arg2 = b.re, arg3 = b.im)
set(TCM_RT_OP_MUL_C32 "0x38u") # __mulsc3
set(TCM_RT_OP_DIV_C32 "0x39u") # __divsc3
set(TCM_RT_OP_MUL_C64 "0x3Au") # __muldc3
set(TCM_RT_OP_DIV_C64 "0x3Bu") # __divdc3

# 64-bit integer: arithmetic
set(TCM_RT_OP_MUL_I64 "0x40u") # __muldi3
set(TCM_RT_OP_NEG_I64 "0x41u") # __negdi2
set(TCM_RT_OP_DIV_I64 "0x42u") # __divdi3
set(TCM_RT_OP_MOD_I64 "0x43u") # __moddi3
set(TCM_RT_OP_UDIV_I64 "0x44u") # __udivdi3
set(TCM_RT_OP_UMOD_I64 "0x45u") # __umoddi3
set(TCM_RT_OP_DIVMOD_I64 "0x46u") # __divmoddi4
set(TCM_RT_OP_UDIVMOD_I64 "0x47u") # __udivmoddi4

# 64-bit integer: shifts (arg1 = count, low 32 bits)
set(TCM_RT_OP_SHL_I64 "0x48u") # __ashldi3
set(TCM_RT_OP_SHR_I64 "0x49u") # __ashrdi3
set(TCM_RT_OP_USHR_I64 "0x4Au") # __lshrdi3

# 64-bit integer: bit manipulation
set(TCM_RT_OP_FFS_I64 "0x4Bu") # __ffsdi2 (result in RES0)
set(TCM_RT_OP_CLZ_I64 "0x4Cu") # __clzdi2
set(TCM_RT_OP_CTZ_I64 "0x4Du") # __ctzdi2
set(TCM_RT_OP_POPCOUNT_I64 "0x4Eu") # __popcountdi2
set(TCM_RT_OP_PARITY_I64 "0x4Fu") # __paritydi2
set(TCM_RT_OP_BSWAP_I64 "0x50u") # __bswapdi2

# 64-bit integer: comparison / overflow-checked
set(TCM_RT_OP_CMP_I64 "0x51u") # __cmpdi2  (RES0: 0/1/2)
set(TCM_RT_OP_UCMP_I64 "0x52u") # __ucmpdi2 (RES0: 0/1/2)
set(TCM_RT_OP_ABSV_I64 "0x53u") # __absvdi2
set(TCM_RT_OP_NEGV_I64 "0x54u") # __negvdi2
set(TCM_RT_OP_ADDV_I64 "0x55u") # __addvdi3
set(TCM_RT_OP_SUBV_I64 "0x56u") # __subvdi3
set(TCM_RT_OP_MULV_I64 "0x57u") # __mulvdi3
set(TCM_RT_OP_MULO_I64 "0x58u") # __mulodi4 (overflow -> FLAGS.OVERFLOW)

# 32-bit integer: division
set(TCM_RT_OP_DIV_I32 "0x60u") # __divsi3
set(TCM_RT_OP_MOD_I32 "0x61u") # __modsi3
set(TCM_RT_OP_UDIV_I32 "0x62u") # __udivsi3
set(TCM_RT_OP_UMOD_I32 "0x63u") # __umodsi3
set(TCM_RT_OP_DIVMOD_I32 "0x64u") # __divmodsi4 (RES0, RES1)
set(TCM_RT_OP_UDIVMOD_I32 "0x65u") # __udivmodsi4 (RES0, RES1)

# 32-bit integer: bit manipulation
set(TCM_RT_OP_FFS_I32 "0x66u") # __ffssi2
set(TCM_RT_OP_CLZ_I32 "0x67u") # __clzsi2
set(TCM_RT_OP_CTZ_I32 "0x68u") # __ctzsi2
set(TCM_RT_OP_POPCOUNT_I32 "0x69u") # __popcountsi2
set(TCM_RT_OP_PARITY_I32 "0x6Au") # __paritysi2
set(TCM_RT_OP_BSWAP_I32 "0x6Bu") # __bswapsi2

# 32-bit integer: overflow-checked
set(TCM_RT_OP_ABSV_I32 "0x6Cu") # __absvsi2
set(TCM_RT_OP_NEGV_I32 "0x6Du") # __negvsi2
set(TCM_RT_OP_ADDV_I32 "0x6Eu") # __addvsi3
set(TCM_RT_OP_SUBV_I32 "0x6Fu") # __subvsi3
set(TCM_RT_OP_MULV_I32 "0x70u") # __mulvsi3
set(TCM_RT_OP_MULO_I32 "0x71u") # __mulosi4 (overflow -> FLAGS.OVERFLOW)

# ══ libm takeover ══════════════════════════════════════════════════════════
#
# picolibc's libm functions are user-visible API (<math.h>), unlike the
# compiler-rt symbols above which are emitted by the compiler itself.  A
# taken-over function works the same way: core/lib/mmio-rt/mmio_rt_libm.c owns
# the public name, and the picolibc implementation is renamed to tcm_soft_<name>
# with a per-TU -D so it can serve as the fallback.  Which files those are is
# decided in core/lib/picolibc-1.8.11/CMakeLists.txt, next to the rename loop;
# a rename without a matching entry in mmio_rt_libm.c fails at link time, which
# is what keeps the two sides in sync.
#
# ── Opcode layout (reserved; allocated per family as they are implemented) ─
#   0x80..0x87  幂根      sqrt cbrt pow hypot
#   0x88..0x97  三角      sin cos sincos tan asin acos atan atan2
#   0x98..0x9D  指数      exp exp2 expm1
#   0x9E..0xA5  对数      log log2 log10 log1p
#   0xA6..0xB1  双曲      sinh cosh tanh asinh acosh atanh
#   0xB2..0xBB  误差/伽马 erf erfc tgamma lgamma lgamma_r
#   0xBC..0xC7  贝塞尔    j0 j1 jn y0 y1 yn
#   0xC8..0xCB  取余      fmod remainder
#   0xCC..0xD7  舍入      floor ceil trunc round rint nearbyint
#   0xE0+       预留      复合 / 批处理算子
#
# Each function takes a pair of adjacent opcodes: <base> for the 32-bit form
# (sqrtf) and <base + 1> for the 64-bit form (sqrt).  Argument and result
# encoding follows the compiler-runtime convention documented at the top of
# this file: the k-th 64-bit operand occupies ARG[2k]/ARG[2k+1], and the k-th
# result value occupies the k-th result slot.
#
# Prerequisite: the aperture completes synchronously with no BUSY/READY
# handshake, so a libm call costs the same fixed transaction as an arithmetic
# builtin.  That is why the admission threshold is "software implementation
# longer than ~20 guest instructions" -- see the design doc.

# 幂根族：sqrtf = 0x80, sqrt = 0x81
set(TCM_RT_OP_LIBM_SQRT_F32 "0x80u")
set(TCM_RT_OP_LIBM_SQRT_F64 "0x81u")

# 舍入族（0xCC..0xD7）：结果由 IEEE 754 唯一确定，参考实现可与宿主 libm
# 逐位比对，因此 verify 模式对这一族是强校验。
set(TCM_RT_OP_LIBM_FLOOR_F32     "0xCCu")
set(TCM_RT_OP_LIBM_FLOOR_F64     "0xCDu")
set(TCM_RT_OP_LIBM_CEIL_F32      "0xCEu")
set(TCM_RT_OP_LIBM_CEIL_F64      "0xCFu")
set(TCM_RT_OP_LIBM_TRUNC_F32     "0xD0u")
set(TCM_RT_OP_LIBM_TRUNC_F64     "0xD1u")
set(TCM_RT_OP_LIBM_ROUND_F32     "0xD2u")
set(TCM_RT_OP_LIBM_ROUND_F64     "0xD3u")
set(TCM_RT_OP_LIBM_RINT_F32      "0xD4u")
set(TCM_RT_OP_LIBM_RINT_F64      "0xD5u")
set(TCM_RT_OP_LIBM_NEARBYINT_F32 "0xD6u")
set(TCM_RT_OP_LIBM_NEARBYINT_F64 "0xD7u")

# 其余族（由 /tmp/gen_libm.py 生成）
set(TCM_RT_OP_LIBM_CBRTF_F32 "0x82u")
set(TCM_RT_OP_LIBM_CBRT_F64 "0x83u")
set(TCM_RT_OP_LIBM_SINF_F32 "0x88u")
set(TCM_RT_OP_LIBM_SIN_F64 "0x89u")
set(TCM_RT_OP_LIBM_COSF_F32 "0x8Au")
set(TCM_RT_OP_LIBM_COS_F64 "0x8Bu")
set(TCM_RT_OP_LIBM_TANF_F32 "0x8Eu")
set(TCM_RT_OP_LIBM_TAN_F64 "0x8Fu")
set(TCM_RT_OP_LIBM_ASINF_F32 "0x90u")
set(TCM_RT_OP_LIBM_ASIN_F64 "0x91u")
set(TCM_RT_OP_LIBM_ACOSF_F32 "0x92u")
set(TCM_RT_OP_LIBM_ACOS_F64 "0x93u")
set(TCM_RT_OP_LIBM_ATANF_F32 "0x94u")
set(TCM_RT_OP_LIBM_ATAN_F64 "0x95u")
set(TCM_RT_OP_LIBM_EXPF_F32 "0x98u")
set(TCM_RT_OP_LIBM_EXP_F64 "0x99u")
set(TCM_RT_OP_LIBM_EXPM1F_F32 "0x9Au")
set(TCM_RT_OP_LIBM_EXPM1_F64 "0x9Bu")
set(TCM_RT_OP_LIBM_LOGF_F32 "0x9Eu")
set(TCM_RT_OP_LIBM_LOG_F64 "0x9Fu")
set(TCM_RT_OP_LIBM_LOG10F_F32 "0xA2u")
set(TCM_RT_OP_LIBM_LOG10_F64 "0xA3u")
set(TCM_RT_OP_LIBM_LOG1PF_F32 "0xA4u")
set(TCM_RT_OP_LIBM_LOG1P_F64 "0xA5u")
set(TCM_RT_OP_LIBM_SINHF_F32 "0xA6u")
set(TCM_RT_OP_LIBM_SINH_F64 "0xA7u")
set(TCM_RT_OP_LIBM_COSHF_F32 "0xA8u")
set(TCM_RT_OP_LIBM_COSH_F64 "0xA9u")
set(TCM_RT_OP_LIBM_TANHF_F32 "0xAAu")
set(TCM_RT_OP_LIBM_TANH_F64 "0xABu")
set(TCM_RT_OP_LIBM_ASINHF_F32 "0xACu")
set(TCM_RT_OP_LIBM_ASINH_F64 "0xADu")
set(TCM_RT_OP_LIBM_ACOSHF_F32 "0xAEu")
set(TCM_RT_OP_LIBM_ACOSH_F64 "0xAFu")
set(TCM_RT_OP_LIBM_ATANHF_F32 "0xB0u")
set(TCM_RT_OP_LIBM_ATANH_F64 "0xB1u")
set(TCM_RT_OP_LIBM_ERFF_F32 "0xB2u")
set(TCM_RT_OP_LIBM_ERF_F64 "0xB3u")
set(TCM_RT_OP_LIBM_ERFCF_F32 "0xB4u")
set(TCM_RT_OP_LIBM_ERFC_F64 "0xB5u")
set(TCM_RT_OP_LIBM_TGAMMAF_F32 "0xB6u")
set(TCM_RT_OP_LIBM_TGAMMA_F64 "0xB7u")
set(TCM_RT_OP_LIBM_J0F_F32 "0xBCu")
set(TCM_RT_OP_LIBM_J0_F64 "0xBDu")
set(TCM_RT_OP_LIBM_J1F_F32 "0xBEu")
set(TCM_RT_OP_LIBM_J1_F64 "0xBFu")
set(TCM_RT_OP_LIBM_Y0F_F32 "0xC2u")
set(TCM_RT_OP_LIBM_Y0_F64 "0xC3u")
set(TCM_RT_OP_LIBM_Y1F_F32 "0xC4u")
set(TCM_RT_OP_LIBM_Y1_F64 "0xC5u")
# 取余族
set(TCM_RT_OP_LIBM_REMAINDER_F64 "0xCBu")
set(TCM_RT_OP_LIBM_ILOGB_F64 "0xDBu")
set(TCM_RT_OP_LIBM_FMODF_F32 "0xC8u")
set(TCM_RT_OP_LIBM_FMOD_F64 "0xC9u")

set(TCM_RT_OP_LIBM_LOGBF_F32 "0xD8u")
set(TCM_RT_OP_LIBM_LOGB_F64 "0xD9u")
set(TCM_RT_OP_LIBM_POWF_F32 "0x84u")
set(TCM_RT_OP_LIBM_HYPOTF_F32 "0x86u")
set(TCM_RT_OP_LIBM_ATAN2F_F32 "0x96u")
set(TCM_RT_OP_LIBM_REMAINDERF_F32 "0xCAu")
set(TCM_RT_OP_LIBM_JNF_F32 "0xC0u")
set(TCM_RT_OP_LIBM_YNF_F32 "0xC6u")
set(TCM_RT_OP_LIBM_SINCOSF_F32 "0x8Cu")
set(TCM_RT_OP_LIBM_SINCOS_F64 "0x8Du")
set(TCM_RT_OP_LIBM_ILOGBF_F32 "0xDAu")



# The list of taken-over symbols does NOT live here.  It is build plumbing for
# the guest only -- "which picolibc translation unit has to give up its name"
# -- and it sits next to the rename loop that consumes it, in
# core/lib/picolibc-1.8.11/CMakeLists.txt, mirroring how clang-rt's
# TCM_RT_ABI_SYMBOLS lives next to its own rename.
#
# Nothing about a rename belongs in this file: it is the guest<->host ABI, it
# is what a MOD author reads, and it is included by the emulator's build too
# (through cmake/config.cmake).  Opcode allocation stays here because opcodes
# ARE the ABI; only the symbol names are build plumbing.

# 二元 / 特殊形状族
set(TCM_RT_OP_LIBM_POW_F64 "0x85u")
set(TCM_RT_OP_LIBM_HYPOT_F64 "0x87u")
set(TCM_RT_OP_LIBM_ATAN2_F64 "0x97u")

# 贝塞尔阶数 / sincos
set(TCM_RT_OP_LIBM_JN_F64 "0xC1u")
set(TCM_RT_OP_LIBM_YN_F64 "0xC7u")
