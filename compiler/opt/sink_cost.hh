/* opt/sink_cost.hh - sink benefit model ("how many ops does sinking unlock"),
 * shared by LCM and cond-expand site selection; header-inline, no pass state.
 *
 * Costs are not exact instruction counts: arith/cast 1, index/member/load 2,
 * mul 2, div/rem 8, same-type cast 0. Chain estimates are an upper bound: pure
 * candidate defs in the same block, defined earlier and read only by this stmt,
 * are summed (depth cap 8). Overestimating sinks one extra stmt; underestimating
 * leaves the whole chain stuck.
 */
#pragma once

#include <cstddef>
#include <cstdlib>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>
#include <vector>

#include "../sema/builtins.hh"
#include "../sema/types.hh" /* types::same_type: same-type cast is a no-op */
#include "config.hh"        /* single read point for [opt] lcm_sink_min_ops */

namespace simplexc {
namespace opt {
using namespace sema;
namespace sink_cost {

/* Forward decls needed by detail below; defined in the public section. */
struct BlockIndex;
inline bool pure_expr(const HNode &n);

namespace detail {

/* div/rem cost tens of cycles (idiv); pricing them like add would make sinking
 * a division chain look almost free. mul = 2 is a compromise: costlier than
 * add, far cheaper than div. */
inline long bin_op_ops(HBinOp op) {
  switch (op) {
  case HBinOp::Div:
  case HBinOp::Rem:
    return 8;
  case HBinOp::Mul:
    return 2;
  default:
    return 1;
  }
}

/* Value expression if the stmt is a sink candidate (var init / assign rhs),
 * else nullptr. Shape and purity must match LCM's as_candidate, which is a
 * superset of this (it also carries the name). */
inline const HNode *candidate_value(const HNode &s) {
  if (s.kind == HKind::VarDecl) {
    if (s.name.empty() || s.kids.size() != 1 || !pure_expr(s.kids[0]))
      return nullptr;
    return &s.kids[0];
  }
  if (s.kind == HKind::Assign) {
    if (s.kids.size() != 2)
      return nullptr;
    const HNode &lhs = s.kids[0];
    if (lhs.kind != HKind::Local && lhs.kind != HKind::Global)
      return nullptr;
    if (!pure_expr(s.kids[1]))
      return nullptr;
    return &s.kids[1];
  }
  return nullptr;
}

/* Ops unlocked by sinking stmt i: walk reads upward and add every pure
 * candidate defined earlier in the same block and read only here; those sink
 * into the same arm on later rounds. Upper bound: barriers are not modelled. */
inline long chain_ops_at(const HNode &blk, const BlockIndex &idx, std::size_t i,
                         int depth);

} // namespace detail

/* Builtin purity: writes no memory/device, allocates nothing, touches no
 * global. The facts come from builtins.hh builtin_effects; only writes block
 * motion, read ordering is handled by LCM's read barriers. Load counts as pure
 * (read-only). ModsMmioRead must be pure too: otherwise the Cond that mods
 * rewriting builds loses purity and reads the device every tick even when the
 * guard is false. Contract for read stubs: no ordered side effects (no FIFO
 * pop, no irq clear, no DMA). ModsMmioWrite is the side effect itself and
 * stays impure. */
inline bool builtin_pure(int index) {
  constexpr BuiltinEffect kBlocksMove =
      BuiltinEffect::WritesMemory | BuiltinEffect::WritesDevice |
      BuiltinEffect::Allocates | BuiltinEffect::TouchesGlobal;
  return !has_effect(builtin_effects(static_cast<HBuiltin>(index)),
                     kBlocksMove);
}

/* Free to evaluate earlier/later: no store, stateful builtin, unknown call,
 * aggregate literal, template or asm. */
inline bool pure_expr(const HNode &n) {
  switch (n.kind) {
  case HKind::Const:
  case HKind::StrLit:
  case HKind::Local:
  case HKind::Global:
  case HKind::Capture:
    return true;
  case HKind::Unary:
  case HKind::Cast:
  case HKind::Member:
    return n.kids.size() == 1 && pure_expr(n.kids[0]);
  case HKind::Binary:
  case HKind::Index:
    return n.kids.size() == 2 && pure_expr(n.kids[0]) && pure_expr(n.kids[1]);
  case HKind::Cond:
    return n.kids.size() == 3 && pure_expr(n.kids[0]) && pure_expr(n.kids[1]) &&
           pure_expr(n.kids[2]);
  case HKind::Call:
    if (n.callee.kind != HCalleeKind::Builtin || !builtin_pure(n.callee.index))
      return false;
    for (const HNode &k : n.kids) {
      if (!pure_expr(k))
        return false;
    }
    return true;
  default:
    return false; /* stmt / ArrayLit / CompositeLit / Template / Asm */
  }
}

/* Expression cost (ops upper bound, see file header). */
inline long expr_ops(const HNode &n) {
  long ops = 0;
  switch (n.kind) {
  case HKind::Const:
  case HKind::StrLit:
  case HKind::Local:
  case HKind::Global:
  case HKind::Capture:
    break;
  case HKind::Cast:
    /* Same type as operand -> no-op, costs 0. */
    if (n.kids.size() == 1 && !types::same_type(n.ty, n.kids[0].ty))
      ops += 1;
    break;
  case HKind::Unary:
  case HKind::Member:
    ops += 1;
    break;
  case HKind::Binary:
    ops += detail::bin_op_ops(n.bin_op);
    break;
  case HKind::Index:
  case HKind::Cond:
    ops += 2;
    break;
  case HKind::Call:
    if (n.callee.kind != HCalleeKind::Builtin) {
      ops += 3;
    } else {
      const HBuiltin b = static_cast<HBuiltin>(n.callee.index);
      ops += (b == HBuiltin::Load || b == HBuiltin::ModsMmioRead) ? 2 : 1;
    }
    break;
  default:
    ops += 2;
    break;
  }
  for (const HNode &k : n.kids)
    ops += expr_ops(k);
  return ops;
}

/* Local names / global slots read by the expr (lvalues are not reads). */
inline void collect_reads(const HNode &n,
                          std::unordered_set<std::string> *locals,
                          std::unordered_set<int> *globals) {
  switch (n.kind) {
  case HKind::Local:
    locals->insert(n.name);
    return;
  case HKind::Global:
    globals->insert(n.global_id);
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2)
      collect_reads(n.kids[1], locals, globals);
    return;
  default:
    for (const HNode &k : n.kids)
      collect_reads(k, locals, globals);
    return;
  }
}

/* Aggregate the reads of a stmt subtree into out by name (lvalues are not
 * reads; shadowing tracked by the scope stack). Single source of truth shared
 * with LCM's BlockTables::reads; if the two disagree the chain estimate finds
 * no read sites and silently returns 0. Walking i+1..n per candidate is O(n^2)
 * and blows the in-game compile budget on ~2000-stmt circuits; the index
 * turns the query into a site lookup plus binary search. */
inline void collect_reads_agg(const HNode &n, std::vector<std::string> *scope,
                              std::unordered_map<std::string, long> *out) {
  auto shadowed = [scope](const std::string &name) {
    for (const std::string &s : *scope) {
      if (s == name)
        return true;
    }
    return false;
  };
  switch (n.kind) {
  case HKind::Local:
    if (!shadowed(n.name))
      ++(*out)[n.name];
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2) {
      const HNode &lhs = n.kids[0];
      if (lhs.kind != HKind::Local && lhs.kind != HKind::Global) {
        collect_reads_agg(lhs, scope, out); /* a and i in a[i] = v are reads */
      }
      for (std::size_t k = 1; k < n.kids.size(); ++k) {
        collect_reads_agg(n.kids[k], scope, out);
      }
    }
    return;
  case HKind::VarDecl:
    if (!n.kids.empty())
      collect_reads_agg(n.kids[0], scope,
                        out); /* init evaluated before the binding */
    return;
  case HKind::Block: {
    const std::size_t base = scope->size();
    for (const HNode &st : n.kids) {
      collect_reads_agg(st, scope, out);
      if (st.kind == HKind::VarDecl && !st.name.empty())
        scope->push_back(st.name);
    }
    scope->resize(base);
    return;
  }
  default:
    for (const HNode &k : n.kids)
      collect_reads_agg(k, scope, out);
    return;
  }
}

/* Per-block cost index: which stmts read a name and which declare it. All
 * positions are stmt indices within the block. */
struct BlockIndex {
  std::unordered_map<std::string, std::vector<std::size_t>> read_sites;
  std::unordered_map<std::string, std::vector<std::size_t>> decl_sites;
};

/* Build the index from a block (read aggregation as in collect_reads_agg). */
inline BlockIndex make_block_index(const HNode &blk) {
  BlockIndex idx;
  for (std::size_t i = 0; i < blk.kids.size(); ++i) {
    const HNode &s = blk.kids[i];
    std::vector<std::string>
        scope; /* fresh scope per stmt, as in LCM's block tables */
    std::unordered_map<std::string, long> lr;
    collect_reads_agg(s, &scope, &lr);
    for (const auto &kv : lr)
      idx.read_sites[kv.first].push_back(i);
    if (s.kind == HKind::VarDecl && !s.name.empty())
      idx.decl_sites[s.name].push_back(i);
  }
  return idx;
}

/* Ops unlocked by sinking stmt i (see file header); 0 if it is not a pure
 * candidate (wrong shape or impure value). */
inline long chain_ops(const HNode &blk, const BlockIndex &idx, std::size_t i) {
  return detail::chain_ops_at(blk, idx, i, 0);
}

namespace detail {

inline long chain_ops_at(const HNode &blk, const BlockIndex &idx, std::size_t i,
                         int depth) {
  if (depth > 8)
    return 0; /* guard: earlier-def guarantee keeps normal chains finite */
  const HNode *value = candidate_value(blk.kids[i]);
  if (value == nullptr)
    return 0;
  long ops = expr_ops(*value);
  std::unordered_set<std::string> read_locals;
  std::unordered_set<int> read_globals;
  collect_reads(*value, &read_locals, &read_globals);
  for (const std::string &n : read_locals) {
    const auto r = idx.read_sites.find(n);
    /* read only at this stmt -> it sinks along */
    if (r == idx.read_sites.end() || r->second.size() != 1 || r->second[0] != i)
      continue;
    const auto d = idx.decl_sites.find(n);
    if (d == idx.decl_sites.end())
      continue;
    std::size_t def = 0;
    bool have = false;
    for (std::size_t p : d->second) {
      if (p < i && (!have || p > def)) {
        def = p;
        have = true;
      }
    }
    if (!have)
      continue;
    ops += chain_ops_at(blk, idx, def, depth + 1);
  }
  return ops;
}

} // namespace detail

/* [opt] lcm_sink_min_ops: default 4, parse failure falls back to 4, negative
 * clamps to 0 (disabled). Single read point; do not re-parse in individual
 * passes. */
inline long sink_min_ops() {
  const std::string_view s =
      tc::config::Config::instance().get_string("opt", "lcm_sink_min_ops");
  if (s.empty())
    return 4;
  const std::string tmp(s);
  char *end = nullptr;
  const long v = std::strtol(tmp.c_str(), &end, 10);
  if (end == nullptr || *end != '\0')
    return 4;
  return v < 0 ? 0 : v;
}

} // namespace sink_cost
} // namespace opt
} // namespace simplexc
