/* mods_mmio_handler.hh - MMIO entry points emitted by generated code.
 * codegen emits the extern names tc_mods_mmio_write/read; four host sites take
 * their addresses for ExternResolver (simplexc_core.cc, core_selftest.cc,
 * hook/backend/simplexc_mac.cc, compiler/tools/cli/cli_mac.cc) and all include
 * this header, so signature changes live in one place.
 * Kept separate from mods_engine.hh: that is the shell->engine interface.
 * No extern "C": resolved by address, never by name lookup. If a dlsym fallback
 * is ever added, remember this. */
#pragma once

#include <cstdint>

/* Write stub. comp_base/comp_size = mod window, addr = offset in window, value.
 * Runs on the JIT thread: table lookup + indirect call only (no alloc, no lock).
 * Arg/return widths are fixed by codegen (i64/i32); keep codegen.cc in sync. */
void tc_mods_mmio_write(uint64_t comp_base, uint64_t comp_size, uint64_t addr,
                        uint64_t value);

/* Read stub. Generated code uses it as U32, so the return width is fixed at 32 bits. */
uint32_t tc_mods_mmio_read(uint64_t comp_base, uint64_t comp_size,
                           uint64_t addr);