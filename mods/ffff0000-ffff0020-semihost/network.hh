/* network.hh - NETWORK (op 6) host implementation (TCP primitives).
 * Static state only (handles 1..8), no threads, no alloc or lock in callbacks;
 * simulation runs on a single thread, bounded blocking is the explicit exception.
 * network_init runs once at load (policy + log); network_dispatch is called
 * from semihost.cc on CMD=6 and returns the RESULT value (>= 0xFFFF0000 is an
 * error code, constants in semihost.hh). */
#ifndef TCM_SEMIHOST_NETWORK_H
#define TCM_SEMIHOST_NETWORK_H

#include <cstdint>

#include "mods_abi.h"

namespace tcm {

/* Load-time init: parse policy (off / loopback / any) + log. engine may be NULL
 * (selftest); missing/unknown key defaults to loopback. */
void network_init(const TcModsEngine *engine);

/* CMD=6 dispatch; semihost.cc passes ARG0..ARG4 and the component window.
 * Returns the value written to RESULT. */
std::uint32_t network_dispatch(std::uint64_t ram_base, std::uint64_t ram_size,
                               std::uint32_t sub, std::uint32_t a1,
                               std::uint32_t a2, std::uint32_t a3,
                               std::uint32_t a4);

} // namespace tcm

#endif // TCM_SEMIHOST_NETWORK_H
