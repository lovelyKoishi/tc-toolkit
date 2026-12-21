/* codegen/codegen_selftest.cc - IR shape assertions for codegen (not on the product path).
 *
 * The contract shapes of the semantics (memory access width, narrow widths, division/shift,
 * signedness of `/` and `%`) hold at the IR level: a narrow store is `store i8` and `>>` is
 * `lshr`, never `ashr`. Product-level correctness is covered by the byte-for-byte baseline; this
 * entry only checks IR shape.
 *
 * Assertions are substring matches after stripping leading spaces, not whole-file compares:
 * temporary value numbers (`%ld7`) and block numbers move with instruction edits and LLVM
 * versions. Each case carries a `<same name>.irkeys` file -- one expected substring per line that
 * must appear on some IR line. `.irkeys` cannot express "X must not appear" (`llvm.trap`,
 * `align 8`, `sext`), so those are covered by positive evidence: `, align 1` on every load/store,
 * `zext i32` plus a `(1<<32)-1` mask.
 *
 * Every `.si` must have a `.irkeys` (a missing one is a FAIL, never skipped), and one unmatched
 * line is a FAIL printing that substring.
 *
 * Usage: codegen_selftest (all cases under `testdata/cases/`),
 *        codegen_selftest --dump-only <case.si> (print one case's IR).
 * Exit codes: 0 all pass, 1 some case fails, 2 bad arguments or unreadable case directory.
 */
#include "../codegen.hh"
#include "../module_build.hh"
#include "../module_source.hh"

#include "../../frontend/frontend.hh"
#include "../../opt/pass_manager.hh"
#include "../../sema/analyze.hh"
#include "config.hh" /* HIR passes read their switches from the global config */

#include <algorithm>
#include <cctype>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <iterator>
#include <string>
#include <vector>

namespace diag = simplexc::diag;

namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sm = simplexc::sema;
namespace ps = simplexc::opt;
namespace sx = simplexc;

namespace {

int g_failed = 0;

void ok(const std::string &what) { std::cout << "PASS " << what << "\n"; }

void bad(const std::string &what) {
  std::cout << "FAIL " << what << "\n";
  g_failed++;
}

/* Case directory derived from `__FILE__` (relative or absolute depending on the build): keeps the
 * test independent of cwd and the printed regen command pasteable at the repo root. */
std::filesystem::path cases_dir() {
  std::string self = __FILE__;
  const std::size_t slash = self.find_last_of("/\\");
  self.resize(slash == std::string::npos ? 0 : slash + 1);
  return std::filesystem::path(self) / "testdata" / "cases";
}

/* `.si` -> IR text via the same chain as `cli/simplexc_cli.cc` (`Frontend` -> `build_module` ->
 * `analyze` -> `Program::build` -> `ir_text`); cases must go through the product chain, otherwise
 * the asserted shape is not what the shipped compiler produces. */
std::string ir_of(const std::string &path) {
  sx::Frontend fe(path);
  if (!fe.decl_errors.empty()) {
    throw diag::CompileFail("decl errors: " + fe.decl_errors.front());
  }
  lw::OwnedModule owned = lw::build_module(fe, path);
  sm::Hir hir = sm::analyze(cg::module_source_of(owned.ast));
  /* HIR optimization passes (`opt/`): switches are read inside the passes from the global
   * config; `main` sets them explicitly so the asserted shape stays deterministic. */
  ps::PassManager().run(hir);
  cg::Program prog(hir);
  prog.build();
  return prog.ir_text();
}

/* CRLF folded to LF: the repo uses `core.autocrlf=true`, so content is compared, not line
 * endings. */
bool read_text(const std::string &path, std::string *out) {
  std::ifstream in(path, std::ios::binary);
  if (!in)
    return false;
  const std::string raw{std::istreambuf_iterator<char>(in),
                        std::istreambuf_iterator<char>()};
  out->clear();
  out->reserve(raw.size());
  for (std::size_t i = 0; i < raw.size(); ++i) {
    if (raw[i] == '\r' && i + 1 < raw.size() && raw[i + 1] == '\n')
      continue;
    out->push_back(raw[i]);
  }
  return true;
}

std::vector<std::string> split_lines(const std::string &text) {
  std::vector<std::string> out;
  std::string cur;
  for (const char c : text) {
    if (c == '\n') {
      out.push_back(cur);
      cur.clear();
    } else {
      cur.push_back(c);
    }
  }
  if (!cur.empty())
    out.push_back(cur);
  return out;
}

std::size_t first_non_space(const std::string &s) {
  std::size_t i = 0;
  while (i < s.size() && std::isspace(static_cast<unsigned char>(s[i])) != 0)
    ++i;
  return i;
}

/* `.irkeys`: one expected substring per line; blank lines do not count. */
std::vector<std::string> load_keys(const std::string &path) {
  std::string text;
  if (!read_text(path, &text))
    return {};
  std::vector<std::string> keys;
  for (const std::string &line : split_lines(text)) {
    const std::string key = line.substr(first_non_space(line));
    if (!key.empty())
      keys.push_back(key);
  }
  return keys;
}

std::string regen_cmd(const std::filesystem::path &src) {
  return "build/out/codegen_selftest.exe --dump-only " + src.generic_string();
}

/* One case: generate the IR and check every `.irkeys` line against it. A miss prints the
 * substring rather than a line number, so it can be `grep -F`'d back into the IR. */
void check_case(const std::filesystem::path &src) {
  const std::string name = src.stem().string();
  const std::filesystem::path keys_path =
      src.parent_path() / (name + ".irkeys");
  if (!std::filesystem::exists(keys_path)) {
    bad(name + " has no expectations file " + keys_path.generic_string());
    std::cout << "  expectations file format: one substring per line that "
                 "must appear in some IR line\n";
    return;
  }
  const std::vector<std::string> keys = load_keys(keys_path.generic_string());
  if (keys.empty()) {
    bad(name + " " + keys_path.generic_string() +
        " is empty (empty expectations check nothing)");
    return;
  }

  std::string ir;
  try {
    ir = ir_of(src.generic_string());
  } catch (const std::exception &e) {
    bad(name + " IR generation failed: " + e.what());
    return;
  }
  std::vector<std::string> lines = split_lines(ir);
  for (std::string &line : lines)
    line = line.substr(first_non_space(line));

  std::vector<std::string> missing;
  for (const std::string &key : keys) {
    const bool hit = std::any_of(lines.begin(), lines.end(),
                                 [&key](const std::string &line) {
                                   return line.find(key) != std::string::npos;
                                 });
    if (!hit)
      missing.push_back(key);
  }
  if (missing.empty()) {
    ok(name + " (" + std::to_string(keys.size()) + " expectations all hit)");
    return;
  }
  bad(name + " missing " + std::to_string(missing.size()) + " expectations (" +
      keys_path.generic_string() + ")");
  for (const std::string &key : missing)
    std::cout << "  missing: " << key << "\n";
  std::cout << "  actual IR (repo root): " << regen_cmd(src) << "\n";
}

int dump_only(const std::string &path) {
  try {
    std::cout << ir_of(path);
  } catch (const std::exception &e) {
    std::cerr << "FAIL generate " << path << " IR: " << e.what() << "\n";
    return 1;
  }
  return 0;
}

} // namespace

int main(int argc, char **argv) {
  /* LCM (conditional sinking) is always on here: the switch is read inside the pass from the
   * global config and set explicitly at process start (set > env > ini), so a leftover
   * `TC_OPT_LCM` or opt.ini cannot change the verdict. */
  tc::config::Config::instance().set_bool("opt", "lcm", true);
  if (argc == 3 && std::string(argv[1]) == "--dump-only")
    return dump_only(argv[2]);
  if (argc != 1) {
    std::cerr << "usage: " << argv[0] << " [--dump-only <case.si>]\n"
              << "  no args       run all testdata/cases against .irkeys\n"
              << "  --dump-only   print IR for one case\n";
    return 2;
  }

  const std::filesystem::path dir = cases_dir();
  std::error_code ec;
  std::vector<std::filesystem::path> cases;
  for (const auto &entry : std::filesystem::directory_iterator(dir, ec)) {
    if (entry.is_regular_file() && entry.path().extension() == ".si") {
      cases.push_back(entry.path());
    }
  }
  if (ec) {
    bad("cannot read cases dir " + dir.generic_string() + ": " + ec.message());
    return 2;
  }
  std::sort(cases.begin(), cases.end());
  if (cases.empty()) {
    bad("no .si in cases dir: " + dir.generic_string());
    return 2;
  }

  for (const std::filesystem::path &src : cases)
    check_case(src);

  if (g_failed != 0) {
    std::cout << g_failed << " cases failed\n";
    return 1;
  }
  std::cout << cases.size() << " cases all passed\n";
  return 0;
}
