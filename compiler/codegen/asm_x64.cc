/* codegen/asm_x64.cc - 7 whitelisted mnemonics to machine code.
 *
 * Byte forms follow the reference output, not equivalent encodings from the manual: the only
 * criterion here is byte-for-byte equality with the reference.
 */
#include "asm_x64.hh"

#include <cstddef>

namespace simplexc {
namespace codegen {
namespace asm_x64 {

namespace {

enum class Width { k8, k32, k64 };

struct RegInfo {
  const char *name;
  unsigned code; /* 0..15; REX.B / REX.R carry the high bits */
  Width width;
};

/* All three widths are listed: 8-bit names are needed for `mov al,0`, and r8-r15 are needed
 * because the reference's asm vregs land there (`49 89 c0` = `mov r8,rax`). */
constexpr RegInfo kRegs[] = {
    {"rax", 0, Width::k64},   {"rcx", 1, Width::k64},
    {"rdx", 2, Width::k64},   {"rbx", 3, Width::k64},
    {"rsp", 4, Width::k64},   {"rbp", 5, Width::k64},
    {"rsi", 6, Width::k64},   {"rdi", 7, Width::k64},
    {"r8", 8, Width::k64},    {"r9", 9, Width::k64},
    {"r10", 10, Width::k64},  {"r11", 11, Width::k64},
    {"r12", 12, Width::k64},  {"r13", 13, Width::k64},
    {"r14", 14, Width::k64},  {"r15", 15, Width::k64},

    {"eax", 0, Width::k32},   {"ecx", 1, Width::k32},
    {"edx", 2, Width::k32},   {"ebx", 3, Width::k32},
    {"esp", 4, Width::k32},   {"ebp", 5, Width::k32},
    {"esi", 6, Width::k32},   {"edi", 7, Width::k32},
    {"r8d", 8, Width::k32},   {"r9d", 9, Width::k32},
    {"r10d", 10, Width::k32}, {"r11d", 11, Width::k32},
    {"r12d", 12, Width::k32}, {"r13d", 13, Width::k32},
    {"r14d", 14, Width::k32}, {"r15d", 15, Width::k32},

    {"al", 0, Width::k8},     {"cl", 1, Width::k8},
    {"dl", 2, Width::k8},     {"bl", 3, Width::k8},
    {"spl", 4, Width::k8},    {"bpl", 5, Width::k8},
    {"sil", 6, Width::k8},    {"dil", 7, Width::k8},
    {"r8b", 8, Width::k8},    {"r9b", 9, Width::k8},
    {"r10b", 10, Width::k8},  {"r11b", 11, Width::k8},
    {"r12b", 12, Width::k8},  {"r13b", 13, Width::k8},
    {"r14b", 14, Width::k8},  {"r15b", 15, Width::k8},
};

const RegInfo *find_reg(const std::string &name) {
  for (const RegInfo &r : kRegs) {
    if (name == r.name)
      return &r;
  }
  return nullptr;
}

/* The 7 whitelisted mnemonics. `nop` is not among them: the reference answers
 * `Unsupported instruction nop.` and so do we. */
constexpr const char *kMnemonics[] = {
    "mov", "idiv", "shl", "or", "rdtsc", "rep movsb", "rep stosb",
};

enum class Kind { kReg, kSlot, kImm };

struct Operand {
  Kind kind;
  const RegInfo *reg;
  const Slot *slot;
  std::int64_t imm;
};

/* Decimal and 0x/0X hex only (no octal: `10` is ten, and reading `010` as eight has no basis).
 * Values beyond imm32 are rejected, not truncated: the reference only emitted <=0xFFFFFFFF on live
 * paths. */
bool parse_imm(const std::string &text, std::int64_t *out, std::string *error) {
  std::size_t i = 0;
  bool neg = false;
  if (i < text.size() && (text[i] == '+' || text[i] == '-')) {
    neg = text[i] == '-';
    ++i;
  }
  bool hex = i + 1 < text.size() && text[i] == '0' &&
             (text[i + 1] == 'x' || text[i + 1] == 'X');
  if (hex)
    i += 2;
  if (i == text.size()) {
    *error = "operand has no digits: '" + text + "'";
    return false;
  }
  const int base = hex ? 16 : 10;
  std::int64_t value = 0;
  for (; i < text.size(); ++i) {
    const char c = text[i];
    int digit = -1;
    if (c >= '0' && c <= '9')
      digit = c - '0';
    else if (hex && c >= 'a' && c <= 'f')
      digit = c - 'a' + 10;
    else if (hex && c >= 'A' && c <= 'F')
      digit = c - 'A' + 10;
    if (digit < 0 || digit >= base) {
      *error = "immediate '" + text + "' has non-digit chars";
      return false;
    }
    value = value * base + digit;
    if (value > 0x7FFFFFFF) {
      *error = "immediate '" + text +
               "' exceeds imm32 (the reference only emitted <=0x7FFFFFFF "
               "on live paths)";
      return false;
    }
  }
  *out = neg ? -value : value;
  return true;
}

bool classify(const std::string &text, const std::vector<Slot> &slots,
              Operand *out, std::string *error) {
  if (const RegInfo *reg = find_reg(text)) {
    out->kind = Kind::kReg;
    out->reg = reg;
    out->slot = nullptr;
    out->imm = 0;
    return true;
  }
  if (!text.empty() && text[0] == '$') {
    const std::string name = text.substr(1);
    for (const Slot &slot : slots) {
      if (slot.name == name) {
        out->kind = Kind::kSlot;
        out->reg = nullptr;
        out->slot = &slot;
        out->imm = 0;
        return true;
      }
    }
    *error = "'" + text +
             "' has no matching stack slot (slot offsets come from the "
             "caller; see asm_x64.hh Slot)";
    return false;
  }
  if (!text.empty() && (text[0] == '-' || text[0] == '+' ||
                        (text[0] >= '0' && text[0] <= '9'))) {
    out->kind = Kind::kImm;
    out->reg = nullptr;
    out->slot = nullptr;
    return parse_imm(text, &out->imm, error);
  }
  *error = "operand '" + text +
           "' not recognized: not a register, immediate, or $slot "
           "(param names must be resolved to registers by the caller)";
  return false;
}

class Bytes {
public:
  void put(unsigned b) { out_.push_back(static_cast<std::uint8_t>(b)); }

  /* REX: W bit plus the R/B high bits of the register numbers; omitted when it would be 0x40. */
  void rex(bool w, bool r, bool b) {
    const unsigned rex = 0x40 | (w ? 8u : 0u) | (r ? 4u : 0u) | (b ? 1u : 0u);
    if (rex != 0x40)
      put(rex);
  }

  void imm32(std::int64_t v) {
    const std::uint32_t u = static_cast<std::uint32_t>(v);
    for (int shift = 0; shift < 32; shift += 8)
      put((u >> shift) & 0xFFu);
  }

  void modrm(unsigned mod, unsigned reg, unsigned rm) {
    put(((mod & 3u) << 6) | ((reg & 7u) << 3) | (rm & 7u));
  }

  /* rsp-relative disp32: mod=10, rm=100 (SIB), sib=0x24 (base=rsp, no index, scale=1).
   * Always disp32, never shrunk to disp8: the offset comes from the caller and the encoder cannot
   * see its range, while both choices would encode the same source instruction to different
   * lengths. */
  void rsp_disp32(unsigned reg, std::int32_t offset) {
    modrm(2, reg, 4);
    put(0x24);
    imm32(offset);
  }

  std::vector<std::uint8_t> take() { return std::move(out_); }

private:
  std::vector<std::uint8_t> out_;
};

Result fail(std::string message) {
  Result r;
  r.ok = false;
  r.error = std::move(message);
  return r;
}

Result done(Bytes *bytes) {
  Result r;
  r.ok = true;
  r.bytes = bytes->take();
  return r;
}

Result encode_mov(const std::vector<std::string> &ops,
                  const std::vector<Slot> &slots, std::string *error) {
  if (ops.size() != 2)
    return fail("mov needs exactly 2 operands (source form: `mov dst, src`)");
  Operand dst;
  Operand src;
  if (!classify(ops[0], slots, &dst, error) ||
      !classify(ops[1], slots, &src, error)) {
    return fail(*error);
  }

  Bytes b;
  /* reg <- reg: 89 /r (MOV r/m64, r64) with REX.W. */
  if (dst.kind == Kind::kReg && src.kind == Kind::kReg) {
    if (dst.reg->width != Width::k64 || src.reg->width != Width::k64) {
      return fail(
          "mov reg,reg only supports the 64-bit form (the reference only "
          "emitted 48 89 /r): '" +
          ops[0] + "' / '" + ops[1] + "'");
    }
    b.rex(true, src.reg->code >= 8, dst.reg->code >= 8);
    b.put(0x89);
    b.modrm(3, src.reg->code, dst.reg->code);
    return done(&b);
  }

  /* reg <- imm: B8+rd id, always the 32-bit form without REX.W, matching the reference
     * (`mov rcx,32` -> b9 20 00 00 00; even 8-bit `mov al,0` emits b8 00 00 00 00, i.e. 8-bit names
     * normalize to their 32-bit parent). Semantically this zero-extends to 64 bits. */
  if (dst.kind == Kind::kReg && src.kind == Kind::kImm) {
    const unsigned code = dst.reg->code;
    b.rex(false, false, code >= 8);
    b.put(0xB8 + (code & 7u));
    b.imm32(src.imm);
    return done(&b);
  }

  /* `$name` is a source local variable -> one rsp-relative access (store or load).
   * This shape has no reference bytes: the reference promoted locals to vregs and never emitted a
   * memory form. */
  if (dst.kind == Kind::kSlot && src.kind == Kind::kReg) {
    if (src.reg->width != Width::k64) {
      return fail("write $slot only supports 64-bit registers ('" + ops[1] +
                  "')");
    }
    b.rex(true, src.reg->code >= 8, false);
    b.put(0x89);
    b.rsp_disp32(src.reg->code, dst.slot->offset);
    return done(&b);
  }
  if (dst.kind == Kind::kSlot && src.kind == Kind::kImm) {
    if (src.imm < -0x80000000LL || src.imm > 0x7FFFFFFFLL) {
      return fail("write $slot immediate '" + ops[1] +
                  "' exceeds imm32 (C7 /0 sign-extends)");
    }
    b.rex(true, false, false);
    b.put(0xC7);
    b.rsp_disp32(0, dst.slot->offset); /* /0 = MOV r/m64, imm32 */
    b.imm32(src.imm);
    return done(&b);
  }
  if (dst.kind == Kind::kReg && src.kind == Kind::kSlot) {
    if (dst.reg->width != Width::k64) {
      return fail("read $slot only supports 64-bit registers ('" + ops[0] +
                  "')");
    }
    b.rex(true, dst.reg->code >= 8, false);
    b.put(0x8B);
    b.rsp_disp32(dst.reg->code, src.slot->offset);
    return done(&b);
  }
  return fail("mov operand pair not in whitelist ('" + ops[0] + "', '" +
              ops[1] +
              "'): only reg<-reg / reg<-imm / $slot<-reg / "
              "$slot<-imm / reg<-$slot");
}

Result encode_idiv(const std::vector<std::string> &ops,
                   const std::vector<Slot> &slots, std::string *error) {
  if (ops.size() != 1)
    return fail("idiv needs exactly 1 operand");
  Operand src;
  if (!classify(ops[0], slots, &src, error))
    return fail(*error);
  if (src.kind != Kind::kReg || src.reg->width != Width::k64) {
    return fail("idiv only supports 64-bit registers ('" + ops[0] + "')");
  }
  Bytes b;
  b.rex(true, false, src.reg->code >= 8);
  b.put(0xF7);
  b.modrm(3, 7, src.reg->code); /* /7 = IDIV */
  return done(&b);
}

Result encode_shl(const std::vector<std::string> &ops,
                  const std::vector<Slot> &slots, std::string *error) {
  if (ops.size() != 2)
    return fail("shl needs exactly 2 operands (source form: `shl dst, cl`)");
  Operand dst;
  Operand count;
  if (!classify(ops[0], slots, &dst, error) ||
      !classify(ops[1], slots, &count, error)) {
    return fail(*error);
  }
  if (dst.kind != Kind::kReg || dst.reg->width != Width::k64) {
    return fail("shl only supports 64-bit destination registers ('" + ops[0] +
                "')");
  }
  if (count.kind != Kind::kReg || count.reg->name != std::string("cl")) {
    return fail(
        "shl only supports a cl count (live paths only have `shl rdx, cl`; "
        "other forms have no reference bytes)");
  }
  Bytes b;
  b.rex(true, false, dst.reg->code >= 8);
  b.put(0xD3); /* D3 /4 = SHL r/m64, CL */
  b.modrm(3, 4, dst.reg->code);
  return done(&b);
}

Result encode_or(const std::vector<std::string> &ops,
                 const std::vector<Slot> &slots, std::string *error) {
  if (ops.size() != 2)
    return fail("or needs exactly 2 operands (source form: `or dst, src`)");
  Operand dst;
  Operand src;
  if (!classify(ops[0], slots, &dst, error) ||
      !classify(ops[1], slots, &src, error)) {
    return fail(*error);
  }
  if (dst.kind != Kind::kReg || dst.reg->width != Width::k64 ||
      src.kind != Kind::kReg || src.reg->width != Width::k64) {
    return fail("or only supports 64-bit reg,reg ('" + ops[0] + "', '" +
                ops[1] + "')");
  }
  Bytes b;
  b.rex(true, src.reg->code >= 8, dst.reg->code >= 8);
  b.put(
      0x09); /* 09 /r = OR r/m64, r64: destination is modrm.rm, source is modrm.reg */
  b.modrm(3, src.reg->code, dst.reg->code);
  return done(&b);
}

} // namespace

bool mnemonic_supported(const std::string &mnemonic) {
  for (const char *name : kMnemonics) {
    if (mnemonic == name)
      return true;
  }
  return false;
}

bool is_register(const std::string &name) { return find_reg(name) != nullptr; }

/* The three spellings of one hardware register share `code` (0..15), one row per width, so
 * finding another width is a table scan; a missing width means the spelling does not exist. */
std::string reg_parent(const std::string &name) {
  const RegInfo *reg = find_reg(name);
  if (reg == nullptr)
    return std::string();
  if (reg->width == Width::k64)
    return name;
  for (const RegInfo &r : kRegs) {
    if (r.code == reg->code && r.width == Width::k64)
      return r.name;
  }
  return std::string();
}

std::string reg32_name(const std::string &name) {
  const RegInfo *reg = find_reg(name);
  if (reg == nullptr)
    return std::string();
  if (reg->width == Width::k32)
    return name;
  for (const RegInfo &r : kRegs) {
    if (r.code == reg->code && r.width == Width::k32)
      return r.name;
  }
  return std::string();
}

Result encode(const Inst &inst, const std::vector<Slot> &slots) {
  if (!mnemonic_supported(inst.mnemonic)) {
    return fail(
        "Unsupported instruction " + inst.mnemonic +
        ". (this module only covers the 7 live-code whitelist mnemonics: "
        "mov / idiv / shl / or / rdtsc / rep movsb / rep stosb)");
  }
  std::string error;
  if (inst.mnemonic == "mov")
    return encode_mov(inst.ops, slots, &error);
  if (inst.mnemonic == "idiv")
    return encode_idiv(inst.ops, slots, &error);
  if (inst.mnemonic == "shl")
    return encode_shl(inst.ops, slots, &error);
  if (inst.mnemonic == "or")
    return encode_or(inst.ops, slots, &error);
  if (!inst.ops.empty()) {
    return fail(inst.mnemonic + " takes no operands (bare mnemonic in source)");
  }
  Bytes b;
  if (inst.mnemonic == "rdtsc") {
    b.put(0x0F);
    b.put(0x31);
  } else if (inst.mnemonic == "rep movsb") {
    b.put(0xF3);
    b.put(0xA4);
  } else {
    b.put(0xF3); /* rep stosb */
    b.put(0xAA);
  }
  return done(&b);
}

} // namespace asm_x64
} // namespace codegen
} // namespace simplexc
