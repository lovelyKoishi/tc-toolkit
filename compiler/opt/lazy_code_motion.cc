/* lazy_code_motion.cc - conditional sinking pass; contract in lazy_code_motion.hh. */
#include "lazy_code_motion.hh"

#include "cycle_loop.hh" /* shared cycle-loop recognition */

#include "../sema/builtins.hh"
#include "sink_cost.hh" /* profit model shared with cond-expand selection */
/* The single read point of the switch (`[opt] lcm`); key parsing lives in
 * base/config. The profit-gate key is parsed in sink_cost.hh. */
#include "config.hh"

#include <algorithm>
#include <cstddef>
#include <map>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

constexpr int kBuiltinLoad = static_cast<int>(HBuiltin::Load);
constexpr int kBuiltinStore = static_cast<int>(HBuiltin::Store);
constexpr int kBuiltinModsMmioRead = static_cast<int>(HBuiltin::ModsMmioRead);

/* Profit model (`builtin_pure` / `pure_expr` / `chain_ops` / `collect_reads[_agg]`
 * / gate) lives in sink_cost.hh so cond-expand selection and LCM share one impl. */
using sink_cost::builtin_pure;
using sink_cost::collect_reads;
using sink_cost::collect_reads_agg;
using sink_cost::pure_expr;

/* Subtree reads memory: load, mod MMIO read, index, member. Such a value is no
 * longer equivalent once moved across a store.
 *
 * ModsMmioRead must be treated like Load: builtin_pure lists it as pure, and "pure"
 * here only means "not a has_call_or_control barrier", so other candidates may sink
 * across it; and as a candidate value it is blocked by the mem_read && has_store
 * rule below. Without this, the order of the peripheral read and the memory write
 * would be left to the optimizer.
 *
 * Len is flagged memory in the fact table but deliberately not counted here: the
 * object header is only written at construction, the same assumption that keeps
 * array storage and the load address space two closed sets. */
bool reads_memory(const HNode &n) {
  if (n.kind == HKind::Index || n.kind == HKind::Member)
    return true;
  if (n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
      (n.callee.index == kBuiltinLoad ||
       n.callee.index == kBuiltinModsMmioRead)) {
    return true;
  }
  for (const HNode &k : n.kids) {
    if (reads_memory(k))
      return true;
  }
  return false;
}

/* Subtree contains a store builtin. */
bool has_store(const HNode &n) {
  if (n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
      n.callee.index == kBuiltinStore) {
    return true;
  }
  for (const HNode &k : n.kids) {
    if (has_store(k))
      return true;
  }
  return false;
}

/* Subtree contains asm / break / return: always a barrier (asm may touch locals,
 * break / return change reachability). */
bool has_jump_or_asm(const HNode &n) {
  switch (n.kind) {
  case HKind::Asm:
  case HKind::Break:
  case HKind::Return:
    return true;
  default:
    break;
  }
  for (const HNode &k : n.kids) {
    if (has_jump_or_asm(k))
      return true;
  }
  return false;
}

/* Subtree contains an unknown call (user function or non-pure builtin). Two tiers:
 * a pure local value may cross an unknown call (the callee cannot reach the
 * caller's locals and a pure value takes no part in the call); memory, global and
 * capture reads still block, as the callee may rewrite the first two and capture is
 * shared state. */
bool has_unknown_call(const HNode &n) {
  if (n.kind == HKind::Call && n.callee.kind != HCalleeKind::Builtin)
    return true;
  if (n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
      !builtin_pure(n.callee.index))
    return true;
  for (const HNode &k : n.kids) {
    if (has_unknown_call(k))
      return true;
  }
  return false;
}

/* Value reads a captured name: the capture slot is shared state, not a pure local. */
bool reads_capture(const HNode &n) {
  if (n.kind == HKind::Capture)
    return true;
  for (const HNode &k : n.kids) {
    if (reads_capture(k))
      return true;
  }
  return false;
}

/* Module-wide global read counts (lvalue positions excluded). */
void count_global_reads(const HNode &n, std::vector<long> *counts) {
  switch (n.kind) {
  case HKind::Global:
    if (n.global_id >= 0 &&
        static_cast<std::size_t>(n.global_id) < counts->size()) {
      ++(*counts)[static_cast<std::size_t>(n.global_id)];
    }
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2) {
      if (n.kids[0].kind != HKind::Global)
        count_global_reads(n.kids[0], counts);
      for (std::size_t k = 1; k < n.kids.size(); ++k) {
        count_global_reads(n.kids[k], counts);
      }
    }
    return;
  case HKind::VarDecl:
    if (!n.kids.empty())
      count_global_reads(n.kids[0], counts);
    return;
  default:
    for (const HNode &k : n.kids)
      count_global_reads(k, counts);
    return;
  }
}

struct Ctx {
  /* Capture names anywhere in the module: nested defs are separate HirFuncs, so
   * parent-side uses of a captured local are invisible here; never moved. */
  std::unordered_set<std::string> captured;
  /* Global slot id -> module-wide read count. */
  std::vector<long> global_reads;
  /* Profit gate (0 = off). */
  long min_sink_ops = 0;
  /* Accumulates candidates dropped by the gate when non-null. */
  long *cheap_skipped = nullptr;
};

struct Cand {
  bool global = false;
  bool is_decl =
      false; /* VarDecl (the decl moves too) vs Assign (only the store) */
  std::string local_name;
  int global_id = -1;
  const HNode *value =
      nullptr; /* initial value (VarDecl kids[0]) or rhs (Assign kids[1]) */
};

bool as_candidate(const HNode &s, Cand *out) {
  if (s.kind == HKind::VarDecl) {
    if (s.name.empty() || s.kids.size() != 1)
      return false;
    if (!pure_expr(s.kids[0]))
      return false;
    out->global = false;
    out->is_decl = true;
    out->local_name = s.name;
    out->global_id = -1;
    out->value = &s.kids[0];
    return true;
  }
  if (s.kind == HKind::Assign) {
    if (s.kids.size() != 2)
      return false;
    const HNode &lhs = s.kids[0];
    if (lhs.kind != HKind::Local && lhs.kind != HKind::Global)
      return false;
    if (!pure_expr(s.kids[1]))
      return false;
    out->global = (lhs.kind == HKind::Global);
    out->is_decl = false;
    out->local_name = (lhs.kind == HKind::Local) ? lhs.name : std::string();
    out->global_id = (lhs.kind == HKind::Global) ? lhs.global_id : -1;
    out->value = &s.kids[1];
    return true;
  }
  return false;
}

long sink_block(HNode &blk, const Ctx &ctx, long *loads);

/* `collect_reads_agg` and its aggregation rules live in sink_cost.cc (single
 * implementation); `build_tables` fills `BlockTables::reads` with it, global reads
 * go through `collect_global_reads_agg` (same lvalue / shadowing rules, keyed by
 * `global_id`). */

/* Recurse into sub-blocks and keep their counts (the top body Block holds the While
 * directly, real statements live one level down; dropping child counts would make a
 * working pass look idle). Shapes: If = [cond, then, (else)], While = [cond, block],
 * Switch = subject + blocks; non-Block subtrees naturally do nothing here. */
long sink_children(HNode &n, const Ctx &ctx, long *loads) {
  long moved = 0;
  switch (n.kind) {
  case HKind::Block:
    return sink_block(n, ctx, loads);
  case HKind::If:
    for (std::size_t k = 1; k < n.kids.size(); ++k)
      moved += sink_children(n.kids[k], ctx, loads);
    return moved;
  case HKind::While:
    if (n.kids.size() >= 2)
      moved += sink_children(n.kids[1], ctx, loads);
    return moved;
  case HKind::Switch:
    for (std::size_t k = 1; k < n.kids.size(); ++k)
      moved += sink_children(n.kids[k], ctx, loads);
    return moved;
  default:
    return 0;
  }
}

/* Per-block def-use tables. Positions are statement indexes of this block;
 * `collect_reads_agg` recurses into nested blocks, so "read inside the then of if_j"
 * is recorded as position j: all uses inside if_j's then <=> all read positions
 * equal j. Target search is therefore a table lookup and the barrier check a binary
 * search. Tables are rebuilt every round since moves change positions. */
/* Per-arm read/write counts for one if statement: distinguishes then-only, else-only
 * and both arms (the aggregate tables only know "all inside the if"). */
struct ArmInfo {
  std::unordered_map<std::string, long> lreads;
  std::unordered_map<int, long> greeds;
  std::unordered_set<std::string> lwrites;
  std::unordered_set<int> gwrites;
};

struct BlockTables {
  std::unordered_map<std::string, std::vector<std::pair<std::size_t, long>>>
      reads;
  std::unordered_map<int, std::vector<std::pair<std::size_t, long>>> greeds;
  /* Reads in the if condition (and in the else arm): such a name is already needed
   * before then, so sinking into then would be use before def. */
  std::unordered_map<std::string, std::vector<std::size_t>> cond_reads;
  std::unordered_map<int, std::vector<std::size_t>> gcond_reads;
  std::unordered_map<std::string, std::vector<std::size_t>> writes;
  std::unordered_map<int, std::vector<std::size_t>> gwrites;
  std::vector<std::size_t> stores;
  std::vector<std::size_t>
      calls; /* unknown calls: pure local candidates may cross */
  std::vector<std::size_t> jumps; /* asm / break / return: always block */
  /* name -> statements declaring it (several possible); candidates need a decl before i. */
  std::unordered_map<std::string, std::vector<std::size_t>> local_decl;
  /* if statement index -> per-arm read/write counts. */
  std::unordered_map<std::size_t, ArmInfo> then_arm;
  std::unordered_map<std::size_t, ArmInfo> else_arm;
};

/* Same aggregation rules as `collect_reads_agg`; lvalues are not reads. */
void collect_global_reads_agg(const HNode &n,
                              std::unordered_map<int, long> *out) {
  switch (n.kind) {
  case HKind::Global:
    if (n.global_id >= 0)
      ++(*out)[n.global_id];
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2) {
      const HNode &lhs = n.kids[0];
      if (lhs.kind != HKind::Local && lhs.kind != HKind::Global)
        collect_global_reads_agg(lhs, out);
      for (std::size_t k = 1; k < n.kids.size(); ++k)
        collect_global_reads_agg(n.kids[k], out);
    }
    return;
  case HKind::VarDecl:
    if (!n.kids.empty())
      collect_global_reads_agg(n.kids[0], out);
    return;
  default:
    for (const HNode &k : n.kids)
      collect_global_reads_agg(k, out);
    return;
  }
}

/* Names written in the subtree (Assign lhs / VarDecl); same rules as the write barrier. */
void collect_writes_agg(const HNode &n, std::unordered_set<std::string> *locals,
                        std::unordered_set<int> *globals) {
  if (n.kind == HKind::Assign && n.kids.size() >= 2) {
    const HNode &lhs = n.kids[0];
    if (lhs.kind == HKind::Local)
      locals->insert(lhs.name);
    else if (lhs.kind == HKind::Global && lhs.global_id >= 0)
      globals->insert(lhs.global_id);
  } else if (n.kind == HKind::VarDecl && !n.name.empty()) {
    locals->insert(n.name);
  }
  for (const HNode &k : n.kids)
    collect_writes_agg(k, locals, globals);
}

void build_tables(const HNode &blk, BlockTables *t) {
  for (std::size_t i = 0; i < blk.kids.size(); ++i) {
    const HNode &s = blk.kids[i];
    {
      std::unordered_map<std::string, long> lr;
      std::unordered_map<int, long> gr;
      if (s.kind == HKind::If && s.kids.size() >= 2) {
        /* Condition (and else arm) reads are uses outside then: only a single-arm if can
         * be a target, and a name read by the condition is already needed before then. */
        std::vector<std::string> scope;
        collect_reads_agg(s.kids[0], &scope, &lr);
        collect_global_reads_agg(s.kids[0], &gr);
        for (const auto &kv : lr)
          t->cond_reads[kv.first].push_back(i);
        for (const auto &kv : gr)
          t->gcond_reads[kv.first].push_back(i);
        lr.clear();
        gr.clear();
        /* Per-arm stats: the aggregate tables (lr/gr) still decide "all uses inside the
         * if", ArmInfo decides then / else / both. */
        for (std::size_t k = 1; k < s.kids.size() && k <= 2; ++k) {
          ArmInfo ai;
          std::vector<std::string> arm_scope;
          collect_reads_agg(s.kids[k], &arm_scope, &ai.lreads);
          collect_global_reads_agg(s.kids[k], &ai.greeds);
          collect_writes_agg(s.kids[k], &ai.lwrites, &ai.gwrites);
          for (const auto &kv : ai.lreads)
            lr[kv.first] += kv.second;
          for (const auto &kv : ai.greeds)
            gr[kv.first] += kv.second;
          if (k == 1)
            t->then_arm[i] = std::move(ai);
          else
            t->else_arm[i] = std::move(ai);
        }
      } else {
        std::vector<std::string>
            scope; /* each statement independent, matching the rest of this pass */
        collect_reads_agg(s, &scope, &lr);
        collect_global_reads_agg(s, &gr);
      }
      for (const auto &kv : lr)
        t->reads[kv.first].push_back({i, kv.second});
      for (const auto &kv : gr)
        t->greeds[kv.first].push_back({i, kv.second});
    }
    {
      std::unordered_set<std::string> lw;
      std::unordered_set<int> gw;
      collect_writes_agg(s, &lw, &gw);
      for (const std::string &n : lw)
        t->writes[n].push_back(i);
      for (int g : gw)
        t->gwrites[g].push_back(i);
    }
    if (has_store(s))
      t->stores.push_back(i);
    if (has_unknown_call(s))
      t->calls.push_back(i);
    if (has_jump_or_asm(s))
      t->jumps.push_back(i);
    if (s.kind == HKind::VarDecl && !s.name.empty())
      t->local_decl[s.name].push_back(i);
  }
}

/* Does the sorted vector hold an element in the open interval (a, b)? */
bool any_between(const std::vector<std::size_t> &v, std::size_t a,
                 std::size_t b) {
  const auto it = std::upper_bound(v.begin(), v.end(), a);
  return it != v.end() && *it < b;
}

/* Where a candidate goes: then only, else only, or both arms (moved before the if,
not copied). */
enum class SinkPlace { Then, Else, Preheader };
struct Move {
  std::size_t src;
  std::size_t target;
  SinkPlace place;
  bool mem_read = false; /* counted in `loads` after group filtering */
};

/* Profit gate, judged per (target, place) group: per-statement gating splits groups
 * whose parts are each below the gate but worth it in total, and re-judging every
 * round makes the fixpoint oscillate. Rules:
 *   - Preheader: always kept (adds nothing to an arm, cost 0);
 *   - trivial arm (<= 1 statement) and group ops < min_ops: dropped, preserving O2's
 *     chance to fold the if and its phis into a select;
 *   - non-trivial arm: always sinks, marginal cost 0, so cascades are not cut off
 *     (second-round candidates are usually one or two statements and a pure numeric
 *     gate would drop them all).
 * No "hard must sink" case: `as_candidate` requires `pure_expr`, so values writing
 * memory, peripherals, allocating or touching globals never become candidates. */

/* Project the LCM block tables into the shared cost index (`sink_cost::chain_ops`
 * only asks where reads and declarations are). Cheaper than re-walking the tree and
 * the same underlying data, so the two cannot drift. */
sink_cost::BlockIndex cost_index_from_tables(const BlockTables &t) {
  sink_cost::BlockIndex idx;
  for (const auto &kv : t.reads) {
    std::vector<std::size_t> &sites = idx.read_sites[kv.first];
    sites.reserve(kv.second.size());
    for (const auto &p : kv.second)
      sites.push_back(p.first);
  }
  idx.decl_sites = t.local_decl;
  return idx;
}

void filter_cheap_arms(const HNode &blk, const BlockTables &t,
                       std::vector<Move> *moves, long min_ops, long *skipped) {
  using GroupKey = std::pair<std::size_t, int>;
  const sink_cost::BlockIndex idx = cost_index_from_tables(t);
  std::map<GroupKey, long> ops_sum;
  for (const Move &m : *moves) {
    const GroupKey key{m.target, static_cast<int>(m.place)};
    ops_sum[key] += sink_cost::chain_ops(blk, idx, m.src);
  }

  std::map<GroupKey, bool> keep;
  for (const auto &kv : ops_sum) {
    const SinkPlace place = static_cast<SinkPlace>(kv.first.second);
    if (place == SinkPlace::Preheader) {
      keep[kv.first] = true;
      continue;
    }
    const std::size_t target = kv.first.first;
    if (target >= blk.kids.size()) {
      keep[kv.first] = false;
      continue;
    }
    const HNode &ifn = blk.kids[target];
    const std::size_t arm = (place == SinkPlace::Then) ? 1 : 2;
    const bool trivial =
        arm >= ifn.kids.size() || ifn.kids[arm].kids.size() <= 1;
    keep[kv.first] = !trivial || kv.second >= min_ops;
  }

  std::erase_if(*moves, [&](const Move &m) {
    const GroupKey key{m.target, static_cast<int>(m.place)};
    const auto it = keep.find(key);
    const bool kept = (it != keep.end()) && it->second;
    if (!kept && skipped != nullptr)
      ++*skipped;
    return !kept;
  });
}

long sink_block(HNode &blk, const Ctx &ctx, long *loads) {
  long moved = 0;
  if (blk.kind != HKind::Block)
    return 0;

  /* Each round moves at least one statement or settles a preheader group, so fewer
   * than kids.size() rounds is normal; the cap only guards against a new platform
   * appearing after the fixpoint (stopping early only loses optimization). */
  const std::size_t max_rounds = blk.kids.size() + 2;
  for (std::size_t round = 0;; ++round) {
    if (round > max_rounds)
      break;
    BlockTables t;
    build_tables(blk, &t);

    /* Collect every movable (source, target) of this level in one pass, then apply them
     * together; moves into the same target keep their original order. */
    std::vector<Move> moves;
    for (std::size_t i = 0; i < blk.kids.size(); ++i) {
      Cand cand;
      if (!as_candidate(blk.kids[i], &cand))
        continue;
      if (cand.global) {
        if (cand.global_id < 0 || static_cast<std::size_t>(cand.global_id) >=
                                      ctx.global_reads.size()) {
          continue;
        }
      } else {
        if (ctx.captured.count(cand.local_name) != 0)
          continue;
        /* A candidate local must be declared in this block before i: for a write to an outer
         * local the read-position table here cannot see uses outside the block. */
        const auto d = t.local_decl.find(cand.local_name);
        if (d == t.local_decl.end())
          continue;
        bool declared_before = false;
        for (std::size_t at : d->second) {
          /* `var x = ...` declares x itself (at == i); `x = ...` needs an earlier decl. */
          if (at <= i) {
            declared_before = true;
            break;
          }
        }
        if (!declared_before)
          continue;
      }
      /* Capture reads never sink: `Assign(Capture, ...)` is missing from the writes table
       * (neither same-block nor cross-function writes are visible). A precise
       * capture_index test can replace this once nested mode_run appears. */
      if (reads_capture(*cand.value))
        continue;

      /* Target: every read of the name in this block must fall on one single later
       * statement, which must be a single-arm if (no else); it need not be nearest. */
      const std::vector<std::pair<std::size_t, long>> *pos = nullptr;
      if (cand.global) {
        const auto it = t.greeds.find(cand.global_id);
        if (it != t.greeds.end())
          pos = &it->second;
      } else {
        const auto it = t.reads.find(cand.local_name);
        if (it != t.reads.end())
          pos = &it->second;
      }
      if (pos == nullptr)
        continue;
      std::size_t target = 0;
      long inside = 0;
      bool have = false;
      bool spread = false;
      for (const auto &p : *pos) {
        if (p.first <= i)
          continue; /* uses at or before i hit a previous def or the initializer */
        if (!have) {
          target = p.first;
          have = true;
        } else if (p.first != target) {
          spread = true;
          break;
        }
        inside += p.second;
      }
      if (!have || spread || target <= i)
        continue;
      /* Uses in the condition / else arm are evaluated before then: use before def. */
      {
        const std::vector<std::size_t> *cd = nullptr;
        if (cand.global) {
          const auto it = t.gcond_reads.find(cand.global_id);
          if (it != t.gcond_reads.end())
            cd = &it->second;
        } else {
          const auto it = t.cond_reads.find(cand.local_name);
          if (it != t.cond_reads.end())
            cd = &it->second;
        }
        if (cd != nullptr) {
          bool blocked_by_cond = false;
          for (std::size_t p : *cd) {
            if (p >= i) {
              blocked_by_cond = true;
              break;
            }
          }
          if (blocked_by_cond)
            continue;
        }
      }
      const HNode &ifn = blk.kids[target];
      if (ifn.kind != HKind::If ||
          (ifn.kids.size() != 2 && ifn.kids.size() != 3) ||
          ifn.kids[1].kind != HKind::Block) {
        continue;
      }
      const bool has_else = ifn.kids.size() == 3;
      if (has_else && ifn.kids[2].kind != HKind::Block)
        continue; /* else-if is a synthetic Block; other shapes are unrecognized */
      if (!pure_expr(ifn.kids[0]))
        continue; /* moving past the condition: it must be side-effect free too */
      if (inside <= 0)
        continue;

      /* Which arms need the definition: any arm reading it must; `var x = ...` also
       * covers arms writing x (once the decl moves, those writes would hit an
       * undeclared name). */
      const ArmInfo *then_ai = nullptr;
      const ArmInfo *else_ai = nullptr;
      {
        const auto it = t.then_arm.find(target);
        if (it != t.then_arm.end())
          then_ai = &it->second;
        if (has_else) {
          const auto it2 = t.else_arm.find(target);
          if (it2 != t.else_arm.end())
            else_ai = &it2->second;
        }
      }
      const auto arm_reads = [&](const ArmInfo *ai) -> bool {
        if (ai == nullptr)
          return false;
        if (cand.global) {
          const auto it = ai->greeds.find(cand.global_id);
          return it != ai->greeds.end() && it->second > 0;
        }
        const auto it = ai->lreads.find(cand.local_name);
        return it != ai->lreads.end() && it->second > 0;
      };
      const auto arm_writes = [&](const ArmInfo *ai) -> bool {
        if (ai == nullptr)
          return false;
        if (cand.global)
          return ai->gwrites.count(cand.global_id) != 0;
        return ai->lwrites.count(cand.local_name) != 0;
      };
      bool to_then = arm_reads(then_ai);
      bool to_else = arm_reads(else_ai);
      if (cand.is_decl) {
        to_then = to_then || arm_writes(then_ai);
        to_else = to_else || arm_writes(else_ai);
      }
      if (!to_then && !to_else)
        continue;
      const bool both = to_then && to_else;
      /* Local candidate: writes to the name in this block must also be before i or at the
       * target; checking reads is not enough since `x = ...` is not a read, and a decl
       * moved into a nested block would leave outer writes out of scope. */
      if (!cand.global) {
        const auto w = t.writes.find(cand.local_name);
        if (w != t.writes.end()) {
          bool stray_write = false;
          for (std::size_t p : w->second) {
            if (p > i && p != target) {
              stray_write = true;
              break;
            }
          }
          if (stray_write)
            continue;
        }
      }
      /* Global candidate: its own slot may not be written in (i, target) (the target if's
       * own write sits after the insertion point). Unknown calls block too: the callee
       * is another HirFunc whose writes to the same global are absent from this block's
       * gwrites, and any def can write a global without arguments. */
      if (cand.global) {
        const auto w = t.gwrites.find(cand.global_id);
        if (w != t.gwrites.end() && any_between(w->second, i, target))
          continue;
        if (any_between(t.calls, i, target))
          continue;
      }
      /* Global assignment: every module-wide read must lie in this then, else other defs
       * and the UI would see a different update timing. */
      if (cand.global &&
          inside !=
              ctx.global_reads[static_cast<std::size_t>(cand.global_id)]) {
        continue;
      }

      /* Barriers in (i, target): asm / break / return always block; unknown calls block
       * only non-pure-local candidates (see has_unknown_call); a memory-reading value
       * may not cross a store, and its inputs may not be written in between. */
      if (any_between(t.jumps, i, target))
        continue;
      std::unordered_set<std::string> read_locals;
      std::unordered_set<int> read_globals;
      collect_reads(*cand.value, &read_locals, &read_globals);
      const bool mem_read = reads_memory(*cand.value) || !read_globals.empty();
      const bool pure_local = !mem_read && !reads_capture(*cand.value);
      if (!pure_local && any_between(t.calls, i, target))
        continue;
      if (mem_read && any_between(t.stores, i, target))
        continue;
      bool blocked = false;
      for (const std::string &n : read_locals) {
        const auto w = t.writes.find(n);
        if (w != t.writes.end() && any_between(w->second, i, target)) {
          blocked = true;
          break;
        }
      }
      if (!blocked) {
        for (int g : read_globals) {
          const auto w = t.gwrites.find(g);
          if (w != t.gwrites.end() && any_between(w->second, i, target)) {
            blocked = true;
            break;
          }
        }
      }
      if (blocked)
        continue;

      /* Sinking into one arm must not redeclare a name already there; for preheader the
       * decl stays in the original block, so arm shadows are legal. */
      if (!cand.global && !both) {
        const HNode &arm = to_then ? ifn.kids[1] : ifn.kids[2];
        bool redecl = false;
        for (const HNode &st : arm.kids) {
          if (st.kind == HKind::VarDecl && st.name == cand.local_name) {
            redecl = true;
            break;
          }
        }
        if (redecl)
          continue;
      }
      moves.push_back({i, target,
                       both ? SinkPlace::Preheader
                            : (to_then ? SinkPlace::Then : SinkPlace::Else),
                       mem_read});
    }

    /* Preheader groups converge as a whole: keep the group if it already fills the
     * contiguous suffix before the if, otherwise move all of it (relative order kept).
     * Judging a single `target == i + 1` is not enough - the moved statement pushes the
     * next one out and the group bounces between a,b and b,a forever. Distinct indexes
     * mean "fills that suffix" <=> count == span. */
    std::unordered_map<std::size_t, std::vector<std::size_t>> pre;
    for (const Move &m : moves) {
      if (m.place == SinkPlace::Preheader)
        pre[m.target].push_back(m.src);
    }
    for (auto &kv : pre) {
      std::vector<std::size_t> &srcs = kv.second;
      std::sort(srcs.begin(), srcs.end());
      /* distinct indexes: count == span <=> the group fills the suffix before the if */
      if (srcs.size() != kv.first - srcs.front())
        continue;
      std::erase_if(moves, [&](const Move &m) {
        return m.place == SinkPlace::Preheader && m.target == kv.first;
      });
    }

    /* Profit gate after grouping, since triviality depends on the final arm. */
    if (ctx.min_sink_ops > 0 && !moves.empty())
      filter_cheap_arms(blk, t, &moves, ctx.min_sink_ops, ctx.cheap_skipped);

    if (moves.empty())
      break;
    if (loads != nullptr)
      for (const Move &m : moves)
        if (m.mem_read)
          ++*loads; /* sunk statements that read memory (load / index / MMIO read) */

    std::vector<int> kind(blk.kids.size(),
                          0); /* 0 keep / 1 source / -1 target */
    std::unordered_map<std::size_t, std::vector<Move>> into;
    for (const Move &m : moves) {
      kind[m.src] = 1;
      kind[m.target] = -1;
      into[m.target].push_back(m);
    }
    for (auto &kv : into)
      std::sort(kv.second.begin(), kv.second.end(),
                [](const Move &a, const Move &b) { return a.src < b.src; });

    std::vector<HNode> next;
    next.reserve(blk.kids.size());
    for (std::size_t i = 0; i < blk.kids.size(); ++i) {
      if (kind[i] == 1)
        continue; /* source: moved into the target arm / before the if */
      HNode node = std::move(blk.kids[i]);
      if (kind[i] == -1) {
        std::vector<HNode> pre, then_ins, else_ins;
        for (const Move &m : into[i]) {
          HNode moved = std::move(blk.kids[m.src]);
          switch (m.place) {
          case SinkPlace::Preheader:
            pre.push_back(std::move(moved));
            break;
          case SinkPlace::Then:
            then_ins.push_back(std::move(moved));
            break;
          case SinkPlace::Else:
            else_ins.push_back(std::move(moved));
            break;
          }
        }
        for (HNode &st : pre)
          next.push_back(
              std::move(st)); /* both arms: one computation before the if */
        if (!then_ins.empty()) {
          HNode &then_blk = node.kids[1];
          std::vector<HNode> merged;
          merged.reserve(then_ins.size() + then_blk.kids.size());
          for (HNode &st : then_ins)
            merged.push_back(std::move(st));
          for (HNode &st : then_blk.kids)
            merged.push_back(std::move(st));
          then_blk.kids = std::move(merged);
        }
        if (!else_ins.empty()) {
          HNode &else_blk = node.kids[2];
          std::vector<HNode> merged;
          merged.reserve(else_ins.size() + else_blk.kids.size());
          for (HNode &st : else_ins)
            merged.push_back(std::move(st));
          for (HNode &st : else_blk.kids)
            merged.push_back(std::move(st));
          else_blk.kids = std::move(merged);
        }
      }
      next.push_back(std::move(node));
    }
    blk.kids = std::move(next);
    moved += static_cast<long>(
        moves.size()); /* positions changed: rebuild next round */
  }

  /* Sink this level first, then recurse so moved statements can sink deeper. */
  for (HNode &st : blk.kids)
    moved += sink_children(st, ctx, loads);
  return moved;
}

long sink_block_total(Hir &hir, const GuardSinkOptions &opt) {
  Ctx ctx;
  ctx.min_sink_ops = opt.min_sink_ops;
  ctx.cheap_skipped = opt.cheap_skipped;
  ctx.global_reads.assign(hir.globals.size(), 0);
  count_global_reads(hir.main.body, &ctx.global_reads);
  for (const HirFunc &f : hir.funcs)
    count_global_reads(f.body, &ctx.global_reads);
  for (const HirFunc &f : hir.funcs) {
    for (const HCapture &c : f.caps)
      ctx.captured.insert(c.name);
  }

  long total = 0;
  long loads_total = 0;
  for (HirFunc &f : hir.funcs) {
    bool wanted = false;
    for (const std::string &name : opt.funcs) {
      if (f.name == name) {
        wanted = true;
        break;
      }
    }
    if (!wanted)
      continue;
    /* Narrow the scope to the cycle loop body; falls back to the whole function. */
    HNode *root = &f.body;
    if (HNode *loop = find_cycle_loop(f.body, hir)) {
      root = &loop->kids[1];
      if (opt.loop_report != nullptr) {
        *opt.loop_report +=
            f.name + " loop=L" + std::to_string(loop->span.line) + ";";
      }
    }
    long loop_loads = 0;
    const long n = sink_block(*root, ctx, &loop_loads);
    total += n;
    loads_total += loop_loads;
    if (opt.report != nullptr && n != 0) {
      *opt.report += f.name + " sunk=" + std::to_string(n) + ";";
    }
  }
  if (opt.loads != nullptr)
    *opt.loads = loads_total;
  return total;
}

} // namespace

long sink_into_guards(Hir &hir, const GuardSinkOptions &opt) {
  if (opt.funcs.empty())
    return 0;
  return sink_block_total(hir, opt);
}

bool LazyCodeMotionPass::run(Hir &hir, diag::PassStats *stats) {
  /* The single read point of the switch: global config (ini `[opt] lcm` / env
   * TC_OPT_LCM / explicit set, by base/config precedence). The manager never reads
   * switches; callers needing another policy write config via `set_bool`. */
  const auto &cfg = tc::config::Config::instance();
  if (!cfg.get_bool("opt", "lcm"))
    return false;
  /* Second switch (currently only `lcmpost` uses it): missing key = off. It measured
   * slower on some circuits since sinking into a guard schedules the work after branch
   * resolution, lengthening the per-tick critical path. */
  if (extra_switch_ != nullptr && !cfg.get_bool("opt", extra_switch_))
    return false;
  long loads =
      0; /* sunk statements that read memory (load / index / MMIO read) */
  long cheap = 0; /* candidates dropped by the profit gate */
  GuardSinkOptions opt;
  opt.loads = &loads;
  opt.min_sink_ops = sink_cost::sink_min_ops();
  opt.cheap_skipped = &cheap;
  const long sunk = sink_into_guards(hir, opt);
  /* Report even when everything was gated out: `sunk=0, skipped_cheap>0` is the only
   * evidence the pass ran (same rule as StateVarPass reporting `slots=0`). */
  if (stats != nullptr && (sunk > 0 || cheap > 0)) {
    if (sunk > 0)
      stats->kv.emplace_back("sunk", std::to_string(sunk));
    /* Only emitted when a memory-reading candidate sank: the count says whether the sink
     * paid off, `loads=0` carries no information. */
    if (loads > 0)
      stats->kv.emplace_back("loads", std::to_string(loads));
    if (cheap > 0)
      stats->kv.emplace_back("skipped_cheap", std::to_string(cheap));
  }
  return sunk > 0;
}

} // namespace opt
} // namespace simplexc
