/* sema/test/hir_selftest.cc - selftest entry for `sema/hir.hh` (tests only, not on the product
 * path). Two checks: the dump of a hand-built HIR must match the golden byte-exact, and each of
 * the six invariants must fire with its own number when that one invariant is broken.
 * `--dump-only` prints the dump used to regenerate the golden.
 * Exit code: 0 = all passed, 1 = failures, 2 = unknown arguments. */
#include "../hir.hh"
#include "../types.hh"
#include "check_invariants.hh"
#include "diag/span.hh"
#include "hir_dump.hh"

#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <iterator>
#include <string>
#include <utility>
#include <vector>

namespace diag = simplexc::diag;

namespace sema = simplexc::sema;

namespace {

int g_failed = 0;

void ok(const std::string &what) { std::cout << "PASS " << what << "\n"; }

void bad(const std::string &what) {
  std::cout << "FAIL " << what << "\n";
  g_failed++;
}

diag::Span at(int line) {
  diag::Span s;
  s.line = line;
  return s;
}

sema::HNode expr(sema::HKind kind, sema::types::TypeRef ty, int line) {
  sema::HNode n;
  n.kind = kind;
  n.ty = std::move(ty);
  n.span = at(line);
  return n;
}

sema::HNode stmt(sema::HKind kind, int line) {
  sema::HNode n;
  n.kind = kind;
  n.span = at(line);
  return n;
}

sema::HNode konst(uint64_t bits, sema::types::TypeRef ty, int line) {
  sema::HNode n = expr(sema::HKind::Const, std::move(ty), line);
  n.const_bits = bits;
  return n;
}

sema::HNode local(const std::string &name, sema::types::TypeRef ty, int line) {
  sema::HNode n = expr(sema::HKind::Local, std::move(ty), line);
  n.name = name;
  return n;
}

sema::HNode binary(sema::HBinOp op, sema::HNode l, sema::HNode r,
                   sema::types::TypeRef ty, int line) {
  sema::HNode n = expr(sema::HKind::Binary, std::move(ty), line);
  n.bin_op = op;
  n.kids.push_back(std::move(l));
  n.kids.push_back(std::move(r));
  return n;
}

sema::HNode var_decl(const std::string &name, sema::HNode init,
                     sema::types::TypeRef ty, int line) {
  sema::HNode n = stmt(sema::HKind::VarDecl, line);
  n.ty = std::move(ty);
  n.name = name;
  n.kids.push_back(std::move(init));
  return n;
}

/* Sample program (the tree in golden `testdata/hir_sample.dump.txt`), deliberately shaped to
 * cover what the six invariants check: main(n: U64) U64 with `var x = 7`, `if x < 10 { var
 * y = 42 }` and `return x + n`, plus `f[T](k: T) T { return k }` as the T=U64 instance in
 * funcs[] (covers invariants 3 and 6). Names match what the product emits: `main` keeps its def
 * name as key (an empty key is allowed for main) and `f$u64` is both instance key and symbol. */
sema::Hir sample() {
  const sema::types::TypeRef u64 = sema::types::make_int(64, false);

  sema::Hir hir;
  hir.main.key = "main";
  hir.main.name = "main";
  hir.main.ret = u64;
  hir.main.params.push_back(sema::HParam{"n", u64});
  hir.main.body = stmt(sema::HKind::Block, 1);
  hir.main.body.kids.push_back(var_decl("x", konst(7, u64, 2), u64, 2));

  sema::HNode cond = binary(sema::HBinOp::Lt, local("x", u64, 3),
                            konst(10, u64, 3), sema::types::bool_type(), 3);
  sema::HNode then = stmt(sema::HKind::Block, 3);
  then.kids.push_back(var_decl("y", konst(42, u64, 4), u64, 4));
  sema::HNode if_stmt = stmt(sema::HKind::If, 3);
  if_stmt.kids.push_back(std::move(cond));
  if_stmt.kids.push_back(std::move(then));
  hir.main.body.kids.push_back(std::move(if_stmt));

  sema::HNode ret = stmt(sema::HKind::Return, 6);
  ret.kids.push_back(binary(sema::HBinOp::Add, local("x", u64, 6),
                            local("n", u64, 6), u64, 6));
  hir.main.body.kids.push_back(std::move(ret));

  sema::HirFunc f;
  f.key = "f$u64";
  f.name = "f$u64";
  f.ret = u64;
  f.params.push_back(sema::HParam{"k", u64});
  f.body = stmt(sema::HKind::Block, 9);
  sema::HNode fret = stmt(sema::HKind::Return, 9);
  fret.kids.push_back(local("k", u64, 9));
  f.body.kids.push_back(std::move(fret));
  hir.funcs.push_back(std::move(f));
  return hir;
}

/* The golden is read from disk instead of being embedded as a string literal, so a typo cannot
 * silently become the expectation. The path derives from `__FILE__`: no argument, no cwd. */
std::string golden_path() {
  std::string self = __FILE__;
  const std::size_t slash = self.find_last_of("/\\");
  self.resize(slash == std::string::npos ? 0 : slash + 1);
  return self + "testdata/hir_sample.dump.txt";
}

const char *GOLDEN_REGEN = "build/out/hir_selftest.exe --dump-only > "
                           "compiler/sema/test/testdata/hir_sample.dump.txt";

/* Fold CRLF to LF: the repo checks out with core.autocrlf=true while the dump writes LF only. */
bool read_golden(const std::string &path, std::string *out) {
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

/* Extracts N from the fixed error format `inv#N: <path> -- <why>`. */
int invariant_no(const std::string &err) {
  static const std::string kPrefix = "inv#";
  if (err.compare(0, kPrefix.size(), kPrefix) != 0)
    return 0;
  int n = 0;
  for (std::size_t i = kPrefix.size(); i < err.size(); ++i) {
    const char c = err[i];
    if (c < '0' || c > '9')
      break;
    n = n * 10 + (c - '0');
  }
  return n;
}

/* Each break touches exactly one invariant, so a correct number proves the checks separate. */
struct Break {
  int expect;
  const char *what;
  std::function<void(sema::Hir &)> apply;
};

std::vector<Break> breaks() {
  std::vector<Break> out;
  out.push_back(
      {1, "clear VarDecl init's ty (inv 1: every node has a type)",
       [](sema::Hir &h) { h.main.body.kids[0].kids[0].ty = nullptr; }});
  out.push_back(
      {2, "rename a Return local to a missing name (inv 2: refs resolved)",
       [](sema::Hir &h) { h.main.body.kids[2].kids[0].kids[0].name = "zzz"; }});
  out.push_back(
      {3, "insert a Call to funcs[9] (inv 3: instance closure converged)",
       [](sema::Hir &h) {
         sema::HNode call =
             expr(sema::HKind::Call, sema::types::make_int(64, false), 7);
         call.callee = sema::HCallee{sema::HCalleeKind::Func, 9};
         h.main.body.kids.push_back(call);
       }});
  out.push_back({4, "change the init to U32 (inv 4: no implicit conversion)",
                 [](sema::Hir &h) {
                   h.main.body.kids[0].kids[0].ty =
                       sema::types::make_int(32, false);
                 }});
  out.push_back({5, "zero the If's span line (inv 5: every node has a span)",
                 [](sema::Hir &h) { h.main.body.kids[1].span.line = 0; }});
  out.push_back({6, "duplicate an instance (inv 6: instance keys unique)",
                 [](sema::Hir &h) { h.funcs.push_back(h.funcs[0]); }});
  return out;
}

} // namespace

int main(int argc, char **argv) {
  const bool dump_only = argc == 2 && std::string(argv[1]) == "--dump-only";
  if (argc > 2 || (argc == 2 && !dump_only)) {
    std::cerr << "usage: " << argv[0] << " [--dump-only]\n"
              << "  --dump-only  print dump only (used to generate golden)\n";
    return 2;
  }

  const sema::Hir hir = sample();
  const std::string got = sema::dump(hir);
  if (dump_only) {
    std::cout << got;
    return 0;
  }

  const std::string path = golden_path();
  std::string want;
  if (!read_golden(path, &want)) {
    bad("cannot read golden " + path);
    std::cout << "  regenerate (from repo root): " << GOLDEN_REGEN << "\n";
  } else if (got == want) {
    ok("dump identical to golden (" + std::to_string(got.size()) + " bytes)");
  } else {
    bad("dump differs from golden (" + path + ")");
    std::cout << "---- actual ----\n"
              << got << "---- expected ----\n"
              << want << "----\n"
              << "  decide which version is right before regenerating: "
              << GOLDEN_REGEN << "\n";
  }

  std::string err;
  if (sema::test::check_invariants(hir, &err)) {
    ok("healthy tree passes all 6 invariants");
  } else {
    bad("healthy tree failed invariants: " + err);
  }

  for (const Break &b : breaks()) {
    sema::Hir broken = hir; /* value semantics: break a copy, keep the original for the next case */
    b.apply(broken);
    err.clear();
    const bool passed = sema::test::check_invariants(broken, &err);
    const int no = invariant_no(err);
    const std::string label = "invariant#" + std::to_string(b.expect) +
                              " broken -> " +
                              (passed ? std::string("no error") : err);
    if (!passed && no == b.expect) {
      ok(label);
    } else {
      bad(label + " (" + b.what + ")");
    }
  }

  if (g_failed != 0) {
    std::cout << g_failed << " failures\n";
    return 1;
  }
  std::cout << "all passed\n";
  return 0;
}
