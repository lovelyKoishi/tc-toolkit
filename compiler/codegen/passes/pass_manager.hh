/* codegen/passes/pass_manager.hh - codegen-side IR pass scheduling.
 *
 * Isomorphic to `opt/pass_manager.hh`: passes only fill `diag::PassStats`, `pipeline.cc`
 * assembles the lines and logs them; this file only decides which passes run and how many
 * rounds.
 *
 * Precondition: the module has already run `default<O2>`. Field dispatch runs one round, after
 * which the tree is folded once and `default<O2>` runs again.
 */
#pragma once

#include <string>
#include <vector>

#include <llvm-c/TargetMachine.h>
#include <llvm-c/Types.h>

#include "../../diag/pass_stats.hh"

namespace simplexc {
namespace codegen {

struct CodegenContext {
  long long task_id = 0; /* same seq as the HIR dump */
  bool dump = false;     /* host allows writing diagnostic files */
  std::string dump_dir;  /* `tc::config::dump_dir()` */
};

bool run_ir_pipeline(LLVMModuleRef module, LLVMTargetMachineRef tm,
                     const CodegenContext &ctx,
                     std::vector<diag::PassRun> *runs, std::string *err);

} // namespace codegen
} // namespace simplexc
