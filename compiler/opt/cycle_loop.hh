/* cycle_loop.hh - recognition of the per-tick hot loop in generated sources.
 *
 * Shape: while cycle < burst_target_cycle { ... }, matched on the condition
 * signature (the HIR While keeps it) after unwrap_casts, since the generator
 * wraps both sides in casts. A miss returns nullptr and callers must fail open.
 * Shared by LCM, state-var promotion and HotCyclePass.
 */
#pragma once

#include <cstddef>

#include "../sema/hir.hh"

namespace simplexc {
namespace opt {
using namespace sema;

/* Optimization scope function name; shared by all opt passes. */
inline constexpr const char *kOptFunc = "mode_run";

/* Strip pure type-conversion wrappers to reach the real node. */
inline const HNode *unwrap_casts(const HNode *n) {
  while (n != nullptr && (n->kind == HKind::Cast || n->kind == HKind::Unary) &&
         n->kids.size() == 1) {
    n = &n->kids[0];
  }
  return n;
}

/* Is the condition `cycle < burst_target_cycle` (casts stripped)? */
inline bool is_cycle_cond(const HNode &c, const Hir &hir) {
  if (c.kind != HKind::Binary || c.kids.size() != 2 || c.bin_op != HBinOp::Lt)
    return false;
  const HNode *l = unwrap_casts(&c.kids[0]);
  const HNode *r = unwrap_casts(&c.kids[1]);
  if (l == nullptr || r == nullptr)
    return false;
  if (l->kind != HKind::Global || r->kind != HKind::Local)
    return false;
  if (r->name != "burst_target_cycle")
    return false;
  if (l->global_id < 0 ||
      static_cast<std::size_t>(l->global_id) >= hir.globals.size())
    return false;
  return hir.globals[static_cast<std::size_t>(l->global_id)].name == "cycle";
}

inline long node_count(const HNode &n) {
  long c = 1;
  for (const HNode &k : n.kids)
    c += node_count(k);
  return c;
}

/* Among several matches take the largest body (nested def bodies are small, so
 * they are never picked). Returns nullptr when not found; callers must fail open. */
inline HNode *find_cycle_loop(HNode &n, const Hir &hir) {
  HNode *best = nullptr;
  long best_nodes = -1;
  if (n.kind == HKind::While && n.kids.size() >= 2 &&
      is_cycle_cond(n.kids[0], hir)) {
    best = &n;
    best_nodes = node_count(n.kids[1]);
  }
  for (HNode &k : n.kids) {
    HNode *inner = find_cycle_loop(k, hir);
    if (inner == nullptr)
      continue;
    const long nodes = node_count(inner->kids[1]);
    if (nodes > best_nodes) {
      best = inner;
      best_nodes = nodes;
    }
  }
  return best;
}

} // namespace opt
} // namespace simplexc
