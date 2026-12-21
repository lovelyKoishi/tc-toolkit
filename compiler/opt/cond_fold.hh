/* cond_fold.hh - fold back the `if/else` pairs that expanded but sank nothing.
 *
 * Counterpart of cond_expand: an expanded if whose arms each hold a single
 * assignment becomes a `Cond` again. It is an exact transform because codegen
 * lowers `Cond` to condbr with per-arm evaluation and a phi, the same shape as an
 * uninitialized `var x` plus one `x = e` per arm after mem2reg; position, evaluation
 * count and order all match, stores and loads in the arms included.
 * Switches on `[opt] lcm`; scope matches cond_expand and LCM (kOptFunc, cycle loop
 * body only when one is recognized).
 */
#pragma once

#include "../sema/hir.hh"
#include "pass_manager.hh" /* HirPass / diag::PassStats */

namespace simplexc {
namespace opt {
using namespace sema;

class CondFoldPass : public HirPass {
public:
  const char *name() const override { return "condfold"; }
  bool run(Hir &hir, diag::PassStats *stats) override;
};

} // namespace opt
} // namespace simplexc
