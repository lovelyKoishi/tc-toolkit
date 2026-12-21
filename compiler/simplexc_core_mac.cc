/* simplexc_core_mac.cc - macOS core: compile pipeline (`pipeline.cc`) -> Mach-O
 * assembly -> product. Only platform differences live here: the assembler, the assemble
 * inputs (entry shim + runtime objects) and the self-resolved symbol table (mod MMIO
 * callbacks plus this library's host shims). Product shape:
 * `[8-byte header][machine code]` with bit62 set in the header word, `entry_off`
 * relative to the machine code start.
 */
#include "simplexc_core.hh"

#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <vector>

#include "assemble/macho.hh"
#include "diag/errors.hh"       /* diag::CompileError: failure diagnostic */
#include "mods_mmio_handler.hh" /* the two generated-code <-> host callbacks */
#include "pipeline.hh"
#include "product_host_mac.hh"
#include "product_setup_mac.hh"
#include "sema/analyze.hh"
#include "shell/embedded_objs_mac.hh" /* assemble inputs: embedded, never read from disk */

namespace sh = simplexc::shell;
namespace sm = simplexc::sema;

namespace {

constexpr std::size_t kMaxBlobBytes = 64u << 20;
constexpr std::size_t kHeaderBytes = 8;
/* Allocate 8 extra tail bytes: the game reads past the end (same as Windows). */
constexpr std::size_t kTailPadding = 8;

/* Assemble inputs in order: rt_min -> entry_shim -> rt_syscall -> generated object.
    The first three are build-time embedded bytes: the game process has no build dir. */
std::vector<tc::ObjectFile> assemble_inputs(std::vector<uint8_t> module_obj) {
  const struct {
    const char *name;
    const unsigned char *data;
    std::size_t size;
  } runtime[] = {
      {"rt_min_mac.o", sh::kRtMinMacObj, sh::kRtMinMacObjSize},
      {"entry_shim_mac.o", sh::kEntryShimMacObj, sh::kEntryShimMacObjSize},
      {"rt_syscall_mac.o", sh::kRtSyscallMacObj, sh::kRtSyscallMacObjSize},
  };
  std::vector<tc::ObjectFile> objs;
  for (const auto &r : runtime) {
    tc::ObjectFile of;
    of.name = r.name;
    of.bytes.assign(r.data, r.data + r.size);
    objs.push_back(std::move(of));
  }
  tc::ObjectFile gen;
  gen.name = "generated.o";
  gen.bytes = std::move(module_obj);
  objs.push_back(std::move(gen));
  return objs;
}

/* Assemble failure -> CompileKind; same mapping table as Windows. */
simplexc::CompileKind asm_kind(tc::AsmStatus status) {
  switch (status) {
  case tc::AsmStatus::TooLarge:
    return simplexc::CompileKind::BlobTooLarge;
  case tc::AsmStatus::UnsupportedReloc:
    return simplexc::CompileKind::RelocUnsupported;
  case tc::AsmStatus::UndefinedSymbol:
    return simplexc::CompileKind::SymbolUndefined;
  case tc::AsmStatus::Ok:
  case tc::AsmStatus::BadObject:
    break;
  }
  return simplexc::CompileKind::Internal;
}

/* Copy the assembled blob into the shape handed to the game (copy all, then set
 * bit62 in the header). Overflow or malloc failure -> nullopt; the unique_ptr owns the
 * buffer. */
std::optional<simplexc::Product> materialize(const tc::Blob &blob) {
  const std::size_t code_len = blob.bytes.size();
  const std::size_t alloc_len = code_len + kTailPadding;
  if (alloc_len < code_len)
    return std::nullopt; /* size_t overflow guard */

  void *buf = std::malloc(alloc_len);
  if (buf == nullptr)
    return std::nullopt;

  simplexc::Product p;
  p.buf.reset(buf);
  auto *dst = static_cast<unsigned char *>(p.buf.get());
  std::memcpy(dst, blob.bytes.data(), code_len);
  std::memset(dst + code_len, 0, kTailPadding);
  /* bit62: without it the game frees our pointer with its own allocator; the assembler
   * already sets it, this is a second guard. */
  unsigned long long header = 0;
  std::memcpy(&header, dst, kHeaderBytes);
  header |= 1ull << 62;
  std::memcpy(dst, &header, kHeaderBytes);

  p.len = code_len;
  p.entry = static_cast<std::size_t>(blob.entry_off);
  return p;
}

} // namespace

namespace simplexc {

std::optional<Product> compile(std::string_view src, CompileContext &ctx) {
  try {
    std::optional<std::vector<uint8_t>> module =
        pipeline::compile_source(src, ctx);
    if (!module)
      return std::nullopt; /* kind + err already set on ctx */

    /* Self-resolved symbols: missing from system libraries, or of the wrong shape.
       Order does not matter because matching is exact. */
    tc::ExternResolver resolver;
    resolver.add("tc_mods_mmio_write",
                 reinterpret_cast<uint64_t>(&tc_mods_mmio_write));
    resolver.add("tc_mods_mmio_read",
                 reinterpret_cast<uint64_t>(&tc_mods_mmio_read));
    resolver.add("tc_mac_setup", reinterpret_cast<uint64_t>(&tc_mac_setup));
    resolver.add("tc_mac_product_returned",
                 reinterpret_cast<uint64_t>(&tc_mac_product_returned));
    /* Same names as libc but a different shape: the prefix passes (seconds, nanoseconds)
       and a zero-arg nanosecond timestamp. Resolving to libc makes sleep spin and
       get_time() return -1 (the clock reads 0 in the game). */
    resolver.add("nanosleep", reinterpret_cast<uint64_t>(&tc_host_nanosleep));
    resolver.add("clock_gettime",
                 reinterpret_cast<uint64_t>(&tc_host_clock_gettime_ns));

    tc::MachOOptions macho;
    /* Move data/bss out of the image: the game's thread is in JIT write-protected
       state, so writing to the image itself crashes. */
    macho.data_delta = tc::kMachODataDelta;
    tc::AsmResult asm_res = tc::assemble_macho(
        assemble_inputs(std::move(*module)), "__tc_entry", resolver, {}, macho);
    if (asm_res.status != tc::AsmStatus::Ok) {
      ctx.set_err("assemble failed: %s", asm_res.detail.c_str());
      ctx.set_kind(asm_kind(asm_res.status));
      return std::nullopt;
    }

    const std::size_t code_len = asm_res.blob.bytes.size();
    if (code_len < kHeaderBytes) {
      ctx.set_err("assembled blob has no code (%llu bytes)",
                  (unsigned long long)code_len);
      ctx.set_kind(
          CompileKind::Internal); /* shorter than a header: malformed blob */
      return std::nullopt;
    }
    if (code_len > kMaxBlobBytes) {
      ctx.set_err("product too large: %llu bytes (max %llu)",
                  (unsigned long long)code_len,
                  (unsigned long long)kMaxBlobBytes);
      ctx.set_kind(CompileKind::BlobTooLarge);
      return std::nullopt;
    }
    if (asm_res.blob.entry_off > code_len - kHeaderBytes) {
      ctx.set_err("entry %llu outside code (%llu bytes)",
                  (unsigned long long)asm_res.blob.entry_off,
                  (unsigned long long)code_len);
      ctx.set_kind(
          CompileKind::
              Internal); /* entry outside the code: the game jumps wild */
      return std::nullopt;
    }

    std::optional<Product> product = materialize(asm_res.blob);
    if (!product) {
      ctx.set_err("out of memory (%llu bytes)", (unsigned long long)code_len);
      ctx.set_kind(CompileKind::Internal);
      return std::nullopt;
    }
    return product;
  } catch (const std::exception &e) {
    ctx.set_err("internal error: %s", e.what());
    ctx.set_kind(CompileKind::Internal);
    return std::nullopt;
  } catch (...) {
    ctx.set_err("internal error: unknown exception");
    ctx.set_kind(CompileKind::Internal);
    return std::nullopt;
  }
}

} // namespace simplexc