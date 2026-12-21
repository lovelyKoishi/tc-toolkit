/* codegen/passes/ir_dump.cc - see ir_dump.hh. */
#include "ir_dump.hh"

#include <atomic>
#include <filesystem>
#include <fstream>
#include <string>
#include <utility>

#include <llvm/IR/Module.h>
#include <llvm/Support/raw_ostream.h>

namespace simplexc {
namespace codegen {
namespace {

std::atomic<long long> g_seq{0};

std::string seq_text(long long id) {
  std::string s = std::to_string(id);
  while (s.size() < 3)
    s.insert(s.begin(), '0');
  return s;
}

void put(diag::PassStats *stats, const char *key, const std::string &value) {
  if (stats != nullptr)
    stats->kv.emplace_back(key, value);
}

} // namespace

llvm::PreservedAnalyses IrDumpPass::run(llvm::Module &M,
                                        llvm::ModuleAnalysisManager &) {
  if (ctx.dump_dir.empty()) {
    put(stats, "error", "no dump dir");
    return llvm::PreservedAnalyses::all();
  }

  std::error_code ec;
  std::filesystem::create_directories(ctx.dump_dir, ec);
  if (ec) {
    put(stats, "error", "mkdir");
    return llvm::PreservedAnalyses::all();
  }

  const long long id = ctx.task_id > 0 ? ctx.task_id : ++g_seq;
  const std::string name = "hook_ir_" + seq_text(id) + "." + suffix + ".ll";
  std::string text;
  llvm::raw_string_ostream os(text);
  M.print(os, nullptr);
  os.flush();

  std::ofstream out(std::filesystem::path(ctx.dump_dir) / name,
                    std::ios::binary | std::ios::trunc);
  if (!out) {
    put(stats, "error", "open");
    put(stats, "file", name);
    return llvm::PreservedAnalyses::all();
  }
  out.write(text.data(), static_cast<std::streamsize>(text.size()));
  out.close();
  put(stats, "file", name);
  put(stats, "bytes", std::to_string(text.size()));
  return llvm::PreservedAnalyses::all();
}

} // namespace codegen
} // namespace simplexc
