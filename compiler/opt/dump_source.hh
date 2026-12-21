/* opt/dump_source.hh - diagnostic pass: write the current HIR out as si-like source.
 *
 * Output file `hook_src_NNN.<tag>.si` (task id zero-padded to 3) shares the stem of
 * the hook's own `hook_src_NNN.si` and uses `.tag` to tell stages apart; content is
 * `sema::to_source(hir)`. The only pass here that writes files: it never touches the
 * tree and a failure does not affect compilation. Silently skipped when
 * `task_id <= 0`, `dump_dir` is empty, `enable_dump=false` or `[opt] si_dump`
 * is off. The tag must be non-empty, else the name degenerates to `hook_src_NNN..si`.
 */
#pragma once

#include <string>

#include "pass_manager.hh"

namespace simplexc {
namespace opt {
using namespace sema;

class DumpSourcePass : public HirPass {
public:
  DumpSourcePass(std::string tag, PassContext ctx);

  /* hook.log event column: all instances share the name; the stage is in `file=`. */
  const char *name() const override { return "dump_src"; }

  /* Always false (tree unchanged); the result goes to `stats->kv` so the manager logs it. */
  bool run(Hir &hir, diag::PassStats *stats) override;

private:
  std::string tag_;
  PassContext ctx_;
};

} // namespace opt
} // namespace simplexc
