/* hir_source_main.cc - .si -> HIR -> source-like text view (analysis tool, not in
 * the product path).
 *
 * Shares the .si -> ModuleSource glue in codegen/module_build.cc with the product
 * CLI instead of keeping a second copy. The printer knows nothing about passes,
 * so there is no --passes flag and no pass runs by default.
 *
 * Usage:
 *   hir_source --src <file.si> [--stdlib <prefix.si>] [--out <path>]
 *              [--no-annotate] [--def-names] [--spans] [--types]
 * Exit codes: 0 ok; 1 parse/analyze failure; 2 unreadable file or bad args.
 */
#include <cstdio>
#include <iostream>
#include <optional>
#include <string>
#include <vector>

#include "codegen/module_build.hh"
#include "codegen/module_source.hh"
#include "frontend/frontend.hh"
#include "frontend/parser.hh"
#include "sema/analyze.hh"
#include "sema/hir_source.hh"

namespace diag = simplexc::diag;

namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sm = simplexc::sema;
namespace sx = simplexc;

namespace {

void usage() {
  std::fprintf(
      stderr,
      "usage: hir_source --src <file.si> [--stdlib <prefix.si>] [--out <path>]\n"
      "                   [--no-annotate] [--def-names] [--spans] [--types]\n"
      "  --out           write to file (LF); default stdout\n"
      "  --no-annotate   drop analysis annotations (pool / instance key / cast / form)\n"
      "  --def-names     print def names instead of instance keys in Call{Func}\n"
      "  --spans         append source line numbers to statements\n"
      "  --types         append types to VarDecl lines\n");
}

bool write_text(const std::string &path, const std::string &text) {
  FILE *f = std::fopen(path.c_str(), "wb");
  if (!f)
    return false;
  const std::size_t put =
      text.empty() ? 0 : std::fwrite(text.data(), 1, text.size(), f);
  std::fclose(f);
  return put == text.size();
}

} // namespace

int main(int argc, char **argv) {
  std::string src, stdlib_path, out_path;
  sm::SourceViewOptions opt;
  bool have_src = false;

  for (int i = 1; i < argc; ++i) {
    const std::string a = argv[i];
    auto need = [&](const char *what) -> const char * {
      if (i + 1 >= argc) {
        std::fprintf(stderr, "%s: missing argument\n", what);
        return nullptr;
      }
      return argv[++i];
    };
    if (a == "--src") {
      const char *p = need("--src");
      if (!p)
        return 2;
      src = p;
      have_src = true;
    } else if (a == "--stdlib") {
      const char *p = need("--stdlib");
      if (!p)
        return 2;
      stdlib_path = p;
    } else if (a == "--out") {
      const char *p = need("--out");
      if (!p)
        return 2;
      out_path = p;
    } else if (a == "--no-annotate") {
      opt.annotate = false;
    } else if (a == "--def-names") {
      opt.use_def_names = true;
    } else if (a == "--spans") {
      opt.show_spans = true;
    } else if (a == "--types") {
      opt.show_types = true;
    } else if (a == "-h" || a == "--help") {
      usage();
      return 0;
    } else {
      std::fprintf(stderr, "unknown argument: %s\n", a.c_str());
      usage();
      return 2;
    }
  }
  if (!have_src) {
    usage();
    return 2;
  }

  try {
    std::optional<sx::Frontend> fe_storage;
    if (stdlib_path.empty()) {
      fe_storage.emplace(src);
    } else {
      std::string stdlib_text;
      std::string src_text;
      if (!lw::read_source_file(stdlib_path, &stdlib_text)) {
        std::fprintf(stderr, "cannot read stdlib prefix %s\n",
                     stdlib_path.c_str());
        return 2;
      }
      if (!lw::read_source_file(src, &src_text)) {
        std::fprintf(stderr, "cannot read %s\n", src.c_str());
        return 2;
      }
      const lw::SplicedSource sp = lw::splice_prefix(stdlib_text, src_text);
      fe_storage.emplace(sx::SrcText{sp.text});
    }
    const sx::Frontend &fe = *fe_storage;
    if (!fe.decl_errors.empty()) {
      std::string msg;
      for (const std::string &e : fe.decl_errors) {
        if (!msg.empty())
          msg += "; ";
        msg += e;
      }
      std::fprintf(stderr, "compile failed: decl errors: %s\n", msg.c_str());
      return 1;
    }

    lw::OwnedModule owned = lw::build_module(fe, src);
    sm::ModuleSource ms = cg::module_source_of(owned.ast);
    sm::Hir hir = sm::analyze(ms);

    const std::string text = sm::to_source(hir, opt);
    if (out_path.empty()) {
      std::cout << text;
      return 0;
    }
    if (!write_text(out_path, text)) {
      std::fprintf(stderr, "cannot write %s\n", out_path.c_str());
      return 2;
    }
    return 0;
  } catch (const lw::Unsupported &e) {
    std::fprintf(stderr, "unsupported: %s @ line %d\n", e.what(), e.line());
    return 1;
  } catch (const diag::CompileError &e) {
    std::fprintf(stderr, "compile failed: %s\n", e.what());
    return 1;
  } catch (const lw::CompileFail &e) {
    std::fprintf(stderr, "compile failed: %s\n", e.what());
    return 1;
  } catch (const sx::ParseError &e) {
    std::fprintf(stderr, "parse error: line %d col %d: %s\n", e.line, e.col,
                 e.msg.c_str());
    return 1;
  } catch (const sx::ReadError &e) {
    std::fprintf(stderr, "cannot read %s: %s\n", src.c_str(), e.msg.c_str());
    return 2;
  } catch (const sx::LexError &e) {
    std::fprintf(stderr, "lex error: line %d col %d: %s\n", e.line, e.col,
                 e.msg.c_str());
    return 1;
  } catch (const std::exception &e) {
    std::fprintf(stderr, "internal error: %s\n", e.what());
    return 1;
  }
}