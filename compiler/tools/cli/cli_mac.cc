/* cli_mac.cc - macOS compiler CLI: .si (+ stdlib prefix) -> IR -> Mach-O object -> blob.
 *
 * Same product chain as tools/cli/simplexc_cli.cc, except: no Win32/CNG, Mach-O
 * assembly instead of COFF, and externals resolved by dlsym in this process.
 * Splicing the stdlib prefix (stdlib_prefix_mac.si) is mandatory: the game ships
 * only user source, and its stdlib calls would otherwise be undefined symbols.
 *
 * Usage:
 *   cli_mac --src <user.si> [--prefix <prefix.si>] [--ir-out f] [--obj-out f]
 *           [--blob-out f] [--entry <sym>] [--verbose]
 */
#include <dlfcn.h>

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <iterator>
#include <string>
#include <vector>

#include "assemble/macho.hh"
#include "codegen/codegen.hh"
#include "codegen/module_build.hh"
#include "codegen/module_source.hh"
#include "config.hh" /* process config: single entry for opt.ini + env */
#include "frontend/frontend.hh"
#include "mods_mmio_handler.hh" /* the two mod MMIO callbacks (single declaration) */
#include "opt/pass_manager.hh"
#include "paths.hh" /* tc::config::dump_dir (for --dump-post) */
#include "sema/analyze.hh"

namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sm = simplexc::sema;
namespace ps = simplexc::opt;
namespace sx = simplexc;

namespace {

std::string slurp(const std::string &path) {
  std::ifstream f(path, std::ios::binary);
  if (!f)
    return {};
  return std::string(std::istreambuf_iterator<char>(f), {});
}

std::vector<uint8_t> slurp_bytes(const std::string &path) {
  std::ifstream f(path, std::ios::binary);
  if (!f)
    return {};
  return std::vector<uint8_t>(std::istreambuf_iterator<char>(f), {});
}

/* Host symbol resolution (leading `_` strip + dlsym + verbose) lives in
 * assemble/extern_resolver.hh; this file only registers the two symbols the
 * executable defines itself, which dlsym(RTLD_DEFAULT, ...) cannot see. */

/* Offline mode: resolve every external symbol to a magic address
 * 0xF0000000 + 16*i and emit the address -> symbol map, so a harness can hook
 * those addresses and emulate nanosleep / thread_exit without a host. The base
 * resolver is bypassed because dlsym returns real addresses of this process. */
class MagicResolver : public tc::ExternResolver {
public:
  bool resolve(std::string_view symbol, uint64_t &addr) override {
    addr = 0xF0000000ull + 16ull * entries.size();
    entries.emplace_back(addr, std::string(symbol));
    return true;
  }
  std::vector<std::pair<uint64_t, std::string>> entries;
};

void usage() {
  std::cerr
      << "usage: cli_mac --src <user.si> [--prefix <prefix.si>] [--ir-out f]"
         " [--ir-opt-out f] [--obj-out f] [--blob-out f] [--entry <symbol>]"
         " [--extra-obj <o>]... [--data-delta <hex>]"
         " [--magic-stubs [--stub-map f]] [--dump-post] [--task-id N]"
         " [--verbose]\n";
}

} // namespace

int main(int argc, char **argv) {
  std::string src, prefix, ir_out, ir_opt_out, obj_out, blob_out, entry,
      entry_out;
  std::vector<std::string> extra_objs;
  std::string stub_map;
  bool magic_stubs = false;
  bool verbose = false;
  bool dump_post = false;
  long long task_id = 0;
  uint64_t data_delta =
      tc::kMachODataDelta; /* same value as the runtime (simplexc_mac.cc) */
  for (int i = 1; i < argc; ++i) {
    const std::string a = argv[i];
    auto next = [&](std::string &dst) {
      if (i + 1 >= argc)
        return false;
      dst = argv[++i];
      return true;
    };
    if (a == "--src") {
      if (!next(src)) {
        usage();
        return 2;
      }
    } else if (a == "--prefix") {
      if (!next(prefix)) {
        usage();
        return 2;
      }
    } else if (a == "--ir-out") {
      if (!next(ir_out)) {
        usage();
        return 2;
      }
    } else if (a == "--ir-opt-out") {
      if (!next(ir_opt_out)) {
        usage();
        return 2;
      }
    } else if (a == "--obj-out") {
      if (!next(obj_out)) {
        usage();
        return 2;
      }
    } else if (a == "--blob-out") {
      if (!next(blob_out)) {
        usage();
        return 2;
      }
    } else if (a == "--entry") {
      if (!next(entry)) {
        usage();
        return 2;
      }
    } else if (a == "--extra-obj") {
      std::string p;
      if (!next(p)) {
        usage();
        return 2;
      }
      extra_objs.push_back(p);
    } else if (a == "--dump-post") {
      dump_post = true;
    } else if (a == "--task-id") {
      std::string v;
      if (!next(v)) {
        usage();
        return 2;
      }
      task_id = std::strtoll(v.c_str(), nullptr, 10);
    } else if (a == "--verbose") {
      verbose = true;
    } else if (a == "--magic-stubs") {
      magic_stubs = true;
    } else if (a == "--stub-map") {
      if (!next(stub_map)) {
        usage();
        return 2;
      }
    } else if (a == "--entry-out") {
      if (!next(entry_out)) {
        usage();
        return 2;
      }
    } else if (a == "--data-delta") {
      std::string v;
      if (!next(v)) {
        usage();
        return 2;
      }
      data_delta = std::strtoull(v.c_str(), nullptr, 0);
    } else {
      usage();
      return 2;
    }
  }
  if (src.empty()) {
    usage();
    return 2;
  }

  std::string text = prefix.empty() ? slurp(src) : slurp(prefix) + slurp(src);
  if (text.empty()) {
    std::cerr << "cannot read source\n";
    return 2;
  }

  /* Prefix + user source go into one temp file: Frontend reads a file path. */
  const std::string joined = "/tmp/simplexc_mac_join.si";
  {
    std::ofstream f(joined, std::ios::binary);
    f << text;
  }

  try {
    sx::init_native_target();

    sx::Frontend fe(joined);
    if (!fe.decl_errors.empty()) {
      std::cerr << "decl errors: " << fe.decl_errors.front() << "\n";
      return 1;
    }
    lw::OwnedModule owned = lw::build_module(fe, joined);
    sm::Hir hir = sm::analyze(cg::module_source_of(owned.ast));
    /* HIR opt pass (opt/): LCM. The switch is read inside the pass from the global
       config; the mac CLI has always run it unconditionally, so set it explicitly
       (set > env > ini) rather than relying on the config default. */
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    if (dump_post)
      tc::config::Config::instance().set_bool("opt", "si_dump", true);
    ps::PassContext pctx;
    pctx.task_id = dump_post && task_id == 0 ? 1 : task_id;
    pctx.enable_dump = dump_post;
    if (dump_post)
      pctx.dump_dir = tc::config::dump_dir();
    const ps::HirPassStats pstats = ps::PassManager().run(hir, pctx);
    if (verbose) {
      /* Pass counters to stderr: offline checks need no deploy. */
      for (const simplexc::diag::PassRun &run : pstats.runs) {
        std::string line;
        for (const auto &kv : run.stats.kv) {
          if (!line.empty())
            line += " ";
          line += kv.first + "=" + kv.second;
        }
        std::fprintf(stderr, "[pass] %s %s\n", run.name.c_str(), line.c_str());
      }
    }
    /* Same chain as the in-game build: state-slot promotion is an HIR pass
       (keyed on [opt] gsa); this side only sets GSA. */
    cg::CodegenOptions copts;
    /* Top-level scalar global mirroring: independent key [opt] gsa. */
    copts.global_ssa = tc::config::Config::instance().get_bool("opt", "gsa");
    cg::Program prog(hir, copts);
    prog.build();

    if (!ir_out.empty()) {
      std::ofstream f(ir_out, std::ios::binary);
      f << prog.ir_text();
      std::cout << "IR -> " << ir_out << "\n";
    }

    /* Post-O2 IR, for judging headroom; --ir-out is taken before codegen. */
    if (!ir_opt_out.empty()) {
      std::ofstream f(ir_opt_out, std::ios::binary);
      f << prog.ir_text_optimized();
      std::cout << "IR (O2) -> " << ir_opt_out << "\n";
    }

    cg::CodegenContext cgctx;
    cgctx.dump = true;
    cgctx.dump_dir = tc::config::dump_dir();
    std::vector<simplexc::diag::PassRun> ir_runs;
    std::vector<uint8_t> object;
    if (!obj_out.empty() || !blob_out.empty()) {
      object = prog.emit_object(&cgctx, &ir_runs);
      if (object.empty()) {
        std::cerr << "emit_object returned empty\n";
        return 1;
      }
      if (verbose) {
        for (const auto &run : ir_runs) {
          if (run.stats.kv.empty())
            continue;
          std::string kv;
          for (const auto &p : run.stats.kv) {
            if (!kv.empty())
              kv += " ";
            kv += p.first + "=" + p.second;
          }
          std::fprintf(stderr, "[pass] %s %s\n", run.name.c_str(), kv.c_str());
        }
      }
      if (!obj_out.empty()) {
        std::ofstream f(obj_out, std::ios::binary);
        f.write(reinterpret_cast<const char *>(object.data()),
                std::streamsize(object.size()));
        std::cout << "Mach-O object -> " << obj_out << " (" << object.size()
                  << " bytes)\n";
      }
    }

    if (!blob_out.empty()) {
      if (entry.empty()) {
        std::cerr << "--blob-out requires --entry\n";
        return 2;
      }
      tc::ObjectFile of;
      of.name = "generated.o";
      of.bytes = std::move(object);
      /* Runtime and entry shim first (same order as assemble_inputs on Windows),
         generated .o last. */
      std::vector<tc::ObjectFile> inputs;
      for (const std::string &extra : extra_objs) {
        tc::ObjectFile eo;
        eo.name = extra;
        eo.bytes = slurp_bytes(extra);
        if (eo.bytes.empty()) {
          std::cerr << "cannot read extra object " << extra << "\n";
          return 2;
        }
        inputs.push_back(std::move(eo));
      }
      inputs.push_back(std::move(of));
      tc::ExternResolver dl(verbose);
      dl.add("tc_mods_mmio_write",
             reinterpret_cast<uint64_t>(&tc_mods_mmio_write));
      dl.add("tc_mods_mmio_read",
             reinterpret_cast<uint64_t>(&tc_mods_mmio_read));
      MagicResolver magic;
      tc::ExternResolver &resolver =
          magic_stubs ? static_cast<tc::ExternResolver &>(magic)
                      : static_cast<tc::ExternResolver &>(dl);
      tc::MachOOptions mo;
      mo.data_delta = data_delta;
      tc::AsmResult r = tc::assemble_macho(inputs, entry, resolver, {}, mo);
      if (magic_stubs && !stub_map.empty()) {
        std::ofstream f(stub_map);
        for (const auto &e : magic.entries) {
          f << std::hex << e.first << " " << e.second << "\n";
        }
      }
      if (r.status != tc::AsmStatus::Ok) {
        std::cerr << "assemble failed (status=" << int(r.status)
                  << "): " << r.detail << "\n";
        return 1;
      }
      std::ofstream f(blob_out, std::ios::binary);
      f.write(reinterpret_cast<const char *>(r.blob.bytes.data()),
              std::streamsize(r.blob.bytes.size()));
      std::cout << "blob -> " << blob_out << " (" << r.blob.out_len()
                << " bytes, entry_off=" << r.blob.entry_off << ", stubs "
                << r.stub_count << ")\n";
      /* Write the entry offset to a file so tests need not scan instructions. */
      if (!entry_out.empty()) {
        std::ofstream f(entry_out);
        f << r.blob.entry_off << "\n";
      }
    }
    return 0;
  } catch (const std::exception &e) {
    std::cerr << "compile failed: " << e.what() << "\n";
    return 1;
  }
}