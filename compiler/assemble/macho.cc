/* macho.cc - Mach-O assembler; contract and rules in macho.hh. */
#include "macho.hh"

#include <algorithm>
#include <cstring>
#include <unordered_map>

namespace tc {
namespace {

constexpr uint32_t kMagic64 = 0xFEEDFACFu;
constexpr uint32_t kLC_SEGMENT_64 = 0x19;
constexpr uint32_t kLC_SYMTAB = 0x02;

/* ARM64 relocation types (Mach-O r_type). */
enum : uint8_t {
  R_UNSIGNED = 0,
  R_SUBTRACTOR = 1,
  R_BRANCH26 = 2,
  R_PAGE21 = 3,
  R_PAGEOFF12 = 4,
  R_GOT_LOAD_PAGE21 = 5,
  R_GOT_LOAD_PAGEOFF12 = 6,
  R_POINTER_TO_GOT = 7,
  R_TLVP_PAGE21 = 8,
  R_TLVP_PAGEOFF12 = 9,
  R_ADDEND = 10,
};

/* nlist_64 n_type bits. N_STAB != 0 marks debug symbols: they must not be skipped while
 * parsing, since relocations index the symbol table, only rejected when looked up. */
constexpr uint8_t N_STAB = 0xE0;
constexpr uint8_t N_TYPE = 0x0E;
constexpr uint8_t N_UNDF = 0x00;
constexpr uint8_t N_SECT = 0x0E;

constexpr uint64_t kStubSize = 16; /* ldr x16,#8 ; br x16 ; .quad addr */

uint32_t rd32(const uint8_t *p) {
  return uint32_t(p[0]) | uint32_t(p[1]) << 8 | uint32_t(p[2]) << 16 |
         uint32_t(p[3]) << 24;
}
uint64_t rd64(const uint8_t *p) {
  return uint64_t(rd32(p)) | (uint64_t(rd32(p + 4)) << 32);
}
void wr32(uint8_t *p, uint32_t v) {
  p[0] = uint8_t(v);
  p[1] = uint8_t(v >> 8);
  p[2] = uint8_t(v >> 16);
  p[3] = uint8_t(v >> 24);
}
void wr64(uint8_t *p, uint64_t v) {
  wr32(p, uint32_t(v));
  wr32(p + 4, uint32_t(v >> 32));
}

uint64_t align_up(uint64_t v, uint64_t a) {
  return a <= 1 ? v : (v + a - 1) / a * a;
}

/* C string at base+off, capped at len bytes so it stays inside this slice. Fixed 16-byte
 * name fields (sectname/segname) need not be NUL-terminated. */
std::string cstr(const uint8_t *base, size_t off, size_t len) {
  std::string s;
  for (size_t i = off; i < off + len && base[i] != 0; ++i)
    s.push_back(char(base[i]));
  return s;
}

enum class Kind { Drop, Text, Rdata, Data, Bss };

Kind classify(const std::string &seg, const std::string &name) {
  if (seg == "__TEXT" && name == "__text")
    return Kind::Text;
  if (name == "__const" || name == "__cstring" || name == "__literal4" ||
      name == "__literal8" || name == "__literal16") {
    return Kind::Rdata;
  }
  if (seg == "__DATA" && name == "__data")
    return Kind::Data;
  if (seg == "__DATA" && (name == "__bss" || name == "__common"))
    return Kind::Bss;
  /* Everything else is dropped whole: __LD,__compact_unwind (the .pdata counterpart),
   * __TEXT,__eh_frame, __DWARF,__debug_* . They are not needed at run time and their
   * UNSIGNED relocations would point into dropped sections. */
  return Kind::Drop;
}

struct Section {
  uint32_t obj = 0;
  uint32_t index = 0; /* 1-based, as n_sect counts */
  std::string seg, name;
  Kind kind = Kind::Drop;
  uint64_t addr = 0, size = 0;
  uint32_t offset = 0, align_log2 = 0, reloff = 0, nreloc = 0;
  uint64_t blob_off = 0;
};

struct Symbol {
  std::string name;
  uint8_t type = 0, sect = 0;
  uint64_t value = 0;
};

struct Reloc {
  uint32_t addr = 0;
  uint8_t type = 0;
  bool pcrel = false, ext = false;
  uint32_t sym = 0;
  int64_t addend = 0;
  bool has_addend = false;
};

struct Object {
  std::vector<Section> sections; /* 0-based; the index field is 1-based */
  std::vector<Symbol> symbols;
  std::vector<std::vector<Reloc>> relocs; /* parallel to sections */
};

bool parse_object(const ObjectFile &file, Object &out, std::string &err) {
  const std::vector<uint8_t> &b = file.bytes;
  if (b.size() < 32 || rd32(b.data()) != kMagic64) {
    err = "not 64-bit Mach-O (magic mismatch)";
    return false;
  }
  const uint32_t ncmds = rd32(b.data() + 16);
  uint32_t lc_off = 32;

  uint32_t symoff = 0, nsyms = 0, stroff = 0, strsize = 0;
  bool have_symtab = false;

  for (uint32_t i = 0; i < ncmds; ++i) {
    if (size_t(lc_off) + 8 > b.size()) {
      err = "load command out of bounds";
      return false;
    }
    const uint32_t cmd = rd32(b.data() + lc_off);
    const uint32_t cmdsize = rd32(b.data() + lc_off + 4);
    if (cmdsize < 8 || size_t(lc_off) + cmdsize > b.size()) {
      err = "load command length invalid";
      return false;
    }
    if (cmd == kLC_SEGMENT_64) {
      const uint32_t nsects = rd32(b.data() + lc_off + 64);
      size_t sec_off = size_t(lc_off) + 72;
      for (uint32_t s = 0; s < nsects; ++s, sec_off += 80) {
        if (sec_off + 80 > b.size()) {
          err = "section out of bounds";
          return false;
        }
        const uint8_t *p = b.data() + sec_off;
        Section sec;
        sec.obj = 0;
        sec.index = uint32_t(out.sections.size()) + 1;
        sec.name = cstr(p, 0, 16);
        sec.seg = cstr(p, 16, 16);
        sec.addr = rd64(p + 32);
        sec.size = rd64(p + 40);
        sec.offset = rd32(p + 48);
        sec.align_log2 = rd32(p + 52);
        sec.reloff = rd32(p + 56);
        sec.nreloc = rd32(p + 60);
        sec.kind = classify(sec.seg, sec.name);
        out.sections.push_back(std::move(sec));
      }
    } else if (cmd == kLC_SYMTAB) {
      symoff = rd32(b.data() + lc_off + 8);
      nsyms = rd32(b.data() + lc_off + 12);
      stroff = rd32(b.data() + lc_off + 16);
      strsize = rd32(b.data() + lc_off + 20);
      have_symtab = true;
    }
    lc_off += cmdsize;
  }

  if (have_symtab) {
    if (size_t(symoff) + size_t(nsyms) * 16 > b.size() ||
        size_t(stroff) + size_t(strsize) > b.size()) {
      err = "symbol table out of bounds";
      return false;
    }
    for (uint32_t i = 0; i < nsyms; ++i) {
      const uint8_t *p = b.data() + symoff + size_t(i) * 16;
      Symbol sym;
      const uint32_t strx = rd32(p);
      sym.name = strx < strsize
                     ? cstr(b.data() + stroff, strx, size_t(strsize) - strx)
                     : std::string();
      sym.type = p[4];
      sym.sect = p[5];
      sym.value = rd64(p + 8);
      out.symbols.push_back(std::move(sym));
    }
  }

  out.relocs.resize(out.sections.size());
  for (size_t s = 0; s < out.sections.size(); ++s) {
    const Section &sec = out.sections[s];
    if (sec.nreloc == 0 || sec.reloff == 0)
      continue;
    if (size_t(sec.reloff) + size_t(sec.nreloc) * 8 > b.size()) {
      err = "relocation table out of bounds";
      return false;
    }
    int64_t pending_addend = 0;
    uint32_t pending_addr = 0;
    bool have_pending = false;
    for (uint32_t r = 0; r < sec.nreloc; ++r) {
      const uint8_t *p = b.data() + sec.reloff + size_t(r) * 8;
      const uint32_t addr = rd32(p);
      const uint32_t info = rd32(p + 4);
      const uint32_t symnum = info & 0x00FFFFFFu;
      const bool pcrel = ((info >> 24) & 1) != 0;
      const bool ext = ((info >> 27) & 1) != 0;
      const uint8_t type = uint8_t((info >> 28) & 0xF);

      if (type == R_ADDEND) {
        /* ADDEND pairs with the next relocation at the same address; the addend is
         * stored in the same-width symbol number field. */
        pending_addr = addr;
        pending_addend = int32_t(symnum);
        have_pending = true;
        continue;
      }
      Reloc rel;
      rel.addr = addr;
      rel.type = type;
      rel.pcrel = pcrel;
      rel.ext = ext;
      rel.sym = symnum;
      if (have_pending && pending_addr == addr) {
        rel.addend = pending_addend;
        rel.has_addend = true;
        have_pending = false;
      }
      out.relocs[s].push_back(rel);
      err.clear();
    }
  }
  return true;
}

/* The PAGEOFF12 immediate is scaled by access width: `ldr x` divides by 8, `ldrb` by 1,
 * `add` not at all. Skipping this writes the page offset straight into `ldr x` imm12 and
 * the code silently reads the wrong address. */
int pageoff_shift(uint32_t insn) {
  const uint8_t top = uint8_t(insn >> 24);
  if (top == 0x91 || top == 0x11)
    return 0; /* add/sub imm */
  if (top == 0x39 || top == 0x79 || top == 0xB9 || top == 0xF9) {
    return int((insn >> 30) & 3); /* ldr/str unsigned offset: scale = size */
  }
  /* SIMD&FP ldr/str (literal pools use `ldr d` / `ldr q`): size in bits 31..30, then
   * 111, 1, 01, opc. With size=0 the opc field separates b (1) from q (16); otherwise
   * size is log2(scale). */
  if (top == 0x3D || top == 0x7D || top == 0xBD || top == 0xFD) {
    const uint32_t size = (insn >> 30) & 3;
    const uint32_t opc = (insn >> 22) & 3;
    if (size == 0)
      return opc >= 2 ? 4 : 0;
    return int(size);
  }
  return -1; /* unrecognized: do not guess the scale */
}

} // namespace

AsmResult assemble_macho(const std::vector<ObjectFile> &objs,
                         std::string_view entry_symbol, ExternResolver &externs,
                         const AsmOptions &opts, const MachOOptions &macho) {
  AsmResult res;

  std::vector<Object> parsed(objs.size());
  for (size_t i = 0; i < objs.size(); ++i) {
    std::string err;
    if (!parse_object(objs[i], parsed[i], err)) {
      res.status = AsmStatus::BadObject;
      res.detail = objs[i].name + ": " + err;
      return res;
    }
    for (Section &s : parsed[i].sections)
      s.obj = uint32_t(i);
  }

  /* Layout: [text][rdata][data][bss]. With data_delta != 0, data and bss move to
   * code_base + data_delta (a writable page outside the image) and the image only keeps
   * their initial bytes plus a descriptor; see the field comment in macho.hh. */
  const bool data_outside = macho.data_delta != 0;
  uint64_t off = 0;      /* inside the image: text + rdata */
  uint64_t data_off = 0; /* data/bss offset relative to the data base */
  const Kind order[] = {Kind::Text, Kind::Rdata, Kind::Data, Kind::Bss};
  for (Kind kind : order) {
    for (size_t i = 0; i < parsed.size(); ++i) {
      for (Section &sec : parsed[i].sections) {
        if (sec.kind != kind)
          continue;
        const uint64_t align = 1ull << std::min<uint32_t>(sec.align_log2, 16);
        if (data_outside && (kind == Kind::Data || kind == Kind::Bss)) {
          data_off = align_up(data_off, align);
          sec.blob_off = macho.data_delta + data_off;
          data_off += sec.size;
        } else {
          sec.blob_off = align_up(off, align);
          off = sec.blob_off + sec.size;
        }
        res.sections.push_back(AsmResult::SectionPlacement{
            sec.obj, sec.index, sec.seg + "," + sec.name,
            kind == Kind::Text    ? "text"
            : kind == Kind::Rdata ? "rdata"
            : kind == Kind::Data  ? "data"
                                  : "bss",
            sec.blob_off, sec.size,
            1ull << std::min<uint32_t>(sec.align_log2, 16)});
        if (kind == Kind::Text)
          res.text_size += sec.size;
        else if (kind == Kind::Rdata)
          res.rdata_size += sec.size;
        else if (kind == Kind::Data)
          res.data_size += sec.size;
        else
          res.bss_size += sec.size;
      }
    }
  }
  /* Stub area (16 bytes each) and slot area must both be pointer aligned: `bl` to a stub
   * is BRANCH26 and requires 4-byte alignment at both ends, and slots hold i64. The
   * preceding section may end unaligned (a 242-byte __const leaves the cursor misaligned,
   * making every external branch report a misaligned BRANCH26), so align up to 16 here. */
  off = align_up(off, 16);
  res.body_end = off;
  res.stubs_base = off;
  res.slots_base = off;

  /* Cross-object symbol resolution: a symbol undefined in one object may be defined by
   * another input object (our runtime, the entry shim), in which case it must not be
   * resolved through dlsym. The registry is consulted first; only misses go to dlsym. */
  std::unordered_map<std::string, uint64_t> global_defs;
  for (size_t i = 0; i < parsed.size(); ++i) {
    const Object &o = parsed[i];
    for (const Symbol &sym : o.symbols) {
      if ((sym.type & N_STAB) != 0)
        continue;
      if ((sym.type & N_TYPE) != N_SECT || sym.sect == 0 ||
          sym.sect > o.sections.size()) {
        continue;
      }
      const Section &sec = o.sections[sym.sect - 1];
      if (sec.kind == Kind::Drop)
        continue;
      global_defs.emplace(sym.name, sec.blob_off + (sym.value - sec.addr));
    }
  }

  /* Two synthetic symbols for the entry shim: the image base (offset 0 in the artifact)
   * and the descriptor location. The descriptor offset depends on the stub count, so it
   * is a placeholder until the layout is final. Registering them in global_defs keeps the
   * resolver from creating extern stubs for them. The shim references both
   * unconditionally (one shim, no build flags), so both are always provided. */
  global_defs.emplace("__tc_image_base", 0);
  global_defs.emplace("__tc_desc", 0);

  /* Undefined symbols -> code stubs, deduplicated by name in first reference order. */
  std::unordered_map<std::string, uint64_t> stub_off;
  std::vector<std::string> stub_order;
  auto fail = [&](AsmStatus st, std::string msg) {
    res.status = st;
    res.detail = std::move(msg);
  };
  auto want_stub = [&](const std::string &name) {
    if (stub_off.count(name) != 0)
      return;
    stub_off[name] = res.stubs_base + kStubSize * stub_order.size();
    stub_order.push_back(name);
  };

  auto symbol_addr = [&](uint32_t obj, const Reloc &rel, uint64_t &addr,
                         std::string &name) -> bool {
    const Object &o = parsed[obj];
    if (!rel.ext) {
      /* Non-extern: r_symbolnum is a 1-based section index and the addend sits in the
       * instruction, so only the section base is returned here. */
      if (rel.sym == 0 || rel.sym > o.sections.size())
        return false;
      addr = o.sections[rel.sym - 1].blob_off;
      name.clear();
      return true;
    }
    if (rel.sym >= o.symbols.size())
      return false;
    const Symbol &sym = o.symbols[rel.sym];
    if ((sym.type & N_STAB) != 0)
      return false;
    name = sym.name;
    if ((sym.type & N_TYPE) == N_SECT && sym.sect != 0 &&
        sym.sect <= o.sections.size()) {
      const Section &sec = o.sections[sym.sect - 1];
      if (sec.kind == Kind::Drop)
        return false;
      addr = sec.blob_off + (sym.value - sec.addr);
      return true;
    }
    if ((sym.type & N_TYPE) != N_UNDF)
      return false;
    /* N_UNDF with n_value != 0 is a common symbol (C tentative definition): it wants bss
     * space, not an external address. Resolving it externally would silently produce an
     * unrelated address, so reject it; our codegen emits defined .bss globals instead. */
    if (sym.value != 0) {
      fail(AsmStatus::UnsupportedReloc,
           "common symbol (needs bss allocation) unsupported: " + sym.name);
      return false;
    }
    /* Defined by another input object: point straight at it, no stub. */
    const auto defined_elsewhere = global_defs.find(sym.name);
    if (defined_elsewhere != global_defs.end()) {
      addr = defined_elsewhere->second;
      return true;
    }
    want_stub(sym.name);
    addr = stub_off[sym.name];
    return true;
  };

  /* First pass over relocations registers every stub (they follow the body, so their
   * addresses are fixed only once the stub count is known). */
  for (size_t i = 0; i < parsed.size(); ++i) {
    const Object &o = parsed[i];
    for (size_t s = 0; s < o.sections.size(); ++s) {
      if (o.sections[s].kind == Kind::Drop)
        continue;
      for (const Reloc &rel : o.relocs[s]) {
        uint64_t addr = 0;
        std::string name;
        if (!symbol_addr(uint32_t(i), rel, addr, name)) {
          if (res.status ==
              AsmStatus::
                  Ok) { /* symbol_addr already wrote the specific reason */
            fail(AsmStatus::UnsupportedReloc,
                 objs[i].name +
                     ": relocation points at a symbol/section not in the blob");
          }
          return res;
        }
      }
    }
  }

  const uint64_t stubs_end = res.stubs_base + kStubSize * stub_order.size();
  /* Image tail: [initial bytes][descriptor]. The initial bytes are __data content (bss
   * needs no copy, mmap zeroes it), laid out at their data-base offsets so one host
   * memcpy sets it up. */
  uint64_t init_off = 0, init_len = 0, desc_off = 0;
  if (data_outside) {
    init_off = align_up(stubs_end, 8);
    init_len = res.data_size;
  }
  desc_off = align_up(data_outside ? init_off + init_len : stubs_end, 16);
  const uint64_t total = desc_off + sizeof(MachODataDesc);
  if (total > opts.max_blob) {
    res.status = AsmStatus::TooLarge;
    res.detail = "blob exceeds max_blob";
    return res;
  }
  global_defs["__tc_desc"] =
      desc_off; /* placeholder replaced; relocations need it */

  res.blob.bytes.assign(size_t(total) + 8, 0);
  uint8_t *code = res.blob.bytes.data() + 8;

  /* Copy section contents (bss stays zero). */
  for (size_t i = 0; i < parsed.size(); ++i) {
    const Object &o = parsed[i];
    for (const Section &sec : o.sections) {
      if (sec.kind == Kind::Bss || sec.kind == Kind::Drop)
        continue;
      const std::vector<uint8_t> &src = objs[i].bytes;
      if (size_t(sec.offset) + size_t(sec.size) > src.size()) {
        res.status = AsmStatus::BadObject;
        res.detail = objs[i].name + ": section content out of bounds";
        return res;
      }
      /* The data area lives outside the image: its content goes into the initial bytes
       * block, keeping the offset relative to the data base. */
      const uint64_t dst = (data_outside && sec.kind == Kind::Data)
                               ? init_off + (sec.blob_off - macho.data_delta)
                               : sec.blob_off;
      std::memcpy(code + dst, src.data() + sec.offset, size_t(sec.size));
    }
  }

  /* Apply relocations. */
  for (size_t i = 0; i < parsed.size(); ++i) {
    const Object &o = parsed[i];
    for (size_t s = 0; s < o.sections.size(); ++s) {
      const Section &sec = o.sections[s];
      if (sec.kind == Kind::Drop)
        continue;
      for (const Reloc &rel : o.relocs[s]) {
        uint64_t target = 0;
        std::string name;
        if (!symbol_addr(uint32_t(i), rel, target, name)) {
          if (res.status == AsmStatus::Ok)
            fail(AsmStatus::UnsupportedReloc, "relocation target unresolvable");
          return res;
        }
        if (rel.has_addend)
          target += uint64_t(rel.addend);
        const uint64_t place = sec.blob_off + rel.addr;
        res.reloc_count++;

        if (rel.type == R_BRANCH26) {
          const int64_t delta = int64_t(target) - int64_t(place);
          if ((delta & 3) != 0 || delta < -(128ll << 20) ||
              delta >= (128ll << 20)) {
            res.status = AsmStatus::UnsupportedReloc;
            res.detail = "BRANCH26 exceeds +/-128MB or misaligned";
            return res;
          }
          wr32(code + place, (rd32(code + place) & 0xFC000000u) |
                                 (uint32_t(delta >> 2) & 0x03FFFFFFu));
        } else if (rel.type == R_PAGE21) {
          const int64_t page_delta =
              int64_t(target & ~0xFFFull) - int64_t(place & ~0xFFFull);
          const int64_t imm = page_delta >> 12;
          if (imm < -(1ll << 20) || imm >= (1ll << 20)) {
            res.status = AsmStatus::UnsupportedReloc;
            res.detail = "PAGE21 exceeds +/-4GB page range";
            return res;
          }
          const uint32_t immlo = uint32_t(imm) & 3u;
          const uint32_t immhi = (uint32_t(imm) >> 2) & 0x7FFFFu;
          wr32(code + place, (rd32(code + place) & 0x9F00001Fu) |
                                 (immlo << 29) | (immhi << 5));
        } else if (rel.type == R_PAGEOFF12) {
          const int shift = pageoff_shift(rd32(code + place));
          if (shift < 0) {
            res.status = AsmStatus::UnsupportedReloc;
            res.detail = "PAGEOFF12 instruction form unrecognized (won't guess "
                         "the scale)";
            return res;
          }
          const uint32_t imm12 = uint32_t(target & 0xFFFu) >> shift;
          wr32(code + place,
               (rd32(code + place) & ~(0xFFFu << 10)) | (imm12 << 10));
        } else if (rel.type == R_UNSIGNED) {
          wr64(code + place, target);
        } else {
          /* GOT_LOAD_*, TLVP_*, SUBTRACTOR, POINTER_TO_GOT: the artifact has no GOT and
           * no thread-local storage. Their presence means codegen did not use the static
           * relocation model, so say so instead of producing a blob that cannot run. */
          res.status = AsmStatus::UnsupportedReloc;
          res.detail =
              "unsupported relocation type " + std::to_string(int(rel.type)) +
              " (GOT/TLVP need a GOT; codegen should set LLVMRelocStatic)";
          return res;
        }
      }
    }
  }

  /* Code stubs. */
  for (size_t k = 0; k < stub_order.size(); ++k) {
    uint64_t addr = 0;
    if (!externs.resolve(stub_order[k], addr)) {
      res.status = AsmStatus::UndefinedSymbol;
      res.detail = "external symbol resolution failed: " + stub_order[k];
      return res;
    }
    uint8_t *p = code + stub_off[stub_order[k]];
    wr32(p + 0, 0x58000050u); /* ldr x16, #8 */
    wr32(p + 4, 0xD61F0200u); /* br  x16    */
    wr64(p + 8, addr);
    res.stubs.push_back(StubRef{stub_off[stub_order[k]], stub_order[k]});
  }
  res.stub_count = uint32_t(stub_order.size());

  /* Entry symbol and header. */
  bool have_entry = false;
  for (size_t i = 0; i < parsed.size() && !have_entry; ++i) {
    const Object &o = parsed[i];
    for (size_t k = 0; k < o.symbols.size(); ++k) {
      const Symbol &sym = o.symbols[k];
      if (sym.name != entry_symbol)
        continue;
      if ((sym.type & N_TYPE) != N_SECT || sym.sect == 0)
        continue;
      const Section &sec = o.sections[sym.sect - 1];
      if (sec.kind == Kind::Drop)
        continue;
      res.blob.entry_off = sec.blob_off + (sym.value - sec.addr);
      have_entry = true;
      break;
    }
  }
  if (!have_entry) {
    res.status = AsmStatus::UndefinedSymbol;
    res.detail = "entry symbol not found: " + std::string(entry_symbol);
    return res;
  }

  /* Descriptor: the entry shim hands it to the host's tc_mac_setup. */
  {
    MachODataDesc d{};
    d.magic = kMachODataDescMagic;
    d.code_len = uint32_t(total);
    d.entry_off = uint32_t(res.blob.entry_off);
    d.data_len = uint32_t(data_off); /* data + bss */
    d.init_off = uint32_t(init_off);
    d.init_len = uint32_t(init_len);
    d.delta = uint32_t(macho.data_delta);
    std::memcpy(code + desc_off, &d, sizeof d);
  }

  uint64_t head = total;
  if (macho.header_no_free_bit)
    head |= (1ull << 62);
  wr64(res.blob.bytes.data(), head);

  res.status = AsmStatus::Ok;
  return res;
}

} // namespace tc
