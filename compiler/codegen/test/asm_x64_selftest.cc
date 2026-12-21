/* codegen/asm_x64_selftest.cc - expectations for the `asm_x64` encoder (not on the product path).
 *
 * Each source instruction must produce one fixed byte string. Case names carry the origin:
 *   - `ref`: bytes measured in the reference compiler output (`work/tmp/asmx64/`), with the
 *     offset recorded in the case's `why`. These must not change -- they define "byte-identical
 *     to the reference".
 *   - `own`: shapes the reference never emits (`$name` slot access), pinned to this module's own
 *     convention so it cannot drift silently.
 * Negative cases (nop, unresolved parameter name, missing slot, immediate out of range) must fail
 * with the expected fragment in the error string.
 *
 * Usage: asm_x64_selftest, exit 0 = all PASS, 1 = some case FAILs.
 */
#include "../asm_x64.hh"

#include <cstdint>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

namespace {

namespace ax = simplexc::codegen::asm_x64;

int g_total = 0;
int g_failed = 0;

ax::Inst inst(const std::string &mnemonic, std::vector<std::string> ops) {
  ax::Inst i;
  i.mnemonic = mnemonic;
  i.ops = std::move(ops);
  return i;
}

std::string hex(const std::vector<std::uint8_t> &bytes) {
  static const char *kDigits = "0123456789abcdef";
  std::string out;
  for (std::size_t i = 0; i < bytes.size(); ++i) {
    if (i != 0)
      out.push_back(' ');
    out.push_back(kDigits[bytes[i] >> 4]);
    out.push_back(kDigits[bytes[i] & 0xF]);
  }
  return out;
}

struct OkCase {
  std::string name;
  ax::Inst inst;
  std::vector<ax::Slot> slots;
  std::vector<std::uint8_t> want;
  std::string why;
};

struct BadCase {
  std::string name;
  ax::Inst inst;
  std::vector<ax::Slot> slots;
  std::string want_error; /* fragment that must appear in the error string */
};

const std::vector<ax::Slot> kResultSlot = {{"result", -8}};

/* Expected bytes are ordered by offset in the reference output: adjacent cases in one section
 * come from one contiguous instruction stream. */
const std::vector<OkCase> &ok_cases() {
  static const std::vector<OkCase> cases = {
      /* get_cycle_count: a1_copy.bin 0x2175..0x2193 */
      {"1  mov rcx,32 (ref a1@0x217f)",
       inst("mov", {"rcx", "32"}),
       {},
       {0xB9, 0x20, 0x00, 0x00, 0x00},
       "the reference emits the 32-bit form, not 48 c7 c1 20 00 00 00"},
      {"2  rdtsc(ref a1@0x217a)", inst("rdtsc", {}), {}, {0x0F, 0x31}, ""},
      {"3  shl rdx,cl(ref a1@0x2187)",
       inst("shl", {"rdx", "cl"}),
       {},
       {0x48, 0xD3, 0xE2},
       ""},
      {"4  or rax,rdx(ref a1@0x218d)",
       inst("or", {"rax", "rdx"}),
       {},
       {0x48, 0x09, 0xD0},
       ""},
      {"5  mov rdx,rcx (ref a1@0x217c, same table as glue)",
       inst("mov", {"rdx", "rcx"}),
       {},
       {0x48, 0x89, 0xCA},
       "the version glue around `mov rcx,32` in source uses this table"},

      /* memory_copy: a1@0x2196..0x21a3, the same span as t4_named_params */
      {"6  mov rsi,0x3000(ref a1@0x2196)",
       inst("mov", {"rsi", "0x3000"}),
       {},
       {0xBE, 0x00, 0x30, 0x00, 0x00},
       "param a inlined as a Ptr constant gives this byte string"},
      {"7  mov rdi,0x4000(ref t4@0x2175)",
       inst("mov", {"rdi", "0x4000"}),
       {},
       {0xBF, 0x00, 0x40, 0x00, 0x00},
       ""},
      {"8  rep movsb(ref a1@0x21a3)",
       inst("rep movsb", {}),
       {},
       {0xF3, 0xA4},
       ""},

      /* memory_clear: a2_clear.bin 0x2184..0x2191 + prefix body 0x6e6 */
      {"9  mov al,0(ref a1@0x6e6)",
       inst("mov", {"al", "0"}),
       {},
       {0xB8, 0x00, 0x00, 0x00, 0x00},
       "the reference normalizes 8-bit names to the 32-bit eax form "
       "(b0 00 is not what it emits)"},
      {"10 mov rdi,0x5000(ref a2@0x2189)",
       inst("mov", {"rdi", "0x5000"}),
       {},
       {0xBF, 0x00, 0x50, 0x00, 0x00},
       ""},
      {"11 rep stosb(ref a2@0x2191)",
       inst("rep stosb", {}),
       {},
       {0xF3, 0xAA},
       ""},

      /* breakpoint: a3_breakpoint.bin 0x215e..0x2168 */
      {"12 mov rcx,0(ref a3@0x215e)",
       inst("mov", {"rcx", "0"}),
       {},
       {0xB9, 0x00, 0x00, 0x00, 0x00},
       ""},
      {"13 mov rdx,0(ref a3@0x2163)",
       inst("mov", {"rdx", "0"}),
       {},
       {0xBA, 0x00, 0x00, 0x00, 0x00},
       ""},
      {"14 idiv rcx(ref a3@0x2168)",
       inst("idiv", {"rcx"}),
       {},
       {0x48, 0xF7, 0xF9},
       ""},

      /* REX.R/B bits: high registers (ref includes 49 89 c0 = mov r8,rax) */
      {"15 mov r8,rax(ref a1@0x14bc)",
       inst("mov", {"r8", "rax"}),
       {},
       {0x49, 0x89, 0xC0},
       ""},
      {"16 mov rax,rcx(ref a2@0x6dc)",
       inst("mov", {"rax", "rcx"}),
       {},
       {0x48, 0x89, 0xC8},
       ""},

      /* `$name` slot access (own convention: the reference emits no memory access) */
      {"17 mov $result,rax (own, slot -8)",
       inst("mov", {"$result", "rax"}),
       kResultSlot,
       {0x48, 0x89, 0x84, 0x24, 0xF8, 0xFF, 0xFF, 0xFF},
       "the reference lowers it to two register movs, 48 89 c3 + 48 89 dd, "
       "never [rsp+off]"},
      {"18 mov rbx,$result (own, slot -8)",
       inst("mov", {"rbx", "$result"}),
       kResultSlot,
       {0x48, 0x8B, 0x9C, 0x24, 0xF8, 0xFF, 0xFF, 0xFF},
       ""},
      {"19 mov $result,0 (own, slot 16)",
       inst("mov", {"$result", "0"}),
       {{"result", 16}},
       {0x48, 0xC7, 0x84, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00},
       "C7 /0 imm32 sign-extends to 64 bits"},
  };
  return cases;
}

const std::vector<BadCase> &bad_cases() {
  static const std::vector<BadCase> cases = {
      {"B1 nop outside whitelist (reference: Unsupported instruction nop.)",
       inst("nop", {}),
       {},
       "Unsupported instruction nop"},
      {"B2 add unsupported too (the reference dll table has add, but live "
       "paths do not use it)",
       inst("add", {"rax", "rdx"}),
       {},
       "Unsupported instruction add"},
      {"B3 param name not resolved to a register by the caller",
       inst("mov", {"rsi", "source"}),
       {},
       "not recognized"},
      {"B4 $slot name has no matching offset", inst("mov", {"$missing", "rax"}),
       kResultSlot, "no matching stack slot"},
      {"B5 immediate exceeds imm32",
       inst("mov", {"rcx", "0x100000000"}),
       {},
       "exceeds imm32"},
      {"B6 shl only supports a cl count",
       inst("shl", {"rdx", "cl2"}),
       {},
       "not recognized"},
      {"B7 rdtsc takes no operands",
       inst("rdtsc", {"rax"}),
       {},
       "takes no operands"},
      {"B8 mov reg,reg only supports 64-bit",
       inst("mov", {"eax", "ecx"}),
       {},
       "only supports the 64-bit form"},
  };
  return cases;
}

void run_ok(const OkCase &c) {
  ++g_total;
  const ax::Result r = ax::encode(c.inst, c.slots);
  const bool good = r.ok && r.bytes == c.want;
  if (good) {
    std::cout << "PASS " << c.name << "  -> " << hex(r.bytes) << "\n";
    return;
  }
  ++g_failed;
  std::cout << "FAIL " << c.name << "\n  expected " << hex(c.want)
            << "\n  actual " << (r.ok ? hex(r.bytes) : ("<failed> " + r.error))
            << "\n";
  if (!c.why.empty())
    std::cout << "  rationale: " << c.why << "\n";
}

void run_bad(const BadCase &c) {
  ++g_total;
  const ax::Result r = ax::encode(c.inst, c.slots);
  if (!r.ok && r.error.find(c.want_error) != std::string::npos) {
    std::cout << "PASS " << c.name << "  -> failed: " << r.error << "\n";
    return;
  }
  ++g_failed;
  std::cout << "FAIL " << c.name << "\n  expected failure with error "
            << "containing \"" << c.want_error << "\", got "
            << (r.ok ? ("encoded " + hex(r.bytes))
                     : ("failure without that fragment: " + r.error))
            << "\n";
}

/* Whitelist boundary: the seven mnemonics above are in `mnemonic_supported`, `nop` is not. Kept
 * separate because the coarse "may this block pass?" filter uses it, not `encode`'s side effect. */
void run_whitelist() {
  const std::vector<std::string> inside = {
      "mov", "idiv", "shl", "or", "rdtsc", "rep movsb", "rep stosb"};
  for (const std::string &m : inside) {
    ++g_total;
    if (ax::mnemonic_supported(m)) {
      std::cout << "PASS whitelist contains " << m << "\n";
    } else {
      ++g_failed;
      std::cout << "FAIL whitelist missing " << m << "\n";
    }
  }
  ++g_total;
  if (!ax::mnemonic_supported("nop")) {
    std::cout << "PASS whitelist excludes nop\n";
  } else {
    ++g_failed;
    std::cout << "FAIL whitelist wrongly includes nop\n";
  }
}

} // namespace

int main() {
  std::cout
      << "asm_x64_selftest: encoding of 7 whitelist mnemonics / slot access / "
         "whitelist failures\n\n";
  for (const OkCase &c : ok_cases())
    run_ok(c);
  for (const BadCase &c : bad_cases())
    run_bad(c);
  run_whitelist();

  std::cout << "\ntotal " << g_total << " cases: PASS " << (g_total - g_failed)
            << ", FAIL " << g_failed << "\n";
  if (g_failed == 0) {
    std::cout << "result: all PASS\n";
    return 0;
  }
  std::cout << "result: " << g_failed
            << " FAIL -- `ref` expectations must not be changed (they define "
               "the byte-exact alignment); check asm_x64.cc first\n";
  return 1;
}
