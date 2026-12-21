/*
 * TCRV mmio-rt accelerator — host-side implementation.
 *
 * Backs the aperture defined in cmake/mmio/mmiort.cmake (registers TCM_MMIO_RT_*,
 * opcodes TCM_RT_OP_*).  The guest compiler runtime (core/lib/mmio-rt) writes
 * operands and an opcode; this module performs the operation with host
 * float/double/int64 arithmetic and publishes the result.
 *
 * Operations complete synchronously: by the time the CMD store retires the RES
 * registers and FLAGS are valid.
 */

#ifndef TCRV_EMULATOR_MMIORT_H
#define TCRV_EMULATOR_MMIORT_H

#include <stdbool.h>
#include <stdint.h>

/** Reset the aperture state (called from peripheral_init). */
void mmio_rt_init(void);

/** Enable or disable the whole aperture (-mmiort=on|off).
 *
 *  Disabling simulates a board (or game MOD) that does not implement the
 *  window at all: every aperture read returns 0, including MAGIC, and writes
 *  are ignored.  A dual-mode guest then selects its software compiler runtime
 *  at boot.  Must be called before the guest starts; mmio_rt_init() does not
 *  change the setting. */
void mmio_rt_set_enabled(bool enabled);

/** Enable the shadow reference model (-mmiort=verify).
 *
 *  In verify mode every libm opcode is computed twice: once by the reference
 *  implementation (mmiort/libm_ref) for the guest, and once by the host
 *  platform libm, which is an independent implementation.  The two are
 *  compared bit for bit and a mismatch aborts with the offending opcode and
 *  operand patterns.
 *
 *  This is what validates the transcription of picolibc's algorithms: the
 *  reference model IS the guest's result, so comparing it against itself
 *  would prove nothing.  Only operations whose result is uniquely determined
 *  by IEEE 754 (sqrt today) can be compared this way; later families will
 *  need a weaker check, see the design doc.
 *
 *  Must be called before the guest starts.  Also asserts the host FP
 *  environment (round-to-nearest, FTZ/DAZ off), since either being wrong
 *  would silently change results. */
void mmio_rt_set_verify(bool verify);

/** Read a register inside the aperture.  Returns false when @p reg is outside
 *  TCM_MMIO_RT_BASE..TCM_MMIO_RT_END. */
bool mmio_rt_read(uint32_t reg, uint32_t *value);

/** Write a register inside the aperture (CMD triggers execution).  Returns
 *  false when @p reg is outside the aperture or read-only. */
bool mmio_rt_write(uint32_t reg, uint32_t value);


/* ── exact-family serve-path switch (manual, not cmake) ──────────────────
 * TCM_RT_LIBM_EXACT_LOCAL selects WHERE the guest's bits come from for the
 * IEEE/C-mandated-exact families (sqrt, floor/ceil/trunc/round/rint/
 * nearbyint, logb, fmod, remainder):
 *
 *   0 (default)  the vendored picolibc copy (libm_ref) serves the guest and
 *                the platform libm is the independent oracle in verify mode.
 *   1            the platform libm serves the guest and the vendored copy
 *                becomes the oracle.  Results must stay bit-identical because
 *                these families are uniquely determined; verify mode turns
 *                that mandate into an empirical assertion either way -- the
 *                two sides are complementary, so the cross-check never
 *                degenerates into a tautology.
 *
 * ilogb is deliberately NOT in this set: its 0/NaN results are
 * implementation-defined sentinels (FP_ILOGB0 / FP_ILOGBNAN), and picolibc
 * and the host pick different ones, so a host fast path would silently break
 * ON/OFF transparency on exactly those inputs.
 *
 * Manual switch: -DTCM_RT_LIBM_EXACT_LOCAL=1, or edit here.  It is
 * intentionally not a CMake option -- a per-build diagnostic, not a
 * configuration axis.  NaN payload bits remain don't-care under either
 * setting (project policy). */
#ifndef TCM_RT_LIBM_EXACT_LOCAL
#define TCM_RT_LIBM_EXACT_LOCAL 1
#endif

#endif /* TCRV_EMULATOR_MMIORT_H */