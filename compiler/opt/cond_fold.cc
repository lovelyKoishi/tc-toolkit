/* opt/cond_fold.cc - see cond_fold.hh. */
#include "cond_fold.hh"

#include "config.hh"
#include "cycle_loop.hh" /* find_cycle_loop / kOptFunc: shared scope with the cond passes */

#include "../sema/types.hh" /* types::same_type / types::TypeKind::Void */

#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

/* Returns the `Assign` if the arm is exactly one `lhs = rhs`. */
const HNode *single_assign(const HNode &arm) {
  if (arm.kind != HKind::Block || arm.kids.size() != 1)
    return nullptr;
  const HNode &st = arm.kids[0];
  if (st.kind != HKind::Assign || st.kids.size() != 2)
    return nullptr;
  return &st;
}

/* Both arms must carry a value of exactly the target type: after folding, e_cond
 * feeds the arm values straight into a phi (settle only adds casts already at the
 * arm top), so a mismatch is invalid IR. The expanded form is laxer because
 * s_Assign converts before storing; this guard just skips a few corner shapes. */
bool arms_typed_like(const HNode &ifn, const types::TypeRef &ty) {
  const HNode *t = single_assign(ifn.kids[1]);
  const HNode *e = single_assign(ifn.kids[2]);
  return t != nullptr && e != nullptr && types::same_type(t->kids[1].ty, ty) &&
         types::same_type(e->kids[1].ty, ty);
}

/* Both arms must write the same lhs (Local by name, Global by slot) to fold back. */
const HNode *same_lhs(const HNode &ifn) {
  if (ifn.kind != HKind::If || ifn.kids.size() != 3)
    return nullptr;
  const HNode *t = single_assign(ifn.kids[1]);
  const HNode *e = single_assign(ifn.kids[2]);
  if (t == nullptr || e == nullptr)
    return nullptr;
  const HNode &tl = t->kids[0];
  const HNode &el = e->kids[0];
  if (tl.kind != el.kind)
    return nullptr;
  if (tl.kind == HKind::Local && !tl.name.empty() && tl.name == el.name)
    return &tl;
  if (tl.kind == HKind::Global && tl.global_id >= 0 &&
      tl.global_id == el.global_id)
    return &tl;
  return nullptr;
}

/* Move the three parts of the if into `Cond(ty)`; the caller has checked the shape. */
HNode take_cond(HNode &ifn, const types::TypeRef &ty, diag::Span span) {
  HNode cond;
  cond.kind = HKind::Cond;
  cond.span = span;
  cond.ty = ty;
  cond.kids.push_back(std::move(ifn.kids[0]));
  /* each arm has exactly one Assign: kids[1] is the rhs */
  cond.kids.push_back(std::move(ifn.kids[1].kids[0].kids[1]));
  cond.kids.push_back(std::move(ifn.kids[2].kids[0].kids[1]));
  return cond;
}

/* Form A: `var x;` followed by `if c { x = a } else { x = b }` becomes
 * `var x = c ? a : b`. One assignment per arm is also the proof nothing sank in,
 * since a sunk arm would hold statements. */
bool fold_decl(HNode &decl, HNode &ifn) {
  if (decl.kind != HKind::VarDecl || decl.name.empty() || !decl.kids.empty())
    return false;
  if (decl.ty == nullptr || decl.ty->kind == types::TypeKind::Void)
    return false;
  const HNode *lhs = same_lhs(ifn);
  if (lhs == nullptr || lhs->kind != HKind::Local || lhs->name != decl.name)
    return false;
  if (!arms_typed_like(ifn, decl.ty))
    return false;
  HNode cond = take_cond(ifn, decl.ty, decl.span);
  decl.kids.push_back(std::move(cond));
  return true;
}

/* Form B: `if c { lv = a } else { lv = b }` becomes `lv = c ? a : b`; the lhs is
 * declared outside (expand_one emits only this if for `lv = c ? a : b`). */
bool fold_assign(HNode &ifn) {
  const HNode *lhs = same_lhs(ifn);
  if (lhs == nullptr || lhs->ty == nullptr ||
      lhs->ty->kind == types::TypeKind::Void)
    return false;
  if (!arms_typed_like(ifn, lhs->ty))
    return false;
  HNode assign;
  assign.kind = HKind::Assign;
  assign.span = ifn.span;
  assign.kids.push_back(
      *lhs); /* plain Local/Global lhs: copying keeps evaluation order */
  assign.kids.push_back(take_cond(ifn, lhs->ty, ifn.span));
  ifn = std::move(assign);
  return true;
}

/* Two folded forms, counted apart: `decl` (`var x;` plus if) can only come from
 * expansion, since sources never emit uninitialized declarations; `assign` (a lone
 * if) also matches hand-written if/else, so it is not proof of wasted expansion. */
struct FoldCount {
  long decl = 0;
  long assign = 0;
};

void fold_children(HNode &st, FoldCount *n);
void fold_block(HNode &blk, FoldCount *n);

/* Fold sub-blocks first: an outer arm becomes a single assignment only after
 * the inner blocks fold. */
void fold_block(HNode &blk, FoldCount *n) {
  if (blk.kind != HKind::Block)
    return;
  for (HNode &st : blk.kids)
    fold_children(st, n);

  std::vector<HNode> next;
  next.reserve(blk.kids.size());
  for (std::size_t i = 0; i < blk.kids.size();) {
    HNode &st = blk.kids[i];
    if (i + 1 < blk.kids.size() && fold_decl(st, blk.kids[i + 1])) {
      ++n->decl;
      next.push_back(
          std::move(st)); /* statement i becomes `var x = c ? a : b` */
      i += 2;             /* statement i+1 folded away */
      continue;
    }
    if (fold_assign(st))
      ++n->assign;
    next.push_back(std::move(st));
    ++i;
  }
  blk.kids = std::move(next);
}

/* Same sub-block shapes as cond_expand and LCM: If = [cond, then, (else)],
 * While = [cond, block], Switch = subject + ([value]?, Block)*. */
void fold_children(HNode &st, FoldCount *n) {
  switch (st.kind) {
  case HKind::Block:
    fold_block(st, n);
    return;
  case HKind::If:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        fold_block(st.kids[k], n);
    }
    return;
  case HKind::While:
    if (st.kids.size() >= 2 && st.kids[1].kind == HKind::Block)
      fold_block(st.kids[1], n);
    return;
  case HKind::Switch:
    for (std::size_t k = 1; k < st.kids.size(); ++k) {
      if (st.kids[k].kind == HKind::Block)
        fold_block(st.kids[k], n);
    }
    return;
  default:
    return;
  }
}

} // namespace

bool CondFoldPass::run(Hir &hir, diag::PassStats *stats) {
  /* Same switch as expansion: nothing to fold when expansion never ran. */
  if (!tc::config::Config::instance().get_bool("opt", "lcm"))
    return false;

  FoldCount n;
  for (HirFunc &f : hir.funcs) {
    if (f.name != kOptFunc)
      continue;
    HNode *root = &f.body;
    if (HNode *loop = find_cycle_loop(f.body, hir))
      root = &loop->kids[1];
    fold_block(*root, &n);
  }
  if (n.decl == 0 && n.assign == 0)
    return false;
  if (stats != nullptr) {
    if (n.decl > 0)
      stats->kv.emplace_back("folded", std::to_string(n.decl));
    if (n.assign > 0)
      stats->kv.emplace_back("folded_assign", std::to_string(n.assign));
  }
  return true;
}

} // namespace opt
} // namespace simplexc
