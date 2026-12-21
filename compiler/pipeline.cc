/* pipeline.cc - platform-independent compile pipeline; contract in pipeline.hh. */
#include "pipeline.hh"

#include <cstdarg>
#include <cstdio>
#include <cstring>

#include "codegen/codegen.hh"
#include "codegen/module_build.hh"
#include "codegen/module_source.hh"
#include "config.hh" /* process config: single entry for opt.ini + env */
#include "diag/errors.hh"
#include "frontend/frontend.hh"
#include "opt/pass_manager.hh" /* HIR pass pipeline; pass list lives in the manager */
#include "paths.hh" /* tc::config::dump_dir (default <module dir>/compile) */
#include "sema/analyze.hh"
#include "shell/embedded_prefix.hh" /* kStdlibPrefix: embedded at build time */
#include "simplexc_core.hh"

namespace sx = simplexc;
namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sh = simplexc::shell;
namespace sm = simplexc::sema;
namespace ps = simplexc::opt;

namespace simplexc::pipeline {
namespace {

/* Event: number -> kv string; event/kv formatting is decided here only. */
void emit_count(CompileContext *ctx, const char *event, const char *prefix,
                long v) {
  char kv[64];
  std::snprintf(kv, sizeof kv, "%s=%ld", prefix, v);
  ctx->log(event, kv);
}

/* One k=v line per pass (e.g. `lcm sunk=146 loads=6`): hook.log is read grouped by
 * pass, so splitting across lines would interleave with other logs. Truncates on
 * overflow. Shared by HIR and codegen. */
void emit_runs(CompileContext &ctx, const std::vector<diag::PassRun> &runs) {
  for (const auto &run : runs) {
    /* field_dispatch candidate diagnostics can reach ~1 KB; other passes stay small. */
    char kvbuf[2048];
    std::size_t used = 0;
    kvbuf[0] = '\0';
    for (const auto &kv : run.stats.kv) {
      const int n = std::snprintf(kvbuf + used, sizeof kvbuf - used, "%s%s=%s",
                                  used == 0 ? "" : " ", kv.first.c_str(),
                                  kv.second.c_str());
      if (n <= 0 || static_cast<std::size_t>(n) >= sizeof kvbuf - used)
        break;
      used += static_cast<std::size_t>(n);
    }
    if (used > 0)
      ctx.log(run.name.c_str(), kvbuf);
  }
}

/* Failure path: always write kind and err together (caller contract). */
void fail(CompileContext *ctx, CompileKind kind, const char *fmt, ...)
    __attribute__((format(printf, 3, 4)));

void fail(CompileContext *ctx, CompileKind kind, const char *fmt, ...) {
  char buf[512];
  va_list ap;
  va_start(ap, fmt);
  std::vsnprintf(buf, sizeof buf, fmt, ap);
  va_end(ap);
  ctx->set_err("%s", buf);
  ctx->set_kind(kind);
}

} // namespace

std::optional<std::vector<uint8_t>> compile_source(std::string_view src,
                                                   CompileContext &ctx) {
  try {
    std::string text(src);

    /* Prefix is spliced before the user source: its `const` / `type` / `def` names are
       referenced later. Reported error lines are the spliced line numbers. The prefix is
       embedded at build time (no filesystem access) and must stay byte-identical to the
       game's built-in prefix (Windows ships a CRLF->LF normalized copy). */
    {
      const std::string embedded(
          reinterpret_cast<const char *>(sh::kStdlibPrefix),
          sh::kStdlibPrefixLen);
      text = lw::splice_prefix(embedded, std::move(text)).text;
    }

    sx::init_native_target();
    sx::Frontend fe(sx::SrcText{text});
    /* Declaration errors are not exceptions but still unsupported input; stop before
       lowering, which would only report a far more confusing error. */
    if (!fe.decl_errors.empty()) {
      fail(&ctx, CompileKind::Internal, "declaration error: %s",
           fe.decl_errors.front().c_str());
      return std::nullopt;
    }

    lw::OwnedModule owned = lw::build_module(fe, fe.src_path);
    /* Notes move into the context after lowering and before sema so later failures
       cannot drop them. */
    for (const std::string &n : owned.notes)
      ctx.append_warn(n);

    sm::ModuleSource ms = cg::module_source_of(owned.ast);
    sm::Hir hir = sm::analyze(ms);

    /* HIR passes run after `analyze`: building HIR and rewriting HIR are separate
       layers. The pass list and order live in the pass manager; each pass reads its own
       switch from global config (`[opt] lcm`, env `TC_OPT_LCM`, missing key = off). */
    ps::PassContext pctx;
    pctx.task_id = ctx.id();
    pctx.enable_dump = ctx.dump();
    if (pctx.enable_dump)
      pctx.dump_dir = tc::config::dump_dir();
    const ps::HirPassStats pstats = ps::PassManager().run(hir, pctx);
    emit_runs(ctx, pstats.runs);

    cg::CodegenOptions copts;
    /* Top-level scalar global mirroring (GSA), switch `[opt] gsa`. State slots are
       already handled by the HIR pass, so codegen leaves the state area alone. */
    copts.global_ssa = tc::config::Config::instance().get_bool("opt", "gsa");

    cg::Program prog(hir, copts);
    prog.build();
    /* Read the counter after `build()`: counts accumulate while emitting code. */
    if (const long gsa = prog.global_ssa_count(); gsa > 0)
      emit_count(&ctx, "gsa", "globals", gsa);

    cg::CodegenContext cgctx;
    cgctx.task_id = ctx.id();
    cgctx.dump = ctx.dump();
    cgctx.dump_dir = tc::config::dump_dir();
    std::vector<diag::PassRun> ir_runs;
    std::vector<uint8_t> module_obj = prog.emit_object(&cgctx, &ir_runs);
    if (module_obj.empty()) {
      fail(&ctx, CompileKind::Internal, "emit_object returned empty");
      return std::nullopt;
    }
    emit_runs(ctx, ir_runs);
    return module_obj;
  } catch (const lw::Unsupported &e) {
    fail(&ctx, CompileKind::UnsupportedConstruct,
         "unsupported construct line %d: %s", e.line(), e.what());
    return std::nullopt;
  } catch (const diag::CompileError &e) {
    /* Classify by responsibility: a fixable source error is UserError (the shell does
       not forward it); an unimplemented construct is UnsupportedConstruct; everything
       else, including internal inconsistencies, is InternalError. */
    switch (e.resp) {
    case diag::Responsibility::UserSource:
      fail(&ctx, CompileKind::UserError, "%s", e.what());
      break;
    case diag::Responsibility::Unimplemented:
      fail(&ctx, CompileKind::UnsupportedConstruct, "%s", e.what());
      break;
    case diag::Responsibility::OurBug:
      fail(&ctx, CompileKind::Internal, "%s", e.what());
      break;
    }
    return std::nullopt;
  } catch (const lw::CompileFail &e) {
    fail(&ctx, CompileKind::Internal, "compile failed: %s", e.what());
    return std::nullopt;
  } catch (const std::exception &e) {
    fail(&ctx, CompileKind::Internal, "internal error: %s", e.what());
    return std::nullopt;
  } catch (...) {
    /* The frontend throws non-std::exception values (`ParseError` / `LexError` /
       `ReadError` are plain structs); nothing may escape this boundary. */
    fail(&ctx, CompileKind::Internal, "internal error: unknown exception");
    return std::nullopt;
  }
}
} // namespace simplexc::pipeline

/* Out-of-line CompileContext members (declared in simplexc_core.hh). They live here
 * because their formatting rules (overwrite err, accumulate warn with '; ') belong
 * with compile_source. */
namespace simplexc {

void CompileContext::set_err(const char *fmt, ...) {
  char buf[512];
  va_list ap;
  va_start(ap, fmt);
  std::vsnprintf(buf, sizeof buf, fmt, ap);
  va_end(ap);
  err_ = buf;
}

void CompileContext::set_warn(std::string text) { warn_ = std::move(text); }

void CompileContext::append_warn(const std::string &note) {
  if (note.empty())
    return;
  if (!warn_.empty())
    warn_ += "; ";
  warn_ += note;
}

} // namespace simplexc