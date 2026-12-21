/* simplexc_core_win.cc - Windows core: compile pipeline (`pipeline.cc`) -> COFF
 * assembly -> product. Only platform differences live here: the assembler, the assemble
 * inputs (entry shim + runtime object) and the self-resolved symbol table (mod MMIO
 * callbacks). Product shape: `[8-byte header][machine code]` with bit62 set in the
 * header word, plus 8 bytes of tail padding because the game reads past the end.
 */
#include "simplexc_core.hh"

#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <vector>

#include "assemble/coff.hh"
#include "diag/errors.hh"       /* diag::CompileError: failure diagnostic */
#include "mods_mmio_handler.hh" /* the two generated-code <-> host callbacks */
#include "pipeline.hh"
#include "shell/embedded_objs_win.hh" /* assemble inputs: embedded, never read from disk */

namespace sh = simplexc::shell;

namespace {

constexpr std::size_t kMaxBlobBytes = 64u << 20;
constexpr std::size_t kHeaderBytes = 8;
constexpr std::size_t kTailPadding = 8;

/* Three assemble inputs in CLI order (module COFF + shim + runtime). The last two are
   build-time embedded bytes: the game process has no build dir. */
std::vector<tc::ObjectFile> assemble_inputs(std::vector<uint8_t> module_obj) {
  std::vector<tc::ObjectFile> objs;
  objs.push_back({"module", std::move(module_obj)});

  tc::ObjectFile shim;
  shim.name = "entry_shim.o";
  shim.bytes.assign(sh::kEntryShimObj,
                    sh::kEntryShimObj + sh::kEntryShimObjSize);
  objs.push_back(std::move(shim));

  tc::ObjectFile rt;
  rt.name = "rt_min.o";
  rt.bytes.assign(sh::kRtMinObj, sh::kRtMinObj + sh::kRtMinObjSize);
  objs.push_back(std::move(rt));
  return objs;
}

/* Assemble failure -> CompileKind. `BadObject` has no category of its own and maps to
 * Internal: it only means we fed a non-COFF input. */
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

/* Copy the assembled blob into the shape handed to the game. Overflow or malloc failure
 * -> nullopt; the unique_ptr owns the buffer, so no partial product leaks. */
std::optional<simplexc::Product> materialize(const tc::Blob &blob) {
  const std::size_t code_len = blob.bytes.size();
  const std::size_t alloc_len = code_len + kTailPadding;
  if (alloc_len < code_len)
    return std::
        nullopt; /* size_t overflow guard (code_len is already capped) */

  void *buf = std::malloc(alloc_len);
  if (buf == nullptr)
    return std::nullopt;

  simplexc::Product p;
  p.buf.reset(buf);
  /* Header is copied separately to set bit62 as a second guard (the assembler sets it
   * too; without it the game frees our pointer with its own allocator). */
  unsigned long long header = 0;
  std::memcpy(&header, blob.bytes.data(), kHeaderBytes);
  header |= 1ull << 62;
  auto *dst = static_cast<unsigned char *>(p.buf.get());
  std::memcpy(dst, &header, kHeaderBytes);
  std::memcpy(dst + kHeaderBytes, blob.bytes.data() + kHeaderBytes,
              code_len - kHeaderBytes);
  std::memset(dst + code_len, 0, kTailPadding);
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

    /* The two MMIO callbacks live in this DLL and are never in a system module's export
       table; without this mapping assembly reports `SymbolUndefined`. */
    tc::ExternResolver resolver;
    resolver.add("tc_mods_mmio_write",
                 reinterpret_cast<uint64_t>(&tc_mods_mmio_write));
    resolver.add("tc_mods_mmio_read",
                 reinterpret_cast<uint64_t>(&tc_mods_mmio_read));

    tc::AsmResult asm_res = tc::assemble(assemble_inputs(std::move(*module)),
                                         "__tc_entry", resolver);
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