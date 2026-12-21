/* codegen/passes/ir_dump.hh - IR dump pass (diagnostic only, never modifies the module). */
#pragma once

#include <string>
#include <utility>

#include <llvm/IR/PassManager.h>

#include "pass_manager.hh"

namespace simplexc {
namespace codegen {

struct IrDumpPass : llvm::PassInfoMixin<IrDumpPass> {
  std::string suffix;
  CodegenContext ctx;
  diag::PassStats *stats = nullptr;

  IrDumpPass(std::string tag, const CodegenContext &context,
             diag::PassStats *stats_out)
      : suffix(tag.empty() ? std::string("before") : std::move(tag)),
        ctx(context), stats(stats_out) {}

  llvm::PreservedAnalyses run(llvm::Module &M,
                              llvm::ModuleAnalysisManager &MAM);
};

} // namespace codegen
} // namespace simplexc
