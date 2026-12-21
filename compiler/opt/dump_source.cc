/* opt/dump_source.cc - see dump_source.hh. */
#include "dump_source.hh"

#include <filesystem>
#include <fstream>
#include <string>
#include <utility>

#include "../sema/hir_source.hh"
#include "config.hh"

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

/* `7` -> `007`, same width as the hook's `hook_src_%03ld.si`; longer ids pass through. */
std::string seq_text(long long id) {
  std::string s = std::to_string(id);
  while (s.size() < 3)
    s.insert(s.begin(), '0');
  return s;
}

} // namespace

DumpSourcePass::DumpSourcePass(std::string tag, PassContext ctx)
    : tag_(std::move(tag)), ctx_(std::move(ctx)) {}

bool DumpSourcePass::run(Hir &hir, diag::PassStats *stats) {
  if (stats == nullptr)
    return false;
  if (!ctx_.enable_dump || ctx_.task_id <= 0 || ctx_.dump_dir.empty() ||
      !tc::config::Config::instance().get_bool("opt", "si_dump"))
    return false;
  if (tag_.empty()) {
    stats->kv.emplace_back("error", "empty tag");
    return false;
  }

  const std::string name =
      "hook_src_" + seq_text(ctx_.task_id) + "." + tag_ + ".si";
  std::error_code ec;
  std::filesystem::create_directories(ctx_.dump_dir, ec);
  if (ec) {
    stats->kv.emplace_back("error", "mkdir");
    return false;
  }

  const std::string body = to_source(hir);
  std::ofstream out(std::filesystem::path(ctx_.dump_dir) / name,
                    std::ios::binary | std::ios::trunc);
  if (!out) {
    stats->kv.emplace_back("error", "open");
    stats->kv.emplace_back("file", name);
    return false;
  }
  out.write(body.data(), static_cast<std::streamsize>(body.size()));
  out.close();

  stats->kv.emplace_back("file", name);
  stats->kv.emplace_back("bytes", std::to_string(body.size()));
  if (!out) {
    stats->kv.emplace_back("error", "write");
  }
  return false; /* diagnostic pass: tree unchanged */
}

} // namespace opt
} // namespace simplexc
