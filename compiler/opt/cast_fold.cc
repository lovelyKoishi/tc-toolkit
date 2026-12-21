/* opt/cast_fold.cc - see cast_fold.hh. */
#include "cast_fold.hh"

#include <string>
#include <utility>

#include "../sema/types.hh"

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

/* Post-order: fold duplicate casts in the children first, then this node.
 *
 * Only the outer duplicate is dropped: when the kid is a Cast to the same type its
 * mask is identical bit for bit. The innermost cast always stays, so even when the
 * kid's producer does not normalize (Div/Rem, extern returns) there is still
 * exactly one mask. */
bool fold_node(HNode &n, long *count) {
  bool changed = false;
  for (HNode &kid : n.kids)
    changed |= fold_node(kid, count);

  while (n.kind == HKind::Cast && n.kids.size() == 1 &&
         n.kids[0].kind == HKind::Cast &&
         types::same_type(n.kids[0].ty, n.ty)) {
    HNode inner = std::move(n.kids[0]);
    n = std::move(inner);
    ++*count;
    changed = true;
  }
  return changed;
}

} // namespace

bool CastFoldPass::run(Hir &hir, diag::PassStats *stats) {
  long count = 0;
  bool changed = fold_node(hir.main.body, &count);
  for (HirFunc &fn : hir.funcs)
    changed |= fold_node(fn.body, &count);
  /* Non-integer constant values may carry casts too. */
  for (HirConst &c : hir.consts) {
    if (c.value.ty != nullptr)
      changed |= fold_node(c.value, &count);
  }

  if (count > 0 && stats != nullptr)
    stats->kv.emplace_back("folded", std::to_string(count));
  return changed;
}

} // namespace opt
} // namespace simplexc
