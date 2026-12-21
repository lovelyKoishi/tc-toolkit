/* compile_hook_win.cc - forwards the three exports of compile.dll and records the
 * inputs and product of compile().
 *
 * The game loads `compile.dll` by name. This DLL takes that name and the official
 * implementation is renamed to `compile_real.dll`.
 *
 * Directory split:
 *   `hook/support/` - mechanism: module lookup, original symbols, call numbering,
 *                     capture files, logging, hashing, cleanup.
 *   this file       - shell: the compile service, backend choice, exports, DllMain.
 *   `hook/backend/` - implementations: `simplexc.cc` / `reference.cc`.
 *
 * Capture files (written to dump_dir):
 *   hook_src_NNN.si / hook_out_NNN.bin - source and product of one compile(), sharing
 *                                        one number
 *   manifest.tsv                       - one structured row per compile()
 *   hook.log                           - events and config snapshots
 *
 * Numbering starts at 1; at load the old `.si` / `.bin` / `.tsv` files and `hook.log`
 * in the capture directory are purged.
 *
 * `[core] compiler` is a bool: on = our implementation, off = the official one
 * (default). A failure writes an `error` event and a manifest row and returns a
 * well-formed Result; no exception ever reaches the game.
 */
/* clang-format off */
#include <process.h> /* _beginthreadex: the resident ref worker thread needs the CRT (logging / files) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>
/* clang-format on */

#include "backend.hh" /* compiler backend interface: compile() only knows this table, not the implementations */
#include "build_status.hh" /* failure notice: one error window in the panel when a compile fails */
#include "game_result.hh" /* 40-byte Result shape: both platforms, the shell and the lazy bridge share it */
#include "paths.hh"       /* tc::config::dump_dir (default <dll dir>\compile) */
#include "simplexc_core.hh"
#include "support.hh" /* mechanism layer (hook/support/ static lib; namespace tc::support) */

namespace support = tc::support; /* short form for `support::` in this file */
#include <optional>
#include <string>
#include <string_view>

#include "config.hh" /* process-wide config (the single entry for ini + env) */
#include "imgui_hook.hh" /* ImGui frame inline hook (mechanism layer: hook/imgui) */
#include "lazy_bridge.hh" /* deferred compile: store the source and return a stub, real compile waits until before the run */
#include "log_view.hh" /* log ring buffer + drawing (business layer: hook/imgui) */
#include "mods_engine.hh" /* mod plugins: loading / dispatch table (mods) */
#include "recompile.hh" /* panel button -> main-thread recompile (hook/imgui, Windows implementation) */
#include "rewrite/pass_manager.hh" /* pre-compile .si source rewrite (the only dispatch entry) */
#include "source_gate.hh" /* pre-compile routing: only the sandbox goes to ours */
#include "toolbox_view.hh" /* fixed toolbox panel in the bottom-right corner (business layer: hook/imgui) */

/* Path source: derived only from this DLL's directory (`tc::config::dump_dir()`).
 * `toolkit_root` (an ini key plus the `TC_TOOLKIT_ROOT` macro) is gone: moving the repo or
 * the deployment no longer needs a config change.
 *
 * `DUMP_DIR` / `HOOK_LOG_DIR` exist only to isolate the offline test shell: the offline
 * harness (tools/compiler/hook_offline.py) points them at work/tmp/hook_offline/ so live
 * data is never touched, because the forwarding layer purges dump_dir at load and a test
 * build sharing the real path would wipe the game's captures and work/hook/hook.log. */
/* Capture switch: `-DTC_CAPTURE=OFF` (CMake option) defines `TC_NO_CAPTURE`; all capture
   and logging below is compiled to `if (0)` and the DLL records nothing. Same macro names
   as the macOS side. */
#ifdef TC_NO_CAPTURE
#define CAPTURE_ON 0
#else
#define CAPTURE_ON 1
#endif

/* directory separator (used to live in `forward_win.h` as `SEP 92`; the shell keeps its own after the mechanism layer moved to C++) */
constexpr char SEP = '\\';

/* The dump dir comes from `base/config`: default `<dll dir>\compile`
 * (`tc::config::dump_dir()`). The offline harness overrides it with `-DDUMP_DIR=`, which
 * only affects the test build of this shell, never the product default. */

/* hook.log directory: follows the dump dir by default.
 *
 * Why a separate macro: the offline harness (tools/compiler/hook_offline.py) reads the log
 * from a case's opt/ directory and needs -D to point there; a release build passes no -D at
 * all, so it takes the default. */
#ifndef HOOK_LOG_DIR
#define HOOK_LOG_DIR_DEFAULTED 1
#else
#define HOOK_LOG_DIR_DEFAULTED 0
#endif

/* All pre-compile src rewriting lives in hook/compile/rewrite/ (Pass + PassManager):
   per-step / retake splitting (insert_mode_step), the three DCE passes and mods MMIO are
   each a Pass, and each checks the Config singleton at its own run entry. The shell only
   calls `PassManager::instance().run()`. */
/* The shell injects exactly one thing into the mechanism layer, a `support::Paths` (see
 * hook_paths_init): shell-level paths like `proj` / `stdlib` mean nothing inside the game
 * process (stdlib always uses the copy embedded at build time). */

/* Parse once, then read-only: hand the paths to the mechanism layer (`support::init`
 * deep-copies them, so the strings belong to the mechanism layer afterwards). Defaults come
 * from `tc::config::dump_dir()`; this file no longer assembles module paths. */
static void hook_paths_init(void) {
  /* Offline harness isolation: only the test shell overrides it, the product passes no -D. */
#ifdef DUMP_DIR
  tc::config::set_dump_dir(DUMP_DIR);
#endif
  const std::string dump = tc::config::dump_dir();
  const char *log = dump.c_str();
#if !HOOK_LOG_DIR_DEFAULTED
  log = HOOK_LOG_DIR;
#endif
  support::Paths fp;
  fp.dump_dir = dump;
  fp.log_dir = log;
  support::init(fp);
}

typedef void *(*compile_fn)(void *out, void *src, int flags);
typedef void (*void_fn)(void);

static HMODULE g_real = NULL;
static compile_fn g_compile = NULL;

/* Append `s` to `buf` with explicit truncation and no overrun; returns the new used
 * length. Why not `sprintf` / `strcat`: what goes in are names from the user's source, whose
 * length we do not control, and `strcat` also needs a hand-computed `strlen`, which is the
 * easiest thing to get wrong. Takes a `std::string_view` so vocabulary strings
 * (`kind_string()`) need no `.data()` NUL convention; literals convert implicitly. */
static size_t append_str(char *buf, size_t cap, size_t used,
                         std::string_view s) {
  while (!s.empty() && used + 1 < cap) {
    buf[used++] = s.front();
    s.remove_prefix(1);
  }
  buf[used] = 0;
  return used;
}

/* Failure Result for `ours` mode (and the class deliberately not handed off in fallback
 * mode): out[3] must be non-zero, otherwise the game takes the success path and raises an
 * index error in jit on len<=0. The game assembles the shape itself, so returning NULL is
 * fine here (out[3] is what decides the path).
 *
 * Content = `ours: ` + kind string + ` @ ` + the three-axis diagnostic (if any): the
 * fallback-rate report classifies by prefix, and the diagnostic is for humans (the game is a
 * GUI process, our stderr is invisible, this is the only way out). kind and detail both come
 * from the caller and ctx (normalized contract: failure channel = ctx, a single vocabulary
 * exit, kind_string); this function keeps no second copy. */
static void ours_fail_result(tc_result *out, long long seq,
                             std::string_view kind, const char *detail) {
  char why[768];
  size_t n = append_str(why, sizeof why, 0, "ours: ");
  n = append_str(why, sizeof why, n, kind);
  if (detail && detail[0]) {
    n = append_str(why, sizeof why, n, " @ ");
    n = append_str(why, sizeof why, n, detail);
  }
  unsigned long long *desc = (unsigned long long *)malloc(n + 9);
  if (!desc)
    return;
  desc[0] = ((unsigned long long)n) |
            (1ULL << 62); /* bit 62 -> the game does not free it */
  memcpy((char *)desc + 8, why, n + 1);
  out->out = {0, NULL};
  out->entry_off = 0;
  out->reserved = 0;
  out->err.len = (long long)n;
  out->err.p = (const char *)desc + 8;
  (void)seq;
}

static void ensure_real(void) {
  static int fail_logged = 0;
  /* Deferred loading: never LoadLibrary inside DllMain (the loader lock would deadlock).
       The module lookup (derived from our own path) lives in `support::real_symbol` and is
       shared by both forwarding shells. */
  if (g_real)
    return;
  void *sym = support::real_symbol(REAL_DLL, "compile");
  DWORD err =
      GetLastError(); /* fetching the module handle overwrites it, so save it first */
  /* The module was loaded above; looking it up by base name returns the same one (NULL
       if loading failed, so the next call retries). NimMain / NimDestroyGlobals resolve
       symbols from it. */
  g_real = GetModuleHandleA(REAL_DLL);
  g_compile = (compile_fn)sym;
  /* A failed load must leave a line: `compile()` just returns NULL when `!g_compile`,
       writing nothing into out, and the game reads out[3]==0 as success, so without a log
       "our deployment is broken" is recorded as "nothing happened". Include the Win32 error
       code (126 file not found / 193 wrong bitness / 127 no compile export); log it once,
       since NimMain / NimDestroyGlobals also reach this function and would otherwise add a
       line per call. */
  if (CAPTURE_ON && !g_compile && !fail_logged) {
    char kv[160];
    fail_logged = 1;
    snprintf(kv, sizeof kv, "stage=ensure_real kind=%s detail=%s err=%lu",
             simplexc::kind_string(simplexc::CompileKind::Internal).data(),
             REAL_DLL, (unsigned long)err);
    support::log(0, "err", kv);
  }

  /* ImGui overlay (toolbox panel): installed unconditionally, so it is always on
       whenever this DLL is used (there is no `imgui_overlay` switch any more). Installed
       once; install is idempotent and the static flag keeps a failure from spamming the log
       (install's failure reasons go to imgui_state.log / OutputDebugString, not hook.log: the
       log is the panel's data source, and spam would flush the panel).
       Timing: the first ensure_real is the first compile() / NimMain, when the game's main
       loop is already running (otherwise it would not be compiling) and game_engine.dll with
       its ImGui context is in place. The toolbox holds the log window, the compiler switch
       and the ours optimizer switches; all state lives in the config singleton, so this shell
       parses no ini of its own.

       The offline harness shell (`-DTC_HOOK_OFFLINE`, the isolated build under
       work/tmp/hook_offline) does not install it: that subprocess runs compiles to judge
       semantics, has no game ImGui context, and installing would only fail and spam the log. */
#ifndef TC_HOOK_OFFLINE
  {
    static int tried = 0;
    if (!tried) {
      tried = 1;
      tc_toolbox_install();
      /* Panel button "recompile now": the hook on render_component_snapshots captures
               board/snapshot on the main stack, and the button dispatches
               preorder_from_frontend at the end of the frame. Failure is not fatal (the
               button falls back to config only); the reason goes to hook.log. */
      tc_recompile_install();
      if (CAPTURE_ON)
        support::log(
            0, "ovly",
            "overlay=toolbox"); /* event name is at most 4 letters (overlay install) */
    }
  }
#endif
}

/* Append one manifest.tsv row: tie together the four things of one compile() - flags
 * (the value the game passes, never recorded before), the fingerprints of source and
 * product, and all 5 fields of the Result.
 *
 * Columns (tab separated, header on the first row):
 *   seq time flags src src_len src_sha256 out out_len out_sha256 r0 r1 r2 r3 r4
 * r0..r4 are the Result's qword[0..4] (40 bytes): r0 = total buffer length, r1 = buffer
 * pointer, r2 = entry offset; r3/r4 have never been read back, they are recorded only to see
 * whether the compiler initializes them - offline measurements show they are written as 0
 * (the caller pre-fills its buffer with a 0xCC sentinel and reads back 0, so it is not
 * leftover data).
 *
 * Called on the product path: once the product is settled and before it goes back to the
 * game (the post-compile post-processor is gone, so no rewriter touches r2 any more).
 * Any failure is silently skipped, the same style as support::dump / support::log. */
static void manifest_line(LONG seq, int flags, const char *src_name,
                          long long src_len, const char *src_sha,
                          const char *out_name, long long out_len,
                          const char *out_sha, const void *out,
                          const char *impl) {
  if (!out)
    return; /* no out buffer, nothing to record */
  const std::string dump_dir = support::paths().dump_dir;
  const char *dir = dump_dir.c_str();
  CreateDirectoryA(dir, NULL);
  char path[MAX_PATH];
  sprintf(path, "%s%cmanifest.tsv", dir, SEP);
  int fresh = GetFileAttributesA(path) == INVALID_FILE_ATTRIBUTES;
  HANDLE h = CreateFileA(path, FILE_APPEND_DATA, FILE_SHARE_READ, NULL,
                         OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
  if (h == INVALID_HANDLE_VALUE)
    return;
  SYSTEMTIME st;
  GetLocalTime(&st);
  const long long *r = (const long long *)out;
  char line[512];
  int n = 0;
  if (fresh)
    n += sprintf(
        line + n,
        "seq\ttime\tflags\tsrc\tsrc_len\tsrc_sha256"
        "\tout\tout_len\tout_sha256\tr0\tr1\tr2\tr3\tr4\timpl\tstdlib\r\n");
  n += sprintf(
      line + n,
      "%03ld\t%04d-%02d-%02d %02d:%02d:%02d\t0x%X\t%s\t%lld\t%s\t%s\t%lld\t%s"
      "\t0x%016llX\t0x%016llX\t0x%016llX\t0x%016llX\t0x%016llX\t%s\t%s\r\n",
      seq, st.wYear, st.wMonth, st.wDay, st.wHour, st.wMinute, st.wSecond,
      (unsigned)flags, src_name, src_len, src_sha, out_name, out_len, out_sha,
      (unsigned long long)r[0], (unsigned long long)r[1],
      (unsigned long long)r[2], (unsigned long long)r[3],
      (unsigned long long)r[4], impl ? impl : "-", "on");
  DWORD w = 0;
  WriteFile(h, line, (DWORD)n, &w, NULL);
  CloseHandle(h);
}

/* Note: pre-compile src rewriting (insert_mode_step + the three DCE passes + mods MMIO)
   lives in hook/compile/rewrite/ and is dispatched by PassManager; each Pass checks the
   Config singleton itself. */

BOOL WINAPI DllMain(HINSTANCE hinst, DWORD reason, LPVOID reserved) {
  (void)hinst;
  (void)reserved;
  if (reason == DLL_PROCESS_ATTACH) {
    /* Resolve the paths first: the purge below depends on them (derived from this dll's
           directory, computed once at load, and every later compile() uses the same values). */
    hook_paths_init();
    if (CAPTURE_ON) {
      support::purge_captures(support::paths().dump_dir.c_str());
    }
  }
  return TRUE;
}

/* Config ready point: the first `Config::instance()` reads the ini (not in DllMain, the
 * loader lock forbids file IO). The product shell reads it once; the offline harness shell
 * (`TC_HOOK_OFFLINE`) reloads every pass, because rewriting the ini inside one process to
 * switch modes is the test channel between harness and shell. */
static void ensure_cfg(void) {
  tc::config::Config &c = tc::config::Config::instance();
#ifdef TC_HOOK_OFFLINE
  c.reload();
#endif
  (void)c;
}

/* Run one compile. Both entries share it:
 *   - immediate mode: compile() calls it right away;
 *   - deferred mode: handed to lazy_bridge as a callback, which calls it on the JIT thread
 *     when the game runs the product.
 *
 * `src_mut` is the writable source (DCE blanks it in place); `src_raw` is the original
 * NimStr the ref backend needs (the pointer the game passed in immediate mode, a fake block
 * of the same shape from lazy_bridge in deferred mode). `src_wrote` says the caller already
 * wrote the source to hook_src_<seq>.si (the manifest's src column).
 *
 * Returns the value the game should get for this call (ref forwards it untouched, ours is
 * always NULL). Success is judged from `out`'s shape (out_len/out_ptr), the same rule the
 * game uses.
 *
 * `mode_override`: NULL = use the compiler setting from the config (immediate path);
 * non-NULL = the caller pins the implementation for this job (the lazy bridge). Pinning also
 * means no fallback: `"on"` failing reports on_failed, `"off"` failing reports off, never a
 * silent switch between the two implementations.
 *
 * The lazy bridge has two paths:
 *   - `"ours"`: the pure C++ core has no thread-local runtime, so it compiles right on the
 *     JIT thread;
 *   - `"ref"`: cannot run on the JIT thread, see the note at `ref_worker_submit`; that
 *     submits the job to the resident ref worker, which calls this function with `"ref"`.
 */
static void log_gate(LONG seq, const tc::source::BackendChoice &c) {
  if (!CAPTURE_ON || !c.gate_active)
    return;
  char kv[64];
  snprintf(kv, sizeof kv, "use=%s reason=%s", c.use_ours ? "ours" : "ref",
           c.reason);
  support::log(seq, "gate", kv);
}

static void *compile_now(void *out, char *src_mut, long long slen,
                         void *src_raw, int flags, LONG seq, int src_wrote,
                         const char *mode_override, int top_level = 1,
                         int gate_ref_override = 0) {
  const char *sp =
      src_mut; /* the original source text: rewriting never writes this copy */
  int s_wrote = src_wrote;

  /* Does this job use our compiler: the lazy bridge pins the implementation ("on" /
       "off", and pinning means no fallback; a failure in the bridge goes to lazy_fail by the
       bridge itself instead of switching implementations); the immediate path follows the
       current compiler setting, read per compile so a panel switch takes effect at once.
       With `sandbox_only` on there is an extra source gate: levels with a test shell are
       forced to ref. This is the one place that picks the implementation: `reference` (the
       original implementation) and ours are two functions in backend.hh.
       `mode=` is what was configured, `impl=` is what actually ran, two separate axes:
     - off             -> impl=off
     - gate rejected   -> impl=ref_gate
     - on succeeded    -> impl=on
     - on failed       -> impl=on_failed (no fallback: a failure is a failure)
       `impl` only goes into the manifest's `impl` column (hook.log's `cfg` line omits it).
     - Hard failures inside ours used to have a VEH fuse (`stage=on_fault`), retired: the
       compile is pure computation and the conformance suite plus corpus never hit a real
       exception; crash forensics moved to the dump mechanism.
     - The vtable (`compiler_backend`) is retired too: with one `run` left, the two functions
       are called directly and the choice above is unchanged (still switchable at runtime). */
  const bool compiler_on = mode_override
                               ? lstrcmpA(mode_override, "on") == 0
                               : tc::config::Config::instance().compiler_on();
  const std::string_view gate_src(sp ? sp : "", sp ? (size_t)slen : 0);
  const tc::source::BackendChoice choice =
      tc::source::choose_backend(gate_src, compiler_on);
  const bool use_ours = choice.use_ours;
  /* The lazy path's ref worker calls this with "off"; for a gate-rejected job the
     caller passes gate_ref_override so the manifest records ref_gate, not off. */
  const bool gate_ref =
      choice.gated || (gate_ref_override != 0 && !compiler_on);
  if (top_level) {
    tc::source::note_gate_decision(gate_ref);
    log_gate(seq, choice);
  }

  /* Pre-compile .si rewrite (the only entry, see hook/compile/rewrite/): per-step and
       retake splitting, the three DCE passes and the mods MMIO rewrite. Switches are checked
       inside each pass; this layer knows none of them. The original text is never written:
       PassManager returns a copy, so ref / fallback, the capture sha and the manifest all see
       the original (before the move, ref fallback got blanked source, a known hazard). The
       ref path does not use the rewritten text (ref compiles the original), so the copy is
       dropped. */
  char hsrc_sha[65] = "-";
  int hsrc_sha_ready = 0;
  if (CAPTURE_ON && s_wrote) {
    support::sha256_hex(sp, (size_t)slen, hsrc_sha);
    hsrc_sha_ready = 1;
  }
  /* GCC 15 wrongly warns -Wmaybe-uninitialized on optional<string> returns and inlines
       data()/size() into the warning chain either way. A has flag plus moving into a local
       string anchors the member access on a definite local and silences the warning; the
       result is point-for-point equivalent to `pre ? ... : sp/slen` (run returns nullopt when
       the source is empty, so has_pre and an empty source cannot be confused). */
  std::string pre_text;
  bool has_pre = false;
  if (use_ours) {
    std::optional<std::string> pre = tc::rewrite::PassManager::instance().run(
        std::string_view(sp, (size_t)slen), tc::Log(seq));
    if (pre) {
      pre_text = std::move(*pre);
      has_pre = true;
    }
  }
  const char *src_text = has_pre ? pre_text.data() : sp;
  const long long src_len = has_pre ? (long long)pre_text.size() : slen;

  /* Optimization switches are read from config by the implementation itself (no longer
     passed as parameters): STV is merged into GSA, and both the HIR passes and codegen read
     `[opt] gsa`. */
  const char *impl = NULL;
  bool failed =
      false; /* success of this job; kind/err are folded into ctx (normalized contract) */
  const char *detail =
      NULL; /* static copy of ctx.err(), same lifetime as the manifest / log (see below) */
  int ours_ok = 0, ours_attempted = 0;
  backend_run br;
  memset(&br, 0, sizeof br);
  void *ret = NULL;

  /* This job's compile context: id = this seq; the log sink writes compiler events
     straight into hook.log. Failure kind and diagnostic both come from the implementation;
     the shell reads them at the end instead of asking the backend. */
  simplexc::CompileContext ctx;
  ctx.set_id(seq);
#ifndef TC_HOOK_OFFLINE
  /* The product shell lets passes dump diagnostics (`dump_dir`); the offline harness does not, its case workspace should hold captures only. */
  ctx.set_dump(CAPTURE_ON != 0);
#endif
#ifndef TC_NO_CAPTURE
  ctx.set_log([](const simplexc::CompileContext &c, const char *event,
                 const char *kv) { support::log((LONG)c.id(), event, kv); });
#endif

  if (!out && use_ours) {
    /* No out buffer (nowhere to write the product): skip the backend and record an
           internal error. The ref path called through even with out == NULL; that behaviour is
           left as it was. */
    ctx.set_err("no out buffer for compile result");
    ctx.set_kind(simplexc::CompileKind::Internal);
    failed = true;
  } else {
    /* Pick the implementation (one line, just the function pointer pair since the
           vtable is gone); the source is (src_text, src_len), the rewritten copy (the original
           when nothing changed). simplexc uses that copy; reference only takes the game's
           original argument (the same memory, always the original text). */
    const std::string_view backend_src(src_text ? src_text : "",
                                       (size_t)src_len);
    const bool ok = (use_ours ? backend_simplexc_run : backend_reference_run)(
        out, src_raw, flags, backend_src, ctx, br);
    failed = !ok;
    ret =
        br.ret; /* ref mode: the original implementation's return value goes back to the game untouched */
    /* The diagnostic lives in the context (this job's, not static); `detail` must outlive
       the manifest / log write, so it is copied into a static buffer, same as the Result's
       lifetime. */
    if (failed) {
      static char g_kind_detail[512];
      snprintf(g_kind_detail, sizeof g_kind_detail, "%s", ctx.err().c_str());
      detail = g_kind_detail;
    }
    ours_attempted = br.attempted;
    ours_ok = use_ours && ok;
  }

  /* ours succeeded: the product bookkeeping (br) lands in the game Result here (shape =
     tc_result from game_result.hh). The backend no longer writes out directly (aligned with
     win after mac had done it that way); in ref mode the original implementation writes out
     and the shell does not touch it. The failure Result is built by ours_fail_result below. */
  if (out && ours_ok) {
    tc_result *res = (tc_result *)out;
    res->out.len = br.blob_len;
    res->out.p = (const char *)br.blob;
    res->entry_off = (int32_t)br.entry;
    res->reserved = 0;
    res->err.len = 0;
    res->err.p = NULL;
  }

  if (gate_ref) {
    impl = "ref_gate";
  } else if (!compiler_on) {
    impl = "off";
  } else if (ours_ok) {
    impl = "on";
  } else {
    impl = "on_failed"; /* no fallback: a failure is a failure */
  }

  /* Non-fatal compile-time observations (parser notes, "unreachable def skipped") go to
     hook.log as a `warn` line: the game is a GUI process and our stderr is invisible, so this
     line is the only record of what was skipped. The event is `warn` (not `error`) because
     the fallback-rate report counts `error` lines; `detail=` has the same shape as an `error`
     line, and consumers ignore event names they do not know. */
  if (CAPTURE_ON && ours_attempted) {
    const char *warns = ctx.warn().c_str();
    if (warns && warns[0]) {
      char kvw
          [260]; /* the room left in `support::log`'s 320-byte line buffer after the fixed prefix; snprintf truncates the rest */
      snprintf(kvw, sizeof kvw, "detail=%s", warns);
      support::log(seq, "warn", kvw);
    }
  }

  /* Per-optimization results (the panel's LCM / STV / GSA). DCE runs in the shell:
     `dce store=... halt=... switch=... or=...`.
       LCM and STV (both HIR passes, compiler/opt/) run inside our core; the events have the
       same shape as dce:
         lcm  sunk=N [loads=M]     - statements sunk into guards; M = those reading memory
                                     (loads only appears when the value is > 0)
         stv  slots=N writes=M     - state slots promoted / stores written back at loop exits
       Written only when ours succeeded and there is something to report: 0 means "not run /
       no opportunity", the same rule as DCE's "write only when `store>0 || halt>0`". */
  /* The `lcm` / `stv` / `gsa` lines are emitted by the compiler straight through the
     context's log callback (`("lcm", "sunk=3")`); the shell's sink only writes them down and
     keeps no second assembly path. */

  /* Record failures first. Why here and not at each return point: older versions returned
     directly on an ours failure, so the manifest write inside the `if (out)` block below was
     never reached, and a manifest-based fallback rate would miss every ours failure.
     kind comes from `ctx.kind()` (`simplexc::kind_string()` is the single exit for the frozen
     vocabulary; the vocabulary keeps `on_fault` so old hook.log lines stay readable); stage is
     always `on`. */
  if (CAPTURE_ON && failed) {
    const std::string_view kind = simplexc::kind_string(ctx.kind());
    /* `detail=` is the on-disk English form of the three-axis diagnostic (e.g. a
           `sema/UserError` with its source position): stderr is only visible on a dev machine,
           the game runs on someone else's, and "which position, which stage" is all in this
           string. The 200-byte buffer is what is left of `support::log`'s 320-byte line after
           the fixed prefix; truncating here keeps it from blowing that buffer. */
    char kve[200];
    size_t used = append_str(kve, sizeof kve, 0, "stage=on kind=");
    /* kv pairs are space separated (tabs do not expand in the panel); `detail=` may
           contain spaces, and the parser splits on "whitespace + next key=", so that is
           fine. */
    used = append_str(kve, sizeof kve, used, kind);
    if (detail && detail[0]) {
      used = append_str(kve, sizeof kve, used, " detail=");
      used = append_str(kve, sizeof kve, used, detail);
    }
    support::log(seq, "err", kve);
  }

  /* Outcome: an ours failure gives the game a well-formed failure Result and shows one
       error window in the panel; the immediate path has no progress display, only this moment.
       The ref mode call already ran above, there is no second leg. */
  if (use_ours && !ours_ok) {
    const std::string_view kind = simplexc::kind_string(ctx.kind());
    char fb[400];
    snprintf(fb, sizeof fb, "%.*s%s%s", (int)kind.size(), kind.data(),
             (detail != NULL && detail[0] != 0) ? "：" : "",
             detail != NULL ? detail : "");
    tc_build_status_fail_detail(fb);
    if (out)
      ours_fail_result((tc_result *)out, seq, kind, detail);
    ret = NULL;
  }

  long long olen = 0;
  void *optr = NULL;
  /* Read the product bookkeeping back from out unchanged (ours just wrote it, ref had the
       original implementation write it): the same tc_result layout and the same rule the game
       uses to decide "is there a product". The product is exactly what the backend delivered:
       no post-compile post-processor runs any more (`rewrite=` is gone with it). */
  if (out) {
    const tc_result *res = (const tc_result *)out;
    olen = (long long)res->out.len;
    optr = (void *)res->out.p;
  }

  /* hook.log gets exactly one `cfg` line per compile: which switches this run used
       (compiler / lcm / stv / gsa / dce / mods / gate, on/off), for the panel and for later
       inspection. `lcm` is the panel's LCM optimization (conditional sinking,
       sema/hir_lcm.*); the `stv` column follows `gsa` (STV is merged into GSA) and only keeps
       the column name for log format stability. Which implementation ran and with what result
       is not here: manifest.tsv's `impl` column carries that on every call and the tooling
       reads it from there. kv pairs are space separated (tabs do not expand in the panel;
       spaces keep it one readable line) and the parser splits on "whitespace + next `key=`"
       (libs/hook_log.parse_line). */
  if (CAPTURE_ON) {
    char kvc[160];
    snprintf(
        kvc, sizeof kvc,
        "compiler=%s lcm=%s stv=%s gsa=%s dce=%s mods=%s gate=%s",
        tc::config::Config::instance().compiler_on() ? "on" : "off",
        tc::config::Config::instance().get_bool("opt", "lcm") ? "on" : "off",
        /* The next two `gsa` values are the `stv` column and the `gsa` column: stv follows
            gsa (STV is merged into GSA), the same value is not a typo. */
        tc::config::Config::instance().get_bool("opt", "gsa") ? "on" : "off",
        tc::config::Config::instance().get_bool("opt", "gsa") ? "on" : "off",
        tc::config::Config::instance().get_bool("opt", "dce") ? "on" : "off",
        tc::config::Config::instance().get_bool("mods", "mods") ? "on" : "off",
        tc::config::Config::instance().get_bool("core", "sandbox_only")
            ? "on"
            : "off");
    support::log(seq, "cfg", kvc);
  }

  if (out) {
    int o_wrote = 0;
    if (optr) {
      if (CAPTURE_ON &&
          tc::config::Config::instance().get_bool("opt", "si_dump"))
        o_wrote = support::dump("out", ".bin", optr, olen, seq);
    }
    if (CAPTURE_ON) {
      char ssha[65] = "-", osha[65] = "-", sname[32] = "-", oname[32] = "-";
      if (s_wrote) {
        sprintf(sname, "hook_src_%03ld.si", seq);
        /* use the sha taken before rewriting: DCE blanks in place, so sp has changed while
                   the hook_src file holds the pre-rewrite original (dumped earlier). */
        if (hsrc_sha_ready)
          lstrcpynA(ssha, hsrc_sha, (int)sizeof ssha);
        else
          support::sha256_hex(sp, (size_t)slen, ssha);
      }
      if (o_wrote) {
        sprintf(oname, "hook_out_%03ld.bin", seq);
        support::sha256_hex(optr, (size_t)olen, osha);
      }
      manifest_line(seq, flags, sname, slen, ssha, oname, olen, osha, out,
                    impl);
    }
  }
  return ret;
}

/* Deferred ref: a resident worker thread.
 *
 * Why ref cannot be called on the JIT thread the way mac does it: `compile_real.dll` is a
 * Nim implementation and its runtime has a "thread ends" problem - once a thread that used
 * it exits, a later `compile()` on a different thread dereferences a stale heap page header
 * in `rawDealloc__system_u6962` (WER: compile_real.dll + 0xe438, write to 0x18).
 * Measurements (work/tmp probes): the first compile on one thread works, and after that
 * thread exits a compile on a new thread always crashes; the source content is irrelevant
 * (even an empty source crashes). The game creates a new JIT thread each run and destroys it
 * via `joinThreads`, so "deferred + ref" on the JIT thread would work once and crash on the
 * second run.
 *
 * The game's own ref compile is fine because it runs on a resident `build_worker` thread
 * (the exe's `compile_thread_start` runs once). The countermeasure is the same shape: one
 * process-wide ref worker thread that never exits, and every deferred ref job is handed to
 * it. ours is pure C++ with no thread-local runtime, so it still compiles on the JIT thread.
 *
 * Submit contract: the JIT thread fills the parameters into `g_rw`, calls `SetEvent(start)`,
 * then waits on `done`; the worker calls `compile_now(..., "ref")` on the same out and calls
 * `SetEvent(done)`. lazy_bridge holds its own lock during a compile, so there is one job at a
 * time and no queue is needed. The worker only dies with the process.
 */
typedef struct {
  HANDLE start;
  HANDLE done;
  HANDLE thread;
  int failed; /* 1 = event/thread not created, always take the failure branch */
  /* one job's parameters: written by the JIT thread, read by the worker; Set/Wait on the events provide the ordering */
  void *out;
  char *src_mut;
  long long slen;
  void *src_raw;
  int flags;
  LONG seq;
  int src_wrote;
  int gate_ref;
  void *ret;
} ref_worker;

static ref_worker g_rw;
static INIT_ONCE g_rw_once = INIT_ONCE_STATIC_INIT;

static unsigned __stdcall ref_worker_main(void *param) {
  ref_worker *w = (ref_worker *)param;
  for (;;) {
    WaitForSingleObject(w->start, INFINITE);
    w->ret =
        compile_now(w->out, w->src_mut, w->slen, w->src_raw, w->flags, w->seq,
                    w->src_wrote, "off", /*top_level=*/0, w->gate_ref);
    SetEvent(w->done);
  }
  return 0;
}

static BOOL CALLBACK ref_worker_init_once(PINIT_ONCE once, PVOID param,
                                          PVOID *ctx) {
  (void)once;
  (void)param;
  (void)ctx;
  g_rw.failed = 1;
  g_rw.start = CreateEventA(NULL, FALSE, FALSE, NULL); /* auto-reset */
  g_rw.done = CreateEventA(NULL, FALSE, FALSE, NULL);
  if (!g_rw.start || !g_rw.done)
    return TRUE;
  /* Same stack budget as the game's compile thread (2 MB reserve): ref's recursion
       depth is sized for that. _beginthreadex instead of CreateThread because the worker
       calls snprintf/fopen (logging, manifest) and the CRT must initialize its per-thread
       state. */
  g_rw.thread =
      (HANDLE)_beginthreadex(NULL, 0x1FF000, ref_worker_main, &g_rw, 0, NULL);
  if (g_rw.thread)
    g_rw.failed = 0;
  return TRUE;
}

/* Submit one ref compile to the resident worker and wait for out to be written.
 * If the thread cannot start, return a well-formed failure Result (out[3] non-zero) so the
 * bridge takes lazy_fail + drain; never fall back to calling ref on the JIT thread (that is
 * exactly the crashing path). */
static void *ref_worker_submit(tc_result *out, char *src_mut, long long slen,
                               void *src_raw, int flags, LONG seq,
                               int src_wrote, int gate_ref) {
  InitOnceExecuteOnce(&g_rw_once, ref_worker_init_once, NULL, NULL);
  if (g_rw.failed) {
    static const char msg[] =
        "tc-compiler: delayed ref compiler thread unavailable";
    if (out) {
      out->out = {0, NULL};
      out->entry_off = 0;
      out->reserved = 0;
      out->err.len = (long long)(sizeof msg - 1);
      out->err.p = msg;
    }
    if (CAPTURE_ON)
      support::log(seq, "error", "stage=lazy_off kind=no_worker");
    return NULL;
  }
  g_rw.out = out;
  g_rw.src_mut = src_mut;
  g_rw.slen = slen;
  g_rw.src_raw = src_raw;
  g_rw.flags = flags;
  g_rw.seq = seq;
  g_rw.src_wrote = src_wrote;
  g_rw.gate_ref = gate_ref;
  g_rw.ret = NULL;
  SetEvent(g_rw.start);
  WaitForSingleObject(g_rw.done, INFINITE);
  return g_rw.ret;
}

/* Callback for the lazy bridge: pick the implementation from the compiler setting at that
 * moment.
 *
 * The lazy switch only decides when to compile, not who does (same rule as mac):
 *   - ours: run our core right on the JIT thread, with no fallback (falling back means ref,
 *     see the pitfall above);
 *   - ref: submit to the resident ref worker (the real compile happens before the run and
 *     the product is still copied into RWX memory and jumped to).
 */
static void *compile_lazy_cb(tc_result *out, char *src_mut, int64_t slen,
                             void *src_raw, int32_t flags, int32_t seq,
                             int src_wrote) {
  const bool compiler_on = tc::config::Config::instance().compiler_on();
  const std::string_view gate_src(src_mut ? src_mut : "",
                                  src_mut ? (size_t)slen : 0);
  const tc::source::BackendChoice choice =
      tc::source::choose_backend(gate_src, compiler_on);
  tc::source::note_gate_decision(choice.gated);
  log_gate(seq, choice);
  if (!choice.use_ours)
    return ref_worker_submit(out, src_mut, slen, src_raw, flags, seq, src_wrote,
                             choice.gated ? 1 : 0);
  return compile_now(out, src_mut, slen, src_raw, flags, seq, src_wrote, "on",
                     /*top_level=*/0);
}

/* Mod engine load point: runs once, on the first compile(), symmetric with mac's
 * `resolve_once` (`pthread_once` in `compile_hook_mac.cc`).
 *
 * Why not in `NimMain`: the game only does `LoadLibrary("compile.dll")` +
 * `GetProcAddress("compile")` and never calls NimMain (the Nim runtime is initialized by the
 * DLL's own DllMain, and calling it twice is a known pitfall) - hooking NimMain means never
 * running, which is why the in-game mod engine never came up. DllMain cannot LoadLibrary
 * either (the loader lock would deadlock), so "the first compile() on the compile thread" is
 * the only safe point that is guaranteed to be hit.
 *
 * `InitOnceExecuteOnce` rather than a static bool: different threads can enter compile() (the
 * deferred worker counts too) and one-time init needs memory-ordering guarantees. The engine
 * has its own `call_once` as a backstop anyway. */
static INIT_ONCE g_mods_once = INIT_ONCE_STATIC_INIT;

/* Drain sink for mods log lines (drain runs per line on the render frame thread, at the top
 * of toolbox_view's draw). Three tiers, same rule as the mac shell (see the comment of the
 * same name in compile_hook_mac.cc):
 * - offline harness shell (TC_HOOK_OFFLINE): no panel and no support, so no sink is set; the
 *   engine defaults to stderr and the lines emitted during load go to stderr via `init_log`;
 * - release build (TC_NO_CAPTURE): support::log_line is a no-op (no log_dir injected), so the
 *   panel is fed directly, equivalent to the old sink;
 * - default (capture build): `support::log_line`, i.e. hook.log plus the panel tap, the same
 *   outlet as fwd's own lines; seq is this bridge's own counter (the hook.log number carries
 *   no globally monotonic guarantee; lines are classified by the `mod src=<name>` event
 *   token). */
#ifndef TC_HOOK_OFFLINE
#ifdef TC_NO_CAPTURE
static void mods_log_to_hooklog(const char *line) { tc_log_push(line); }
#else
static long g_mod_log_seq = 0;
static void mods_log_to_hooklog(const char *line) {
  support::log_line(++g_mod_log_seq, line);
}
#endif
#endif

static BOOL CALLBACK mods_once_fn(PINIT_ONCE, PVOID, PVOID *) {
  /* Install the outlet before loading: the lines emitted during load (address table,
     rejection reasons) reach the ring and are drained on the first frame
     (`tc_mods_drain_log`, hooked at the top of toolbox draw, frame thread). */
#ifndef TC_HOOK_OFFLINE
  tc_mods_set_log_sink(mods_log_to_hooklog);
#endif
  tc_mods_init(nullptr);
  return TRUE;
}
static void mods_init_once(void) {
  InitOnceExecuteOnce(&g_mods_once, mods_once_fn, NULL, NULL);
}

/* This is the name the game dlsyms / LoadLibrary's (the only entry point in the repo).
 *
 * Deferred mode (panel switch "deferred compile: on", config key lazy_compile) does two
 * things only:
 *   1. copy the source into lazy_bridge (the game's copy is untouched, and DCE never touches
 *      it);
 *   2. write a bridge stub into out - the game memcpys it and starts a JIT thread as usual;
 *      the stub answers the refresh that follows the compile so `wait_until_synced` passes,
 *      and really compiles only when the user presses run and run(0) arrives.
 * The lazy switch is independent: it applies whether the compiler setting is ref or ours, and
 * the bridge callback decides who compiles from the setting at that moment (log
 * `lazy mode=stub compiler=ref|ours`). A ref job inside the bridge goes to the resident
 * worker thread (see ref_worker_submit) and is never called on the JIT thread.
 * If the source has no protocol variables we fall back to immediate compile
 * (`lazy skip=no_protocol`).
 *
 * Why the source has to be copied: compile_now's DCE blanks the source in place, and in
 * deferred mode the source is the game's Nim string; rewriting it later would both overstep
 * (the game may be running other code) and be hard to keep alive. */
/* `extern "C"`: this file is .cc, so without it the name is mangled
   (`?compile@@YAPEAX...`) while the game's GetProcAddress looks for the literal `compile`,
   and a mismatch fails silently. */
extern "C" __declspec(dllexport) void *compile(void *out, void *src,
                                               int flags) {
  ensure_cfg(); /* first-run migrate + first env seed (offline migrates every run) */
  mods_init_once(); /* load mod plugins on the first compile (cannot hook NimMain, see above) */
  ensure_real();
  /* One number per call, shared by src and out, so hook_src_NNN.si and
       hook_out_NNN.bin carry the same number and pair up at a glance. Older versions took
       their own number inside dump, giving src_001/out_002, src_003/out_004, ... where
       pairing meant subtracting one. */
  LONG seq = support::next_seq();

  const void *sp =
      NULL; /* source data (ptr + 8) and length, kept for the manifest */
  long long slen = 0;
  int s_wrote = 0;
  if (src) {
    long long len = *(long long *)src;
    void *ptr = *(void **)((char *)src + 8);
    if (ptr) {
      sp = (const char *)ptr + 8; /* data is at ptr + 8 */
      slen = len;
      if (CAPTURE_ON &&
          tc::config::Config::instance().get_bool("opt", "si_dump"))
        s_wrote = support::dump("src", ".si", sp, len, seq);
    }
  }
  if (!g_compile)
    return NULL;

  if (tc::config::Config::instance().get_bool("core", "lazy")) {
    /* The stub keeps this compile's number: the real product is compiled before the
           run, yet hook_out_<seq>.bin still pairs with hook_src_<seq>.si (compile_now uses the
           same seq in the bridge). `tc_lazy_store` returning 0 means the source has no game sim
           protocol (commands/settings/enums), the stub cannot answer wait_until_synced, and we
           fall back to immediate compile (logged).
           Independent of the compiler setting: ref and ours both take this path, and
           compile_lazy_cb decides who compiles. */
    if (tc_lazy_store((const char *)sp, slen, flags, seq, s_wrote,
                      compile_lazy_cb, /*log_dir=*/NULL)) {
      tc_lazy_fill_stub((tc_result *)out);
      if (CAPTURE_ON) {
        char kv[64];
        snprintf(kv, sizeof kv, "mode=stub compiler=%s",
                 tc::config::Config::instance().compiler_on() ? "on" : "off");
        support::log(seq, "lazy", kv);
      }
      return NULL;
    }
    if (CAPTURE_ON)
      support::log(seq, "lazy", "skip=no_protocol");
  }

  /* Lazy off / no protocol: release the pending job (and reclaim the previous job's executable memory). */
  tc_lazy_discard();
  return compile_now(out, (char *)sp, slen, src, flags, seq, s_wrote, NULL);
}

extern "C" __declspec(dllexport) void NimMain(void) {
  /* Config before the panel: ensure_real installs the toolbox (the panel becomes clickable
       at that point), so "default -> ini snapshot -> env" must have run by then, or a button
       the player clicks before the first compile would be overwritten by the first env
       seed. */
  ensure_cfg();
  /* Mod plugins: shares one one-time entry with compile(). The game does not call NimMain
       (only GetProcAddress("compile")), so the real load point is the first compile(); this
       copy is kept so a host that explicitly calls NimMain does not miss it, and
       `InitOnceExecuteOnce` guarantees it runs once. */
  mods_init_once();
  ensure_real();
  if (!g_real)
    return;
  void_fn f = (void_fn)GetProcAddress(g_real, "NimMain");
  if (f)
    f();
}

extern "C" __declspec(dllexport) void NimDestroyGlobals(void) {
  ensure_real();
  if (!g_real)
    return;
  void_fn f = (void_fn)GetProcAddress(g_real, "NimDestroyGlobals");
  if (f)
    f();
}
