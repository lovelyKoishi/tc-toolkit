/* opt/cond_expand.cc - see cond_expand.hh. */
#include "cond_expand.hh"

#include "config.hh"
#include "cycle_loop.hh" /* find_cycle_loop / kOptFunc: shared scope with LCM */
#include "sink_cost.hh" /* profit threshold and chain estimation: shared with LCM */

#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

HNode make_block(diag::Span span) {
  HNode n;
  n.kind = HKind::Block;
  n.span = span;
  return n;
}

HNode make_local(const std::string &name, const types::TypeRef &ty,
                 diag::Span span) {
  HNode n;
  n.kind = HKind::Local;
  n.span = span;
  n.ty = ty;
  n.name = name;
  return n;
}

HNode make_assign(HNode lhs, HNode rhs, diag::Span span) {
  HNode n;
  n.kind = HKind::Assign;
  n.span = span;
  n.kids.push_back(std::move(lhs));
  n.kids.push_back(std::move(rhs));
  return n;
}

HNode make_if(HNode cond, HNode then_blk, HNode else_blk, diag::Span span) {
  HNode n;
  n.kind = HKind::If;
  n.span = span;
  n.kids.push_back(std::move(cond));
  n.kids.push_back(std::move(then_blk));
  n.kids.push_back(std::move(else_blk));
  return n;
}

/* Whether the subtree reads `name`: in `var x = c ? x : ...` the arm's `x` refers to
 * the outer binding, and after expansion it would bind to the new declaration. */
bool reads_local(const HNode &n, const std::string &name) {
  if (n.kind == HKind::Local && n.name == name)
    return true;
  for (const HNode &k : n.kids) {
    if (reads_local(k, name))
      return true;
  }
  return false;
}

/* Read counts: every `Local` counts, shadowing ignored; a plain Local/Global in
 * lhs position is not a read.
 *
 * LCM's `collect_reads_agg` cannot be reused here: it only counts reads of outer
 * names, dropping everything after a same-name declaration in the block, since it
 * answers "which outer names does this subtree use". Selection compares whole
 * function reads against single-arm reads, so both sides need the same counting. */
using ReadCounts = std::unordered_map<std::string, long>;

void count_local_reads(const HNode &n, ReadCounts *out) {
  switch (n.kind) {
  case HKind::Local:
    ++(*out)[n.name];
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2) {
      const HNode &lhs = n.kids[0];
      if (lhs.kind != HKind::Local && lhs.kind != HKind::Global)
        count_local_reads(lhs, out); /* `a[i] = v` reads a and i */
      for (std::size_t k = 1; k < n.kids.size(); ++k)
        count_local_reads(n.kids[k], out);
    }
    return;
  case HKind::VarDecl:
    if (!n.kids.empty())
      count_local_reads(n.kids[0],
                        out); /* initializer evaluates before the binding */
    return;
  default:
    for (const HNode &k : n.kids)
      count_local_reads(k, out);
    return;
  }
}

/* Expandable shape (correctness guards only, no profit check): returns the rhs
 * `Cond` or nullptr. rhs must be a `Cond`, an `Assign` lhs must be a plain
 * `Local`/`Global`, and self-referencing `var x = c ? x : ...` is refused. */
HNode *expandable_rhs(HNode &st, std::string *lhs, bool *is_global) {
  if (st.kind == HKind::VarDecl) {
    if (st.name.empty() || st.kids.size() != 1)
      return nullptr;
    HNode &rhs = st.kids[0];
    if (rhs.kind != HKind::Cond || rhs.kids.size() != 3)
      return nullptr;
    if (reads_local(rhs, st.name))
      return nullptr;
    *lhs = st.name;
    *is_global = false;
    return &rhs;
  }
  if (st.kind == HKind::Assign) {
    if (st.kids.size() != 2)
      return nullptr;
    const HNode &l = st.kids[0];
    if (l.kind != HKind::Local && l.kind != HKind::Global)
      return nullptr;
    HNode &rhs = st.kids[1];
    if (rhs.kind != HKind::Cond || rhs.kids.size() != 3)
      return nullptr;
    if (l.kind == HKind::Local) {
      *lhs = l.name;
    } else {
      lhs->clear();
    }
    *is_global = (l.kind == HKind::Global);
    return &rhs;
  }
  return nullptr;
}

/* Statement identity for selection. `diag::Span.col` is always 0 (the frontend
 * records lines only), so use line plus definer: the key survives LCM moving the
 * statement to another block. A same-line redeclaration collides, costing one extra
 * round at most. */
std::string stmt_key(const HNode &st) {
  if (st.kind == HKind::VarDecl)
    return std::to_string(st.span.line) + "|" + st.name;
  if (st.kind == HKind::Assign && !st.kids.empty()) {
    const HNode &l = st.kids[0];
    if (l.kind == HKind::Local)
      return std::to_string(st.span.line) + "|" + l.name;
    if (l.kind == HKind::Global)
      return std::to_string(st.span.line) + "|g" + std::to_string(l.global_id);
  }
  return std::string();
}

/* Facts about one candidate ternary (input to selection). */
struct CandFact {
  std::string key;
  std::string lhs; /* defined name; empty for Global candidates */
  bool is_global = false;
  /* Upper bound of chain ops, same measure as LCM's threshold; 0 when the value is
   * not pure (calls, stores), since LCM would not sink those anyway. */
  long ops_est = 0;
  ReadCounts then_reads;
  ReadCounts else_reads;
  ReadCounts cond_reads;
};

/* Collect candidates in pre-order (near program order); candidate arms hold no
 * statements, so they are not walked further. */
void collect_facts(HNode &n, std::vector<CandFact> *out) {
  switch (n.kind) {
  case HKind::Block: {
    /* Build the cost index once per block: chain estimation asks which statement in
     * this block defines a name and who reads it. */
    const sink_cost::BlockIndex idx = sink_cost::make_block_index(n);
    for (std::size_t j = 0; j < n.kids.size(); ++j) {
      HNode &st = n.kids[j];
      std::string lhs;
      bool is_global = false;
      if (HNode *rhs = expandable_rhs(st, &lhs, &is_global)) {
        CandFact f;
        f.key = stmt_key(st);
        f.lhs = lhs;
        f.is_global = is_global;
        f.ops_est = sink_cost::chain_ops(n, idx, j);
        count_local_reads(rhs->kids[0], &f.cond_reads);
        count_local_reads(rhs->kids[1], &f.then_reads);
        count_local_reads(rhs->kids[2], &f.else_reads);
        out->push_back(std::move(f));
        continue; /* arms hold no statement nodes */
      }
      collect_facts(st, out);
    }
    return;
  }
  case HKind::If:
    for (std::size_t k = 1; k < n.kids.size(); ++k)
      collect_facts(n.kids[k], out);
    return;
  case HKind::While:
    if (n.kids.size() >= 2)
      collect_facts(n.kids[1], out);
    return;
  case HKind::Switch:
    for (std::size_t k = 1; k < n.kids.size(); ++k)
      collect_facts(n.kids[k], out);
    return;
  default:
    return;
  }
}

/* Selection: A waits for B iff a name `x` defined by A
 *   1. is read in exactly one arm of B   - only arms are LCM sink targets;
 *   2. is not read in B's condition      - a condition read excludes the whole if;
 *   3. is not read in B's other arm      - both arms read it -> preheader, no win;
 *   4. is read nowhere else in the function - otherwise spread, never sinks.
 * A misjudgement only wastes one round: edges point from earlier definition to
 * later use, so the graph is acyclic and each round leaves a ternary with no
 * consumer.
 *
 * With non-zero `min_ops` (`[opt] lcm_wait_gate`) waiting also requires the LCM
 * profit threshold `[opt] lcm_sink_min_ops`, summed per arm. Default off because it
 * measured worse: LCM groups also hold non-ternary candidates while the expand side
 * only sees ternaries, so the group sum underestimates and producers that would
 * have sunk get expanded too early. With the gate off `min_ops == 0`. */
std::unordered_set<std::string> waited_keys(const HNode &root,
                                            const std::vector<CandFact> &facts,
                                            long min_ops) {
  ReadCounts total;
  count_local_reads(root, &total);

  std::unordered_set<std::string> waited;
  for (std::size_t j = 0; j < facts.size(); ++j) {
    const CandFact &b = facts[j];
    /* Group sum for one arm: chain ops of the names read there that satisfy the four
     * criteria and are defined by an earlier ternary, matching LCM's grouping. */
    const auto arm_ops = [&](const ReadCounts &arm, const ReadCounts &other) {
      long sum = 0;
      for (const auto &kv : arm) {
        const std::string &name = kv.first;
        if (b.cond_reads.count(name) != 0)
          continue;
        if (other.count(name) != 0)
          continue;
        const auto it = total.find(name);
        if (it == total.end() || it->second != kv.second)
          continue;
        for (std::size_t i = 0; i < j; ++i) {
          if (!facts[i].is_global && facts[i].lhs == name)
            sum += facts[i].ops_est;
        }
      }
      return sum;
    };
    const long then_ops = arm_ops(b.then_reads, b.else_reads);
    const long else_ops = arm_ops(b.else_reads, b.then_reads);
    const auto consider = [&](const std::string &name, long count, long ops) {
      if (b.cond_reads.count(name) != 0)
        return; /* condition read: this if is never its sink target */
      const bool in_then = b.then_reads.count(name) != 0;
      const bool in_else = b.else_reads.count(name) != 0;
      if (in_then == in_else)
        return; /* read in both arms (preheader, no win) or in neither */
      const auto it = total.find(name);
      if (it == total.end() || it->second != count)
        return; /* read elsewhere too: spread, cannot sink */
      if (ops < min_ops)
        return; /* whole group below the threshold (LCM rejects it): expand now */
      for (std::size_t i = 0; i < j; ++i) {
        if (!facts[i].is_global && facts[i].lhs == name)
          waited.insert(facts[i].key);
      }
    };
    for (const auto &kv : b.then_reads)
      consider(kv.first, kv.second, then_ops);
    for (const auto &kv : b.else_reads)
      consider(kv.first, kv.second, else_ops);
  }
  return waited;
}

struct ExpandCtx {
  long expanded = 0;
  bool full = true;
  const std::unordered_set<std::string> *waited = nullptr;

  bool selected(const HNode &st) const {
    if (full || waited == nullptr)
      return true;
    return waited->count(stmt_key(st)) == 0;
  }
};

void expand_children(HNode &st, ExpandCtx *ctx);
void expand_block(HNode &blk, ExpandCtx *ctx);

/* Expand one statement if possible, appending 1 or 2 statements to out. */
bool expand_one(HNode &st, std::vector<HNode> *out, ExpandCtx *ctx) {
  std::string lhs;
  bool is_global = false;
  HNode *rhs = expandable_rhs(st, &lhs, &is_global);
  if (rhs == nullptr)
    return false;
  if (!ctx->selected(st))
    return false;

  const bool is_decl = (st.kind == HKind::VarDecl);
  const diag::Span span = st.span;
  HNode then_blk = make_block(span);
  HNode else_blk = make_block(span);
  if (is_decl) {
    /* var x = c ? a : b  ->  var x; if c { x = a } else { x = b }
     * uninitialized declaration; both arms assign before any use. */
    HNode decl;
    decl.kind = HKind::VarDecl;
    decl.span = span;
    decl.ty = st.ty;
    decl.name = st.name;
    const HNode l = make_local(st.name, st.ty, span);
    then_blk.kids.push_back(make_assign(l, std::move(rhs->kids[1]), span));
    else_blk.kids.push_back(make_assign(l, std::move(rhs->kids[2]), span));
    out->push_back(std::move(decl));
  } else {
    /* x = c ? a : b  ->  if c { x = a } else { x = b }
     * x is declared outside; the copied lhs is a plain Local/Global, so evaluation
     * order is unchanged. */
    const HNode l = st.kids[0];
    then_blk.kids.push_back(make_assign(l, std::move(rhs->kids[1]), span));
    else_blk.kids.push_back(make_assign(l, std::move(rhs->kids[2]), span));
  }
  HNode ifn = make_if(std::move(rhs->kids[0]), std::move(then_blk),
                      std::move(else_blk), span);
  out->push_back(std::move(ifn));
  ++ctx->expanded;
  return true;
}

/* Scan this level only; freshly expanded arms are not revisited. */
void expand_block(HNode &blk, ExpandCtx *ctx) {
  if (blk.kind != HKind::Block)
    return;
  std::vector<HNode> next;
  next.reserve(blk.kids.size());
  for (std::size_t i = 0; i < blk.kids.size(); ++i) {
    HNode &st = blk.kids[i];
    if (expand_one(st, &next, ctx))
      continue;
    expand_children(st, ctx);
    next.push_back(std::move(st));
  }
  blk.kids = std::move(next);
}

/* Recurse into existing sub-blocks; `Cond` expands only at statement rhs. */
void expand_children(HNode &st, ExpandCtx *ctx) {
  switch (st.kind) {
  case HKind::Block:
    expand_block(st, ctx);
    return;
  case HKind::If:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        expand_block(st.kids[k], ctx);
    }
    return;
  case HKind::While:
    if (st.kids.size() >= 2 && st.kids[1].kind == HKind::Block)
      expand_block(st.kids[1], ctx);
    return;
  case HKind::Switch:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        expand_block(st.kids[k], ctx);
    }
    return;
  default:
    return;
  }
}

} // namespace

bool CondExpandPass::run(Hir &hir, diag::PassStats *stats) {
  /* Same switch as LCM: expansion saves nothing by itself, later LCM uses it. */
  if (!tc::config::Config::instance().get_bool("opt", "lcm"))
    return false;

  long total = 0;
  long skipped = 0;
  for (HirFunc &f : hir.funcs) {
    if (f.name != kOptFunc)
      continue;
    HNode *root = &f.body;
    if (HNode *loop = find_cycle_loop(f.body, hir))
      root = &loop->kids[1];

    ExpandCtx ctx;
    std::unordered_set<std::string> waited;
    if (mode_ == Mode::Round) {
      std::vector<CandFact> facts;
      collect_facts(*root, &facts);
      /* The gate only matters in Round mode; Full expands everything anyway.
       * `[opt] lcm_wait_gate` defaults off (see waited_keys: it measured worse). */
      const long gate_ops =
          tc::config::Config::instance().get_bool("opt", "lcm_wait_gate")
              ? sink_cost::sink_min_ops()
              : 0;
      waited = waited_keys(*root, facts, gate_ops);
      ctx.full = false;
      ctx.waited = &waited;
      skipped += static_cast<long>(facts.size());
    }
    expand_block(*root, &ctx);
    total += ctx.expanded;
    skipped -= ctx.expanded;
  }

  if (skipped < 0)
    skipped = 0;
  if (stats != nullptr && (total > 0 || skipped > 0)) {
    /* Report even when nothing expanded, so the log shows why nothing moved. */
    stats->kv.emplace_back("expanded", std::to_string(total));
    if (skipped > 0)
      stats->kv.emplace_back("skipped", std::to_string(skipped));
  }
  return total > 0;
}

} // namespace opt
} // namespace simplexc
