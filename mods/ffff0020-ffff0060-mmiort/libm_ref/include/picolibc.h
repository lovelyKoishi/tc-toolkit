/* Minimal picolibc configuration header for the host-side reference model.
 *
 * WHY THIS FILE EXISTS
 * --------------------
 * The files under mmiort/libm_ref/picolibc/src/ are verbatim copies of the
 * picolibc translation units that the guest hands over.  They include
 * picolibc's own headers, which pull in <picolibc.h> -- a *generated* config
 * header.  The emulator used to reach for the guest's copy at
 * toolchains/sysroot/usr/include/picolibc.h, which is wrong twice over:
 *
 *   1. sysroot is a BUILD OUTPUT, not source.  Every guest configure rewrites
 *      it, so a host build could silently change meaning depending on which
 *      guest tree was configured last.  (This shared-mutable-state hazard has
 *      already produced one 36% phantom regression; see the design doc §17.4.)
 *   2. That file also enables guest-only features -- __SEMIHOST, __TINY_STDIO,
 *      __GLOBAL_ERRNO, POSIX_CONSOLE, __NANO_MALLOC -- for host TUs that then
 *      link against the HOST libc.  None of that belongs here.
 *
 * Only three macros in the whole of picolibc's libm depend on this header
 * (verified by grepping libm/common and libc/include/math.h):
 *   __OBSOLETE_MATH_FLOAT  22 uses   selects the fdlibm float algorithms
 *   __OBSOLETE_MATH_DOUBLE 15 uses   selects the fdlibm double algorithms
 *   __IEEE_LIBM             2 uses   legacy "IEEE libm" switch
 *
 * They must match what the guest's picolibc was built with, otherwise the
 * reference model and the guest run DIFFERENT algorithms and -mmiort=verify
 * compares apples to oranges.  values below are that configuration.
 *
 * If the guest picolibc is ever reconfigured (e.g. obsolete math turned off),
 * this file must be updated in the same commit.  test/mmiort's verify mode is
 * what catches a missed update: the bit-for-bit comparison starts failing.
 */
#pragma once

#define __IEEE_LIBM 1

#define __OBSOLETE_MATH_FLOAT 1
#define __OBSOLETE_MATH_DOUBLE 1
