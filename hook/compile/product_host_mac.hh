/* product_host_mac.hh - host shims called by the product (macOS).
 *
 * They exist because the two names in stdlib_prefix_mac.si do not have the same
 * shape as the POSIX functions of the same name, so binding them straight to
 * libc gets the wrong thing (symptom: clock always 0, nanosleep returning at
 * once):
 *
 *   `lib_system.'_nanosleep'(seconds, nanoseconds)`  - two integers, not a timespec*
 *   `Time lib_system.'_clock_gettime'()`             - zero arguments, returns ns
 *
 * The reference implementation wraps them inside its own dylib the same way
 * (_wrap_nanosleep / _wrap_clock_gettime; the latter runs clock_gettime(0, &ts)
 * then returns sec*1e9+nsec), and the product bakes in those wrapper addresses
 * rather than libc's. This reproduces that.
 */
#pragma once

#include <stdint.h>

/* Same as _wrap_nanosleep: seconds + nanoseconds, turned into a timespec for
 * libc. */
void tc_host_nanosleep(int64_t seconds, int64_t nanoseconds);

/* Same as _wrap_clock_gettime: nanoseconds of CLOCK_REALTIME. */
uint64_t tc_host_clock_gettime_ns(void);
