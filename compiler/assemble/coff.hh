/* coff.hh - COFF objects -> blob that the game can JIT (shared types in common.hh).
 *
 * Accepts LLVM LLVMObjectFile output plus runtime/shim objects built by w64devkit g++.
 * Output Blob = 8-byte header + machine code; entry_off is relative to the machine code,
 * header word = out_len | (1<<62) (bit62: the game does not free the pointer).
 *
 * Rules: accept REL32/REL32_1..5 and ADDR64 relocations, anything else is
 * UnsupportedReloc; drop .pdata, .xdata, .debug*, .drectve whole; undefined symbols
 * become code stubs appended to .text, except __imp_* which get 8-byte data slots (the
 * caller dereferences those); emit only PC-relative references; zero-fill sections with
 * PointerToRawData == 0 (.bss) using SizeOfRawData.
 */
#pragma once

#include <string_view>
#include <vector>

#include "assemble/common.hh"
#include "assemble/extern_resolver.hh"

namespace tc {

AsmResult assemble(const std::vector<ObjectFile> &objs,
                   std::string_view entry_symbol, ExternResolver &resolver,
                   const AsmOptions &opt = {});

} // namespace tc
