/* opt/cond_store_or.cc - see cond_store_or.hh. */
#include "cond_store_or.hh"

#include <cstddef>
#include <string>
#include <utility>

#include "../sema/types.hh" /* same_type / TypeKind */

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

bool is_u1(const types::TypeRef &ty) {
  return ty != nullptr && ty->kind == types::TypeKind::Int && ty->bits == 1 &&
         !ty->is_bool;
}

bool is_zero_const(const HNode &n) {
  return n.kind == HKind::Const && n.const_id < 0 && n.ty != nullptr &&
         n.ty->kind == types::TypeKind::Int && n.const_bits == 0;
}

/* Find the U1 value walking down through Casts: the `U1(c)` of `S64(U1(c))`. */
const HNode *find_u1(const HNode &n) {
  if (is_u1(n.ty))
    return &n;
  if (n.kind == HKind::Cast && n.kids.size() == 1)
    return find_u1(n.kids[0]);
  return nullptr;
}

/* Structural equality uses the shared `is_same_node`; a local copy would drift, and
 * a wrong verdict here means calling two non-equivalent nodes equal. */

/* Pure value: no calls, loads, Member or Index; evaluating it twice gives the same
 * result. */
bool is_pure_value(const HNode &n) {
  switch (n.kind) {
  case HKind::Const:
  case HKind::Local:
  case HKind::Global:
  case HKind::Capture:
  case HKind::StrLit:
    return true;
  case HKind::Unary:
  case HKind::Cast:
    return n.kids.size() == 1 && is_pure_value(n.kids[0]);
  case HKind::Binary:
    for (const HNode &kid : n.kids) {
      if (!is_pure_value(kid))
        return false;
    }
    return true;
  default:
    return false;
  }
}

bool rewrite_if(HNode &n, long *count) {
  if (n.kind != HKind::If || n.kids.size() != 2)
    return false;
  const HNode &cond = n.kids[0];
  const HNode &body = n.kids[1];
  if (body.kind != HKind::Block || body.kids.size() != 1)
    return false;
  const HNode &as = body.kids[0];
  if (as.kind != HKind::Assign || as.kids.size() != 2)
    return false;
  const HNode &lhs = as.kids[0];
  const HNode &rhs = as.kids[1];
  if (lhs.kind != HKind::Local || !is_u1(lhs.ty) ||
      !types::same_type(rhs.ty, lhs.ty)) {
    return false;
  }

  if (cond.kind != HKind::Binary || cond.bin_op != HBinOp::Ne ||
      cond.kids.size() != 2) {
    return false;
  }
  const HNode *tested = nullptr;
  if (is_zero_const(cond.kids[0]))
    tested = &cond.kids[1];
  else if (is_zero_const(cond.kids[1]))
    tested = &cond.kids[0];
  if (tested == nullptr)
    return false;

  const HNode *truth = find_u1(*tested);
  if (truth == nullptr || !is_same_node(*truth, rhs) || !is_pure_value(*truth))
    return false;

  /* v = v | x */
  const diag::Span span = as.span;
  HNode target = lhs;
  HNode read = lhs;
  HNode value = rhs;

  HNode bit;
  bit.kind = HKind::Binary;
  bit.span = span;
  bit.ty = lhs.ty;
  bit.bin_op = HBinOp::BitOr;
  bit.kids.push_back(std::move(read));
  bit.kids.push_back(std::move(value));

  HNode assign;
  assign.kind = HKind::Assign;
  assign.span = span;
  assign.kids.push_back(std::move(target));
  assign.kids.push_back(std::move(bit));

  n = std::move(assign);
  ++*count;
  return true;
}

bool walk(HNode &n, long *count) {
  bool changed = false;
  for (HNode &kid : n.kids)
    changed |= walk(kid, count);
  if (rewrite_if(n, count))
    changed = true;
  return changed;
}

} // namespace

bool CondStoreOrPass::run(Hir &hir, diag::PassStats *stats) {
  long count = 0;
  bool changed = walk(hir.main.body, &count);
  for (HirFunc &fn : hir.funcs)
    changed |= walk(fn.body, &count);
  for (HirConst &c : hir.consts) {
    if (c.value.ty != nullptr)
      changed |= walk(c.value, &count);
  }

  if (count > 0 && stats != nullptr)
    stats->kv.emplace_back("or_store", std::to_string(count));
  return changed;
}

} // namespace opt
} // namespace simplexc
