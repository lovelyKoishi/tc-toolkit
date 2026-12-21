/* codegen/passes/field_dispatch.hh - value specialization on a control bit-field.
 *
 * Called from `ir_pipeline` after `default<O2>`; once it fires the pipeline appends another
 * `function(sccp),default<O2>`, because the clones carry constant control bits that O2 folds.
 */
#pragma once

#include <cstddef>
#include <string>
#include <utility>

#include <llvm-c/Types.h>
#include <llvm/IR/PassManager.h>

#include "../../diag/pass_stats.hh"

namespace simplexc {
namespace codegen {

/* Handles exactly one target function: `mode_run` when it was not inlined, `tc_main` when the
 * hot loop was inlined into it. The pipeline picks the target (see `pass_manager.cc`). */
struct FieldDispatchPass : llvm::PassInfoMixin<FieldDispatchPass> {
  struct Report {
    /* Number of bit-field values enumerated (the `default` path excluded). */
    std::size_t cases = 0;

    /* Comparisons/selects inside the region controlled by that bit-field. */
    std::size_t controls = 0;

    /* Instructions copied: the hot-code growth, to be read with `kFieldBudget`. */
    std::size_t duplicated_instructions = 0;

    /* The tier that actually fired: field / clustered / single. */
    std::string mode;

    /* Diagnostics: field-mode candidates, including score<3 and hot-gate exclusions. */
    std::string candidates;
  };

  diag::PassStats *stats = nullptr;
  bool *fired = nullptr;
  std::string target = "tc_main";

  FieldDispatchPass(diag::PassStats *stats_out, bool *fired_out,
                    std::string target_out = "tc_main")
      : stats(stats_out), fired(fired_out), target(std::move(target_out)) {}

  llvm::PreservedAnalyses run(llvm::Function &F,
                              llvm::FunctionAnalysisManager &FAM);

  /* Module-level entry (selftest / offline tools); the product path goes through `run()`. */
  static bool run_on_module(LLVMModuleRef module, Report *report);
};

} // namespace codegen
} // namespace simplexc
