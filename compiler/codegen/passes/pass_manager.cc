/* codegen/passes/pass_manager.cc - see pass_manager.hh. */
#include "pass_manager.hh"

#include <string>
#include <utility>
#include <vector>

#include "config.hh"
#include "field_dispatch.hh"
#include "ir_dump.hh"

#include <llvm/IR/Instructions.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/PassManager.h>
#include <llvm/Passes/PassBuilder.h>
#include <llvm/Support/Error.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/Transforms/InstCombine/InstCombine.h>
#include <llvm/Transforms/Scalar/SCCP.h>
#include <llvm/Transforms/Scalar/SimplifyCFG.h>

namespace simplexc {
namespace codegen {
namespace {

void register_analyses(llvm::PassBuilder &pb, llvm::LoopAnalysisManager &lam,
                       llvm::FunctionAnalysisManager &fam,
                       llvm::CGSCCAnalysisManager &cgam,
                       llvm::ModuleAnalysisManager &mam) {
  pb.registerModuleAnalyses(mam);
  pb.registerCGSCCAnalyses(cgam);
  pb.registerFunctionAnalyses(fam);
  pb.registerLoopAnalyses(lam);
  pb.crossRegisterProxies(lam, fam, cgam, mam);
}

bool parse_into(llvm::PassBuilder &pb, llvm::ModulePassManager &mpm,
                llvm::StringRef text, std::string *err) {
  if (auto e = pb.parsePassPipeline(mpm, text)) {
    if (err != nullptr)
      *err = llvm::toString(std::move(e));
    return false;
  }
  return true;
}

diag::PassStats *new_run(std::vector<diag::PassRun> *runs, const char *name) {
  if (runs == nullptr)
    return nullptr;
  runs->push_back(diag::PassRun{std::string(name), {}});
  return &runs->back().stats;
}

/* field dispatch target: inlining does not always happen. If `mode_run` is still a separate
 * definition and `tc_main` still calls it, the hot loop is in `mode_run`; otherwise it was
 * inlined into `tc_main` (the call site is gone) and `tc_main` is the target. Programs without
 * `mode_run` (e.g. rv32im) fall back to `tc_main`. */
std::string field_dispatch_target(llvm::Module &M) {
  auto *mode_run = M.getFunction("mode_run");
  if (mode_run == nullptr || mode_run->isDeclaration())
    return "tc_main";
  auto *tc_main = M.getFunction("tc_main");
  if (tc_main == nullptr)
    return "mode_run";
  for (const auto &bb : *tc_main) {
    for (const auto &inst : bb) {
      const auto *call = llvm::dyn_cast<llvm::CallBase>(&inst);
      if (call != nullptr && call->getCalledFunction() == mode_run)
        return "mode_run";
    }
  }
  return "tc_main";
}

} // namespace

bool run_ir_pipeline(LLVMModuleRef module, LLVMTargetMachineRef tm,
                     const CodegenContext &ctx,
                     std::vector<diag::PassRun> *runs, std::string *err) {
  const auto &cfg = tc::config::Config::instance();
  const bool field_dispatch = cfg.get_bool("opt", "fdp");
  const bool ir_dump = ctx.dump && cfg.get_bool("opt", "ir_dump");
  if (!field_dispatch && !ir_dump)
    return true;

  if (runs != nullptr) {
    runs->clear();
    runs->reserve(4);
  }

  auto &M = *llvm::unwrap(module);

  llvm::LoopAnalysisManager lam;
  llvm::FunctionAnalysisManager fam;
  llvm::CGSCCAnalysisManager cgam;
  llvm::ModuleAnalysisManager mam;
  auto *target_machine = reinterpret_cast<llvm::TargetMachine *>(tm);
  llvm::PassBuilder pb(target_machine);
  register_analyses(pb, lam, fam, cgam, mam);

  if (ir_dump) {
    llvm::ModulePassManager dump;
    dump.addPass(IrDumpPass("before", ctx, new_run(runs, "ir_dump")));
    dump.run(M, mam);
  }

  if (!field_dispatch)
    return true;

  bool fired = false;
  const std::string target = field_dispatch_target(M);

  llvm::ModulePassManager first;
  {
    llvm::FunctionPassManager fpm;
    fpm.addPass(FieldDispatchPass(new_run(runs, "fdp"), &fired, target));
    first.addPass(llvm::createModuleToFunctionPassAdaptor(std::move(fpm)));
  }
  first.run(M, mam);
  if (!fired)
    return true;

  llvm::ModulePassManager simplify;
  {
    llvm::FunctionPassManager fpm;
    fpm.addPass(llvm::SimplifyCFGPass());
    fpm.addPass(llvm::InstCombinePass());
    fpm.addPass(llvm::SCCPPass());
    simplify.addPass(llvm::createModuleToFunctionPassAdaptor(std::move(fpm)));
  }
  simplify.run(M, mam);

  llvm::ModulePassManager tail;
  if (!parse_into(pb, tail, "default<O2>", err))
    return false;
  if (ir_dump)
    tail.addPass(IrDumpPass("post", ctx, new_run(runs, "ir_dump")));
  tail.run(M, mam);
  return true;
}

} // namespace codegen
} // namespace simplexc
