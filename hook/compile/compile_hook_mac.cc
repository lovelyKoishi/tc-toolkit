/* compile_hook_mac.cc - macOS forwarding layer: hijack `compile()`, hand the
 * compilation to our own compiler or `compile_real.dylib`, and record source and
 * product.
 *
 * The game dlopens `compile.dylib` at runtime and only dlsyms `compile`, so taking
 * that file name and renaming the official implementation to `compile_real.dylib`
 * is enough; no injection and no exe patch.
 *
 * Contract (arm64): x8 = hidden return buffer (40 bytes), x0 = source length,
 * x1 = source descriptor, x2 = flags. The descriptor is {len @0; ptr @8} with the
 * character data at ptr + 8. The returned 40 bytes are: +0 out {len, p},
 * +16 entry_off, +24 err {len, p}.
 */
#include <limits.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

#include <optional>
#include <string>
#include <string_view>

#include "build_status.hh" /* failure notice: one error window in the panel when a compile fails */
#include "config.hh" /* process-wide config (the single entry for ini + env) */
#include "game_result.hh" /* the 40-byte Result (shell and lazy bridge share one shape) */
#include "imgui_hook.hh" /* ImGui frame hook (mechanism layer, cross-platform) */
#include "lazy_bridge.hh" /* deferred compile: store the source and return a stub, real compile waits until before the run */
#include "log_view.hh" /* log ring buffer + drawing (business side, cross-platform) */
#include "mods_engine.hh" /* mod plugins: loading / dispatch table (mods) */
#include "paths.hh"     /* tc::config::dump_dir (default <dylib dir>/compile) */
#include "recompile.hh" /* panel button -> main-thread recompile (hook/imgui) */
#include "rewrite/pass_manager.hh" /* pre-compile .si source rewrite (the only dispatch entry) */
#include "source_gate.hh" /* pre-compile routing: only the sandbox goes to ours */
#include "support.hh" /* mechanism layer; tc::Log: the hook.log write entry */
#include "toolbox_view.hh" /* fixed toolbox panel in the bottom-right corner (business side, cross-platform) */

/* The compiler joins through the `backend.hh` vtable (ours = `hook/backend/simplexc_mac.cc`):
 * the shell builds a `simplexc::CompileContext` (with this seq and the log sink), calls
 * `run`, then reads `ctx.err()` / warnings. Optimizer events (`lcm` / `stv` / `gsa`) are
 * emitted by the compiler straight into the sink; the shell no longer relays them. */
#include "backend.hh" /* backend table: the shell picks ours / ref, it does not know the implementations */
#include "simplexc_core.hh" /* simplexc::CompileContext + compile() */

#define REAL_NAME "compile_real.dylib"
#define SEQ_SCAN_LIMIT (64 * 1024 * 1024)

/* The 40-byte Result shape lives in game_result.hh (shared by both platforms, the
 * shell and the lazy bridge, instead of being copied per site). `src_desc` is the
 * NimStringDesc* the game passes in: the data is at +8 (same origin as win's
 * `ptr + 8`; mac just does not pass an extra {len, ptr} layer). */
static tc_compile_fn g_real;
#ifndef TC_NO_CAPTURE
static char g_dump_dir[1024];
#endif
static const char g_err_no_real[] =
    "tc-compiler: failed to load compile_real.dylib (incomplete deploy)";
static pthread_once_t g_once = PTHREAD_ONCE_INIT;

/* Drain sink for mods log lines (drain runs per line on the render frame thread,
 * at the top of toolbox_view's draw):
 * - default (capture build): `support::log_line` adds the `HH:MM:SS-seq-` head and
 *   writes hook.log; the panel gets the same lines through the tap installed by
 *   support (`set_log_tap(tc_ig_log_tap)` -> `tc_log_push`), i.e. the very same outlet
 *   as fwd's own lines. seq comes from this bridge's own counter: the hook.log number
 *   carries no "globally monotonic" guarantee, lines are classified by the event token
 *   in the payload (mods lines are all `mod src=<name> ...`, which
 *   tools/lib/hook_log.py groups as event="mod").
 * - release build (TC_NO_CAPTURE): support was never given a log_dir and log_line is
 *   a no-op, so the panel is fed directly, equivalent to the old sink (a release build
 *   has no hook.log anyway). */
#ifdef TC_NO_CAPTURE
static void mods_log_to_hooklog(const char *line) { tc_log_push(line); }
#else
static long g_mod_log_seq = 0;
static void mods_log_to_hooklog(const char *line) {
  support::log_line(++g_mod_log_seq, line);
}
#endif

static void resolve_once(void) {
  /* Config is set up inside compile() (the first `Config::instance()` reads the
       ini, later calls hit memory), not eagerly here. Overlay install only needs the
       config ready by the first compile, and that first call does it. */
  void *handle = support::load_real(REAL_NAME);
  if (handle != NULL) {
    void *sym = support::module_symbol(handle, "compile");
    memcpy(
        &g_real, &sym,
        sizeof sym); /* function pointer <-> void* is not guaranteed by ISO C, but holds on Darwin */
  }

  /* Mod plugins: load and build the dispatch table. This is the mac counterpart
       of Windows' `NimMain`: mac has no NimMain, so this pthread_once is the "run once
       after load" point, and it is not the JIT thread. Logging: the engine's ring always
       enqueues, the drain outlet is `mods_log_to_hooklog` (support::log_line ->
       hook.log, panel via tap), so mods lines use the same outlet as fwd lines. */
  /* Install the outlet before loading: the lines emitted during load (address table, rejection reasons) reach the ring and are drained on the first frame. */
  tc_mods_set_log_sink(mods_log_to_hooklog);
  tc_mods_init(NULL);

  /* ImGui overlay (toolbox panel): installed unconditionally, so it is always on
     whenever this dylib is used (there is no `imgui_overlay` switch any more). Same
     shape as ensure_real on Windows: the first compile() means the game's main loop is
     already running, so game_engine and its ImGui context are in place. The timing uses
     pthread_once so it is installed once per load (install is idempotent, so this
     doubles as a guard).

     The mac hook is a GOT hook (imgui_hook_mac.cc): it rewrites the ImGui::EndFrame
     slot in game_engine's __DATA_CONST.__got (runtime address = runtime header + file
     VA) to tc_imgui_endframe_hook. Data source tap: this mac layer has no Windows'
     support::set_log_tap (the write sideband), so the mac shell's log_cfg/dce lines write
     hook.log and broadcast straight to the log_view ring via tc_ig_log_tap. Same function
     as win, different attach point (mac's forwarding layer is thin and has no
     support::log structure, and we do not force one in). The tap is installed inside
     tc_toolbox_install, same as win. */
  {
    static int tried = 0;
    if (!tried) {
      tried = 1;
      tc_toolbox_install();
    }
  }

#ifndef TC_NO_CAPTURE
  /* dump dir: `TC_HOOK_OUT_DIR` overrides it, otherwise `tc::config::dump_dir()`
       = `compile/` next to this dylib (i.e. `<game dir>/compile/` once deployed).
       Done before installing the panel: the panel's deferred-compile status window and
       the recompile log both need this directory. */
  const char *env = getenv("TC_HOOK_OUT_DIR");
  if (env != NULL && *env != '\0')
    tc::config::set_dump_dir(env);
  const std::string dump = tc::config::dump_dir();
  snprintf(g_dump_dir, sizeof g_dump_dir, "%s", dump.c_str());
  /* create it at load: IR can hit the disk before the first capture (`support::write_file` has not run yet). */
  support::ensure_dir(g_dump_dir);

  /* Drop leftover captures from the previous session at load, same policy as the
       Windows shell's support::purge_captures (numbering restarts at 1 each session, so
       leftovers would be overwritten and old and new files would mix with no way to tell
       them apart). Timing: directory ensured, before the first compile capture. */
  support::purge_captures(g_dump_dir);

  /* The hook.log directory and the panel broadcast go to the mechanism layer (same
       rule as support::init on Windows), so `tc::Log` and every pass no longer need to
       know the directory or push to the panel themselves. Without injection
       `support::log_line` is a silent no-op, which is what a release build does. */
  {
    support::Paths fp;
    fp.dump_dir = g_dump_dir;
    fp.log_dir = g_dump_dir;
    support::init(fp);
  }
  support::set_log_tap(tc_ig_log_tap);
#endif

  /* Panel button -> main-thread recompile (mac uses frame backtracking, see
       hook/imgui/recompile_mac.cc). If it cannot be installed (symbol or prologue
       mismatch) it falls back to "config only, effective at the next compile"; the game
       runs unchanged. */
#ifndef TC_NO_CAPTURE
  tc_recompile_set_log_dir(g_dump_dir);
#endif
  {
    static int recp_tried = 0;
    if (!recp_tried) {
      recp_tried = 1;
      tc_recompile_install();
    }
  }
}

/* Whole capture block: compiled out under `TC_NO_CAPTURE` (release build, CMake
 * `-DTC_CAPTURE=OFF`). Each compile would otherwise write the source (tens to hundreds
 * of KB) plus the product, hash both, and append a manifest row; all of that serves
 * verification and reverse engineering, not turning source into a product. */
#ifndef TC_NO_CAPTURE

/* hook.log gets exactly one `cfg ` line per compile: which switches this run used
   (compiler / lcm / stv / gsa / dce, on/off), for the panel and for later inspection.
   The format is byte-identical to Windows' support::log(seq, "cfg", kvc): line head
   `HH:MM:SS-seq-event`, event padded to 4 columns, one space before kv and single spaces
   between pairs, which the parser's _COMPACT_RE and _kv both accept. Which
   implementation actually ran and with what result is not here: manifest.tsv's `impl`
   column carries that on every call. This mac layer has no support::log mechanism, so it
   writes g_dump_dir/hook.log directly and broadcasts to the toolbox log window
   (tc_ig_log_tap drops it when no tap is registered). */
static void log_cfg(long seq) {
  const tc::config::Config &c = tc::config::Config::instance();
  auto on = [&c](const char *k) { return c.get_bool("opt", k) ? "on" : "off"; };
  char kvc[192];
  snprintf(kvc, sizeof kvc,
           "cfg  compiler=%s lcm=%s stv=%s gsa=%s dce=%s mods=%s gate=%s",
           c.compiler_on() ? "on" : "off", on("lcm"), on("gsa"), on("gsa"),
           on("dce"), c.get_bool("mods", "mods") ? "on" : "off",
           c.get_bool("core", "sandbox_only") ? "on" : "off");
  tc::Log(seq).write(kvc);
}

/* Side-line hook.log events (`dce` / `lcm` / `stv` / `gsa`): same line format as
   log_cfg (`HH:MM:SS-seq-event` with the event padded to 4 columns plus 1 space,
   identical to win's support::log(seq, event, kv)), also broadcast to the panel log
   window. The format has one implementation only; new events hook in here. */
static void log_event(long seq, const char *event, const char *kv) {
  char payload[320];
  snprintf(payload, sizeof payload, "%s %s", event, kv);
  tc::Log(seq).write(payload);
}

static void log_gate(long seq, const tc::source::BackendChoice &c) {
  if (!c.gate_active)
    return;
  char kv[64];
  snprintf(kv, sizeof kv, "use=%s reason=%s", c.use_ours ? "ours" : "ref",
           c.reason);
  log_event(seq, "gate", kv);
}

static void stamp(char *buf, size_t cap) {
  time_t now = time(NULL);
  struct tm tmv;
  localtime_r(&now, &tmv);
  strftime(buf, cap, "%Y-%m-%d %H:%M:%S", &tmv);
}

/* Columns are identical to Windows': `seq time flags src src_len src_sha256 out
 * out_len out_sha256 r0..r4 impl stdlib` (LF line endings here, CRLF on Windows; the
 * parser strips both). mac's former extra `session` column is gone with the memory
 * snapshot feature, so both sides have 16 columns.
 *   - `seq` must be zero-padded with %03ld: latest_hook_product() looks the manifest up
 *     by the `001` in the file name, so a plain `1` is not found, and a miss silently
 *     falls back to the default impl=on, misattributing a reference product. The error
 *     is never reported, it just gives the wrong attribution.
 *   - `flags` and `r0..r4` are hex, same shape as Windows (r0 = total buffer length,
 *     r1 = pointer, r2 = entry offset, r3/r4 = err len/ptr).
 *   - `impl` truthfully says `ref`: this shell only forwards, every product comes from
 *     the reference implementation. latest_hook_product() only accepts `ours`.
 *   - `stdlib` has no mac counterpart (the prefix comes with the reference
 *     implementation and is out of our control), so it gets `-`.
 *
 * If the file does not exist, write the header first: _read_manifest maps columns by
 * header, and without one the whole file reads as `{}` rather than "a few columns
 * short". */
#define MANIFEST_HEADER                                                        \
  "seq\ttime\tflags\tsrc\tsrc_len\tsrc_sha256"                                 \
  "\tout\tout_len\tout_sha256\tr0\tr1\tr2\tr3\tr4\timpl\tstdlib"
#define IMPL_OFF "off"
#define IMPL_ON "on"
#define IMPL_REF_GATE "ref_gate"
/* Who produced this compile(). With our own implementation this must truthfully be
 * `ours`, or downstream takes our product for a reference product
 * (`latest_hook_product` only accepts `ours`). */
static const char *g_impl = IMPL_OFF;
#define STDLIB_NA "-"

static void manifest_line(long seq, int32_t flags, const char *sname,
                          int64_t slen, const char *ssha, const char *oname,
                          int64_t olen, const char *osha, const void *out) {
  char when[32];
  stamp(when, sizeof when);

  if (support::file_missing(g_dump_dir, "manifest.tsv")) {
    support::append_line(g_dump_dir, "manifest.tsv", MANIFEST_HEADER);
  }

  uint64_t r[5] = {0, 0, 0, 0, 0};
  if (out != NULL)
    memcpy(r, out, sizeof r);

  char line[1024];
  snprintf(line, sizeof line,
           "%03ld\t%s\t0x%X\t%s\t%lld\t%s\t%s\t%lld\t%s"
           "\t0x%016llX\t0x%016llX\t0x%016llX\t0x%016llX\t0x%016llX\t%s\t%s",
           seq, when, (unsigned)flags, sname[0] ? sname : "-", (long long)slen,
           ssha, oname[0] ? oname : "-", (long long)olen, osha,
           (unsigned long long)r[0], (unsigned long long)r[1],
           (unsigned long long)r[2], (unsigned long long)r[3],
           (unsigned long long)r[4], g_impl, STDLIB_NA);
  support::append_line(g_dump_dir, "manifest.tsv", line);
}

/* `seq` is allocated by the caller: the IR file name and the capture files must share one number, so there is a single source for it. */
static void capture(long seq, int64_t src_len, const void *src_desc,
                    int32_t flags, const tc_result *r) {
  char sname[32] = {0}, oname[32] = {0}, ssha[65] = "-", osha[65] = "-";
  int64_t slen = 0, olen = 0;
  const bool si_dump =
      tc::config::Config::instance().get_bool("opt", "si_dump");

  if (si_dump && src_desc != NULL && src_len > 0 &&
      src_len < SEQ_SCAN_LIMIT) {
    snprintf(sname, sizeof sname, "hook_src_%03ld.si", seq);
    const char *text = (const char *)src_desc +
                       8; /* data is at descriptor + 8, see the file header */
    if (support::write_file(g_dump_dir, sname, text, (size_t)src_len) == 0) {
      slen = src_len;
      support::sha256_hex(text, (size_t)src_len, ssha);
    } else {
      sname[0] = '\0';
    }
  }

  if (si_dump && r->out.p != NULL && r->out.len > 0 &&
      r->out.len < SEQ_SCAN_LIMIT) {
    snprintf(oname, sizeof oname, "hook_out_%03ld.bin", seq);
    if (support::write_file(g_dump_dir, oname, r->out.p, (size_t)r->out.len) ==
        0) {
      olen = r->out.len;
      support::sha256_hex(r->out.p, (size_t)r->out.len, osha);
    } else {
      oname[0] = '\0';
    }
  }

  /* No cfg line here: win's rule is exactly one cfg line per compile (even when the
       capture fails or out is empty), written on compile()'s entry path. capture only
       does dump + manifest. */
  manifest_line(seq, flags, sname, slen, ssha, oname, olen, osha, r);
}

#else /* TC_NO_CAPTURE: release build. Same-name no-op so call sites need no branch. */

static void capture(long seq, int64_t src_len, const void *src_desc,
                    int32_t flags, const tc_result *r) {
  (void)seq;
  (void)src_len;
  (void)src_desc;
  (void)flags;
  (void)r;
}

#endif /* TC_NO_CAPTURE */

/* Our own compile core (shared by the immediate path and the lazy bridge).
 * `src_desc` is a NimStringDesc* (source text at +8). The lazy bridge fakes a block of
 * the same shape (8-byte header + text), so both paths share this one entry and there is
 * no second copy of the compile code.
 *
 * `seq` is allocated by the caller: the immediate mode uses this compile()'s number,
 * the lazy mode keeps the number of the compile() that stored the job (so
 * hook_src_NNN.si and hook_out_NNN.bin still pair up).
 *
 * Failure: no hand-off (there is no fallback tier). The error string goes into the
 * Result's err (the game reports COMPILER ERROR itself), tc_build_status_fail_detail()
 * makes the panel show one error window, and failed.log keeps a copy.
 */
static void ours_compile_run(tc_result *out, void *src_desc, int64_t src_len,
                             int32_t flags, long seq) {
  std::string_view src((const char *)src_desc + 8, (size_t)src_len);

  /* Pre-compile .si rewrite (the only entry): per-step and retake splitting, the three
       DCE passes and mods MMIO. Switches are checked inside each pass; this layer knows
       none of them. The original text is never written: PassManager returns a copy, so
       capture's hook_src, the manifest src sha and ref fallback all see the original
       (before the move mac captured a blanked version). Placed here rather than in
       compile() so the immediate and the deferred path (which really compiles only before
       the run) both run through it. */
  std::optional<std::string> pre =
      tc::rewrite::PassManager::instance().run(src, tc::Log(seq));
  if (pre)
    src = *pre;

  /* Our implementation. The core reads its switches from the config keys itself;
     optimizer events reach hook.log straight through the context's log callback, so the
     shell no longer does read stats -> build kv -> write line. */
  simplexc::CompileContext ctx;
  ctx.set_id(seq);
#ifndef TC_NO_CAPTURE
  /* The product shell lets passes dump diagnostics (`dump_dir`); a release build (TC_NO_CAPTURE) does not write. */
  ctx.set_dump(true);
#endif
#ifndef TC_NO_CAPTURE
  ctx.set_log([](const simplexc::CompileContext &c, const char *event,
                 const char *kv) { log_event((long)c.id(), event, kv); });
#endif
  backend_run br = {};
  /* Normalized contract: run reports success only, kind / err are folded into ctx;
     the raw triple is passed through untouched (the simplexc implementation ignores it and
     uses the prepared `src` view). */
  const bool ok = backend_simplexc_run(out, src_desc, flags, src, ctx, br);
  if (ok) {
    out->out.len = (int64_t)br.blob_len;
    out->out.p = (const char *)br.blob;
    out->entry_off = (int32_t)br.entry;
    return;
  }
  /* The Result outlives this call, so the diagnostic lands in a static buffer
     (`ctx.err()` dies with the call). An empty err (failures without the three axes, such
     as a missing ref library or a shape guard) falls back to the kind word. */
  static char g_err_detail[512];
  snprintf(g_err_detail, sizeof g_err_detail, "%s",
           ctx.err().empty() ? simplexc::kind_string(ctx.kind()).data()
                             : ctx.err().c_str());
  fprintf(stderr, "tc-compiler: ours compile failed: %s\n", g_err_detail);
  /* Explicit failure record. It has to be a separate file: with `compiler = ours` a
     * failure is fatal to the game (it crashes on the cleanup path that destroys the
     * compile thread) and stderr is invisible inside the game, so `out_len=0` in the
     * manifest alone is too easy to miss. */
#ifndef TC_NO_CAPTURE
  {
    char fline[320];
    snprintf(fline, sizeof fline, "%03ld len=%lld %s", seq, (long long)src_len,
             g_err_detail);
    support::append_line(g_dump_dir, "failed.log", fline);
  }
#endif
  /* No fallback: report honestly to the game and show one error window in the panel (the immediate path has no progress display, only this). */
  tc_build_status_fail_detail(g_err_detail);
  out->err.len = (int64_t)strlen(g_err_detail);
  out->err.p = g_err_detail;
}

/* Callback for the lazy bridge.
 *
 * Deferred compile is not controlled by the compiler switch: the switch only decides
 * when to compile, not who does. So the implementation is picked here from the current
 * `compiler_ours` setting: ours goes to our core (no fallback to ref), ref calls the
 * official implementation directly.
 *
 * Windows once recorded that compile_real.dll's Nim runtime dies after the thread that
 * used it exits, and a later compile from another thread crashed in rawDealloc; mac is
 * unverified. If it crashes here, add a resident ref worker thread as win did (do not go
 * back to ours-only, that would make lazy depend on the compiler switch again). The
 * `lazy stage=compile compiler=ref` log line identifies which tier crashed. */
/* Return shape follows `tc_lazy_compile_fn` from win (the bridge ignores it); always NULL here. */
static void *compile_lazy_cb(tc_result *out, char *src_mut, int64_t slen,
                             void *src_raw, int32_t flags, int32_t seq,
                             int src_wrote) {
  (void)
      src_wrote; /* mac's capture block runs in capture(), there is no "write first" step */
  const bool compiler_on = tc::config::Config::instance().compiler_on();
  const std::string_view gate_src(src_mut ? src_mut : "",
                                  src_mut ? (size_t)slen : 0);
  const tc::source::BackendChoice choice =
      tc::source::choose_backend(gate_src, compiler_on);
  tc::source::note_gate_decision(choice.gated);
  log_gate(seq, choice);
  g_impl =
      choice.gated ? IMPL_REF_GATE : (choice.use_ours ? IMPL_ON : IMPL_OFF);
  if (!choice.use_ours) {
    if (g_real != NULL)
      *out = g_real(slen, src_raw, flags);
    capture(seq, slen, src_raw, flags, out);
    return NULL;
  }
  ours_compile_run(out, src_raw, slen, flags, seq);
  capture(seq, slen, src_raw, flags, out);
  return NULL;
}

/* This is the name the game dlsyms (the only entry point in the repo). It must be
   extern "C": this file is .cc, so without it the symbol is mangled
   (`__Z7compilexPKvi`) while the game looks for the literal `compile`, and a name
   mismatch is a silent load failure (no error; the game falls back to a nonexistent
   implementation and every compile fails). */
extern "C" __attribute__((visibility("default"))) tc_result
compile(int64_t src_len, const void *src_desc, int32_t flags) {
  tc_result r;
  memset(&r, 0, sizeof r);

  pthread_once(&g_once, resolve_once);

  /* The `#DATA_*` scan and the DCE rewrite both run once inside ours_compile_run via PassManager. */
  if (g_real == NULL) {
    fprintf(stderr, "tc-compiler: %s\n", g_err_no_real);
    r.err.len = (int64_t)sizeof g_err_no_real - 1;
    r.err.p = g_err_no_real;
    return r;
  }

  /* All config goes through the process-wide singleton (config.hh): the first
       `Config::instance()` reads the ini, afterwards the panel buttons are the only
       runtime source. */
  const bool compiler_on = tc::config::Config::instance().compiler_on();
  const std::string_view gate_src =
      src_desc ? std::string_view((const char *)src_desc + 8, (size_t)src_len)
               : std::string_view();
  const tc::source::BackendChoice choice =
      tc::source::choose_backend(gate_src, compiler_on);
  tc::source::note_gate_decision(choice.gated);

#ifdef TC_NO_CAPTURE
  const long seq = 0;
#else
  g_impl =
      choice.gated ? IMPL_REF_GATE : (choice.use_ours ? IMPL_ON : IMPL_OFF);
  /* The number is allocated here: the IR file and the capture files must share one
       number, so there is a single source. IR is always off: the toolbox has no IR
       button and neither the offline path nor env has a forcing tier (simplexc_mac.cc's
       ir path only writes a file when a path is given explicitly, and nothing turns it on
       from config here). */
  const long seq = support::next_seq();

  /* Exactly one cfg switch snapshot per compile in hook.log (same as win's
       support::log(seq, "cfg", kvc)), written before the ours/ref branch so this run's
       config is recorded either way. impl attribution is not in the log; it lives in the
       manifest's impl column. */
  log_cfg(seq);
#endif

  /* Deferred compile (same rule as win): independent of the compiler switch, the lazy
     * switch only decides when to compile, and the bridge callback picks who compiles
     * from the current `compiler_ours` setting (ref calls the official implementation,
     * ours goes to our core without fallback). If the source has no protocol variables,
     * store returns 0 and we fall back to immediate compile (`lazy skip=no_protocol`):
     * the game is never handed a stub that cannot answer refresh, which would make it
     * exit after about 10 s. */
  if (tc::config::Config::instance().get_bool("core", "lazy") &&
      src_desc != NULL) {
#ifdef TC_NO_CAPTURE
    const char *log_dir = NULL;
#else
    const char *log_dir = g_dump_dir;
#endif
    /* src_wrote = 0: mac's capture (hook_src + manifest) happens once, in the real
           compile call, inside capture(); nothing is written ahead of time. */
    if (tc_lazy_store((const char *)src_desc + 8, src_len, flags, seq,
                      /*src_wrote=*/0, compile_lazy_cb, log_dir)) {
      tc_lazy_fill_stub(&r);
#ifndef TC_NO_CAPTURE
      {
        char kv[48];
        snprintf(kv, sizeof kv, "mode=stub compiler=%s",
                 compiler_on ? "on" : "off");
        log_event(seq, "lazy", kv);
      }
#endif
      return r;
    }
#ifndef TC_NO_CAPTURE
    log_event(seq, "lazy", "skip=no_protocol");
#endif
  }
  /* Lazy off / going to ref / no protocol: release the pending job (and reclaim the previous job's executable memory). */
  tc_lazy_discard();

  log_gate(seq, choice);
  if (choice.use_ours) {
    ours_compile_run(&r, (void *)src_desc, src_len, flags, seq);
    capture(seq, src_len, src_desc, flags, &r);
    return r;
  }

  r = g_real(src_len, src_desc, flags);
  capture(seq, src_len, src_desc, flags, &r);
  return r;
}
