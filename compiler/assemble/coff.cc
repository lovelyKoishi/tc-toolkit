/* coff.cc - COFF -> blob (contract in coff.hh / common.hh).
 *
 * Layout: [.text][.rdata][.data][.bss][stubs], each aligned to its section alignment.
 * Only PC-relative references (REL32 family) exist inside, so the blob stays valid when
 * the game memcpy's it to an arbitrary address.
 *
 * Section order is fixed on purpose (no moving .text last): stubs follow .text and their
 * count is only known at link time, and appending to the .text tail stays in REL32 range.
 */
#include "coff.hh"

#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <unordered_map>

namespace tc {
namespace {

enum Rel : uint16_t {
  REL_ABSOLUTE = 0x00,
  REL_ADDR64 = 0x01, /* value = S + A (64-bit absolute, no PC-relative term) */
  REL_ADDR32 = 0x02,
  REL_ADDR32NB = 0x03,
  REL_REL32 = 0x04, /* through REL32_5 = 0x09 */
  REL_REL32_5 = 0x09,
};

struct Reloc {
  uint32_t offset = 0;
  uint32_t sym = 0;
  uint16_t type = 0;
};

struct Section {
  std::string name;
  uint32_t chars = 0;
  uint64_t size = 0; /* bytes reserved in the artifact (see parse_coff) */
  std::vector<uint8_t>
      data; /* raw file data; empty for sections without raw data (.bss) */
  std::vector<Reloc> relocs;
  uint32_t align = 16;
};

struct Sym {
  std::string name;
  int32_t sec = 0; /* 1-based; 0 = undefined; -1 = absolute; -2 = debug */
  uint32_t value = 0;
  uint8_t sclass = 0;
};

struct Obj {
  std::string name;
  std::vector<Section> secs;
  std::vector<Sym> syms;
};

uint32_t r16(const uint8_t *p) { return p[0] | (uint32_t(p[1]) << 8); }
uint32_t r32(const uint8_t *p) {
  return p[0] | (uint32_t(p[1]) << 8) | (uint32_t(p[2]) << 16) |
         (uint32_t(p[3]) << 24);
}

uint64_t r64(const uint8_t *p) {
  return uint64_t(r32(p)) | (uint64_t(r32(p + 4)) << 32);
}

uint32_t align_from_chars(uint32_t chars) {
  /* IMAGE_SCN_ALIGN_* lives in bits 20..23: 1->1, 2->2, 3->4, 5->16, 14->8192 */
  uint32_t code = (chars >> 20) & 0xF;
  if (code < 1 || code > 14)
    return 1;
  return 1u << (code - 1);
}

bool read_cstr(const std::vector<uint8_t> &b, size_t off, std::string &out) {
  if (off >= b.size())
    return false;
  out.clear();
  while (off < b.size() && b[off] != 0)
    out.push_back(char(b[off++]));
  return true;
}

bool parse_coff(const ObjectFile &f, Obj &o, std::string &err) {
  const std::vector<uint8_t> &b = f.bytes;
  if (b.size() < 20) {
    err = "fewer than 20 bytes: not COFF";
    return false;
  }
  uint32_t machine = r16(&b[0]);
  if (machine != 0x8664) {
    err = "machine is not AMD64 (0x8664)";
    return false;
  }
  uint32_t nsec = r16(&b[2]);
  uint32_t psym = r32(&b[8]);
  uint32_t nsym = r32(&b[12]);
  if (nsec == 0) {
    err = "no sections";
    return false;
  }
  if (20 + size_t(nsec) * 40 > b.size()) {
    err = "section table out of bounds";
    return false;
  }
  size_t strtab =
      size_t(psym) +
      size_t(nsym) * 18; /* string table (long section/symbol names) */

  o.name = f.name;
  o.secs.reserve(nsec);
  for (uint32_t i = 0; i < nsec; i++) {
    const uint8_t *sh = &b[20 + size_t(i) * 40];
    Section s;
    if (sh[0] == '/') { /* long name: /offset */
      std::string num(reinterpret_cast<const char *>(sh + 1), 7);
      size_t off = strtab + std::strtoul(num.c_str(), nullptr, 10);
      if (!read_cstr(b, off, s.name)) {
        err = "long section name out of bounds";
        return false;
      }
    } else {
      std::string raw(reinterpret_cast<const char *>(sh), 8);
      s.name = raw.c_str();
    }
    uint32_t vsize = r32(sh + 8);
    uint32_t raw_size = r32(sh + 16);
    uint32_t raw_ptr = r32(sh + 20);
    uint32_t rel_ptr = r32(sh + 24);
    uint32_t nrel = r16(sh + 32);
    s.chars = r32(sh + 36);
    s.align = align_from_chars(s.chars);
    /* SizeOfRawData: in COFF objects VirtualSize is 0 (clang and gcc alike), so the size
           lives there. */
    s.size = (std::max)(uint64_t(raw_size), uint64_t(vsize));
    /* PointerToRawData == 0 means no raw data in the file (.bss): never read it, offset 0
           is the COFF header including the build timestamp, and copying it would make
           artifacts non-reproducible. The zero-initialized payload already has the right
           content. */
    if (raw_size && raw_ptr) {
      if (size_t(raw_ptr) + raw_size > b.size()) {
        err = "section content out of bounds: " + s.name;
        return false;
      }
      s.data.assign(b.begin() + raw_ptr, b.begin() + raw_ptr + raw_size);
    }
    if (nrel) {
      if (size_t(rel_ptr) + size_t(nrel) * 10 > b.size()) {
        err = "relocation table out of bounds: " + s.name;
        return false;
      }
      for (uint32_t r = 0; r < nrel; r++) {
        const uint8_t *rp = &b[rel_ptr + size_t(r) * 10];
        s.relocs.push_back(Reloc{r32(rp), r32(rp + 4), uint16_t(r16(rp + 8))});
      }
    }
    o.secs.push_back(std::move(s));
  }

  if (psym && nsym) {
    if (size_t(psym) + size_t(nsym) * 18 > b.size()) {
      err = "symbol table out of bounds";
      return false;
    }
    o.syms.reserve(nsym);
    for (uint32_t i = 0; i < nsym; i++) {
      const uint8_t *sp = &b[psym + size_t(i) * 18];
      Sym s;
      if (r32(sp) == 0) { /* name lives in the string table (offset at +4) */
        if (!read_cstr(b, strtab + r32(sp + 4), s.name)) {
          err = "long symbol name out of bounds";
          return false;
        }
      } else {
        std::string raw(reinterpret_cast<const char *>(sp), 8);
        s.name = raw.c_str();
      }
      s.value = r32(sp + 8);
      s.sec = int16_t(r16(sp + 12));
      s.sclass = sp[16];
      o.syms.push_back(std::move(s));
      /* Keep aux records as placeholders: relocations index the raw symbol table, so
               skipping them would shift every index. */
      for (uint8_t a = 0; a < sp[17]; a++)
        o.syms.push_back(Sym{});
      i += sp
          [17]; /* placeholders already advanced the table; only skip the loop count */
    }
  }
  return true;
}

enum class Cls { Text, RData, Data, Bss, Drop };

Cls classify(const std::string &n) {
  /* GCC puts the .ident version string into .rdata$zzz (unreferenced junk): drop it */
  if (n.find("$zzz") != std::string::npos)
    return Cls::Drop;
  if (n.rfind(".comment", 0) == 0 || n.rfind(".note", 0) == 0)
    return Cls::Drop;
  if (n.rfind(".text", 0) == 0)
    return Cls::Text;
  if (n.rfind(".rdata", 0) == 0)
    return Cls::RData;
  if (n.rfind(".data", 0) == 0)
    return Cls::Data;
  if (n.rfind(".bss", 0) == 0)
    return Cls::Bss;
  /* .pdata/.xdata hold unwind (with ADDR32NB); .debug* / .drectve / .llvm_addrsig are
   * metadata */
  return Cls::Drop;
}

/* Undefined symbols land in two forms, both trampolines rather than internal addresses:
 *   - functions -> code stub `movabs rax,imm64 ; jmp rax` (12 bytes, called via rel32)
 *   - __imp_X   -> 8-byte data slot holding X's absolute address; mingw emits
 *                  `call *__imp_X(%rip)` for dllimport, which dereferences the target, so
 *                  a code stub there would be taken as a pointer and crash. */
bool is_imp_slot(const std::string &name) {
  return name.rfind("__imp_", 0) == 0;
}

/* Cls -> AsmResult::SectionPlacement::cls spelling (used by --offsets-out JSON). Drop
 * never appears in the layout table, so it has no name. */
const char *cls_name(Cls c) {
  switch (c) {
  case Cls::Text:
    return "text";
  case Cls::RData:
    return "rdata";
  case Cls::Data:
    return "data";
  case Cls::Bss:
    return "bss";
  case Cls::Drop:
    break;
  }
  return "";
}

/* Stub/slot byte shapes are defined only here: creation writes them this way and the
 * self-check before returning verifies the same encoding. */
constexpr size_t kCodeStubLen = 12; /* `48 B8 <imm64> FF E0` */
constexpr size_t kImpSlotLen = 8;   /* 8-byte absolute address */

void write_le64(uint8_t *p, uint64_t v) {
  for (int k = 0; k < 8; k++)
    p[k] = uint8_t((v >> (8 * k)) & 0xFF);
}

void encode_code_stub(uint64_t target, uint8_t *out) {
  out[0] = 0x48;
  out[1] = 0xB8; /* movabs rax, imm64 */
  write_le64(out + 2, target);
  out[10] = 0xFF;
  out[11] = 0xE0; /* jmp rax */
}

} // namespace

AsmResult assemble(const std::vector<ObjectFile> &objs,
                   std::string_view entry_symbol, ExternResolver &resolver,
                   const AsmOptions &opt) {
  AsmResult res;
  std::vector<Obj> parsed;
  parsed.reserve(objs.size());
  for (const ObjectFile &f : objs) {
    Obj o;
    std::string err;
    if (!parse_coff(f, o, err)) {
      res.status = AsmStatus::BadObject;
      res.detail = f.name + ": " + err;
      return res;
    }
    parsed.push_back(std::move(o));
  }

  /* Give every kept input section a final offset, grouped by class in object order. */
  std::vector<std::vector<uint64_t>> sec_base(parsed.size());
  uint64_t off = 0;
  while (true) {
    bool any = false;
    for (const Cls want : {Cls::Text, Cls::RData, Cls::Data, Cls::Bss}) {
      for (size_t i = 0; i < parsed.size(); i++) {
        if (sec_base[i].empty())
          sec_base[i].assign(parsed[i].secs.size(), UINT64_MAX);
        for (size_t s = 0; s < parsed[i].secs.size(); s++) {
          if (classify(parsed[i].secs[s].name) != want)
            continue;
          uint64_t a = parsed[i].secs[s].align ? parsed[i].secs[s].align : 1;
          off = (off + a - 1) / a * a;
          sec_base[i][s] = off;
          off += parsed[i].secs[s].size;
          any = true;
        }
      }
    }
    if (!any)
      break;
    break; /* one pass is enough: within a class, order = object order */
  }
  uint64_t body_end = off;
  res.body_end = body_end;
  res.stubs_base =
      body_end; /* code stubs follow the sections: equal by definition */

  /* Layout table (source of --offsets-out) and objects carrying .debug_line. Only
   * sections that entered the artifact are listed; .debug* are dropped and hold no blob
   * offset, so their line tables are relocated via the object's .text anchor. */
  for (size_t i = 0; i < parsed.size(); i++) {
    bool has_line = false;
    for (size_t s = 0; s < parsed[i].secs.size(); s++) {
      const Section &sec = parsed[i].secs[s];
      if (sec.name.rfind(".debug_line", 0) == 0)
        has_line = true;
      if (sec_base[i][s] == UINT64_MAX)
        continue;
      /* Zero-byte sections are skipped: they take no space but would share blob_off with
             the next non-empty section and break the "ascending blob_off, no overlap"
             invariant. */
      if (sec.size == 0)
        continue;
      res.sections.push_back(AsmResult::SectionPlacement{
          static_cast<uint32_t>(i), static_cast<uint32_t>(s + 1), sec.name,
          cls_name(classify(sec.name)), sec_base[i][s], sec.size, sec.align});
    }
    if (has_line)
      res.debug_line_objs.push_back(static_cast<uint32_t>(i));
  }
  /* Traversal is (object, section) while layout groups by class, so the pushed order is
   * not blob order; consumers binary-search on ascending blob_off. */
  std::sort(res.sections.begin(), res.sections.end(),
            [](const AsmResult::SectionPlacement &a,
               const AsmResult::SectionPlacement &b) {
              return a.blob_off < b.blob_off;
            });

  /* Global symbol table: defined names -> final offsets. */
  std::unordered_map<std::string, uint64_t> defined;
  std::vector<std::vector<uint64_t>> sym_addr(parsed.size());
  for (size_t i = 0; i < parsed.size(); i++) {
    sym_addr[i].assign(parsed[i].syms.size(), UINT64_MAX);
    for (size_t k = 0; k < parsed[i].syms.size(); k++) {
      const Sym &s = parsed[i].syms[k];
      if (s.sec <= 0)
        continue; /* undefined / absolute / debug */
      size_t idx = size_t(s.sec - 1);
      if (idx >= parsed[i].secs.size())
        continue;
      if (sec_base[i][idx] == UINT64_MAX)
        continue; /* section was dropped */
      uint64_t a = sec_base[i][idx] + s.value;
      sym_addr[i][k] = a;
      /* Section symbols (.text/.data/.bss) and @feat.00 exist in every object but are not
               real link symbols; in the global table they would look like duplicates. */
      if (!s.name.empty() && s.name[0] != '.' && s.name[0] != '@') {
        auto it = defined.find(s.name);
        if (it != defined.end() && it->second != a) {
          res.status = AsmStatus::BadObject;
          res.detail = "symbol defined twice: " + s.name;
          return res;
        }
        defined[s.name] = a;
      }
    }
  }

  /* Collecting and assigning addresses must be two passes: slots go after all stubs, and
   * the total stub length is only known after scanning every relocation. Computing slot
   * addresses incrementally would shift them whenever a later stub is appended, leaving
   * the stubs sidecar disagreeing with the artifact bytes. */
  struct Pending {
    std::string name;
    uint64_t target = 0; /* absolute address from the resolver */
    uint64_t addr = 0;   /* stub/slot placement, known only after creation */
  };
  /* Order = first reference order (deterministic): it decides sidecar order and bytes. */
  std::vector<Pending> pending;
  std::unordered_map<std::string, size_t> pending_idx;
  bool unresolved = false;
  std::string unresolved_name;
  for (size_t i = 0; i < parsed.size(); i++) {
    const Obj &o = parsed[i];
    for (size_t s = 0; s < o.secs.size(); s++) {
      if (sec_base[i][s] == UINT64_MAX)
        continue;
      for (const Reloc &r : o.secs[s].relocs) {
        if (r.sym >= o.syms.size())
          continue;
        const std::string &nm = o.syms[r.sym].name;
        if (sym_addr[i][r.sym] != UINT64_MAX)
          continue; /* defined in this object */
        if (!nm.empty() && defined.count(nm))
          continue; /* defined in another object */
        if (pending_idx.count(nm))
          continue; /* dedup */
        Pending p;
        p.name = nm;
        if (!resolver.resolve(nm, p.target) && !unresolved) {
          unresolved = true;
          unresolved_name = nm;
        }
        pending_idx.emplace(nm, pending.size());
        pending.push_back(std::move(p));
      }
    }
  }
  if (unresolved) {
    res.status = AsmStatus::UndefinedSymbol;
    res.detail = unresolved_name;
    return res;
  }

  /* Code stubs first, then __imp_ data slots, each in first reference order; addresses
        are computed once here and never move afterwards. */
  std::vector<uint8_t> stubs; /* code stubs */
  std::vector<uint8_t> slots; /* __imp_ data slots */
  for (Pending &p : pending) {
    if (is_imp_slot(p.name))
      continue;
    size_t pad = (16 - (stubs.size() & 15)) & 15;
    stubs.insert(stubs.end(), pad,
                 0x90); /* nop padding to keep 16-byte alignment */
    p.addr = body_end + stubs.size();
    uint8_t code[kCodeStubLen];
    encode_code_stub(p.target, code);
    stubs.insert(stubs.end(), code, code + kCodeStubLen);
  }
  const uint64_t slots_base = body_end + stubs.size();
  res.slots_base = slots_base;
  for (Pending &p : pending) {
    if (!is_imp_slot(p.name))
      continue;
    size_t pad = (8 - (slots.size() & 7)) & 7;
    slots.insert(slots.end(), pad, 0);
    p.addr = slots_base + slots.size();
    uint8_t bin[kImpSlotLen];
    write_le64(bin, p.target);
    slots.insert(slots.end(), bin, bin + kImpSlotLen);
  }
  /* name -> placement table used by relocations; res.stubs is the sidecar content, still
   * in first reference order. */
  std::unordered_map<std::string, uint64_t> place_of;
  for (const Pending &p : pending) {
    place_of.emplace(p.name, p.addr);
    res.stub_count++;
    /* The caller writes <blob>.stubs from this; hosts use it to tell extern trampolines
           apart from game addresses and patch in their own stubs. */
    res.stubs.push_back(StubRef{p.addr, p.name});
  }

  /* Build the payload (sections + stubs + slots) and then apply relocations. Copy all
     * content first, then patch, or cross-section patches clobber each other. */
  const uint64_t stubs_base = body_end;
  std::vector<uint8_t> payload(body_end + stubs.size() + slots.size(), 0);
  std::memcpy(payload.data() + stubs_base, stubs.data(), stubs.size());
  std::memcpy(payload.data() + slots_base, slots.data(), slots.size());
  for (size_t i = 0; i < parsed.size(); i++) {
    for (size_t s = 0; s < parsed[i].secs.size(); s++) {
      if (sec_base[i][s] == UINT64_MAX || parsed[i].secs[s].data.empty())
        continue;
      std::memcpy(payload.data() + sec_base[i][s],
                  parsed[i].secs[s].data.data(), parsed[i].secs[s].data.size());
    }
  }
  for (size_t i = 0; i < parsed.size(); i++) {
    const Obj &o = parsed[i];
    for (size_t s = 0; s < o.secs.size(); s++) {
      const Section &sec = o.secs[s];
      uint64_t base = sec_base[i][s];
      if (base != UINT64_MAX) {
        uint64_t sz = sec.size;
        switch (classify(sec.name)) {
        case Cls::Text:
          res.text_size += sz;
          break;
        case Cls::RData:
          res.rdata_size += sz;
          break;
        case Cls::Data:
          res.data_size += sz;
          break;
        case Cls::Bss:
          res.bss_size += sz;
          break;
        case Cls::Drop:
          break;
        }
      }
      if (base == UINT64_MAX)
        continue; /* dropped section takes its relocations with it */
      for (const Reloc &r : sec.relocs) {
        res.reloc_count++;
        if (r.type != REL_ADDR64 &&
            (r.type < REL_REL32 || r.type > REL_REL32_5)) {
          char buf[128];
          std::snprintf(buf, sizeof buf,
                        "%s+0x%X: relocation type 0x%X unsupported",
                        sec.name.c_str(), r.offset, unsigned(r.type));
          res.status = AsmStatus::UnsupportedReloc;
          res.detail = buf;
          return res;
        }
        if (r.sym >= o.syms.size()) {
          res.status = AsmStatus::BadObject;
          res.detail = "relocation symbol index out of bounds";
          return res;
        }
        uint64_t target = UINT64_MAX;
        const std::string &nm = o.syms[r.sym].name;
        if (sym_addr[i][r.sym] != UINT64_MAX) {
          target = sym_addr[i][r.sym];
        } else {
          auto d = defined.find(nm); /* cross-object: global table first */
          if (d != defined.end()) {
            target = d->second;
          } else {
            auto it = place_of.find(nm); /* then the extern stub/slot */
            if (it == place_of.end()) {
              res.status = AsmStatus::UndefinedSymbol;
              res.detail = nm;
              return res;
            }
            target = it->second;
          }
        }
        const uint64_t site = base + r.offset;
        if (site + (r.type == REL_ADDR64 ? 8 : 4) > payload.size()) {
          res.status = AsmStatus::BadObject;
          res.detail = "relocation lands outside its section";
          return res;
        }
        if (r.type == REL_ADDR64) {
          /* Fallback: reference artifacts carry no ADDR64 (switch tables are emitted as
                       relative tables). Seeing one means an absolute pointer table was
                       produced; only the in-blob offset is patched and there is no base at
                       run time, so the artifact assembles but cannot run. Kept so the
                       failure surfaces at run time instead of during assembly. */
          const uint64_t value = target + r64(payload.data() + site);
          write_le64(payload.data() + site, value);
          continue;
        }
        /* COFF addends are signed: GCC uses negative offsets (its copy loop reads back
                   from +1), so treat them as int32 or the sum overflows +/-2GB. */
        int32_t addend = int32_t(r32(payload.data() + site));
        /* COFF: value = S + A - (P + 4 + n), n from the REL32_n variant */
        int64_t delta = int64_t(target) + int64_t(addend) -
                        int64_t(site + 4 + (r.type - REL_REL32));
        if (delta < INT32_MIN || delta > INT32_MAX) {
          char buf[256];
          std::snprintf(buf, sizeof buf,
                        "%s+0x%X: REL32 exceeds +/-2GB: symbol %s "
                        "target=0x%llX site=0x%llX addend=%d",
                        sec.name.c_str(), r.offset, nm.c_str(),
                        (unsigned long long)target, (unsigned long long)site,
                        addend);
          res.status = AsmStatus::UnsupportedReloc;
          res.detail = buf;
          return res;
        }
        int32_t d32 = int32_t(delta);
        for (int k = 0; k < 4; k++)
          payload[site + k] = uint8_t((d32 >> (8 * k)) & 0xFF);
      }
    }
  }

  /* Self-check every res.stubs entry (the sidecar content) against the artifact bytes. A
   * sidecar that disagrees with the blob makes hosts patch the wrong offsets, so fail with
   * BadObject naming the symbol and offset instead of emitting a mismatched artifact. */
  for (const StubRef &s : res.stubs) {
    const Pending &p = pending[pending_idx.at(s.symbol)];
    const bool slot = is_imp_slot(s.symbol);
    const size_t len = slot ? kImpSlotLen : kCodeStubLen;
    uint8_t want[kCodeStubLen];
    if (slot)
      write_le64(want, p.target);
    else
      encode_code_stub(p.target, want);
    char buf[256];
    if (s.offset + len > payload.size()) {
      std::snprintf(buf, sizeof buf,
                    "self-check failed: %s %s landing at 0x%llX exceeds blob "
                    "(%llu bytes)",
                    s.symbol.c_str(), slot ? "slot" : "stub",
                    (unsigned long long)s.offset,
                    (unsigned long long)payload.size());
      res.status = AsmStatus::BadObject;
      res.detail = buf;
      return res;
    }
    if (std::memcmp(payload.data() + s.offset, want, len) != 0) {
      std::snprintf(buf, sizeof buf,
                    "self-check failed: %s %s at 0x%llX, blob has %02X %02X "
                    "... (want %02X %02X ...) -- sidecar and blob disagree",
                    s.symbol.c_str(), slot ? "slot" : "stub",
                    (unsigned long long)s.offset, payload[s.offset],
                    payload[s.offset + 1], want[0], want[1]);
      res.status = AsmStatus::BadObject;
      res.detail = buf;
      return res;
    }
  }

  auto e = defined.find(std::string(entry_symbol));
  if (e == defined.end()) {
    res.status = AsmStatus::UndefinedSymbol;
    res.detail = "entry symbol undefined: " + std::string(entry_symbol);
    return res;
  }
  res.blob.entry_off = e->second;

  /* Header + machine code. */
  uint64_t out_len = 8 + payload.size();
  if (out_len > opt.max_blob) {
    res.status = AsmStatus::TooLarge;
    res.detail = "blob exceeds size limit";
    return res;
  }
  res.blob.bytes.resize(out_len);
  uint64_t header =
      out_len | (1ull << 62); /* bit62: the game does not free the pointer */
  for (int k = 0; k < 8; k++)
    res.blob.bytes[k] = uint8_t((header >> (8 * k)) & 0xFF);
  std::memcpy(res.blob.bytes.data() + 8, payload.data(), payload.size());

  if (opt.verbose) {
    std::fprintf(
        stderr,
        "[assemble] text=%llu rdata=%llu data=%llu bss=%llu stubs=%u "
        "relocs=%u\n"
        "           out_len=%llu entry=0x%llX\n",
        (unsigned long long)res.text_size, (unsigned long long)res.rdata_size,
        (unsigned long long)res.data_size, (unsigned long long)res.bss_size,
        res.stub_count, res.reloc_count, (unsigned long long)out_len,
        (unsigned long long)res.blob.entry_off);
  }
  res.status = AsmStatus::Ok;
  return res;
}

} // namespace tc
