/* opt/pass_manager.hh - HIR pass framework and pass manager.
 *
 * sema builds the HIR, this directory rewrites it. Depends only on the sema base
 * (hir / builtins / types / hir_source), `diag/span.hh` and `base/config`: no
 * `sema/analyze.hh` or `sema/layout.hh`, and sema never includes this directory.
 * pipeline.cc wires the passes together.
 *
 * `HirPass::run` returns whether it changed anything; the manager holds no pass
 * switches, each pass reads global config itself. There is no dynamic registration
 * and no analysis manager: the list and its order are the compile contract.
 */
#pragma once

#include <string>
#include <utility>
#include <vector>

#include "../diag/pass_stats.hh"
#include "../sema/hir.hh"

namespace simplexc {
namespace opt {
using namespace sema;

/* Context of one pass run, filled by the caller (pipeline) from `CompileContext`:
 * `task_id` is the compile number (hook seq; 0 = none), `dump_dir` the diagnostic
 * output directory (empty = no dump), `enable_dump` whether the host allows file
 * writes (offline checks and self-tests always false). */
struct PassContext {
  long long task_id = 0;
  std::string dump_dir;
  bool enable_dump = false;
};

/* Framework base class. `run` rewrites in place; switches and stats belong to the
 * implementation (e.g. `LazyCodeMotionPass`). */
class HirPass {
public:
  virtual ~HirPass() = default;

  /* hook.log event column; the returned pointer must outlive the call (a literal,
   * not a member string). */
  virtual const char *name() const = 0;

  /* Rewrites `hir` in place; returns whether anything changed (covering both the
   * switch-off and no-change cases). On false two invariants must hold: `hir` is
   * byte-identical and `*stats` was never written. */
  virtual bool run(Hir &hir, diag::PassStats *stats) = 0;
};

struct HirPassStats {
  bool changed = false; /* whether any pass changed the tree */
  /* In run order (hook.log event order = pipeline list order); passes that were off
   * or changed nothing are left out. */
  std::vector<diag::PassRun> runs;
};

/* The pass manager of the product pipeline: the single source of the pass list and
 * its order, kept in `pass_manager.cc`, not at the call site. `run(hir)` walks the
 * fixed list once and aggregates the results. Pass instances are built per run, so
 * passes must be stateless and keep nothing across runs. */
class PassManager {
public:
  PassManager() = default;

  /* Walks the fixed list once. Switches are not the manager's business; the driver
   * loop forwards the two `HirPass::run` invariants. */
  HirPassStats
  run(Hir &hir); /* = `run(hir, {})`: no task id, so dumps are skipped */

  /* Run with a context: `ctx` is for diagnostic passes only (`DumpSourcePass`) and
   * changes no behaviour. */
  HirPassStats run(Hir &hir, const PassContext &ctx);
};

} // namespace opt
} // namespace simplexc
