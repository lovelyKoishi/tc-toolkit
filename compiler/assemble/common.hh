/* common.hh - format-independent assembler contract: input, output and status.
 *
 * coff.hh/coff.cc (Windows COFF, assemble) and macho.hh/macho.cc (macOS Mach-O,
 * assemble_macho) share these types. The output shape is the same for both: 8-byte
 * header + machine code, entry_off relative to the code start, header word carries bit62.
 */
#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace tc {

struct ObjectFile {
  std::string name; /* diagnostics only */
  std::vector<uint8_t> bytes;
};

struct AsmOptions {
  bool verbose = false;
  uint64_t max_blob = 64ull << 20; /* same limit as the forwarder dump() */
};

enum class AsmStatus {
  Ok,
  BadObject,        /* object file cannot be parsed */
  UndefinedSymbol,  /* external symbol resolution failed */
  UnsupportedReloc, /* relocation outside what this implementation accepts */
  TooLarge,         /* out_len exceeds AsmOptions::max_blob */
};

struct Blob {
  std::vector<uint8_t>
      bytes;              /* full artifact: bytes[0:8] = header, code from +8 */
  uint64_t entry_off = 0; /* relative to the code start */
  uint64_t out_len() const { return bytes.size(); }
  const uint8_t *code() const { return bytes.data() + 8; }
  uint64_t code_size() const { return bytes.size() - 8; }
};

/* Where an undefined symbol lands in the artifact. Host code needs this to tell extern
 * stubs apart from game addresses/constants, otherwise it would reject absolute system
 * library addresses.
 *   offset - relative to the code start (= blob+8), same frame as Blob::code();
 *   symbol - original object-file name (COFF __imp_ prefix and Mach-O leading _ kept),
 *            so callers can branch on the prefix the same way the assembler does. */
struct StubRef {
  uint64_t offset = 0;
  std::string symbol;
};

struct AsmResult {
  AsmStatus status{}; /* zero value is Ok (first enumerator) */
  std::string detail;
  Blob blob;
  /* Stats for reports and checks. */
  uint64_t text_size = 0, rdata_size = 0, data_size = 0, bss_size = 0;
  uint32_t stub_count = 0, reloc_count = 0;
  /* Placement of every resolved undefined symbol, in stub creation order. */
  std::vector<StubRef> stubs;

  /* Two more layout anchors: body_end = end of all input sections (= stubs_base by
   * definition), slots_base = start of the __imp_ data slot block. --offsets-out uses
   * them to convert object addresses into blob offsets. */
  uint64_t body_end = 0, stubs_base = 0, slots_base = 0;

  /* Where each input section landed: obj = input index (0-based), sec = section index
   * inside the object (1-based), matching .debug_line anchor convention. Sorted by
   * ascending blob_off (invariant guaranteed by each entry point). */
  struct SectionPlacement {
    uint32_t obj = 0;
    uint32_t sec = 0;
    std::string name;
    std::string cls;       /* "text" / "rdata" / "data" / "bss" */
    uint64_t blob_off = 0; /* relative to code start (= blob file index - 8) */
    uint64_t size = 0;
    uint64_t align = 1;
  };
  std::vector<SectionPlacement> sections;
  /* 0-based input indices of objects that carry .debug_line; only these have line
   * tables to expand for --offsets-out debug_lines[].anchors. */
  std::vector<uint32_t> debug_line_objs;
};

} // namespace tc
