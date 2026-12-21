/* lazy_bridge.cc - deferred compile mechanism, shared by Windows and macOS.
 *
 * Flow: the game's compile() stores one source copy and returns a fake product
 * (stub); the stub calls the bridge function here, which follows the game's sim
 * protocol:
 *   refresh -> only write settings[sim_last_command_id] (so wait_until_synced
 *              passes), no compile;
 *   quit    -> exit the thread (so joinThreads returns);
 *   run     -> only then call the shell's callback, copy into executable memory
 *              and jump to the product entry (never returns).
 *
 * Why wait for `run`: after a successful compile the game immediately
 * send_command(refresh)s, starts a JIT thread and spins in wait_until_synced()
 * until settings[sim_last_command_id] == commands[ctl_command_id] (it exits after
 * about 10 s). Real simulation only starts on the `run` command
 * (mode_run(target_cycle)), so the stub must pass refresh first and compile at
 * run: edit without compiling, compile when running. The cost is a stale circuit
 * preview until the next run, since the stub runs no mode_refresh() nor
 * on_ui_update().
 *
 * This layer does not know ours/ref: the shell picks the callback from the
 * compiler setting of the moment. ref cannot run on the JIT thread (compile_real's
 * Nim runtime dies with the thread), so the shell's ref branch hands the job to a
 * resident worker; to the bridge that is just a callback returning later.
 *
 * Platform pieces (stub code, executable memory, address readability, lock, log
 * sink, thread exit, sleep, P-core pinning, failure notice, source pointer shape)
 * live in lazy_plat.hh and lazy_plat_{win,mac}.cc; this file has no platform
 * headers and no per-platform #ifdef.
 *
 * Failure: the game already believes the compile succeeded and has a JIT thread,
 * so there is no channel back. The failure path logs one hook.log line (also shown
 * in the panel log window), sets the failure state for the render thread's modal,
 * and exits the thread; the game just sees a circuit that never runs, with no
 * exception reaching Nim.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "build_status.hh" /* Compile status: written by the JIT thread, drawn as a modal by the ImGui render thread. */
#include "lazy_bridge.hh"
#include "lazy_plat.hh"

/* Singleton state: 0 empty / 1 source stored / 2 compiling / 3 ready to jump / 4 failed. */
enum { LAZY_EMPTY = 0, LAZY_STORED, LAZY_COMPILING, LAZY_READY, LAZY_FAILED };

typedef struct {
  char *
      base; /* malloc block: 8-byte Nim header first (win's ref backend needs ptr+8 for chars) */
  char *src; /* base + 8; this is the copy DCE rewrites in place */
  int64_t len;
  /* win needs a faked NimStr for the ref backend (src_raw points here); mac's
     src_desc is already a NimStringDesc* into base. lazy_plat_src_raw picks the
     shape. */
  lazy_nimstr nimstr;
  void *src_raw; /* src_raw handed to the callback */
  int32_t flags;
  int32_t seq;
  int src_wrote;
  tc_lazy_compile_fn compile;
  volatile int32_t state;
  void *
      exec; /* executable copy of the real product (VirtualAlloc / mmap MAP_JIT) */
  size_t
      exec_len; /* for freeing (ignored on win; mac's munmap needs the same length) */
  void *entry; /* exec + entry_off */
  int32_t
      generation; /* bumped on every store: if the job is replaced while a thread waits on the
     protocol, the old thread must stand down. All reads and writes are inside
     lazy_plat_lock, so no volatile or atomics are needed (win's former
     InterlockedIncrement was equivalent under the lock). */

  /* Game sim protocol, parsed from the source; if parsing fails protocol_ok=0 and
     the shell must compile immediately. After every successful compile the game
     send_command(refresh)s and starts a JIT thread before the user runs anything,
     then spins in wait_until_synced() on settings[sim_last_command_id]. So the stub
     must write last_command_id when refresh arrives, or the game exits after about
     10 s. Real mode_run only happens on the `run` command, which is when the stub
     compiles. All indices come from the enums and `Ptr` variables in the source,
     never hardcoded. */
  int protocol_ok;
  volatile unsigned long long *commands; /* var commands = Ptr ... */
  volatile unsigned long long *settings; /* var settings = Ptr ... */
  int idx_command;                       /* CommandIndex -> ctl_command */
  int idx_command_id;                    /* CommandIndex -> ctl_command_id */
  int idx_last_command_id;               /* StateIndex -> sim_last_command_id */
  int idx_sim_cycle;                     /* StateIndex -> sim_cycle */
  int idx_sim_target_cycle; /* StateIndex -> sim_target_cycle (old protocol) */
  int idx_cmd_target_cycle; /* CommandIndex -> ctl_target_cycle (new protocol) */
  int idx_test_result;      /* StateIndex -> sim_test_result */
  int idx_sc1, idx_sc2; /* StateIndex -> sim_short_circuit_component_id_1/2 */
  int idx_sim_running; /* StateIndex -> sim_running / sim_busy (may be absent) */
  size_t stride_command;          /* the N in `commands + (Int idx) * N` */
  size_t stride_setting;          /* the N in `settings + (Int idx) * N` */
  unsigned long long cmd_run;     /* SimCommand -> run */
  unsigned long long cmd_quit;    /* SimCommand -> quit_simulation */
  unsigned long long cmd_reset;   /* SimCommand -> mode_reset */
  unsigned long long cmd_refresh; /* SimCommand -> refresh */
  long long
      run_target; /* sim_target_cycle when run arrived (refresh overwrites it with -1) */
  unsigned long long test_pass; /* TestResult -> pass */
  /* mode_reset must replicate reset_sim()'s input_replay reset (1024 x U64). */
  volatile unsigned long long
      *input_replay; /* var input_replay = raw_cast(...) */
  volatile unsigned long long
      *input_replay_reset; /* var ctl_input_replay_reset = raw_cast(...) */
} lazy_job;

static lazy_job g_job;

/* Stub buffer: 8-byte header + machine code (max 36 bytes) + 8 bytes of padding
 * for the game's memcpy overread. Alignment does not matter: this is only a byte
 * source for memcpy, never executed in place. */
static unsigned char g_stub[8 + LAZY_STUB_MAX_CODE + 8];

static void lazy_bridge_entry(void) __attribute__((noreturn));
static void lazy_fail(int32_t seq, const char *reason)
    __attribute__((noreturn));

/* Release the memory a job holds (caller holds the lock). Executable memory is
 * freed per the game's convention: the JIT thread has been joined before the next
 * compile(), so this never frees code that is still running. */
static void lazy_release_locked(void) {
  if (g_job.exec) {
    lazy_plat_free_exec(g_job.exec, g_job.exec_len);
    g_job.exec = NULL;
    g_job.exec_len = 0;
  }
  if (g_job.base) {
    free(g_job.base);
    g_job.base = NULL;
  }
  g_job.src = NULL;
  g_job.len = 0;
  g_job.nimstr.len = 0;
  g_job.nimstr.ptr = NULL;
  g_job.src_raw = NULL;
  g_job.flags = 0;
  g_job.seq = 0;
  g_job.src_wrote = 0;
  g_job.compile = NULL;
  g_job.entry = NULL;
  g_job.protocol_ok = 0;
  g_job.commands = NULL;
  g_job.settings = NULL;
  g_job.idx_command = g_job.idx_command_id = g_job.idx_last_command_id = -1;
  g_job.idx_sim_cycle = g_job.idx_sim_target_cycle =
      g_job.idx_cmd_target_cycle = g_job.idx_test_result = -1;
  g_job.idx_sc1 = g_job.idx_sc2 = g_job.idx_sim_running = -1;
  g_job.stride_command = g_job.stride_setting = 0;
  g_job.cmd_run = g_job.cmd_quit = g_job.cmd_reset = g_job.cmd_refresh = 0;
  g_job.run_target = 0;
  g_job.test_pass = 0;
  g_job.input_replay = NULL;
  g_job.input_replay_reset = NULL;
  /* caller holds the lock, so a plain increment is enough */
  ++g_job.generation;
  g_job.state = LAZY_EMPTY;
}

void tc_lazy_discard(void) {
  lazy_plat_lock();
  lazy_release_locked();
  lazy_plat_unlock();
}

/* Game sim protocol, parsed from the source text; no index or offset is
 * hardcoded. Generated sources always carry these shapes (see hook_src_NNN.si):
 *   var commands = Ptr <addr>
 *   var settings = Ptr <addr>
 *   type CommandIndex Enum[ctl_command, ctl_command_id, ...]
 *   type SimCommand   Enum[run, refresh, mode_reset, quit_simulation]
 *   type StateIndex   Enum[sim_cycle, sim_target_cycle, sim_test_result,
 *                           sim_last_command_id, ...]
 *   def get_command(idx) { return load(<U64>, commands + (Int idx) * 8) }
 *   def set_setting(idx, value) { store(settings + (Int idx) * 8, value) }
 *
 * Parsed here: the two bases, the element strides, the enum indices and the
 * run/quit values. The one thing not parsed is that elements are read and written
 * as U64, which is the game runtime's data contract. On failure (offline sources
 * or other level shapes) this falls back to immediate compile, because a stub
 * without protocol info never satisfies wait_until_synced() and the game exits
 * after about 10 s.
 */
static int is_ident_char(char c) {
  return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
         (c >= '0' && c <= '9') || c == '_';
}

/* At line start `var <name>` -> a `Ptr <decimal>` within the next 96 bytes. */
static int parse_var_ptr(const char *s, size_t len, const char *name,
                         unsigned long long *out) {
  const size_t n = strlen(name);
  if (!s || len < n + 4)
    return 0;
  for (size_t i = 0; i + n + 4 <= len; ++i) {
    if (i != 0 && s[i - 1] != '\n' && s[i - 1] != '\r')
      continue;
    if (memcmp(s + i, "var", 3) != 0)
      continue;
    size_t j = i + 3;
    while (j < len && (s[j] == ' ' || s[j] == '\t'))
      ++j;
    if (j + n > len || memcmp(s + j, name, n) != 0)
      continue;
    size_t k = j + n;
    if (k < len && is_ident_char(s[k]))
      continue;
    const size_t lim = (k + 96 < len) ? k + 96 : len;
    size_t q = k;
    for (; q + 3 <= lim; ++q)
      if (memcmp(s + q, "Ptr", 3) == 0)
        break;
    if (q + 3 > lim)
      continue;
    const char *p = s + q + 3;
    while (p < s + len && (*p == ' ' || *p == '\t'))
      ++p;
    char *end = NULL;
    const unsigned long long v = strtoull(p, &end, 10);
    if (end == p)
      continue;
    if (v < 0x10000ull || v > 0x00007FFFFFFFFFFFull)
      continue;
    *out = v;
    return 1;
  }
  return 0;
}

/* Index of a member inside `type <type_name> Enum[a, b, ...]`. */
static int parse_enum_index(const char *s, size_t len, const char *type_name,
                            const char *member, int *out) {
  char head[96];
  const int hn = snprintf(head, sizeof head, "type %s Enum[", type_name);
  if (hn <= 0 || (size_t)hn >= sizeof head)
    return 0;
  const size_t hl = (size_t)hn;
  size_t pos = (size_t)-1;
  for (size_t i = 0; i + hl <= len; ++i)
    if (memcmp(s + i, head, hl) == 0) {
      pos = i + hl;
      break;
    }
  if (pos == (size_t)-1)
    return 0;

  const size_t ml = strlen(member);
  int index = 0;
  while (pos < len) {
    while (pos < len && (s[pos] == ' ' || s[pos] == '\t' || s[pos] == '\r' ||
                         s[pos] == '\n'))
      ++pos;
    if (pos >= len || s[pos] == ']')
      return 0;
    const size_t start = pos;
    while (pos < len && s[pos] != ',' && s[pos] != ']')
      ++pos;
    size_t end = pos;
    while (end > start && (s[end - 1] == ' ' || s[end - 1] == '\t' ||
                           s[end - 1] == '\r' || s[end - 1] == '\n'))
      --end;
    if (end - start == ml && memcmp(s + start, member, ml) == 0) {
      *out = index;
      return 1;
    }
    ++index;
    if (pos < len && s[pos] == ']')
      return 0;
    if (pos < len)
      ++pos; /* skip ',' */
  }
  return 0;
}

/* Element stride in the source: `commands + (Int idx) * N` / `settings + (Int
 * idx) * N`. Even the U64 width is not hardcoded, so a newer generator that widens
 * elements or adds padding is followed automatically; if parsing fails this falls
 * back to immediate compile. */
static int parse_stride(const char *s, size_t len, const char *name,
                        size_t *out) {
  static const char k_pat[] = " + (Int idx) * ";
  const size_t n = strlen(name), pl = sizeof k_pat - 1;
  for (size_t i = 0; i + n + pl <= len; ++i) {
    if (memcmp(s + i, name, n) != 0)
      continue;
    if (i > 0 && is_ident_char(s[i - 1]))
      continue;
    if (i + n < len && is_ident_char(s[i + n]))
      continue;
    const size_t lim = (i + n + 64 < len) ? i + n + 64 : len;
    for (size_t q = i + n; q + pl <= lim; ++q) {
      if (memcmp(s + q, k_pat, pl) != 0)
        continue;
      const char *p = s + q + pl;
      char *end = NULL;
      const unsigned long v = strtoul(p, &end, 10);
      if (end != p && v >= 8 && v <= 64) {
        *out = (size_t)v;
        return 1;
      }
      break;
    }
  }
  return 0;
}

/* At line start `var <name> = raw_cast(<Arr[U64]>, <decimal addr>)`, used for
 * input_replay / ctl_input_replay_reset: mode_reset must replicate
 * memcpy(input_replay, reset, 1024*8). */
static int parse_raw_arr(const char *s, size_t len, const char *name,
                         unsigned long long *out) {
  const size_t n = strlen(name);
  if (!s || len < n + 8)
    return 0;
  for (size_t i = 0; i + n + 8 <= len; ++i) {
    if (i != 0 && s[i - 1] != '\n' && s[i - 1] != '\r')
      continue;
    if (memcmp(s + i, "var", 3) != 0)
      continue;
    size_t j = i + 3;
    while (j < len && (s[j] == ' ' || s[j] == '\t'))
      ++j;
    if (j + n > len || memcmp(s + j, name, n) != 0)
      continue;
    size_t k = j + n;
    if (k < len && is_ident_char(s[k]))
      continue;
    const size_t lim = (k + 120 < len) ? k + 120 : len;
    size_t q = k;
    for (; q + 8 <= lim; ++q)
      if (memcmp(s + q, "raw_cast", 8) == 0)
        break;
    if (q + 8 > lim)
      continue;
    const char *comma = (const char *)memchr(s + q + 8, ',', lim - (q + 8));
    if (!comma)
      continue;
    const char *p = comma + 1;
    while (p < s + lim && (*p == ' ' || *p == '\t'))
      ++p;
    char *end = NULL;
    const unsigned long long v = strtoull(p, &end, 10);
    if (end == p)
      continue;
    if (v < 0x10000ull || v > 0x00007FFFFFFFFFFFull)
      continue;
    *out = v;
    return 1;
  }
  return 0;
}

int tc_lazy_store(const char *src, int64_t slen, int32_t flags, int32_t seq,
                  int src_wrote, tc_lazy_compile_fn compile,
                  const char *log_dir) {
  lazy_plat_lock();
  lazy_release_locked();

  if (log_dir && *log_dir)
    lazy_plat_set_log_dir(log_dir);

  int ok = 0;
  if (slen > 0 && compile) {
    /* one extra byte for a NUL (the source may lack one): the read-only scan then needs no bounds worry */
    char *base = (char *)calloc(1, (size_t)slen + 8 + 1);
    if (base) {
      memcpy(base + 8, src ? src : "", (size_t)slen);
      g_job.base = base;
      g_job.src = base + 8;
      g_job.len = slen;
      g_job.src_raw = lazy_plat_src_raw(base, slen, &g_job.nimstr);
      g_job.flags = flags;
      g_job.seq = seq;
      g_job.src_wrote = src_wrote;
      g_job.compile = compile;
      g_job.state = LAZY_STORED;

      unsigned long long cmds = 0, sets = 0;
      int ic = -1, icid = -1, ilast = -1, irun = -1, iquit = -1, ireset = -1,
          irefresh = -1;
      int i_cycle = -1, i_target = -1, i_target_cmd = -1, i_result = -1,
          i_pass = -1, i_sc1 = -1, i_sc2 = -1, i_running = -1;
      unsigned long long ir = 0, irr = 0;
      size_t sc = 0, ss = 0;
      if (parse_var_ptr(g_job.src, (size_t)slen, "commands", &cmds) &&
          parse_var_ptr(g_job.src, (size_t)slen, "settings", &sets) &&
          parse_stride(g_job.src, (size_t)slen, "commands", &sc) &&
          parse_stride(g_job.src, (size_t)slen, "settings", &ss) &&
          parse_enum_index(g_job.src, (size_t)slen, "CommandIndex",
                           "ctl_command", &ic) &&
          parse_enum_index(g_job.src, (size_t)slen, "CommandIndex",
                           "ctl_command_id", &icid) &&
          parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                           "sim_last_command_id", &ilast) &&
          parse_enum_index(g_job.src, (size_t)slen, "StateIndex", "sim_cycle",
                           &i_cycle) &&
          parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                           "sim_test_result", &i_result) &&
          parse_enum_index(g_job.src, (size_t)slen, "TestResult", "pass",
                           &i_pass) &&
          parse_enum_index(g_job.src, (size_t)slen, "SimCommand", "run",
                           &irun) &&
          parse_enum_index(g_job.src, (size_t)slen, "SimCommand",
                           "quit_simulation", &iquit) &&
          parse_enum_index(g_job.src, (size_t)slen, "SimCommand", "mode_reset",
                           &ireset) &&
          parse_enum_index(g_job.src, (size_t)slen, "SimCommand", "refresh",
                           &irefresh)) {
        /* Optional: short-circuit slots, sim_running/sim_busy, target and the
           input_replay reset source. Anything not found is simply not written or
           logged. target moved from StateIndex.sim_target_cycle to
           CommandIndex.ctl_target_cycle and sim_running became sim_busy; both
           generations are accepted. */
        if (!parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                              "sim_target_cycle", &i_target))
          (void)parse_enum_index(g_job.src, (size_t)slen, "CommandIndex",
                                 "ctl_target_cycle", &i_target_cmd);
        (void)parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                               "sim_short_circuit_component_id_1", &i_sc1);
        (void)parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                               "sim_short_circuit_component_id_2", &i_sc2);
        if (!parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                              "sim_running", &i_running))
          (void)parse_enum_index(g_job.src, (size_t)slen, "StateIndex",
                                 "sim_busy", &i_running);
        const int have_ir =
            parse_raw_arr(g_job.src, (size_t)slen, "input_replay", &ir) &&
            parse_raw_arr(g_job.src, (size_t)slen, "ctl_input_replay_reset",
                          &irr);

        int max_cmd = ic > icid ? ic : icid;
        if (i_target_cmd > max_cmd)
          max_cmd = i_target_cmd;
        int max_set = ilast;
        if (i_cycle > max_set)
          max_set = i_cycle;
        if (i_target > max_set)
          max_set = i_target;
        if (i_result > max_set)
          max_set = i_result;
        if (i_sc1 > max_set)
          max_set = i_sc1;
        if (i_sc2 > max_set)
          max_set = i_sc2;
        if (i_running > max_set)
          max_set = i_running;

        /* Validate the addresses at compile time: otherwise the stub might read or
           write nothing, fall back to immediate compile and never sync
           settings[ilast], so wait_until_synced gives up and the game exits after
           about 10 s. */
        if (lazy_plat_mem_readable((const void *)(uintptr_t)cmds,
                                   ((size_t)(max_cmd + 1)) * sc) &&
            lazy_plat_mem_readable((const void *)(uintptr_t)sets,
                                   ((size_t)(max_set + 1)) * ss)) {
          g_job.commands = (volatile unsigned long long *)(uintptr_t)cmds;
          g_job.settings = (volatile unsigned long long *)(uintptr_t)sets;
          g_job.idx_command = ic;
          g_job.idx_command_id = icid;
          g_job.idx_last_command_id = ilast;
          g_job.idx_sim_cycle = i_cycle;
          g_job.idx_sim_target_cycle = i_target;
          g_job.idx_cmd_target_cycle = i_target_cmd;
          g_job.idx_test_result = i_result;
          g_job.idx_sc1 = i_sc1;
          g_job.idx_sc2 = i_sc2;
          g_job.idx_sim_running = i_running;
          g_job.stride_command = sc;
          g_job.stride_setting = ss;
          g_job.cmd_run = (unsigned long long)irun;
          g_job.cmd_quit = (unsigned long long)iquit;
          g_job.cmd_reset = (unsigned long long)ireset;
          g_job.cmd_refresh = (unsigned long long)irefresh;
          g_job.test_pass = (unsigned long long)i_pass;
          if (have_ir &&
              lazy_plat_mem_readable((const void *)(uintptr_t)ir, 1024 * 8) &&
              lazy_plat_mem_readable((const void *)(uintptr_t)irr, 1024 * 8)) {
            g_job.input_replay = (volatile unsigned long long *)(uintptr_t)ir;
            g_job.input_replay_reset =
                (volatile unsigned long long *)(uintptr_t)irr;
          }
          g_job.protocol_ok = 1;
          ok = 1;
        }
      }
    } else {
      g_job.state = LAZY_FAILED;
    }
  } else {
    g_job.state = LAZY_FAILED;
  }
  lazy_plat_unlock();
  return ok;
}

/* Replicates mode_reset's settings writes (defined below; the drain needs it first). */
static void apply_mode_reset(volatile unsigned long long *sets, size_t ss,
                             int i_cycle, int i_result, unsigned long long pass,
                             int i_sc1, int i_sc2, int i_running,
                             volatile unsigned long long *ir,
                             volatile unsigned long long *irr);

/* After a compile failure the thread does not exit right away: it keeps
 * answering the game's sim commands until quit.
 *
 * Why: the stub already wrote settings[sim_last_command_id] for this run, so if the
 * thread exited here the next run (the game sends run and waits for sync) would
 * have nobody to update settings and the game would exit after about 10 s; the
 * same holds when the window closes and joinThreads waits for a thread that is
 * gone. The failed thread therefore stays a protocol responder: run, refresh and
 * mode_reset only sync, quit exits. The user's next edit sends quit, which retires
 * the thread and goes through compile() again.
 *
 * No lock held; if the protocol snapshot is missing or the memory is unreadable it
 * returns at once (the caller then exits the thread). */
static void lazy_drain_until_quit(void) {
  volatile unsigned long long *cmds;
  volatile unsigned long long *sets;
  int ic, icid, ilast;
  int i_cycle, i_target, i_target_cmd, i_result, i_sc1, i_sc2, i_running;
  size_t sc, ss;
  unsigned long long quit, reset, pass;
  volatile unsigned long long *ir;
  volatile unsigned long long *irr;
  int32_t seq;

  lazy_plat_lock();
  if (!g_job.protocol_ok) {
    lazy_plat_unlock();
    return;
  }
  cmds = g_job.commands;
  sets = g_job.settings;
  ic = g_job.idx_command;
  icid = g_job.idx_command_id;
  ilast = g_job.idx_last_command_id;
  i_cycle = g_job.idx_sim_cycle;
  i_target = g_job.idx_sim_target_cycle;
  i_target_cmd = g_job.idx_cmd_target_cycle;
  i_result = g_job.idx_test_result;
  i_sc1 = g_job.idx_sc1;
  i_sc2 = g_job.idx_sc2;
  i_running = g_job.idx_sim_running;
  sc = g_job.stride_command;
  ss = g_job.stride_setting;
  quit = g_job.cmd_quit;
  reset = g_job.cmd_reset;
  pass = g_job.test_pass;
  ir = g_job.input_replay;
  irr = g_job.input_replay_reset;
  seq = g_job.seq;
  lazy_plat_unlock();

  int max_cmd_idx = (ic > icid) ? ic : icid;
  if (i_target_cmd > max_cmd_idx)
    max_cmd_idx = i_target_cmd;
  int max_set = ilast;
  if (i_cycle > max_set)
    max_set = i_cycle;
  if (i_target > max_set)
    max_set = i_target;
  if (i_result > max_set)
    max_set = i_result;
  if (i_sc1 > max_set)
    max_set = i_sc1;
  if (i_sc2 > max_set)
    max_set = i_sc2;
  if (i_running > max_set)
    max_set = i_running;
  const size_t need_cmds = (size_t)max_cmd_idx * sc + 8;
  const size_t need_sets = (size_t)max_set * ss + 8;
  if (ic < 0 || icid < 0 || ilast < 0 || i_cycle < 0 || i_result < 0 ||
      sc < 8 || ss < 8 ||
      !lazy_plat_mem_readable((const void *)cmds, need_cmds) ||
      !lazy_plat_mem_readable((const void *)sets, need_sets))
    return;

  /* Start from the current command id: the run that triggered the failure was already handled. */
  unsigned long long last_id =
      *(volatile unsigned long long *)((char *)cmds + (size_t)icid * sc);
#ifndef TC_NO_CAPTURE
  lazy_plat_log(seq, "lazy", "drain=begin");
#endif
  unsigned poll = 0;
  for (;;) {
    if (++poll >= 1000) {
      poll = 0;
      if (!lazy_plat_mem_readable((const void *)cmds, need_cmds) ||
          !lazy_plat_mem_readable((const void *)sets, need_sets)) {
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "drain=badtarget");
#endif
        lazy_plat_exit_thread();
      }
    }
    const unsigned long long id =
        *(volatile unsigned long long *)((char *)cmds + (size_t)icid * sc);
    if (id != last_id) {
      last_id = id;
      const unsigned long long cmd =
          *(volatile unsigned long long *)((char *)cmds + (size_t)ic * sc);
      *(volatile unsigned long long *)((char *)sets + (size_t)ilast * ss) = id;
#ifndef TC_NO_CAPTURE
      {
        char kv[96];
        snprintf(kv, sizeof kv, "drain=cmd id=%llu cmd=%llu", id, cmd);
        lazy_plat_log(seq, "lazy", kv);
      }
#endif
      if (cmd == quit) {
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "drain=quit");
#endif
        lazy_plat_exit_thread();
      }
      if (cmd == reset) {
        apply_mode_reset(sets, ss, i_cycle, i_result, pass, i_sc1, i_sc2,
                         i_running, ir, irr);
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "drain=reset");
#endif
      } else if (i_running >= 0) {
        /* The stub runs no simulation: in a real product refresh/run net out to
           busy=0 only (sim_busy in the new protocol, sim_running in the old one). */
        *(volatile unsigned long long *)((char *)sets +
                                         (size_t)i_running * ss) = 0;
      }
      /* run/refresh: sync only, no compile retry (editing or switching a button sends quit). */
    }
    lazy_plat_sleep_1ms();
  }
}

/* Failure fallback: log (visible in the panel), set the failure state for the
 * ImGui modal, then exit the thread. Never returns. The JIT thread must not open a
 * blocking dialog here, since that would stall joinThreads (fatal when closing the
 * game); the render thread's modal does that. When no overlay is up, win falls back
 * to a MessageBox (lazy_plat_fail_notify) and mac only leaves the hook.log line. */
static void lazy_fail(int32_t seq, const char *reason) {
#ifndef TC_NO_CAPTURE
  char kv[160];
  snprintf(kv, sizeof kv, "stage=bridge %s",
           reason ? reason : "kind=InternalError");
  lazy_plat_log(seq, "lazy", kv);
#else
  (void)seq;
  (void)reason;
#endif
  tc_build_status_fail();

  lazy_plat_fail_notify();

  /* The thread keeps answering the game's commands; it exits when editing or closing sends quit. */
  lazy_drain_until_quit();
  lazy_plat_exit_thread();
}

void tc_lazy_fill_stub(tc_result *out) {
  if (!out)
    return;
  lazy_plat_ensure_stub(g_stub, (void *)&lazy_bridge_entry);

  const long long total = 8 + (long long)lazy_plat_stub_code_len();
  out->out.len = total; /* out_len = total buffer length, header included */
  out->out.p = (const char *)g_stub;
  out->entry_off = 0; /* entry_off: the stub starts right at the machine code */
  out->reserved = 0;
  out->err.len = 0; /* err_len = 0, so the bridge reads it as success */
  out->err.p = NULL;
}

/* Replicates the game-visible settings of the generated `case mode_reset` plus
 * the outer reset_sim(): an uncompiled stub has no reset_sim to run, but the game's
 * stop button waits for sim_cycle and friends to settle. Also copies input_replay
 * back from the reset source (1024 x U64) so the next run has the right input
 * state. */
static void apply_mode_reset(volatile unsigned long long *sets, size_t ss,
                             int i_cycle, int i_result, unsigned long long pass,
                             int i_sc1, int i_sc2, int i_running,
                             volatile unsigned long long *ir,
                             volatile unsigned long long *irr) {
  if (!sets)
    return;
  if (i_cycle >= 0)
    *(volatile unsigned long long *)((char *)sets + (size_t)i_cycle * ss) =
        ~0ull;
  if (i_result >= 0)
    *(volatile unsigned long long *)((char *)sets + (size_t)i_result * ss) =
        pass;
  if (i_sc1 >= 0)
    *(volatile unsigned long long *)((char *)sets + (size_t)i_sc1 * ss) = 0;
  if (i_sc2 >= 0)
    *(volatile unsigned long long *)((char *)sets + (size_t)i_sc2 * ss) = 0;
  if (i_running >= 0)
    *(volatile unsigned long long *)((char *)sets + (size_t)i_running * ss) = 0;
  if (ir && irr && lazy_plat_mem_readable((const void *)ir, 1024 * 8) &&
      lazy_plat_mem_readable((const void *)irr, 1024 * 8)) {
    memcpy((void *)ir, (const void *)irr, 1024 * 8);
  }
}

/* Wait for the `run` command per the game's sim protocol before really compiling.
 *
 * After a successful compile the game immediately send_command(refresh)s, starts
 * the JIT thread and spins on settings[sim_last_command_id] ==
 * commands[ctl_command_id] (wait_until_synced). So the stub must consume refresh
 * first (write only last_command_id in settings, run no simulation) and sync again
 * on every new command; `run` is the compile point. `quit` exits the thread so the
 * game's joinThreads can return.
 *
 * Unusable protocol or unreadable addresses return at once, and the code below
 * compiles immediately (the old behaviour). */
static void lazy_wait_for_run(void) {
  volatile unsigned long long *cmds;
  volatile unsigned long long *sets;
  int ic, icid, ilast;
  int i_cycle, i_target, i_target_cmd, i_result, i_sc1, i_sc2, i_running;
  size_t sc, ss;
  unsigned long long run, quit, reset, pass;
  volatile unsigned long long *ir;
  volatile unsigned long long *irr;
  int32_t seq, gen;

  lazy_plat_lock();
  if (g_job.state != LAZY_STORED || !g_job.protocol_ok) {
    const int32_t st0 = g_job.state;
    const int p0 = g_job.protocol_ok;
    const int32_t s0 = g_job.seq;
    lazy_plat_unlock();
#ifndef TC_NO_CAPTURE
    { /* diagnostic: why the stub did not wait for run (normally state=1 proto=1) */
      char kv[96];
      snprintf(kv, sizeof kv, "wait=skip state=%d proto=%d seq=%d", (int)st0,
               p0, (int)s0);
      lazy_plat_log(s0, "lazy", kv);
    }
#endif
    return;
  }
  cmds = g_job.commands;
  sets = g_job.settings;
  ic = g_job.idx_command;
  icid = g_job.idx_command_id;
  ilast = g_job.idx_last_command_id;
  i_cycle = g_job.idx_sim_cycle;
  i_target = g_job.idx_sim_target_cycle;
  i_target_cmd = g_job.idx_cmd_target_cycle;
  i_result = g_job.idx_test_result;
  i_sc1 = g_job.idx_sc1;
  i_sc2 = g_job.idx_sc2;
  i_running = g_job.idx_sim_running;
  sc = g_job.stride_command;
  ss = g_job.stride_setting;
  run = g_job.cmd_run;
  quit = g_job.cmd_quit;
  reset = g_job.cmd_reset;
  pass = g_job.test_pass;
  ir = g_job.input_replay;
  irr = g_job.input_replay_reset;
  seq = g_job.seq;
  gen = g_job.generation;
  lazy_plat_unlock();

  int max_cmd_idx = (ic > icid) ? ic : icid;
  if (i_target_cmd > max_cmd_idx)
    max_cmd_idx = i_target_cmd;
  int max_set = ilast;
  if (i_cycle > max_set)
    max_set = i_cycle;
  if (i_target > max_set)
    max_set = i_target;
  if (i_result > max_set)
    max_set = i_result;
  if (i_sc1 > max_set)
    max_set = i_sc1;
  if (i_sc2 > max_set)
    max_set = i_sc2;
  if (i_running > max_set)
    max_set = i_running;
  const size_t need_cmds = (size_t)max_cmd_idx * sc + 8;
  const size_t need_sets = (size_t)max_set * ss + 8;
  const int mr_c = lazy_plat_mem_readable((const void *)cmds, need_cmds);
  const int mr_s = lazy_plat_mem_readable((const void *)sets, need_sets);
  if (ic < 0 || icid < 0 || ilast < 0 || i_cycle < 0 || i_result < 0 ||
      run == quit || reset == run || reset == quit || sc < 8 || ss < 8 ||
      !mr_c || !mr_s) {
#ifndef TC_NO_CAPTURE
    { /* diagnostic: why the protocol snapshot or the address check failed */
      char kv[192];
      snprintf(kv, sizeof kv,
               "wait=invalid ic=%d icid=%d ilast=%d icyc=%d ires=%d "
               "sc=%llu ss=%llu run=%llu quit=%llu reset=%llu mrc=%d mrs=%d",
               ic, icid, ilast, i_cycle, i_result, (unsigned long long)sc,
               (unsigned long long)ss, run, quit, reset, mr_c, mr_s);
      lazy_plat_log(seq, "lazy", kv);
    }
#endif
    return;
  }

#ifndef TC_NO_CAPTURE
  lazy_plat_log(seq, "lazy", "wait=run");
#endif

  /* Command ids start at 1 (the exe's simulation_next_command_id initial
       value), but start from ~0 here: the first command the stub sees (the refresh
       after compile) must be handled and synced. */
  unsigned long long last_id = ~0ull;
  unsigned poll = 0;
  for (;;) {
    /* Re-check the target memory about once a second: the game may free it when
       the window closes or a level unloads, and reading on would crash while waiting
       on would keep joinThreads from returning. */
    if (++poll >= 1000) {
      poll = 0;
      if (!lazy_plat_mem_readable((const void *)cmds, need_cmds) ||
          !lazy_plat_mem_readable((const void *)sets, need_sets)) {
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "wait=badtarget");
#endif
        lazy_plat_exit_thread();
      }
    }
    const unsigned long long id =
        *(volatile unsigned long long *)((char *)cmds + (size_t)icid * sc);
    if (id != last_id) {
      last_id = id;
      const unsigned long long cmd =
          *(volatile unsigned long long *)((char *)cmds + (size_t)ic * sc);
      /* Sync first, then decide: the game's wait_until_synced() looks at this one field. */
      *(volatile unsigned long long *)((char *)sets + (size_t)ilast * ss) = id;
      /* The stub runs no simulation: a real product handles refresh/run with busy
         either net 0 or inside mode_run, and we are not in the product yet, so clear
         it explicitly. The new exit path leaves sim_busy at 1, and without this clear
         the UI keeps showing "running". */
      if (i_running >= 0)
        *(volatile unsigned long long *)((char *)sets +
                                         (size_t)i_running * ss) = 0;
#ifndef TC_NO_CAPTURE
      {
        /* Diagnostic: record every command the stub sees (refresh included) so a hang
           shows whether quit/stop arrived and whether it was reset or quit. */
        char kv[96];
        snprintf(kv, sizeof kv, "wait=cmd id=%llu cmd=%llu", id, cmd);
        lazy_plat_log(seq, "lazy", kv);
      }
#endif
      if (cmd == quit) {
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "wait=quit");
#endif
        lazy_plat_exit_thread();
      }
      if (cmd == run) {
        long long tv = 0;
        if (i_target_cmd >= 0)
          tv = (long long)*(
              volatile unsigned long long *)((char *)cmds +
                                             (size_t)i_target_cmd * sc);
        else if (i_target >= 0)
          tv = (long long)*(volatile unsigned long long *)((char *)sets +
                                                           (size_t)i_target *
                                                               ss);
        /* Remember the run target: a refresh during a long compile may overwrite the
           command, and a product started with only a replayed run command and no
           target runs no tick. The old protocol keeps the target in
           settings[sim_target_cycle], the new one in commands[ctl_target_cycle]. */
        g_job.run_target = tv;
#ifndef TC_NO_CAPTURE
        {
          const long long cv =
              (i_cycle >= 0)
                  ? (long long)*(
                        volatile unsigned long long *)((char *)sets +
                                                       (size_t)i_cycle * ss)
                  : 0;
          char kv[128];
          snprintf(kv, sizeof kv, "wait=run_seen target=%lld cycle=%lld", tv,
                   cv);
          lazy_plat_log(seq, "lazy", kv);
        }
#endif
        break;
      }
      if (cmd == reset) {
        /* Stop/reset: replicate the settings reset_sim() leaves for the game UI
           (sim_cycle=-1 and so on), or the stop button waits forever for the state to
           settle. */
        apply_mode_reset(sets, ss, i_cycle, i_result, pass, i_sc1, i_sc2,
                         i_running, ir, irr);
#ifndef TC_NO_CAPTURE
        lazy_plat_log(seq, "lazy", "wait=reset");
#endif
      }
      /* refresh: run no simulation, keep waiting for run. */
    }
    lazy_plat_sleep_1ms();
  }

  /* If a new job replaced this one while waiting (normally not: the game joins first), the old thread stands down. */
  lazy_plat_lock();
  if (g_job.generation != gen) {
    lazy_plat_unlock();
    lazy_plat_exit_thread();
  }
  lazy_plat_unlock();
}

/* The bridge itself, entered from the stub (x64: stack aligned and shadow space reserved; arm64: blr). Never returns. */
static void lazy_bridge_entry(void) {
  tc_result
      res; /* the game's 40-byte Result: the callback (shell) fills a tc_result, this thread reads it */
  void *exec = NULL;
  void *entry = NULL;
  int32_t seq = 0;
  /* The JIT thread is the sim thread: ask for P cores so it is not scheduled onto E cores (mac returns 0, no-op). */
  const int pcores = lazy_plat_pin_pcores();

  memset(&res, 0, sizeof res);

  /* Wait for the real run command per the game protocol; without protocol info it compiles immediately. */
  lazy_wait_for_run();

  lazy_plat_lock();
  seq = g_job.seq;

#ifndef TC_NO_CAPTURE
  if (pcores > 0) {
    char kv[32];
    snprintf(kv, sizeof kv, "pcores=%d", pcores);
    lazy_plat_log(seq, "pin", kv);
  }
#endif

  if (g_job.state == LAZY_STORED) {
    g_job.state = LAZY_COMPILING;

    char *src = g_job.src;
    int64_t len = g_job.len;
    void *raw = g_job.src_raw;
    int32_t flags = g_job.flags;
    int src_wrote = g_job.src_wrote;
    int32_t jseq = g_job.seq;
    tc_lazy_compile_fn fn = g_job.compile;

    /* Hold the lock across the compile so tc_lazy_store cannot free the source while
           it is being read. The game already guarantees no real concurrency here; the
           lock makes that independent of call ordering. */
    tc_build_status_begin(); /* the render thread starts drawing the compiling modal */
#ifndef TC_NO_CAPTURE
    lazy_plat_log(jseq, "lazy", "stage=compile");
#endif
    fn(&res, src, len, raw, flags, jseq, src_wrote);

    const unsigned long long olen = (unsigned long long)res.out.len;
    void *optr = (void *)res.out.p;
    const long long entry_off = (long long)res.entry_off;
    const int shape_ok =
        (res.err.len == 0 && olen >= 16 && olen <= (64ull << 20) &&
         optr != NULL && entry_off >= 0 &&
         (unsigned long long)entry_off <= olen - 8);
    if (shape_ok) {
      size_t exec_len = 0;
      /* Exactly like the game's jit: copy out_len bytes from out_ptr+8 (including
             the trailing 8 bytes of padding the product guarantees for the overread). */
      exec =
          lazy_plat_alloc_exec((const char *)optr + 8, (size_t)olen, &exec_len);
      if (exec) {
        entry = (char *)exec + entry_off;
        g_job.exec = exec;
        g_job.exec_len = exec_len;
        g_job.entry = entry;
        g_job.state = LAZY_READY;

        /* A refresh may have arrived during a long compile and overwritten the run we
           were waiting for; the product looks only at the current command, so it would
           do one refresh and stop and the user would have to press run again. If the
           current command is refresh (not stop/quit), write run back and point
           settings[sim_last_command_id] at the current id so the product enters
           case run on its first pass. */
        unsigned long long cid = 0, ccmd = 0;
        long long tgt = 0, cyc = 0;
        int replayed = 0, target_fixed = 0;
        if (g_job.protocol_ok) {
          volatile unsigned long long *cmds = g_job.commands;
          volatile unsigned long long *sets = g_job.settings;
          const int ic = g_job.idx_command;
          const int icid = g_job.idx_command_id;
          const int ilast = g_job.idx_last_command_id;
          const int icyc = g_job.idx_sim_cycle;
          const int itgt = g_job.idx_sim_target_cycle;
          const int ictgt = g_job.idx_cmd_target_cycle;
          const size_t sc = g_job.stride_command;
          const size_t ss = g_job.stride_setting;
          int max_ci = (ic > icid) ? ic : icid;
          if (ictgt > max_ci)
            max_ci = ictgt;
          int max_set = ilast;
          if (icyc > max_set)
            max_set = icyc;
          if (itgt > max_set)
            max_set = itgt;
          if (ic >= 0 && icid >= 0 && ilast >= 0 && sc >= 8 && ss >= 8 &&
              lazy_plat_mem_readable((const void *)cmds,
                                     (size_t)(max_ci + 1) * sc) &&
              lazy_plat_mem_readable((const void *)sets,
                                     (size_t)(max_set + 1) * ss)) {
            cid = *(volatile unsigned long long *)((char *)cmds +
                                                   (size_t)icid * sc);
            ccmd = *(volatile unsigned long long *)((char *)cmds +
                                                    (size_t)ic * sc);
            if (icyc >= 0)
              cyc = (long long)*(volatile unsigned long long *)((char *)sets +
                                                                (size_t)icyc *
                                                                    ss);
            if (ictgt >= 0)
              tgt = (long long)*(volatile unsigned long long *)((char *)cmds +
                                                                (size_t)ictgt *
                                                                    sc);
            else if (itgt >= 0)
              tgt = (long long)*(volatile unsigned long long *)((char *)sets +
                                                                (size_t)itgt *
                                                                    ss);
            if (ccmd == g_job.cmd_refresh &&
                g_job.cmd_run != g_job.cmd_refresh) {
              *(volatile unsigned long long *)((char *)cmds + (size_t)ic * sc) =
                  g_job.cmd_run;
              *(volatile unsigned long long *)((char *)sets +
                                               (size_t)ilast * ss) = cid;
              replayed = 1;
            }
            /* A refresh during a long compile may have overwritten the target; fixing only
               the run command leaves a wrong target and mode_run would run no tick.
               Restore the target remembered when run arrived (old protocol in
               settings[sim_target_cycle], new one in commands[ctl_target_cycle]). */
            if (replayed || ccmd == g_job.cmd_run) {
              if (ictgt >= 0 && g_job.run_target != tgt) {
                *(volatile unsigned long long *)((char *)cmds +
                                                 (size_t)ictgt * sc) =
                    (unsigned long long)g_job.run_target;
                tgt = g_job.run_target;
                target_fixed = 1;
              } else if (itgt >= 0 && g_job.run_target != tgt) {
                *(volatile unsigned long long *)((char *)sets +
                                                 (size_t)itgt * ss) =
                    (unsigned long long)g_job.run_target;
                tgt = g_job.run_target;
                target_fixed = 1;
              }
            }
          }
        }
#ifndef TC_NO_CAPTURE
        {
          char kv[256];
          snprintf(kv, sizeof kv,
                   "stage=exec bytes=%llu entry=%lld cmd_id=%llu cmd=%llu "
                   "replay=%d tfix=%d target=%lld cycle=%lld",
                   olen, entry_off, cid, ccmd, replayed, target_fixed, tgt,
                   cyc);
          lazy_plat_log(jseq, "lazy", kv);
        }
#else
        (void)replayed;
        (void)target_fixed;
        (void)tgt;
        (void)cyc;
#endif
      } else {
        g_job.state = LAZY_FAILED;
      }
    } else {
      g_job.state = LAZY_FAILED;
    }
  }

  int32_t st = g_job.state;
  if (st == LAZY_READY) {
    exec = g_job.exec;
    entry = g_job.entry;
    lazy_plat_unlock();
  } else if (st == LAZY_COMPILING) {
    /* another thread is compiling the same job (should not happen): wait for its result */
    lazy_plat_unlock();
    for (;;) {
      lazy_plat_sleep_1ms();
      lazy_plat_lock();
      st = g_job.state;
      if (st == LAZY_READY) {
        exec = g_job.exec;
        entry = g_job.entry;
      }
      lazy_plat_unlock();
      if (st == LAZY_READY)
        break;
      if (st != LAZY_COMPILING)
        lazy_fail(seq, "kind=InternalError detail=concurrent_compile_failed");
    }
  } else {
    lazy_plat_unlock();
    if (st == LAZY_EMPTY)
      lazy_fail(seq, "kind=InternalError detail=no_pending_source");
    else
      lazy_fail(seq, "kind=compile_failed detail=see_hook_log");
  }

  if (!entry)
    lazy_fail(seq, "kind=InternalError detail=no_entry");

  /* Success: retire the modal, then jump into the product (that never returns). */
  tc_build_status_success();
  (void)exec;

  /* The product entry aligns the stack and prepares its data, and never returns (ends in thread_exit). */
  ((void (*)(void))entry)();
  lazy_plat_exit_thread();
}
