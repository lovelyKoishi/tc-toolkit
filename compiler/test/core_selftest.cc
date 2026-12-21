/* core_selftest.cc - harness entry that calls `simplexc::compile` directly and writes
 * the product plus its extern stub list to disk (not linked into the DLL).
 *
 * It also walks the internal path (Frontend -> build_module -> analyze -> Program ->
 * emit_object -> assemble) to get `AsmResult::stubs`, which the product contract does
 * not expose but the host needs in `<blob>.stubs` to recognize extern trampolines. The
 * two products must match byte for byte, otherwise the stub offsets would describe a
 * different blob; the assertion proves determinism only, not semantic equivalence.
 *
 * Usage: core_selftest --src <file.si> --out <blob>  (also writes <blob>.entry and
 * <blob>.stubs). Exit: 0 ok; 1 compile failure or path mismatch; 2 usage or IO error.
 */
#include "simplexc_core.hh"

#include <windows.h>

#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

#include "assemble/coff.hh"
#include "codegen/codegen.hh"
#include "codegen/module_build.hh"
#include "codegen/module_source.hh"
#include "config.hh" /* the HIR LCM switch comes from global config; set explicitly here */
#include "diag/errors.hh"
#include "frontend/frontend.hh"
#include "mods_mmio_handler.hh" /* the two mod MMIO callbacks: single declaration */
#include "opt/pass_manager.hh"
#include "sema/analyze.hh"
#include "shell/embedded_objs_win.hh"
#include "shell/embedded_prefix.hh"

namespace diag = simplexc::diag;

namespace sx = simplexc;
namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sh = simplexc::shell;
namespace sm = simplexc::sema;
namespace ps = simplexc::opt;

namespace {

void usage() {
  std::cerr << "usage: core_selftest --src <file.si> --out <blob>" << std::endl;
}

bool read_file(const std::string &path, std::string &out) {
  std::ifstream in(path, std::ios::binary);
  if (!in)
    return false;
  std::ostringstream buf;
  buf << in.rdbuf();
  out = buf.str();
  return true;
}

/* This entry must reproduce the game's path: same resolver, same self-resolved symbols,
   verbose off -- if the two implementations drift, the harness checks something else. */

/* Same chain and assemble inputs as `simplexc_core_win.cc` (the two extra objects are
   build-time embedded bytes). The only difference: the core folds `AsmResult` into the
   game product, while here it is returned whole because stubs live on `AsmResult`. */
tc::AsmResult assemble_collecting_stubs(const std::string &text) {
  /* Same as `simplexc::compile`: the embedded prefix is always spliced in first. */
  const std::string embedded(reinterpret_cast<const char *>(sh::kStdlibPrefix),
                             sh::kStdlibPrefixLen);
  sx::Frontend fe(sx::SrcText{lw::splice_prefix(embedded, text).text});
  if (!fe.decl_errors.empty())
    throw diag::CompileFail("decl errors: " + fe.decl_errors.front());
  lw::OwnedModule owned = lw::build_module(fe, fe.src_path);
  sm::Hir hir = sm::analyze(cg::module_source_of(owned.ast));
  /* HIR passes with LCM forced on: the internal path always runs with it enabled. The
   * switch is read inside the pass from global config, so set it here and restore it
   * afterwards to keep the product path unpolluted. */
  tc::config::Config &cfgx = tc::config::Config::instance();
  const bool lcm_prev = cfgx.get_bool("opt", "lcm");
  cfgx.set_bool("opt", "lcm", true);
  ps::PassManager().run(hir);
  cfgx.set_bool("opt", "lcm", lcm_prev);
  cg::Program prog(hir);
  prog.build();

  std::vector<tc::ObjectFile> objs;
  tc::ObjectFile module;
  module.name = "module";
  module.bytes = prog.emit_object();
  objs.push_back(std::move(module));

  tc::ObjectFile shim;
  shim.name = "entry_shim.o";
  shim.bytes.assign(sh::kEntryShimObj,
                    sh::kEntryShimObj + sh::kEntryShimObjSize);
  objs.push_back(std::move(shim));

  tc::ObjectFile rt;
  rt.name = "rt_min.o";
  rt.bytes.assign(sh::kRtMinObj, sh::kRtMinObj + sh::kRtMinObjSize);
  objs.push_back(std::move(rt));

  tc::ExternResolver resolver;
  resolver.add("tc_mods_mmio_write",
               reinterpret_cast<uint64_t>(&tc_mods_mmio_write));
  resolver.add("tc_mods_mmio_read",
               reinterpret_cast<uint64_t>(&tc_mods_mmio_read));
  return tc::assemble(objs, "__tc_entry", resolver);
}

/* Byte-identical to the CLI sidecar: header plus `offset<TAB>kind<TAB>symbol`, offset in
   lowercase hex relative to the machine code start, `__imp_` prefix -> `slot`, else
   `stub`. Text mode on purpose: the CLI writes in text mode as well, so the two files
   match byte for byte including newlines. */
bool write_stubs(const std::string &path,
                 const std::vector<tc::StubRef> &stubs) {
  std::ofstream f(path);
  if (!f)
    return false;
  f << "offset\tkind\tsymbol\n";
  for (const tc::StubRef &s : stubs) {
    std::ostringstream hex;
    hex << std::hex << s.offset;
    f << hex.str() << '\t'
      << (s.symbol.rfind("__imp_", 0) == 0 ? "slot" : "stub") << '\t'
      << s.symbol << '\n';
  }
  f.close();
  return !f.fail();
}

bool write_entry(const std::string &path, long long entry) {
  std::ofstream e(path);
  if (!e)
    return false;
  e << std::hex << std::uppercase << static_cast<unsigned long long>(entry)
    << "\n";
  e.close();
  return !e.fail();
}

} // namespace

int main(int argc, char **argv) {
  std::string src_path, out_path;
  for (int i = 1; i < argc; ++i) {
    const std::string a = argv[i];
    if (a == "--src" && i + 1 < argc) {
      src_path = argv[++i];
    } else if (a == "--out" && i + 1 < argc) {
      out_path = argv[++i];
    } else {
      usage();
      return 2;
    }
  }
  if (src_path.empty() || out_path.empty()) {
    usage();
    return 2;
  }

  std::string src;
  if (!read_file(src_path, src) || src.empty()) {
    std::cerr << "cannot read " << src_path << " (or it is empty)" << std::endl;
    return 2;
  }

  simplexc::CompileContext ctx;
  std::optional<simplexc::Product> product = simplexc::compile(src, ctx);
  if (!product) {
    std::cerr << "compile failed: " << simplexc::kind_string(ctx.kind())
              << " (source " << src.size() << " B)\n\t" << ctx.err()
              << std::endl;
    return 1;
  }
  const void *blob = product->data();
  const std::size_t len = product->len;
  const std::size_t entry = product->entry;

  /* Internal path: same source and assemble inputs, only to get stubs. A throw or an
     assemble failure means the core succeeded while this path broke -- a harness bug. */
  tc::AsmResult internal;
  try {
    internal = assemble_collecting_stubs(src);
  } catch (const std::exception &e) {
    std::cerr << "internal path threw: " << e.what() << std::endl;
    return 1;
  } catch (...) {
    /* The frontend throws non-std::exception values (plain frontend error structs). */
    std::cerr << "internal path threw (not std::exception: most likely a "
                 "frontend error)"
              << std::endl;
    return 1;
  }
  if (internal.status != tc::AsmStatus::Ok) {
    std::cerr << "internal path assemble failed: status="
              << static_cast<int>(internal.status) << " " << internal.detail
              << std::endl;
    return 1;
  }

  /* Both runs must match byte for byte (same chain, same source), otherwise the stubs
     written below may describe a different blob. */
  const auto *bytes = static_cast<const unsigned char *>(blob);
  const std::vector<uint8_t> &got = internal.blob.bytes;
  if (got.size() != len) {
    std::cerr << "core and internal paths differ: core=" << len
              << " B internal=" << got.size() << " B -- not writing"
              << std::endl;
    return 1;
  }
  const std::size_t first_diff = [&] {
    for (std::size_t at = 0; at < len; ++at)
      if (got[at] != bytes[at])
        return at;
    return len;
  }();
  if (first_diff != len || internal.blob.entry_off != entry) {
    std::cerr << "core and internal paths differ: core=" << len << " B entry=0x"
              << std::hex << std::uppercase
              << static_cast<unsigned long long>(entry)
              << " / internal=" << std::dec << got.size() << " B entry=0x"
              << std::hex << std::uppercase << internal.blob.entry_off
              << std::dec << " (first differing byte 0x" << std::hex
              << first_diff << std::dec << ") -- not writing" << std::endl;
    return 1;
  }

  uint64_t header = 0;
  for (int k = 0; k < 8; ++k)
    header |= static_cast<uint64_t>(bytes[k]) << (8 * k);

  {
    std::ofstream out(out_path, std::ios::binary);
    if (!out || !out.write(reinterpret_cast<const char *>(blob),
                           static_cast<std::streamsize>(len))) {
      std::cerr << "cannot write " << out_path << std::endl;
      return 2;
    }
  }
  if (!write_entry(out_path + ".entry", static_cast<long long>(entry)) ||
      !write_stubs(out_path + ".stubs", internal.stubs)) {
    std::cerr << "cannot write " << out_path << ".entry / .stubs" << std::endl;
    return 2;
  }

  std::cout << "out_len=" << len << " entry=0x" << std::hex << std::uppercase
            << static_cast<unsigned long long>(entry) << std::dec
            << " header bit62=" << ((header >> 62) & 1)
            << " stubs=" << internal.stubs.size() << " -> " << out_path
            << std::endl;
  return 0;
}
