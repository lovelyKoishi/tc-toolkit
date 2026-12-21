/* opt/test/pass_selftest.cc - self-test for the HIR pass pipeline (not in the
 * product path). Builds minimal HIR trees by hand and checks the HirPass
 * contract: a legal sink rewrites the tree with stats, unsafe or disabled cases
 * leave it untouched, and the event name is "lcm".
 *
 * Switches do not belong to the pass manager: each pass reads global config, so
 * every case sets what it needs explicitly (set > env > ini keeps leftover
 * TC_OPT_LCM / opt.ini on the test machine from winning). Exit 0 = all pass.
 */
#include "config.hh"
#include "paths.hh"

#include "opt/cast_fold.hh"
#include "opt/cond_expand.hh"
#include "opt/cond_fold.hh"
#include "opt/cond_merge.hh"
#include "opt/cond_store_or.hh"
#include "opt/lazy_code_motion.hh"
#include "opt/pass_manager.hh"
#include "sema/builtins.hh"
#include "sema/hir.hh"
#include "sema/test/check_invariants.hh"
#include "sema/test/hir_dump.hh"
#include "sema/types.hh"

#include <cstdint>
#include <filesystem>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

namespace diag = simplexc::diag;

namespace sema = simplexc::sema;
namespace ps = simplexc::opt;

namespace {

int g_failed = 0;

void ok(const std::string &what) { std::cout << "PASS " << what << "\n"; }

void bad(const std::string &what) {
  std::cout << "FAIL " << what << "\n";
  g_failed++;
}

/* Six invariants on the rewritten tree: PASS, or FAIL plus the error text. */
void check_invariants_ok(const std::string &what, const sema::Hir &hir) {
  std::string err;
  if (sema::test::check_invariants(hir, &err)) {
    ok(what);
    return;
  }
  bad(what);
  std::cout << "  " << err << "\n";
}

/* Node builders (same idiom as hir_selftest.cc); every node carries a diag::Span to satisfy invariant 5. */

diag::Span at(int line) {
  diag::Span s;
  s.line = line;
  return s;
}

sema::HNode node(sema::HKind kind, int line) {
  sema::HNode n;
  n.kind = kind;
  n.span = at(line);
  return n;
}

sema::HNode konst(uint64_t bits, sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Const, line);
  n.ty = std::move(ty);
  n.const_bits = bits;
  return n;
}

sema::HNode local(const std::string &name, sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Local, line);
  n.ty = std::move(ty);
  n.name = name;
  return n;
}

sema::HNode binary(sema::HBinOp op, sema::HNode l, sema::HNode r,
                   sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Binary, line);
  n.ty = std::move(ty);
  n.bin_op = op;
  n.kids.push_back(std::move(l));
  n.kids.push_back(std::move(r));
  return n;
}

sema::HNode cast_of(sema::HCastKind kind, sema::HNode expr,
                    sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Cast, line);
  n.ty = std::move(ty);
  n.cast_kind = kind;
  n.kids.push_back(std::move(expr));
  return n;
}

sema::HNode var_decl(const std::string &name, sema::HNode init,
                     sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::VarDecl, line);
  n.ty = std::move(ty);
  n.name = name;
  n.kids.push_back(std::move(init));
  return n;
}

sema::HNode block(int line) { return node(sema::HKind::Block, line); }

/* Builders for hand-made if / while / global / assign nodes. */

sema::HNode global_ref(int id, sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Global, line);
  n.ty = std::move(ty);
  n.global_id = id;
  return n;
}

sema::HNode if_node(sema::HNode cond, sema::HNode then_blk, int line) {
  sema::HNode n = node(sema::HKind::If, line);
  n.kids.push_back(std::move(cond));
  n.kids.push_back(std::move(then_blk));
  return n;
}

sema::HNode if_else_node(sema::HNode cond, sema::HNode then_blk,
                         sema::HNode else_blk, int line) {
  sema::HNode n = node(sema::HKind::If, line);
  n.kids.push_back(std::move(cond));
  n.kids.push_back(std::move(then_blk));
  n.kids.push_back(std::move(else_blk));
  return n;
}

sema::HNode cond_node(sema::HNode c, sema::HNode then_v, sema::HNode else_v,
                      sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Cond, line);
  n.ty = std::move(ty);
  n.kids.push_back(std::move(c));
  n.kids.push_back(std::move(then_v));
  n.kids.push_back(std::move(else_v));
  return n;
}

sema::HNode while_node(sema::HNode cond, sema::HNode body, int line) {
  sema::HNode n = node(sema::HKind::While, line);
  n.kids.push_back(std::move(cond));
  n.kids.push_back(std::move(body));
  return n;
}

sema::HNode assign_stmt(const std::string &name, sema::HNode rhs,
                        sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Assign, line);
  n.kids.push_back(local(name, ty, line));
  n.kids.push_back(std::move(rhs));
  return n;
}

/* Global slot assign (g = rhs). */
sema::HNode assign_global(int id, sema::HNode rhs, sema::types::TypeRef ty,
                          int line) {
  sema::HNode n = node(sema::HKind::Assign, line);
  n.kids.push_back(global_ref(id, ty, line));
  n.kids.push_back(std::move(rhs));
  return n;
}

/* Capture ref / assign to a capture. */
sema::HNode capture_ref(int index, sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Capture, line);
  n.ty = std::move(ty);
  n.capture_index = index;
  return n;
}

sema::HNode assign_capture(int index, sema::HNode rhs, sema::types::TypeRef ty,
                           int line) {
  sema::HNode n = node(sema::HKind::Assign, line);
  n.kids.push_back(capture_ref(index, ty, line));
  n.kids.push_back(std::move(rhs));
  return n;
}

sema::HNode expr_of(sema::HNode v, int line) {
  sema::HNode n = node(sema::HKind::ExprStmt, line);
  n.kids.push_back(std::move(v));
  return n;
}

/* Always-false cond (1 < 0); Lt's result is Bool. */
sema::HNode cond_false(sema::types::TypeRef u64, int line) {
  return binary(sema::HBinOp::Lt, konst(1, u64, line), konst(0, u64, line),
                sema::types::bool_type(), line);
}

/* Second always-false cond (2 < 0), structurally different from cond_false:
 * condmerge legally merges adjacent ifs with the same condition. */
sema::HNode cond_false_alt(sema::types::TypeRef u64, int line) {
  return binary(sema::HBinOp::Lt, konst(2, u64, line), konst(0, u64, line),
                sema::types::bool_type(), line);
}

/* Unknown call (callee.kind = Func): has_unknown_call sees it; pure local values may cross. */
sema::HNode call_expr(sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Call, line);
  n.ty = std::move(ty);
  n.callee.kind = sema::HCalleeKind::Func;
  n.callee.index = 0;
  return n;
}

/* Pure builtin call (clz(x)): has_unknown_call ignores it, so global candidates may cross. */
sema::HNode clz_call(sema::HNode v, sema::types::TypeRef ty, int line) {
  sema::HNode n = node(sema::HKind::Call, line);
  n.ty = std::move(ty);
  n.callee.kind = sema::HCalleeKind::Builtin;
  n.callee.index = static_cast<int>(sema::HBuiltin::Clz);
  n.kids.push_back(std::move(v));
  return n;
}

/* load(<T>, addr): candidate init that reads memory. */
sema::HNode load_expr(const std::string &ty_name, sema::HNode addr,
                      sema::types::TypeRef ty, int line) {
  (void)ty_name;
  sema::HNode n = node(sema::HKind::Call, line);
  n.ty = std::move(ty);
  n.callee.kind = sema::HCalleeKind::Builtin;
  n.callee.index = static_cast<int>(sema::HBuiltin::Load);
  n.kids.push_back(std::move(addr));
  return n;
}

/* Empty skeleton with only funcs[0] = mode_run (main is filled too: dump and invariants require it). */
sema::Hir make_skeleton() {
  const sema::types::TypeRef u64 = sema::types::make_int(64, false);
  sema::Hir hir;
  hir.main.key = "";
  hir.main.name = "";
  hir.main.ret = u64;
  hir.main.body = block(1);
  sema::HirFunc f;
  f.key = "mode_run";
  f.name = "mode_run";
  f.ret = u64;
  f.body = block(1);
  hir.funcs.push_back(std::move(f));
  return hir;
}

/* Case skeleton: mode_run holds "var a = 1; if 1 < 0 { a; }"; extra_outside adds
 * one more use of a after the if (case B). LCM judges candidates by VarDecl/Assign
 * shape and purity only, so hand-built trees hit the criteria directly. */
sema::Hir make_hir(bool extra_outside) {
  const sema::types::TypeRef u64 = sema::types::make_int(64, false);

  sema::Hir hir;
  hir.main.key = "";
  hir.main.name = "";
  hir.main.ret = u64;
  hir.main.body = block(1);

  /* funcs[0] = mode_run: LCM only handles names listed in opt.funcs. */
  sema::HirFunc f;
  f.key = "mode_run";
  f.name = "mode_run";
  f.ret = u64;
  f.body = block(1);
  f.body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));

  /* Condition compares int constants; Lt's result is Bool. */
  sema::HNode cond = binary(sema::HBinOp::Lt, konst(1, u64, 3),
                            konst(0, u64, 3), sema::types::bool_type(), 3);
  sema::HNode then_blk = block(3);
  sema::HNode use_in_then = node(sema::HKind::ExprStmt, 4);
  use_in_then.kids.push_back(local("a", u64, 4));
  then_blk.kids.push_back(std::move(use_in_then));
  sema::HNode if_stmt = node(sema::HKind::If, 3);
  if_stmt.kids.push_back(std::move(cond));
  if_stmt.kids.push_back(std::move(then_blk));
  f.body.kids.push_back(std::move(if_stmt));

  if (extra_outside) {
    sema::HNode use_outside = node(sema::HKind::ExprStmt, 6);
    use_outside.kids.push_back(local("a", u64, 6));
    f.body.kids.push_back(std::move(use_outside));
  }
  hir.funcs.push_back(std::move(f));
  return hir;
}

/* Switches come from global config and every case sets them explicitly (see file
 * header). Runs through the manager, the same path as the product API. */
ps::HirPassStats drive(sema::Hir &hir) {
  ps::PassManager pm;
  return pm.run(hir);
}

} // namespace

int main() {
  /* Baseline for this file (cases may override via set_string, which beats env/ini):
   *   lcm_expand_rounds=0 - no site-selection rounds, leaving "one full expand plus
   *     one sink", the shape most cases assert;
   *   lcm_sink_min_ops=0 - benefit threshold off; most cases check legality and
   *     shape, and the threshold cases set their own value. */
  tc::config::Config::instance().set_string("opt", "lcm_expand_rounds", "0");
  tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "0");

  const std::string dump_before = sema::dump(make_hir(false));
  const std::string dump_outside = sema::dump(make_hir(true));

  /* A: enabled and sinkable. */
  {
    sema::Hir hir = make_hir(false);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool report = st.changed && st.runs.size() == 1 &&
                        st.runs[0].stats.kv.size() == 1 &&
                        st.runs[0].stats.kv[0].first == "sunk" &&
                        st.runs[0].stats.kv[0].second == "1";
    if (report)
      ok("A run: changed + stats (sunk=1)");
    else
      bad("A run: expected changed + stats (sunk=1)");

    check_invariants_ok("A invariants after sink", hir);

    bool shape_ok = false;
    if (hir.funcs.size() == 1 && hir.funcs[0].body.kind == sema::HKind::Block &&
        hir.funcs[0].body.kids.size() == 1) {
      const sema::HNode &ifs = hir.funcs[0].body.kids[0];
      shape_ok = ifs.kind == sema::HKind::If && ifs.kids.size() == 2 &&
                 ifs.kids[1].kind == sema::HKind::Block &&
                 ifs.kids[1].kids.size() == 2 &&
                 ifs.kids[1].kids[0].kind == sema::HKind::VarDecl &&
                 ifs.kids[1].kids[0].name == "a" &&
                 /* diag::Span preserved: moving a stmt must not shift its line. */
                 ifs.kids[1].kids[0].span.line == 2 &&
                 ifs.kids[1].kids[1].kind == sema::HKind::ExprStmt &&
                 ifs.kids[1].kids[1].kids[0].name == "a";
    }
    if (shape_ok)
      ok("A shape: candidate sunk into then-block head (span kept)");
    else
      bad("A shape: candidate sunk into then-block head (span kept)");
  }

  /* B: used outside the then block -> not sinkable, tree untouched. */
  {
    sema::Hir hir = make_hir(true);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && st.runs.empty() && sema::dump(hir) == dump_outside)
      ok("B no-op: outside use blocks sink, tree untouched");
    else
      bad("B no-op: outside use blocks sink, tree untouched");
  }

  /* C: switch off = no-op (tree untouched, no stats). */
  {
    sema::Hir hir = make_hir(false);
    tc::config::Config::instance().set_bool("opt", "lcm", false);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && st.runs.empty() && sema::dump(hir) == dump_before)
      ok("C disabled: tree untouched");
    else
      bad("C disabled: tree untouched");
  }

  /* D: event name. */
  {
    ps::LazyCodeMotionPass p;
    if (std::string(p.name()) == "lcm")
      ok("D name(): log event is \"lcm\"");
    else
      bad("D name(): log event is \"lcm\"");
  }

  /* E: far search. The use sits in a farther single-arm if with an unrelated if in
   * between; it must sink into the farther one instead of giving up nearer. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));

    sema::HNode t1 = block(3); /* unrelated if: does not read a */
    t1.kids.push_back(expr_of(konst(7, u64, 4), 4));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(t1), 3));

    sema::HNode t2 = block(5); /* target if: reads a */
    t2.kids.push_back(expr_of(local("a", u64, 6), 6));
    body.kids.push_back(if_node(cond_false_alt(u64, 5), std::move(t2), 5));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool sunk = st.changed && st.runs.size() == 1 &&
                      st.runs[0].stats.kv.size() == 1 &&
                      st.runs[0].stats.kv[0].first == "sunk" &&
                      st.runs[0].stats.kv[0].second == "1";
    if (sunk)
      ok("E far search: sunk=1 (crossed an unrelated if)");
    else
      bad("E far search: expected sunk=1");

    bool shape = false;
    if (hir.funcs[0].body.kids.size() == 2) {
      const sema::HNode &target = hir.funcs[0].body.kids[1];
      shape = target.kind == sema::HKind::If && target.kids.size() == 2 &&
              target.kids[1].kind == sema::HKind::Block &&
              target.kids[1].kids.size() == 2 &&
              target.kids[1].kids[0].kind == sema::HKind::VarDecl &&
              target.kids[1].kids[0].name == "a" &&
              target.kids[1].kids[0].span.line == 2; /* span preserved */
    }
    if (shape)
      ok("E shape: candidate landed in the FAR if's then (span kept)");
    else
      bad("E shape: candidate did not land in the far if");
    check_invariants_ok("E invariants after sink", hir);
  }

  /* F: a candidate used in the condition must not sink; the condition is evaluated
   * before the then block, so sinking would use it before its def. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    sema::HNode cond = binary(sema::HBinOp::Lt, local("a", u64, 3),
                              konst(0, u64, 3), sema::types::bool_type(), 3);
    body.kids.push_back(if_node(std::move(cond), block(3), 3));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("F condition use: no sink, tree untouched");
    else
      bad("F condition use: candidate must NOT sink into its own guard");
  }

  /* G: assigning a local declared in an outer block must not sink; this block's read
   * table cannot see uses outside, so sinking would expose the old value to them. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(0, u64, 2), u64, 2));

    sema::HNode inner = block(3);
    inner.kids.push_back(assign_stmt("a", konst(1, u64, 4), u64, 4));
    sema::HNode t = block(5);
    t.kids.push_back(expr_of(local("a", u64, 6), 6));
    inner.kids.push_back(if_node(cond_false(u64, 5), std::move(t), 5));
    body.kids.push_back(std::move(inner));
    body.kids.push_back(expr_of(local("a", u64, 8), 8)); /* use outside the block */

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("G outer-local assign: no sink, tree untouched");
    else
      bad("G outer-local assign: must NOT sink (uses outside the block)");
  }

  /* H: when several stmts sink into one then, their relative order must be kept. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(local("a", u64, 5), 5));
    t.kids.push_back(expr_of(local("b", u64, 6), 6));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    bool order = false;
    if (hir.funcs[0].body.kids.size() == 1) {
      const sema::HNode &ifn = hir.funcs[0].body.kids[0];
      if (ifn.kind == sema::HKind::If &&
          ifn.kids[1].kind == sema::HKind::Block &&
          ifn.kids[1].kids.size() == 4) {
        order =
            ifn.kids[1].kids[0].name == "a" && ifn.kids[1].kids[1].name == "b";
      }
    }
    if (st.changed && order)
      ok("H batch order: a then b, original order kept");
    else
      bad("H batch order: relative order of moved statements changed");
    check_invariants_ok("H invariants after batch sink", hir);
  }

  /* I: narrowed scope. The candidate sits outside the cycle loop and must not be touched there. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"cycle", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(
        var_decl("burst_target_cycle", konst(10, u64, 3), u64, 3));
    sema::HNode t = block(4); /* outside the loop: a is used only by this if */
    t.kids.push_back(expr_of(local("a", u64, 5), 5));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    sema::HNode cond = binary(sema::HBinOp::Lt, global_ref(0, u64, 7),
                              local("burst_target_cycle", u64, 7),
                              sema::types::bool_type(), 7);
    body.kids.push_back(while_node(std::move(cond), block(8), 7));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("I scope: candidate outside the cycle loop is left alone");
    else
      bad("I scope: pass touched code outside the cycle loop");
  }

  /* J: a pure local value may cross an unknown call (the value is not an argument and a callee cannot touch the caller's locals). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(expr_of(call_expr(u64, 3), 3));
    sema::HNode t = block(5);
    t.kids.push_back(expr_of(local("a", u64, 6), 6));
    body.kids.push_back(if_node(cond_false(u64, 5), std::move(t), 5));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (st.changed && st.runs.size() == 1 && st.runs[0].stats.kv.size() == 1 &&
        st.runs[0].stats.kv[0].second == "1")
      ok("J pure value: crosses an unknown call, sunk=1");
    else
      bad("J pure value: should cross the unknown call");
    check_invariants_ok("J invariants after sink", hir);
  }

  /* K: a candidate that reads memory must not cross an unknown call, which may rewrite that memory. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(
        var_decl("a", load_expr("U64", konst(0, u64, 2), u64, 2), u64, 2));
    body.kids.push_back(expr_of(call_expr(u64, 3), 3));
    sema::HNode t = block(5);
    t.kids.push_back(expr_of(local("a", u64, 6), 6));
    body.kids.push_back(if_node(cond_false(u64, 5), std::move(t), 5));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("K mem-read value: unknown call blocks the sink");
    else
      bad("K mem-read value: must NOT cross an unknown call");
  }

  /* L: asm / break / return stay hard barriers for pure local values too. The break
   * sits inside a while because a top-level break is illegal. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    sema::HNode loop_body = block(3);
    loop_body.kids.push_back(var_decl("a", konst(1, u64, 4), u64, 4));
    loop_body.kids.push_back(node(sema::HKind::Break, 5));
    sema::HNode t = block(6);
    t.kids.push_back(expr_of(local("a", u64, 7), 7));
    loop_body.kids.push_back(if_node(cond_false(u64, 6), std::move(t), 6));
    body.kids.push_back(
        while_node(cond_false(u64, 3), std::move(loop_body), 3));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("L break: still a hard barrier for pure values");
    else
      bad("L break: pure value must NOT cross break");
  }

  /* M: the name is also written elsewhere in this block -> the declaration must not
   * move. Checking reads alone is not enough: "a = ..." is not a read, and once the
   * declaration moves into a deeper block that assignment loses its target. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(0, u64, 2), u64, 2));

    sema::HNode t1 = block(3); /* a = 1 is not a read, but still requires the decl to stay in this block */
    t1.kids.push_back(assign_stmt("a", konst(1, u64, 4), u64, 4));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(t1), 3));

    sema::HNode t2 = block(5); /* the only read is here */
    t2.kids.push_back(expr_of(local("a", u64, 6), 6));
    body.kids.push_back(if_node(cond_false_alt(u64, 5), std::move(t2), 5));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("M stray write: declaration stays (write outside the target)");
    else
      bad("M stray write: must NOT move a declaration written elsewhere");
  }

  /* N: two-arm LCM. Used only by else -> sinks into the else head, then untouched. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    sema::HNode t = block(3);
    t.kids.push_back(expr_of(konst(7, u64, 4), 4));
    sema::HNode e = block(3);
    e.kids.push_back(expr_of(local("a", u64, 5), 5));
    body.kids.push_back(
        if_else_node(cond_false(u64, 3), std::move(t), std::move(e), 3));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool stats_ok = st.changed && st.runs.size() == 1 &&
                          std::string(st.runs[0].name) == "lcm" &&
                          st.runs[0].stats.kv.size() == 1 &&
                          st.runs[0].stats.kv[0].second == "1";
    bool shape = false;
    if (body.kids.size() == 1 && body.kids[0].kind == sema::HKind::If &&
        body.kids[0].kids.size() == 3) {
      const sema::HNode &ifn = body.kids[0];
      shape = ifn.kids[1].kids.size() == 1 && ifn.kids[2].kids.size() == 2 &&
              ifn.kids[2].kids[0].kind == sema::HKind::VarDecl &&
              ifn.kids[2].kids[0].name == "a";
    }
    if (stats_ok && shape)
      ok("N two-arm: else-only use sinks into else head");
    else
      bad("N two-arm: else-only use must sink into else head");
    check_invariants_ok("N invariants", hir);
  }

  /* O: used by both arms -> moves to just before the if (no copy). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(expr_of(konst(5, u64, 3), 3)); /* unrelated stmt in between */
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(local("a", u64, 5), 5));
    sema::HNode e = block(4);
    e.kids.push_back(expr_of(local("a", u64, 6), 6));
    body.kids.push_back(
        if_else_node(cond_false(u64, 4), std::move(t), std::move(e), 4));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool stats_ok = st.changed && st.runs.size() == 1 &&
                          std::string(st.runs[0].name) == "lcm" &&
                          st.runs[0].stats.kv.size() == 1 &&
                          st.runs[0].stats.kv[0].second == "1";
    bool shape =
        body.kids.size() == 3 && body.kids[0].kind == sema::HKind::ExprStmt &&
        body.kids[1].kind == sema::HKind::VarDecl && body.kids[1].name == "a" &&
        body.kids[2].kind == sema::HKind::If &&
        body.kids[2].kids[1].kids.size() == 1 &&
        body.kids[2].kids[2].kids.size() == 1;
    if (stats_ok && shape)
      ok("O two-arm: both-arm use moves just before the if");
    else
      bad("O two-arm: both-arm use must move just before the if");
    check_invariants_ok("O invariants", hir);
  }

  /* P: an else use cannot save a condition read; the condition is evaluated before the arms. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    sema::HNode cond = binary(sema::HBinOp::Lt, local("a", u64, 3),
                              konst(0, u64, 3), sema::types::bool_type(), 3);
    sema::HNode t = block(3);
    t.kids.push_back(expr_of(konst(7, u64, 4), 4));
    sema::HNode e = block(3);
    e.kids.push_back(expr_of(local("a", u64, 5), 5));
    body.kids.push_back(
        if_else_node(std::move(cond), std::move(t), std::move(e), 3));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("P two-arm: condition use blocks the else sink");
    else
      bad("P two-arm: condition use must block the else sink");
  }

  /* Q: full pipeline. LCM finds nothing to sink, condfull expands the mux, then lcm2 sinks a/b into the arms. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
    body.kids.push_back(
        var_decl("x",
                 cond_node(cond_false(u64, 4), local("a", u64, 4),
                           local("b", u64, 4), u64, 4),
                 u64, 4));
    body.kids.push_back(expr_of(local("x", u64, 5), 5));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    /* This case only checks pipeline shape: one full expand (condfull) plus one sink (lcm2). */
    const ps::HirPassStats st = drive(hir);
    bool runs_ok = st.changed && st.runs.size() == 2 &&
                   std::string(st.runs[0].name) == "condfull" &&
                   st.runs[0].stats.kv.size() == 1 &&
                   st.runs[0].stats.kv[0].first == "expanded" &&
                   st.runs[0].stats.kv[0].second == "1" &&
                   std::string(st.runs[1].name) == "lcm2" &&
                   st.runs[1].stats.kv.size() == 1 &&
                   st.runs[1].stats.kv[0].first == "sunk" &&
                   st.runs[1].stats.kv[0].second == "2";
    bool shape = false;
    if (body.kids.size() == 3 && body.kids[0].kind == sema::HKind::VarDecl &&
        body.kids[0].name == "x" && body.kids[0].kids.empty() &&
        body.kids[1].kind == sema::HKind::If && body.kids[1].kids.size() == 3 &&
        body.kids[2].kind == sema::HKind::ExprStmt) {
      const sema::HNode &ifn = body.kids[1];
      shape = ifn.kids[1].kids.size() == 2 &&
              ifn.kids[1].kids[0].kind == sema::HKind::VarDecl &&
              ifn.kids[1].kids[0].name == "a" && ifn.kids[2].kids.size() == 2 &&
              ifn.kids[2].kids[0].kind == sema::HKind::VarDecl &&
              ifn.kids[2].kids[0].name == "b";
    }
    if (runs_ok && shape)
      ok("Q pipeline: cond expand + lcm2 sinks operands into arms");
    else
      bad("Q pipeline: expected cond(expanded=1) + lcm2(sunk=2)");
    check_invariants_ok("Q invariants", hir);
  }

  /* S: lcm off -> cond expansion does not run either (expanding alone saves nothing). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
    body.kids.push_back(
        var_decl("x",
                 cond_node(cond_false(u64, 4), local("a", u64, 4),
                           local("b", u64, 4), u64, 4),
                 u64, 4));
    body.kids.push_back(expr_of(local("x", u64, 5), 5));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", false);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("S disabled: cond expansion is gated by lcm");
    else
      bad("S disabled: cond expansion must not run when lcm is off");
  }

  /* T: in "var x = c ? x : ..." the x refers to the outer name; expanding would make
   * the arm's x resolve to the new declaration, so the shape must be kept. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;

    sema::HNode inner = block(4);
    inner.kids.push_back(
        var_decl("x",
                 cond_node(cond_false(u64, 5), local("x", u64, 5),
                           konst(2, u64, 5), u64, 5),
                 u64, 5));
    inner.kids.push_back(expr_of(local("x", u64, 6), 6));

    sema::HNode outer = block(2);
    outer.kids.push_back(var_decl("x", konst(1, u64, 3), u64, 3));
    outer.kids.push_back(std::move(inner));
    body.kids.push_back(std::move(outer));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("T cond expand: self-referencing var decl stays a Cond");
    else
      bad("T cond expand: self-referencing var decl must NOT expand");
  }

  /* U: threshold plus zero-sink fold. The operands are constants/locals (0 ops) and the
   * arm is trivial, so the threshold (K=8) rejects them all (skipped_cheap), nothing
   * sinks, and condfold folds the if/else back into a Cond: the tree is unchanged. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
    body.kids.push_back(
        var_decl("x",
                 cond_node(cond_false(u64, 4), local("a", u64, 4),
                           local("b", u64, 4), u64, 4),
                 u64, 4));
    body.kids.push_back(expr_of(local("x", u64, 5), 5));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "8");
    const ps::HirPassStats st = drive(hir);
    bool runs_ok = st.runs.size() == 3 &&
                   std::string(st.runs[0].name) == "condfull" &&
                   std::string(st.runs[1].name) == "lcm2" &&
                   st.runs[1].stats.kv.size() == 1 &&
                   st.runs[1].stats.kv[0].first == "skipped_cheap" &&
                   std::string(st.runs[2].name) == "condfold" &&
                   st.runs[2].stats.kv.size() == 1 &&
                   st.runs[2].stats.kv[0].first == "folded" &&
                   st.runs[2].stats.kv[0].second == "1";
    tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "0");
    const bool same = sema::dump(hir) == before;
    if (runs_ok && same)
      ok("U gate+fold: cheap mux sinks nothing and folds back to a Cond");
    else
      bad("U gate+fold: expected condfull + lcm2(skipped_cheap) + condfold(1)");
    check_invariants_ok("U invariants", hir);
  }

  /* V: long-chain mux. After expansion lcm2 sinks each arithmetic chain into its arm. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    auto chain = [&](int line) {
      sema::HNode n = binary(sema::HBinOp::Add, konst(1, u64, line),
                             konst(2, u64, line), u64, line);
      n = binary(sema::HBinOp::Add, std::move(n), konst(3, u64, line), u64,
                 line);
      n = binary(sema::HBinOp::Add, std::move(n), konst(4, u64, line), u64,
                 line);
      n = binary(sema::HBinOp::Add, std::move(n), konst(5, u64, line), u64,
                 line);
      return n;
    };
    body.kids.push_back(var_decl("a", chain(2), u64, 2));
    body.kids.push_back(var_decl("b", chain(3), u64, 3));
    body.kids.push_back(
        var_decl("x",
                 cond_node(cond_false(u64, 4), local("a", u64, 4),
                           local("b", u64, 4), u64, 4),
                 u64, 4));
    body.kids.push_back(expr_of(local("x", u64, 5), 5));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    bool runs_ok = st.changed && st.runs.size() == 2 &&
                   std::string(st.runs[0].name) == "condfull" &&
                   std::string(st.runs[1].name) == "lcm2" &&
                   st.runs[1].stats.kv[0].first == "sunk" &&
                   st.runs[1].stats.kv[0].second == "2";
    bool shape = false;
    if (body.kids.size() == 3 && body.kids[0].name == "x" &&
        body.kids[0].kids.empty() && body.kids[1].kind == sema::HKind::If) {
      const sema::HNode &ifn = body.kids[1];
      shape = ifn.kids[1].kids.size() == 2 &&
              ifn.kids[1].kids[0].kind == sema::HKind::VarDecl &&
              ifn.kids[1].kids[0].name == "a" && ifn.kids[2].kids.size() == 2 &&
              ifn.kids[2].kids[0].kind == sema::HKind::VarDecl &&
              ifn.kids[2].kids[0].name == "b";
    }
    if (runs_ok && shape)
      ok("V gate: long-chain mux expands and sinks operands");
    else
      bad("V gate: long-chain mux should expand + lcm2(sunk=2)");
    check_invariants_ok("V invariants", hir);
  }

  /* Y: LCM benefit threshold. A trivial arm blocks, a non-trivial arm passes (the threshold must not cut the cascade). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);

    /* Y1: the then block has a single stmt (trivial) -> a 0-op candidate misses the threshold -> untouched, but counted. */
    {
      sema::Hir hir = make_skeleton();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(var_decl("t", konst(1, u64, 2), u64, 2));
      sema::HNode then_blk = block(3);
      then_blk.kids.push_back(expr_of(local("t", u64, 3), 3));
      body.kids.push_back(if_node(cond_false(u64, 3), std::move(then_blk), 3));

      ps::GuardSinkOptions opt;
      opt.min_sink_ops = 4;
      long cheap = 0;
      opt.cheap_skipped = &cheap;
      const long sunk = ps::sink_into_guards(hir, opt);
      if (sunk == 0 && cheap == 1)
        ok("Y1 gate: cheap sink into a trivial arm is refused");
      else
        bad("Y1 gate: expected sunk=0 skipped_cheap=1");
    }

    /* Y2: the then block already has two stmts (non-trivial) -> zero marginal cost -> the same candidate sinks. */
    {
      sema::Hir hir = make_skeleton();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(var_decl("t", konst(1, u64, 2), u64, 2));
      sema::HNode then_blk = block(3);
      then_blk.kids.push_back(expr_of(konst(5, u64, 3), 3));
      then_blk.kids.push_back(expr_of(local("t", u64, 3), 3));
      body.kids.push_back(if_node(cond_false(u64, 3), std::move(then_blk), 3));

      ps::GuardSinkOptions opt;
      opt.min_sink_ops = 4;
      long cheap = 0;
      opt.cheap_skipped = &cheap;
      const long sunk = ps::sink_into_guards(hir, opt);
      if (sunk == 1 && cheap == 0)
        ok("Y2 gate: non-trivial arm sinks regardless of the threshold");
      else
        bad("Y2 gate: expected sunk=1 skipped_cheap=0");
    }
  }

  /* AH: chain estimate. The chain head is a 0-op same-type cast and the costly "%" is two
   * hops behind it. Per-stmt valuation yields 0 (< K=4, no sink); the chain estimate
   * counts the whole chain (0+8) and lets it through. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    const sema::types::TypeRef u32 = sema::types::make_int(32, false);
    auto build = [&](sema::HBinOp op) {
      sema::Hir hir = make_skeleton();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(var_decl("a", konst(1, u32, 2), u32, 2));
      body.kids.push_back(var_decl("b", konst(2, u32, 3), u32, 3));
      body.kids.push_back(var_decl(
          "r", binary(op, local("a", u32, 4), local("b", u32, 4), u32, 4), u32,
          4));
      /* same-type cast: types::same_type hits, so expr_ops counts 0 */
      body.kids.push_back(var_decl(
          "t", cast_of(sema::HCastKind::Trunc, local("r", u32, 5), u32, 5), u32,
          5));
      sema::HNode then_blk = block(6);
      then_blk.kids.push_back(expr_of(local("t", u32, 6), 6));
      body.kids.push_back(if_node(cond_false(u64, 6), std::move(then_blk), 6));
      return hir;
    };

    {
      sema::Hir hir = build(sema::HBinOp::Rem);
      sema::HNode &body = hir.funcs[0].body;
      ps::GuardSinkOptions opt;
      opt.min_sink_ops = 4;
      long cheap = 0;
      opt.cheap_skipped = &cheap;
      const long sunk = ps::sink_into_guards(hir, opt);
      /* once the head sinks the arm is non-trivial and the whole chain (r / a / b)
       * follows; so assert that the "%" stmt landed in the arm, not a sink count. */
      bool chain_in_arm = false;
      for (const sema::HNode &st : body.kids) {
        if (st.kind != sema::HKind::If || st.kids.size() < 2)
          continue;
        for (const sema::HNode &in : st.kids[1].kids) {
          if (in.kind == sema::HKind::VarDecl && in.name == "r")
            chain_in_arm = true;
        }
      }
      if (sunk >= 1 && chain_in_arm && cheap == 0)
        ok("AH chain: 0-op head unlocks the div/rem behind it");
      else
        bad("AH chain: expected the `%` statement to follow into the arm");
    }
    {
      /* control: the same chain with "+" (1 op) totals 1 < K and still does not sink. */
      sema::Hir hir = build(sema::HBinOp::Add);
      ps::GuardSinkOptions opt;
      opt.min_sink_ops = 4;
      long cheap = 0;
      opt.cheap_skipped = &cheap;
      const long sunk = ps::sink_into_guards(hir, opt);
      if (sunk == 0 && cheap == 1)
        ok("AI chain: a cheap chain still stays put");
      else
        bad("AI chain: expected sunk=0 skipped_cheap=1");
    }
  }

  /* AM: adjacent same-condition if merging. */
  {
    const sema::types::TypeRef u32 = sema::types::make_int(32, false);
    /* The condition reads x, declared as body stmt 0, so every case's if starts at index 1. */
    auto cond_on_x = [&](int line, std::uint64_t v) {
      return binary(sema::HBinOp::Ne, local("x", u32, line),
                    konst(v, u32, line), sema::types::bool_type(), line);
    };
    /* Arms hold constant expressions only: no scope needed, order told apart by value (A=1, B=2, C=3). */
    auto arm = [&](std::uint64_t v, int line) {
      sema::HNode b = block(line);
      b.kids.push_back(expr_of(konst(v, u32, line), line));
      return b;
    };
    auto fresh = [&]() {
      sema::Hir hir = make_skeleton();
      hir.funcs[0].body.kids.push_back(var_decl("x", konst(0, u32, 2), u32, 2));
      return hir;
    };

    /* AM1: adjacent + same condition + A does not write x -> one if, A before B. */
    {
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(if_node(cond_on_x(3, 0), arm(1, 3), 3));
      body.kids.push_back(if_node(cond_on_x(4, 0), arm(2, 4), 4));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      bool shape = false;
      if (body.kids.size() == 2 && body.kids[1].kind == sema::HKind::If &&
          body.kids[1].kids[1].kids.size() == 2) {
        const sema::HNode &first = body.kids[1].kids[1].kids[0];
        shape = first.kind == sema::HKind::ExprStmt && !first.kids.empty() &&
                first.kids[0].const_bits == 1; /* A first */
      }
      if (changed && shape && st.kv.size() == 1 && st.kv[0].first == "merged" &&
          st.kv[0].second == "1")
        ok("AM1 merge: same condition, no write -> merged (A before B)");
      else
        bad("AM1 merge: expected one if with [A, B], merged=1");
      check_invariants_ok("AM1 invariants", hir);
    }

    /* AM2: different conditions (x != 0 vs x != 1) -> no merge. */
    {
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(if_node(cond_on_x(3, 0), arm(1, 3), 3));
      body.kids.push_back(if_node(cond_on_x(4, 1), arm(2, 4), 4));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      if (!changed && st.kv.empty() && body.kids.size() == 3)
        ok("AM2 merge: different conditions stay apart");
      else
        bad("AM2 merge: must not merge different conditions");
    }

    /* AM3: A writes the local the condition reads (x = 9) -> no merge. Dropping this
     * check would change semantics: eval c, A, eval c vs eval c, A;B. */
    {
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      sema::HNode then_a = arm(1, 3);
      then_a.kids.push_back(assign_stmt("x", konst(9, u32, 3), u32, 3));
      body.kids.push_back(if_node(cond_on_x(3, 0), std::move(then_a), 3));
      body.kids.push_back(if_node(cond_on_x(4, 0), arm(2, 4), 4));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      if (!changed && st.kv.empty() && body.kids.size() == 3)
        ok("AM3 merge: arm writing the condition's input blocks the merge");
      else
        bad("AM3 merge: must not merge when A writes x");
      check_invariants_ok("AM3 invariants", hir);
    }

    /* AM4: a memory read in the condition (load(...)) -> no merge: the two evaluations may
     * differ, and the "does the arm write it" check matches by name only (no aliasing). */
    {
      const sema::types::TypeRef u64 = sema::types::make_int(64, false);
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(if_node(
          binary(sema::HBinOp::Ne, load_expr("U32", konst(0, u64, 3), u32, 3),
                 konst(0, u32, 3), sema::types::bool_type(), 3),
          arm(1, 3), 3));
      body.kids.push_back(if_node(
          binary(sema::HBinOp::Ne, load_expr("U32", konst(0, u64, 4), u32, 4),
                 konst(0, u32, 4), sema::types::bool_type(), 4),
          arm(2, 4), 4));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      if (!changed && st.kv.empty() && body.kids.size() == 3)
        ok("AM4 merge: memory read in the condition blocks the merge");
      else
        bad("AM4 merge: must not merge a load-based condition");
    }

    /* AM5: three in a row with the same condition collapse into one (the merged if keeps absorbing). */
    {
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(if_node(cond_on_x(3, 0), arm(1, 3), 3));
      body.kids.push_back(if_node(cond_on_x(4, 0), arm(2, 4), 4));
      body.kids.push_back(if_node(cond_on_x(5, 0), arm(3, 5), 5));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      if (changed && body.kids.size() == 2 &&
          body.kids[1].kids[1].kids.size() == 3 && st.kv.size() == 1 &&
          st.kv[0].second == "2")
        ok("AM5 merge: three in a row collapse into one");
      else
        bad("AM5 merge: expected one if with three statements, merged=2");
    }

    /* AM6: another stmt in between -> not adjacent, no merge. */
    {
      sema::Hir hir = fresh();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(if_node(cond_on_x(3, 0), arm(1, 3), 3));
      body.kids.push_back(expr_of(konst(0, u32, 4), 4));
      body.kids.push_back(if_node(cond_on_x(5, 0), arm(2, 5), 5));
      tc::config::Config::instance().set_bool("opt", "lcm", true);
      ps::CondMergePass pass;
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      if (!changed && st.kv.empty() && body.kids.size() == 4)
        ok("AM6 merge: a statement in between blocks the merge");
      else
        bad("AM6 merge: must not merge non-adjacent ifs");
    }
  }

  /* AP: lcmpost has a second switch. With [opt] lcm on but [opt] lcm_post unset it does
   * not run (missing key = off, same rule as lcm); only an explicit true sinks. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    sema::HNode t = block(3);
    t.kids.push_back(expr_of(local("a", u64, 3), 3));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(t), 3));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    tc::config::Config::instance().set_bool("opt", "lcm_post", false);
    ps::LazyCodeMotionPass off("lcmpost", "lcm_post");
    diag::PassStats st1;
    const bool ran_off = off.run(hir, &st1);

    tc::config::Config::instance().set_bool("opt", "lcm_post", true);
    ps::LazyCodeMotionPass on("lcmpost", "lcm_post");
    diag::PassStats st2;
    const bool ran_on = on.run(hir, &st2);
    tc::config::Config::instance().set_bool("opt", "lcm_post", false);

    if (!ran_off && st1.kv.empty() && ran_on && st2.kv.size() == 1 &&
        st2.kv[0].first == "sunk" && st2.kv[0].second == "1")
      ok("AP post switch: lcm_post gates lcmpost (missing = off)");
    else
      bad("AP post switch: lcm_post must gate lcmpost");
  }

  /* Z: site selection. The consumer expands first (the producer waits), then LCM sinks
   * the producer's whole Cond into the consumer's arm.
   *
   *   var p = c1 ? a : b     // producer
   *   var q = c2 ? 3 : p     // consumer: p is read only in the else arm
   *
   * A round expands q only; p is still a pure Cond, so LCM can sink it whole into
   * else. A full expand would turn p into "bare decl + if", which LCM can no longer
   * move - that is the whole point of iterating. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    auto build = [&]() {
      sema::Hir hir = make_skeleton();
      sema::HNode &body = hir.funcs[0].body;
      body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
      body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
      body.kids.push_back(
          var_decl("p",
                   cond_node(cond_false(u64, 4), local("a", u64, 4),
                             local("b", u64, 4), u64, 4),
                   u64, 4));
      body.kids.push_back(
          var_decl("q",
                   cond_node(cond_false(u64, 5), konst(3, u64, 5),
                             local("p", u64, 5), u64, 5),
                   u64, 5));
      body.kids.push_back(expr_of(local("q", u64, 6), 6));
      return hir;
    };

    /* Z1: Round expands only the consumer. */
    {
      sema::Hir hir = build();
      ps::CondExpandPass pass(ps::CondExpandPass::Mode::Round, "cond");
      diag::PassStats st;
      const bool changed = pass.run(hir, &st);
      bool kv_ok = st.kv.size() == 2 && st.kv[0].first == "expanded" &&
                   st.kv[0].second == "1" && st.kv[1].first == "skipped" &&
                   st.kv[1].second == "1";
      bool shape = false;
      const sema::HNode &body = hir.funcs[0].body;
      if (body.kids.size() == 6 && body.kids[4].kind == sema::HKind::If) {
        const sema::HNode &ifn = body.kids[4];
        shape = ifn.kids[2].kind == sema::HKind::Block &&
                ifn.kids[2].kids.size() == 1 &&
                ifn.kids[2].kids[0].kind == sema::HKind::Assign;
      }
      if (changed && kv_ok && shape)
        ok("Z1 select: producer waits, consumer expands");
      else
        bad("Z1 select: expected expanded=1 skipped=1 with only q expanded");
      check_invariants_ok("Z1 invariants", hir);

      /* Z2: now sink. p goes into the else arm whole (still a Cond). LCM keeps
       cascading: a / b are read by p's Cond and sink into the same arm, so do not pin
       the stmt count; check that p is a decl with a Cond init in the else arm, which
       proves the whole Cond was not expanded early. */
      ps::GuardSinkOptions opt;
      const long sunk = ps::sink_into_guards(hir, opt);
      const sema::HNode &body2 = hir.funcs[0].body;
      bool sunk_shape = false;
      for (const sema::HNode &st : body2.kids) {
        if (st.kind != sema::HKind::If || st.kids.size() != 3 ||
            st.kids[2].kind != sema::HKind::Block)
          continue;
        for (const sema::HNode &arm_st : st.kids[2].kids) {
          if (arm_st.kind == sema::HKind::VarDecl && arm_st.name == "p" &&
              arm_st.kids.size() == 1 &&
              arm_st.kids[0].kind == sema::HKind::Cond)
            sunk_shape = true;
        }
      }
      if (sunk >= 1 && sunk_shape)
        ok("Z2 select: the whole Cond sinks into the consumer's arm");
      else
        bad("Z2 select: expected p's whole Cond inside the else arm");
      check_invariants_ok("Z2 invariants", hir);
    }

    /* Z3: control. A full expand turns p into "decl + if", which LCM can no longer move. */
    {
      sema::Hir hir = build();
      ps::CondExpandPass pass(ps::CondExpandPass::Mode::Full, "condfull");
      diag::PassStats st;
      pass.run(hir, &st);
      const sema::HNode &body = hir.funcs[0].body;
      int ifs = 0;
      bool p_stuck = false;
      for (const sema::HNode &st2 : body.kids) {
        if (st2.kind != sema::HKind::If)
          continue;
        ++ifs;
      }
      for (const sema::HNode &st2 : body.kids) {
        if (st2.kind == sema::HKind::VarDecl && st2.name == "p" &&
            st2.kids.empty())
          p_stuck = true;
      }
      if (ifs == 2 && p_stuck)
        ok("Z3 control: full expand turns p into an unsinkable decl+if");
      else
        bad("Z3 control: expected 2 ifs + bare `var p`");
    }

    /* Z4: opt-in threshold [opt] lcm_wait_gate (default off). p's chain estimate is 3 ops
     * (Cond 2 + condition "1 < 0" 1):
     *   gate=on + K=4 -> below the threshold, LCM would not sink it -> expand now (2);
     *   gate=on + K=3 -> meets the threshold -> still wait (expanded=1 skipped=1);
     *   gate=off (default) -> K ignored, always wait (expanded=1 skipped=1). */
    {
      sema::Hir hir = build();
      tc::config::Config::instance().set_bool("opt", "lcm_wait_gate", true);
      tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "4");
      ps::CondExpandPass pass(ps::CondExpandPass::Mode::Round, "cond");
      diag::PassStats st;
      pass.run(hir, &st);
      bool below_ok = st.kv.size() == 1 && st.kv[0].first == "expanded" &&
                      st.kv[0].second == "2";
      bool p_expanded = false;
      for (const sema::HNode &s : hir.funcs[0].body.kids) {
        if (s.kind == sema::HKind::VarDecl && s.name == "p" && s.kids.empty())
          p_expanded = true;
      }
      tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "3");
      sema::Hir hir2 = build();
      ps::CondExpandPass pass2(ps::CondExpandPass::Mode::Round, "cond");
      diag::PassStats st2;
      pass2.run(hir2, &st2);
      bool at_ok = st2.kv.size() == 2 && st2.kv[0].first == "expanded" &&
                   st2.kv[0].second == "1" && st2.kv[1].first == "skipped" &&
                   st2.kv[1].second == "1";
      /* default off: even with K=4, p must still wait. */
      tc::config::Config::instance().set_bool("opt", "lcm_wait_gate", false);
      sema::Hir hir3 = build();
      ps::CondExpandPass pass3(ps::CondExpandPass::Mode::Round, "cond");
      diag::PassStats st3;
      pass3.run(hir3, &st3);
      bool off_ok = st3.kv.size() == 2 && st3.kv[0].first == "expanded" &&
                    st3.kv[0].second == "1" && st3.kv[1].first == "skipped" &&
                    st3.kv[1].second == "1";
      tc::config::Config::instance().set_string("opt", "lcm_sink_min_ops", "0");
      if (below_ok && p_expanded && at_ok && off_ok)
        ok("Z4 select: wait gate is opt-in and respects the threshold");
      else
        bad("Z4 select: gate on must honor K; gate off must keep old wait");
    }
  }

  /* W: two both-arm candidates already sit right before the if. The group is settled
   * and the pass must return (shuttling a,b / b,a forever was the old bug). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(var_decl("b", konst(2, u64, 3), u64, 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(local("a", u64, 4), 4));
    t.kids.push_back(expr_of(local("b", u64, 4), 4));
    sema::HNode e = block(4);
    e.kids.push_back(expr_of(local("a", u64, 5), 5));
    e.kids.push_back(expr_of(local("b", u64, 5), 5));
    body.kids.push_back(
        if_else_node(cond_false(u64, 4), std::move(t), std::move(e), 4));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("W preheader: settled group stays put");
    else
      bad("W preheader: settled group must not move");
    check_invariants_ok("W invariants", hir);
  }

  /* X: two shared candidates with an unrelated stmt between them -> the group moves before the if in original order. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("a", konst(1, u64, 2), u64, 2));
    body.kids.push_back(expr_of(konst(5, u64, 3), 3));
    body.kids.push_back(var_decl("b", konst(2, u64, 4), u64, 4));
    sema::HNode t = block(5);
    t.kids.push_back(expr_of(local("a", u64, 5), 5));
    t.kids.push_back(expr_of(local("b", u64, 5), 5));
    sema::HNode e = block(5);
    e.kids.push_back(expr_of(local("a", u64, 6), 6));
    e.kids.push_back(expr_of(local("b", u64, 6), 6));
    body.kids.push_back(
        if_else_node(cond_false(u64, 5), std::move(t), std::move(e), 5));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool shape =
        st.changed && body.kids.size() == 4 &&
        body.kids[0].kind == sema::HKind::ExprStmt &&
        body.kids[1].kind == sema::HKind::VarDecl && body.kids[1].name == "a" &&
        body.kids[2].kind == sema::HKind::VarDecl && body.kids[2].name == "b" &&
        body.kids[3].kind == sema::HKind::If;
    if (shape)
      ok("X preheader: group moves in original order");
    else
      bad("X preheader: group must move together, order kept");
    check_invariants_ok("X invariants", hir);
  }

  /* Y: global candidate with no other write in the range -> sinks (control: the write-write barrier must not block every global). */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    sema::HNode t = block(3);
    t.kids.push_back(expr_of(global_ref(0, u64, 3), 3));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(t), 3));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool shape =
        st.changed && body.kids.size() == 1 &&
        body.kids[0].kind == sema::HKind::If &&
        body.kids[0].kids[1].kids.size() == 2 &&
        body.kids[0].kids[1].kids[0].kind == sema::HKind::Assign &&
        body.kids[0].kids[1].kids[0].kids[0].kind == sema::HKind::Global;
    if (shape)
      ok("Y global sink: no intervening write -> sinks");
    else
      bad("Y global sink: control case must sink");
    check_invariants_ok("Y invariants", hir);
  }

  /* Z: global write-write where the second one is an unsinkable call -> the first must stay outside. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    body.kids.push_back(assign_global(0, call_expr(u64, 3), u64, 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(global_ref(0, u64, 4), 4));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("Z global write-write: g = 1 must not cross g = f()");
    else
      bad("Z global write-write: g = 1 crossed an impure write");
    check_invariants_ok("Z invariants", hir);
  }

  /* AA: global write-write where the second is a pure write inside a nested if -> still blocks. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    sema::HNode inner = block(3);
    inner.kids.push_back(assign_global(0, konst(2, u64, 3), u64, 3));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(inner), 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(global_ref(0, u64, 4), 4));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("AA global write-write: g = 1 must not cross a nested g = 2");
    else
      bad("AA global write-write: g = 1 crossed a nested write");
    check_invariants_ok("AA invariants", hir);
  }

  /* AB: the write is inside the target arm itself; the range is open, so the candidate may sink before it. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    sema::HNode t = block(3);
    t.kids.push_back(assign_global(0, konst(2, u64, 3), u64, 3));
    t.kids.push_back(expr_of(global_ref(0, u64, 3), 3));
    body.kids.push_back(if_node(cond_false(u64, 3), std::move(t), 3));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool shape =
        st.changed && body.kids.size() == 1 &&
        body.kids[0].kind == sema::HKind::If &&
        body.kids[0].kids[1].kids.size() == 3 &&
        body.kids[0].kids[1].kids[0].kind == sema::HKind::Assign &&
        body.kids[0].kids[1].kids[0].kids[0].kind == sema::HKind::Global &&
        body.kids[0].kids[1].kids[0].kids[1].const_bits == 1;
    if (shape)
      ok("AB global write-write: write inside the target arm does not block");
    else
      bad("AB global write-write: target-arm write must stay allowed");
    check_invariants_ok("AB invariants", hir);
  }

  /* AC: an unknown call between the write and the use may write the same global -> must block. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    body.kids.push_back(expr_of(call_expr(u64, 3), 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(global_ref(0, u64, 4), 4));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("AC global write: unknown call blocks (callee may write g)");
    else
      bad("AC global write: must not cross an unknown call");
    check_invariants_ok("AC invariants", hir);
  }

  /* AD: a pure builtin call is not an unknown call -> a global candidate may cross it. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.globals.push_back(sema::HirGlobal{"g", u64, std::nullopt});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(assign_global(0, konst(1, u64, 2), u64, 2));
    body.kids.push_back(
        var_decl("y", clz_call(konst(3, u64, 3), u64, 3), u64, 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(global_ref(0, u64, 4), 4));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    const bool shape =
        st.changed && body.kids.size() == 2 &&
        body.kids[0].kind == sema::HKind::VarDecl && body.kids[0].name == "y" &&
        body.kids[1].kind == sema::HKind::If &&
        body.kids[1].kids[1].kids.size() == 2 &&
        body.kids[1].kids[1].kids[0].kind == sema::HKind::Assign &&
        body.kids[1].kids[1].kids[0].kids[0].kind == sema::HKind::Global;
    if (shape)
      ok("AD global write: pure builtin call does not block");
    else
      bad("AD global write: pure builtin call must not block");
    check_invariants_ok("AD invariants", hir);
  }

  /* AE: a candidate reading a capture -> conservative for now, never sinks. */
  {
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir = make_skeleton();
    hir.funcs[0].caps.push_back(sema::HCapture{"c", u64, 0});
    sema::HNode &body = hir.funcs[0].body;
    body.kids.push_back(var_decl("x", capture_ref(0, u64, 2), u64, 2));
    body.kids.push_back(assign_capture(0, konst(9, u64, 3), u64, 3));
    sema::HNode t = block(4);
    t.kids.push_back(expr_of(local("x", u64, 4), 4));
    body.kids.push_back(if_node(cond_false_alt(u64, 4), std::move(t), 4));

    const std::string before = sema::dump(hir);
    tc::config::Config::instance().set_bool("opt", "lcm", true);
    const ps::HirPassStats st = drive(hir);
    if (!st.changed && sema::dump(hir) == before)
      ok("AE capture: candidate reading a capture stays put");
    else
      bad("AE capture: capture-reading candidate must not sink");
    check_invariants_ok("AE invariants", hir);
  }

  /* AH: same-type cast folding. U1(U1(U1(x))) -> U1(x), keeping the last layer. */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    sema::Hir hir;
    hir.main.body = block(1);
    hir.main.body.kids.push_back(var_decl(
        "x",
        cast_of(
            sema::HCastKind::Trunc,
            cast_of(sema::HCastKind::Trunc,
                    cast_of(sema::HCastKind::Trunc, local("a", u1, 1), u1, 1),
                    u1, 1),
            u1, 1),
        u1, 1));
    ps::CastFoldPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    const bool folded =
        changed && st.kv.size() == 1 && st.kv[0].first == "folded" &&
        st.kv[0].second == "2" && hir.main.body.kids.size() == 1 &&
        hir.main.body.kids[0].kind == sema::HKind::VarDecl &&
        hir.main.body.kids[0].kids[0].kind == sema::HKind::Cast &&
        hir.main.body.kids[0].kids[0].kids[0].kind == sema::HKind::Local;
    if (folded)
      ok("AH cast fold: U1(U1(U1(x))) -> U1(x)");
    else
      bad("AH cast fold: expected one U1 layer left (folded=2)");
  }

  /* AJ: a single same-type cast must stay (it may be the only mask point). */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    sema::Hir hir;
    hir.main.body = block(1);
    hir.main.body.kids.push_back(var_decl(
        "x", cast_of(sema::HCastKind::Trunc, local("a", u1, 1), u1, 1), u1, 1));
    ps::CastFoldPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    const bool kept = !changed && st.kv.empty() &&
                      hir.main.body.kids[0].kids[0].kind == sema::HKind::Cast;
    if (kept)
      ok("AJ cast fold: single same-type cast kept");
    else
      bad("AJ cast fold: last mask layer must stay");
  }

  /* AI: different types do not fold; U64 -> U1 is a real truncation. */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    const sema::types::TypeRef u64 = sema::types::make_int(64, false);
    sema::Hir hir;
    hir.main.body = block(1);
    hir.main.body.kids.push_back(var_decl(
        "x", cast_of(sema::HCastKind::Trunc, local("a", u64, 1), u1, 1), u1,
        1));
    ps::CastFoldPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    const bool kept = !changed && st.kv.empty() &&
                      hir.main.body.kids[0].kids[0].kind == sema::HKind::Cast;
    if (kept)
      ok("AI cast fold: U64->U1 kept");
    else
      bad("AI cast fold: different-type cast must stay");
  }

  /* AK: if (U1(v) != 0) { v = U1(v) } -> v = v | U1(v), a 1-bit conditional store folded to OR. */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    const sema::types::TypeRef s64 = sema::types::make_int(64, false);
    sema::Hir hir;
    hir.main.body = block(1);
    sema::HNode truth =
        cast_of(sema::HCastKind::Trunc, local("v", u1, 2), u1, 2);
    sema::HNode cond =
        binary(sema::HBinOp::Ne, cast_of(sema::HCastKind::Zext, truth, s64, 2),
               konst(0, s64, 2), sema::types::bool_type(), 2);
    sema::HNode body = block(2);
    body.kids.push_back(assign_stmt("v", truth, u1, 2));
    hir.main.body.kids.push_back(if_node(std::move(cond), std::move(body), 2));

    ps::CondStoreOrPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    const sema::HNode &out = hir.main.body.kids[0];
    const bool rewritten =
        changed && st.kv.size() == 1 && st.kv[0].first == "or_store" &&
        st.kv[0].second == "1" && out.kind == sema::HKind::Assign &&
        out.kids.size() == 2 && out.kids[0].kind == sema::HKind::Local &&
        out.kids[1].kind == sema::HKind::Binary &&
        out.kids[1].bin_op == sema::HBinOp::BitOr &&
        out.kids[1].kids.size() == 2 &&
        out.kids[1].kids[0].kind == sema::HKind::Local &&
        out.kids[1].kids[0].name == "v" &&
        out.kids[1].kids[1].kind == sema::HKind::Cast;
    if (rewritten)
      ok("AK cond store: U1 if -> v = v | c");
    else
      bad("AK cond store: expected Assign(v, BitOr(v, c))");
  }

  /* AL: the rhs differs from the value tested in the condition -> no fold. */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    const sema::types::TypeRef s64 = sema::types::make_int(64, false);
    sema::Hir hir;
    hir.main.body = block(1);
    sema::HNode cond = binary(
        sema::HBinOp::Ne,
        cast_of(sema::HCastKind::Zext,
                cast_of(sema::HCastKind::Trunc, local("v", u1, 2), u1, 2), s64,
                2),
        konst(0, s64, 2), sema::types::bool_type(), 2);
    sema::HNode body = block(2);
    body.kids.push_back(assign_stmt(
        "v", cast_of(sema::HCastKind::Trunc, local("w", u1, 2), u1, 2), u1, 2));
    hir.main.body.kids.push_back(if_node(std::move(cond), std::move(body), 2));

    ps::CondStoreOrPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    if (!changed && st.kv.empty())
      ok("AL cond store: different rhs stays put");
    else
      bad("AL cond store: must not fold different rhs");
  }

  /* AM: the body holds more than one stmt -> no fold (other stmts would be dropped). */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    const sema::types::TypeRef s64 = sema::types::make_int(64, false);
    sema::Hir hir;
    hir.main.body = block(1);
    sema::HNode truth =
        cast_of(sema::HCastKind::Trunc, local("v", u1, 2), u1, 2);
    sema::HNode cond =
        binary(sema::HBinOp::Ne, cast_of(sema::HCastKind::Zext, truth, s64, 2),
               konst(0, s64, 2), sema::types::bool_type(), 2);
    sema::HNode body = block(2);
    body.kids.push_back(assign_stmt("v", truth, u1, 2));
    body.kids.push_back(expr_of(local("v", u1, 3), 3));
    hir.main.body.kids.push_back(if_node(std::move(cond), std::move(body), 2));

    ps::CondStoreOrPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    if (!changed && st.kv.empty())
      ok("AM cond store: multi-statement body stays put");
    else
      bad("AM cond store: body must have exactly one Assign");
  }

  /* AN: the value tested in the condition comes from a call (may be impure) -> no fold. */
  {
    const sema::types::TypeRef u1 = sema::types::make_int(1, false);
    const sema::types::TypeRef s64 = sema::types::make_int(64, false);
    sema::Hir hir;
    hir.main.body = block(1);
    sema::HNode call = call_expr(u1, 2);
    sema::HNode cond =
        binary(sema::HBinOp::Ne, cast_of(sema::HCastKind::Zext, call, s64, 2),
               konst(0, s64, 2), sema::types::bool_type(), 2);
    sema::HNode body = block(2);
    body.kids.push_back(assign_stmt("v", call, u1, 2));
    hir.main.body.kids.push_back(if_node(std::move(cond), std::move(body), 2));

    ps::CondStoreOrPass pass;
    diag::PassStats st;
    const bool changed = pass.run(hir, &st);
    if (!changed && st.kv.empty())
      ok("AN cond store: impure rhs stays put");
    else
      bad("AN cond store: must not fold impure rhs");
  }

  /* AF: dump pass. With a task id and dump enabled it writes hook_src_007.post.si. */
  {
    const std::filesystem::path dir =
        std::filesystem::temp_directory_path() / "tc_pass_dump_selftest";
    std::error_code ec;
    std::filesystem::remove_all(dir, ec);
    sema::Hir hir = make_hir(false);
    ps::PassContext ctx;
    ctx.task_id = 7;
    ctx.dump_dir = dir.string();
    ctx.enable_dump = true;
    tc::config::Config::instance().set_bool("opt", "si_dump", true);
    ps::PassManager pm;
    const ps::HirPassStats st = pm.run(hir, ctx);
    bool reported = false;
    for (const diag::PassRun &r : st.runs) {
      if (std::string(r.name) != "dump_src")
        continue;
      for (const auto &kv : r.stats.kv) {
        if (kv.first == "file" && kv.second == "hook_src_007.post.si")
          reported = true;
      }
    }
    const auto file = dir / "hook_src_007.post.si";
    const bool wrote = std::filesystem::is_regular_file(file) &&
                       std::filesystem::file_size(file, ec) > 0;
    if (reported && wrote)
      ok("AF dump pass: hook_src_007.post.si written");
    else
      bad("AF dump pass: expected hook_src_007.post.si");
    std::filesystem::remove_all(dir, ec);
  }

  /* AG: dump_dir defaults to <module dir>/compile, not read from ini. */
  {
    const std::string dir = tc::config::dump_dir();
    const bool ends =
        dir.size() >= 7 && dir.compare(dir.size() - 7, 7, "compile") == 0;
    if (!dir.empty() && ends)
      ok("AG dump_dir default ends with compile");
    else
      bad("AG dump_dir default looks wrong: " + dir);
  }

  if (g_failed == 0) {
    std::cout << "ALL PASS\n";
    return 0;
  }
  std::cout << g_failed << " FAILED\n";
  return 1;
}
