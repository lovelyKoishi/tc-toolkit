/* codegen/asm_x64.hh - encoder for stdlib `asm x86_64 { ... }` blocks (pure functions, not part
 * of the compile pipeline).
 *
 * Whitelist only: mov / idiv / shl / or / rdtsc / rep movsb / rep stosb, with no memory operands,
 * labels, `define`, or os labels; anything else is an error. The reference compiler treats register
 * names in a block as mutable source variables and inserts version glue, so only a single source
 * instruction is encoded here; glue and register allocation belong to the caller.
 *
 * Byte forms follow the reference output, not the x86 manual: `mov reg, imm` always uses the 32-bit
 * form (even 8-bit `mov al,0` emits b8 00 00 00 00), which is what byte-for-byte equality requires.
 */
#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace simplexc {
namespace codegen {
namespace asm_x64 {

/* One source instruction: mnemonic plus operands, kept as source strings.
 * Two-word forms stay whole (`mnemonic = "rep movsb"`). */
struct Inst {
  std::string mnemonic;
  std::vector<std::string> ops;
};

/* A `$name` operand is a source local variable (`mov $result, rax`). The offset comes from the
 * caller: frame layout is not the encoder's concern, it only turns the slot into one rsp-relative
 * access (`mov [rsp+off], reg` / `mov reg, [rsp+off]`). */
struct Slot {
  std::string name;    /* source name without the `$` */
  std::int32_t offset; /* byte offset from rsp (may be negative) */
};

/* On success `bytes` holds the machine code and `error` is empty; on failure `bytes` is empty and
 * `error` is a human-readable message. No exceptions: failures are expected (unsupported mnemonic
 * or operand) and the caller collects them per instruction. */
struct Result {
  bool ok = false;
  std::vector<std::uint8_t> bytes;
  std::string error;
};

/* Encodes one instruction; `slots` is consulted only when the instruction uses `$name` (a name with
 * no matching slot is a failure). */
Result encode(const Inst &inst, const std::vector<Slot> &slots);

/* Whitelist check on the mnemonic only (no operand check): coarse gating and tests. */
bool mnemonic_supported(const std::string &mnemonic);

/* True if the operand is a hardware register name (8/32/64-bit spellings).
 * The encodable register set and "is a register" must be the same table, otherwise the two drift. */
bool is_register(const std::string &name);

/* Parent name of a register (`al` / `eax` / `rax` -> `rax`, `cl` -> `rcx`); empty if not a
 * register. Inline asm clobbers may only name the parent. */
std::string reg_parent(const std::string &name);

/* 32-bit spelling of a register (`rdi` / `dil` / `edi` -> `edi`); empty if not a register. The
 * reference emits the 32-bit form (`bf imm32`) for `mov rdi, <imm>`, so constant loads need this
 * name to match it byte for byte. */
std::string reg32_name(const std::string &name);

} // namespace asm_x64
} // namespace codegen
} // namespace simplexc
