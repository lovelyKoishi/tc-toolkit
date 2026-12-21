/* opt/cond_merge.cc - see cond_merge.hh. */
#include "cond_merge.hh"

#include "config.hh"
#include "cycle_loop.hh" /* find_cycle_loop / kOptFunc */

#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

/* The condition must be a register expression: constants, locals, string literals
 * and their arithmetic combinations only.
 *
 * It is evaluated twice before merging and once after, so any source that changes
 * per read would differ: ModsMmioRead (a read stub may clear flags), plain loads,
 * and address reads through Index/Member. Globals are excluded too because one
 * store in an arm changes them while the write check matches by name and cannot
 * see aliasing; Capture likewise, since a callee may write the shared env. */
bool cond_is_stable(const HNode &n) {
  switch (n.kind) {
  case HKind::Const:
  case HKind::StrLit:
  case HKind::Local:
    return true;
  case HKind::Unary:
  case HKind::Cast:
    return n.kids.size() == 1 && cond_is_stable(n.kids[0]);
  case HKind::Binary:
    for (const HNode &k : n.kids) {
      if (!cond_is_stable(k))
        return false;
    }
    return true;
  default:
    return false;
  }
}

/* Local names read by the condition; an lhs position is not a read, and a
 * compound assignment reads through its rhs. */
void collect_read_locals(const HNode &n, std::unordered_set<std::string> *out) {
  switch (n.kind) {
  case HKind::Local:
    out->insert(n.name);
    return;
  case HKind::Assign:
    if (n.kids.size() >= 2) {
      const HNode &lhs = n.kids[0];
      if (lhs.kind != HKind::Local && lhs.kind != HKind::Global)
        collect_read_locals(lhs, out);
      for (std::size_t k = 1; k < n.kids.size(); ++k)
        collect_read_locals(n.kids[k], out);
    }
    return;
  case HKind::VarDecl:
    if (!n.kids.empty())
      collect_read_locals(n.kids[0], out);
    return;
  default:
    for (const HNode &k : n.kids)
      collect_read_locals(k, out);
    return;
  }
}

/* Local names an arm writes: `Assign(Local, ...)` and `VarDecl`, nested blocks
 * included. A same-name `VarDecl` shadows and writes a different variable, but
 * treating it as a possible outer write is the safe side. */
void collect_writes(const HNode &n, std::unordered_set<std::string> *out) {
  switch (n.kind) {
  case HKind::VarDecl:
    if (!n.name.empty())
      out->insert(n.name);
    break;
  case HKind::Assign:
    if (!n.kids.empty() && n.kids[0].kind == HKind::Local)
      out->insert(n.kids[0].name);
    break;
  default:
    break;
  }
  for (const HNode &k : n.kids)
    collect_writes(k, out);
}

/* Whether two adjacent ifs can merge (the five conditions above). */
bool can_merge(const HNode &a, const HNode &b) {
  if (a.kind != HKind::If || b.kind != HKind::If)
    return false;
  if (a.kids.size() != 2 || b.kids.size() != 2)
    return false; /* else-less shapes only; folding an else needs its own rules */
  if (a.kids[1].kind != HKind::Block || b.kids[1].kind != HKind::Block)
    return false;
  if (!is_same_node(a.kids[0], b.kids[0]))
    return false;
  if (!cond_is_stable(a.kids[0]))
    return false;

  std::unordered_set<std::string> reads;
  collect_read_locals(a.kids[0], &reads);
  if (reads.empty())
    return true; /* condition reads no local: nothing A writes can affect it */
  std::unordered_set<std::string> writes;
  collect_writes(a.kids[1], &writes);
  for (const std::string &name : reads) {
    if (writes.count(name) != 0)
      return false; /* A writes what the condition reads: the two evaluations may differ */
  }
  return true;
}

void merge_children(HNode &st, long *merged);
void merge_block(HNode &blk, long *merged);

/* Merge sub-blocks first, then scan this level merging each if with its successor. */
void merge_block(HNode &blk, long *merged) {
  if (blk.kind != HKind::Block)
    return;
  for (HNode &st : blk.kids)
    merge_children(st, merged);

  std::vector<HNode> next;
  next.reserve(blk.kids.size());
  for (HNode &st : blk.kids) {
    /* Compare against the last emitted statement: runs of three or more chain. */
    if (!next.empty() && can_merge(next.back(), st)) {
      std::vector<HNode> &into = next.back().kids[1].kids;
      into.reserve(into.size() + st.kids[1].kids.size());
      for (HNode &s : st.kids[1].kids)
        into.push_back(
            std::move(s)); /* order: A's statements first, B's appended after */
      ++*merged;
      continue;
    }
    next.push_back(std::move(st));
  }
  blk.kids = std::move(next);
}

/* Same sub-block shapes as cond_expand, cond_fold and LCM. */
void merge_children(HNode &st, long *merged) {
  switch (st.kind) {
  case HKind::Block:
    merge_block(st, merged);
    return;
  case HKind::If:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        merge_block(st.kids[k], merged);
    }
    return;
  case HKind::While:
    if (st.kids.size() >= 2 && st.kids[1].kind == HKind::Block)
      merge_block(st.kids[1], merged);
    return;
  case HKind::Switch:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        merge_block(st.kids[k], merged);
    }
    return;
  default:
    return;
  }
}

} // namespace

bool CondMergePass::run(Hir &hir, diag::PassStats *stats) {
  /* Same switch as expand/sink/fold: keeps `lcm=0` as the old-behaviour control. */
  if (!tc::config::Config::instance().get_bool("opt", "lcm"))
    return false;

  long merged = 0;
  for (HirFunc &f : hir.funcs) {
    if (f.name != kOptFunc)
      continue;
    HNode *root = &f.body;
    if (HNode *loop = find_cycle_loop(f.body, hir))
      root = &loop->kids[1];
    merge_block(*root, &merged);
  }
  if (merged == 0)
    return false;
  if (stats != nullptr)
    stats->kv.emplace_back("merged", std::to_string(merged));
  return true;
}

} // namespace opt
} // namespace simplexc
