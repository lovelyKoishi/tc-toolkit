/* macho.hh - macOS assembler: Mach-O objects -> blob that the game can JIT.
 *
 * Same contract as coff.hh (shared types in common.hh); only the object format and the
 * accepted relocations differ.
 *
 * Layout: bytes[0:8] is the header word, machine code from +8, entry_off relative to the
 * code start. Internal references are all PC-relative; external functions go through
 * 16-byte code stubs (ldr x16,#8 ; br x16 ; .quad addr).
 *
 * Sections: [text][rdata][data][bss] then the code stubs. With data_delta != 0, data/bss
 * leave the image and the image becomes [text][rdata][stubs][init bytes][descriptor]; the
 * external artifact format (header + entry offset) is unchanged.
 *
 * Accepted ARM64 relocations: BRANCH26 (local branch patched in place, undefined symbol
 * goes to a code stub), PAGE21 + PAGEOFF12 (adrp plus page offset, ADDEND supported),
 * UNSIGNED (dropped together with __compact_unwind). GOT_LOAD_* / TLVP_* are rejected:
 * the artifact is a position-independent raw image with no GOT, and codegen sets
 * LLVMRelocStatic so they do not occur.
 */
#pragma once

#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

#include "assemble/common.hh"
#include "assemble/extern_resolver.hh"

namespace tc {

struct MachOOptions {
  /* Whether the header word sets bit62 (on Windows that means "game does not free").
   * The mac reference artifact writes the plain length and there is no evidence yet of
   * how the game disposes of the memory, so this is a switch; default true, which is safe
   * even if the game frees through its own allocator. */
  bool header_no_free_bit = true;

  /* Place data/bss at code base + data_delta; 0 keeps them inside the image.
   *
   * They must live outside when the game runs the artifact in a MAP_JIT region with W^X
   * (pthread_jit_write_protect_np): the thread is execute-only for writes, so storing to a
   * global inside the image faults, and mprotect / MAP_FIXED / munmap on a JIT page are
   * refused by the kernel. A plain anonymous writable page is the only workable shape.
   * The image keeps the init bytes (read-only) and a descriptor; the entry shim asks the
   * host to mmap the data region and copy them in. adrp offsets use the compile-time
   * data_delta, so position independence is unaffected.
   *
   * Must exceed the game's JIT region (20 MB observed) and be page aligned. */
  uint64_t data_delta = 0;
};

/* Descriptor at the end of the image for the entry shim (right after the stubs). All
 * fields are offsets/lengths relative to the code base: the artifact runs at an arbitrary
 * address, so absolute addresses are only computed at run time. tc_mac_setup reads it on
 * the host side. */
struct MachODataDesc {
  uint32_t magic; /* 'TCM1' */
  uint32_t
      code_len; /* total code region length (copied wholesale on relocation) */
  uint32_t entry_off;
  uint32_t data_len; /* data + bss length (host does page alignment) */
  uint32_t init_off; /* init bytes offset inside the image */
  uint32_t init_len; /* init bytes length (bss not copied; mmap zero-fills) */
  uint32_t delta;    /* code base -> data base */
  uint32_t reserved;
};
constexpr uint32_t kMachODataDescMagic = 0x54434D31u; /* 'TCM1' */

/* Default data distance from code: must exceed the game's JIT region (20 MB observed) and
 * be page aligned, with headroom for the kernel to place both ranges side by side. */
constexpr uint64_t kMachODataDelta = 0x02000000ull; /* 32 MB */

/* Assemble: objs are given in link order (order affects layout and artifact bytes);
 * entry_symbol is the entry symbol name (Mach-O spelling, with leading underscore). */
AsmResult assemble_macho(const std::vector<ObjectFile> &objs,
                         std::string_view entry_symbol, ExternResolver &externs,
                         const AsmOptions &opts = {},
                         const MachOOptions &macho = {});

} // namespace tc
