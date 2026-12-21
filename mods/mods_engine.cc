/* mods_engine.cc - mod plugin loading, dispatch tables and MMIO routing.
 * Hot path (JIT thread) never allocates, locks or calls into the game:
 * tc_mods_mmio_write/read only do a table lookup + indirect call, and logs
 * are memcpy'd into a preallocated ring. Loading happens only in tc_mods_init
 * (dlopen takes the loader lock); uninitialized slots use the unclaimed
 * fallback instead of lazy loading. */
#include "mods_engine.hh"

/* tc_mods_desc_v1 carries no export attribute here: plugins define it and the
 * engine only dlsym's it (dllexport on an undefined declaration upsets the PE
 * linker). */
#define TC_MODS_ENGINE 1
#include "mods_abi.h"
#include "mods_loader.hh"
#include "mods_mmio_handler.hh" /* generated-code MMIO callbacks */

#include "config.hh" /* get_config_* bridge */

#include <algorithm>
#include <array>
#include <atomic>
#include <cctype>
#include <chrono>
#include <cstdarg>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <mutex>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace {

constexpr std::uint32_t kWindowBase = TC_MODS_WINDOW_BASE;
constexpr std::uint32_t kSlotCount = TC_MODS_SLOT_COUNT;
constexpr std::uint32_t kSlotMask = kSlotCount - 1;
constexpr std::uint32_t kNoOwner = 0xFFFFFFFFu;

using WriteFn = void (*)(std::uint64_t, std::uint64_t, std::uint32_t,
                         std::uint32_t);
using ReadFn = std::uint32_t (*)(std::uint64_t, std::uint64_t, std::uint32_t);

/* Log ring buffer.
 * Mods log from the JIT thread, where stdio or per-line append costs a syscall
 * per line; here only memcpy into a preallocated ring and drop when full (drop
 * count kept separately). Every line goes through the ring: the drain side
 * (tc_mods_drain_log on the render frame) forwards to the sink. Load-time lines
 * also enter the ring (support is injected after mods init).
 * One producer (JIT thread); the three-state flag prevents overwriting an
 * unread slot. */

constexpr std::size_t kLogSlots = 256;
constexpr std::size_t kLogText = 232; /* entry ~240 B, 256 entries ~61 KB */

struct LogEntry {
  std::atomic<std::uint32_t> state; /* 0 free / 1 writing / 2 readable */
  std::uint32_t len;
  char text[kLogText];
};

LogEntry g_log[kLogSlots];
std::atomic<std::uint32_t> g_log_pos{0};
std::atomic<std::uint32_t> g_log_dropped{0};

/* Fallback sink when none is set: offline harness / no-shell visibility
 * (stderr is invisible in the game). */
void sink_stderr(const char *line) {
  std::fprintf(stderr, "tc-compiler: %s\n", line);
}

/* Drain sink (not a hot-path exit). The shell points it at a support::log_line
 * wrapper so drained lines reach hook.log and the panel. Only called on the
 * drain side (render thread), may do file IO; never on the JIT path. */
std::atomic<void (*)(const char *)> g_drain_sink{&sink_stderr};

void log_line(const char *text) {
  const std::size_t len = std::strlen(text);
  const std::uint32_t pos = g_log_pos.fetch_add(1, std::memory_order_relaxed);
  LogEntry &e = g_log[pos % kLogSlots];
  if (e.state.load(std::memory_order_relaxed) != 0) { /* still unread */
    g_log_dropped.fetch_add(1, std::memory_order_relaxed);
    return;
  }
  e.state.store(1, std::memory_order_relaxed);
  const std::size_t n = len < kLogText - 1 ? len : kLogText - 1;
  std::memcpy(e.text, text, n);
  e.text[n] = '\0';
  e.len = static_cast<std::uint32_t>(n);
  e.state.store(2, std::memory_order_release);
}

void drain_to(void (*sink)(const char *)) {
  for (LogEntry &e : g_log) {
    if (e.state.load(std::memory_order_acquire) != 2)
      continue;
    sink(e.text);
    e.state.store(0, std::memory_order_release);
  }
  const std::uint32_t dropped =
      g_log_dropped.exchange(0, std::memory_order_relaxed);
  if (dropped != 0) {
    char buf[128];
    std::snprintf(buf, sizeof buf, "mod src=engine log dropped=%u (ring full)",
                  dropped);
    sink(buf); /* same token as mod lines */
  }
}

/* Single place that formats log lines: "mod src=<source> <text>", without a
 * timestamp (the shell drain bridge prepends the header via support::log_line).
 * Source is the mod name, or "engine" for engine messages. Keep text short
 * English. */
void make_line(const char *name, const char *msg, char *out, std::size_t cap) {
  std::snprintf(out, cap, "mod src=%s %.160s",
                (name != nullptr && name[0] != '\0') ? name : "?", msg);
}

void log_from_engine(const char *msg) {
  char buf[kLogText];
  make_line("engine", msg, buf, sizeof buf);
  log_line(buf);
}

/* Load-time logging goes to stderr (offline visibility) and into the ring
 * (drained into hook.log / panel). Direct support logging would no-op because
 * support::init runs after tc_mods_init. */
void init_log(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

void init_log(const char *fmt, ...) {
  char payload[kLogText];
  va_list ap;
  va_start(ap, fmt);
  std::vsnprintf(payload, sizeof payload, fmt, ap);
  va_end(ap);
  char line[kLogText];
  make_line("engine", payload, line, sizeof line);
  std::fprintf(stderr, "tc-compiler: %s\n", line);
  log_line(line);
}

/* One host view per mod.
 * log() takes no self argument, so mod identity comes from the function
 * pointer: kMaxMods generated log functions each bind their slot index. Extra
 * mods are rejected as too_many. Names point at static strings in the mod. */

constexpr std::uint32_t kMaxMods = 32;
const char *g_mod_name[kMaxMods] = {nullptr};
/* Mods may log during tc_mods_desc_v1 before desc->name is known; the dir-name
 * check guarantees name == desc->name, so pre-register the dir name segment
 * and switch to desc->name after validation. one.name is loop-local, hence
 * the static storage. */
std::string g_mod_name_storage[kMaxMods];

/* Backing store for snapshot strings: TcModsEngine holds const char* valid for
 * the process lifetime; one mod_dir per mod plus game_dir, all static. */
std::string g_mod_dir[kMaxMods];
std::string g_game_dir; /* empty = self dir unknown */

/* Static snapshot for TcModsEngine's read-only fields. */
constexpr char kEngineVersion[] = "1";
#if defined(_WIN32)
constexpr char kPlatform[] = "win";
#elif defined(__APPLE__)
constexpr char kPlatform[] = "mac";
#else
constexpr char kPlatform[] = "unix";
#endif

/* base/config bridge: called by mods at load time only; config has its own
 * mutex, never on the hot path. Missing keys return "" and off;
 * get_config_string returns config-owned storage, hence the static empty
 * fallback. */
const char *get_config_string_bridge(const char *section, const char *key) {
  static const std::string kEmpty;
  const std::string_view v =
      tc::config::Config::instance().get_string(section, key);
  return v.empty() ? kEmpty.c_str() : v.data();
}

bool get_config_bool_bridge(const char *section, const char *key) {
  return tc::config::Config::instance().get_bool(section, key);
}

/* Mod line: source is TcModsDesc.name (make_line formats). */
void log_from_mod(std::uint32_t idx, const char *msg) {
  const char *name =
      (idx < kMaxMods && g_mod_name[idx] != nullptr) ? g_mod_name[idx] : "?";
  char buf[kLogText];
  make_line(name, msg, buf, sizeof buf);
  log_line(buf);
}

template <std::uint32_t N> void engine_log_at(const char *msg) {
  log_from_mod(N, msg);
}

template <std::size_t... I>
constexpr std::array<TcModsEngine, sizeof...(I)>
make_engines(std::index_sequence<I...>) {
  /* Designated initializer pins .log: it is no longer the first member, so a
     * positional initializer would assign it to engine_version. Other members
     * are zero-initialized and filled by init_locked. */
  return {
      {TcModsEngine{.log = &engine_log_at<static_cast<std::uint32_t>(I)>}...}};
}

std::array<TcModsEngine, kMaxMods> g_engines =
    make_engines(std::make_index_sequence<kMaxMods>{});
/* Not constexpr: init_locked writes snapshot fields and mod_dir. The log
 * field stays a compile-time constant (identity via function pointer). */

/* Unclaimed address fallback.
 * Pre-filled into the dispatch tables so hot-path dispatch never checks null.
 * Prototype behavior: write logs (rate-limited), read returns
 * 0xCAFE0000 | byte offset in window. */

constexpr long kUnclaimedLimit = 32;
std::atomic<long> g_unclaimed{0};

void unclaimed_write(std::uint64_t comp_base, std::uint64_t comp_size,
                     std::uint32_t slot, std::uint32_t value) {
  const long n = g_unclaimed.fetch_add(1, std::memory_order_relaxed) + 1;
  if (n > kUnclaimedLimit) {
    if (n == kUnclaimedLimit + 1) {
      char buf[64];
      std::snprintf(buf, sizeof buf, "mmio unclaimed >%ld, muted",
                    kUnclaimedLimit);
      log_from_engine(buf);
    }
    return;
  }
  char buf[kLogText];
  std::snprintf(buf, sizeof buf,
                "mmio-wr unclaimed slot=0x%x comp=0x%llx size=0x%llx val=0x%x",
                slot, static_cast<unsigned long long>(comp_base),
                static_cast<unsigned long long>(comp_size),
                static_cast<unsigned>(value));
  log_from_engine(buf);
}

std::uint32_t unclaimed_read(std::uint64_t /*comp_base*/,
                             std::uint64_t /*comp_size*/, std::uint32_t slot) {
  const long n = g_unclaimed.fetch_add(1, std::memory_order_relaxed) + 1;
  if (n <= kUnclaimedLimit) {
    char buf[96];
    std::snprintf(buf, sizeof buf, "mmio-rd unclaimed slot=0x%x -> 0x%x", slot,
                  static_cast<unsigned>(0xCAFE0000u | (slot * 4u)));
    log_from_engine(buf);
  }
  return 0xCAFE0000u | (slot * 4u);
}

/* Dispatch tables.
 * Both tables hold valid function pointers from static init: unregistered slots
 * point at the unclaimed handlers, init only overlays plugin ranges. Hot-path
 * dispatch needs no null check or initialized flag. init must run before any
 * MMIO call (shell guarantees it). */

template <typename Fn, std::size_t N> struct DefaultTable {
  Fn slot[N];
  constexpr explicit DefaultTable(Fn def) : slot{} {
    for (std::size_t i = 0; i < N; ++i)
      slot[i] = def;
  }
  Fn &operator[](std::size_t i) { return slot[i]; }
  const Fn &operator[](std::size_t i) const { return slot[i]; }
};

struct ModEntry {
  const TcModsDesc *desc;
  std::uint32_t slot_begin; /* inclusive */
  std::uint32_t slot_end;   /* exclusive */
};

DefaultTable<WriteFn, kSlotCount> g_wtable{&unclaimed_write};
DefaultTable<ReadFn, kSlotCount> g_rtable{&unclaimed_read};

bool in_window(std::uint64_t addr) {
  return addr >= kWindowBase && addr <= TC_MODS_WINDOW_END;
}

/* Validate one desc; return a reason string on failure (logged). */
bool validate(const TcModsDesc *d, std::string *why) {
  if (d == nullptr) {
    *why = "no_desc";
    return false;
  }
  if (!in_window(d->addr_base) || !in_window(d->addr_end)) {
    *why = "range_oob";
    return false;
  }
  if (d->addr_base >= d->addr_end) {
    *why = "empty_range";
    return false;
  }
  if (((d->addr_base - kWindowBase) & 3u) != 0 || (d->addr_end & 3u) != 0) {
    *why = "unaligned";
    return false;
  }
  if (d->write == nullptr && d->read == nullptr) {
    *why = "no_handler";
    return false;
  }
  return true;
}

/* Deployment directory name: <hex begin>-<hex end>-<name>, e.g.
 * ffff0000-ffff0020-semihost. begin/end are the MMIO window [begin, end);
 * hex without prefix, case-insensitive; begin 8 digits, end 8-9 digits (up to
 * 0x100000000); name matches ^[a-z0-9_]+$ case-insensitively. Shape check only;
 * range and desc consistency are checked by the loader. */
bool parse_dirname(const std::string &s, std::uint64_t *begin,
                   std::uint64_t *end, std::string *name) {
  const std::size_t d1 = s.find('-');
  if (d1 == std::string::npos)
    return false;
  const std::size_t d2 = s.find('-', d1 + 1);
  if (d2 == std::string::npos)
    return false;
  const std::string b = s.substr(0, d1);
  const std::string e = s.substr(d1 + 1, d2 - d1 - 1);
  *name = s.substr(d2 + 1);
  if (b.size() != 8 || e.size() < 8 || e.size() > 9 || name->empty())
    return false;
  const auto is_hex = [](char c) {
    return std::isxdigit(static_cast<unsigned char>(c)) != 0;
  };
  const auto is_name = [](char c) {
    return std::isalnum(static_cast<unsigned char>(c)) != 0 || c == '_';
  };
  for (char c : b)
    if (!is_hex(c))
      return false;
  for (char c : e)
    if (!is_hex(c))
      return false;
  for (char c : *name)
    if (!is_name(c))
      return false;
  *begin = std::strtoull(b.c_str(), nullptr, 16);
  *end = std::strtoull(e.c_str(), nullptr, 16);
  return true;
}

/* Case-insensitive equality (no strcasecmp on Windows). */
bool eq_ci(const char *a, const char *b) {
  while (*a != '\0' && *b != '\0') {
    if (std::tolower(static_cast<unsigned char>(*a)) !=
        std::tolower(static_cast<unsigned char>(*b)))
      return false;
    ++a;
    ++b;
  }
  return *a == '\0' && *b == '\0';
}

void init_locked(const char *dir) {
  /* Common snapshot fields are filled before any desc fn: mods cache the pointer
     * in tc_mods_desc_v1 and read it later, so it cannot be filled after
     * registration. */
  g_game_dir = tc::mods::Loader::self_dir();
  for (auto &e : g_engines) {
    e.engine_version = kEngineVersion;
    e.game_dir = g_game_dir.c_str();
    e.platform = kPlatform;
    e.get_config_string = &get_config_string_bridge;
    e.get_config_bool = &get_config_bool_bridge;
  }

  const std::string mods_dir = (dir != nullptr && dir[0] != '\0')
                                   ? std::string(dir)
                                   : tc::mods::Loader::join(g_game_dir, "mods");

  std::vector<ModEntry> mods;
  std::vector<std::uint32_t> owner(kSlotCount, kNoOwner);
  std::vector<void *> handles; /* never dlclose; keep references alive */

  /* Layout: mods/<hex begin>-<hex end>-<name>/<name>.dylib. The dir name is the
       * address map: begin/end/name must all match the plugin's desc. */
  struct One {
    std::string sub;     /* full subdir path */
    std::string dirname; /* dir name for logs */
    std::uint64_t begin;
    std::uint64_t end;
    std::string name;
  };
  long skipped = 0;
  std::vector<One> dirs;
  for (const std::string &sub : tc::mods::Loader::list_dirs(mods_dir)) {
    One one;
    one.sub = sub;
    one.dirname = tc::mods::Loader::base_name(sub);
    if (!parse_dirname(one.dirname, &one.begin, &one.end, &one.name)) {
      init_log("skip=%s reason=dirname_format", one.dirname.c_str());
      ++skipped;
      continue;
    }
    dirs.push_back(std::move(one));
  }
  /* Sort by numeric begin: lower address claims first (first loaded wins);
       * tie-break by path so the result is deterministic. */
  std::sort(dirs.begin(), dirs.end(), [](const One &a, const One &b) {
    if (a.begin != b.begin)
      return a.begin < b.begin;
    return a.sub < b.sub;
  });
  init_log("dirs=%llu", (unsigned long long)dirs.size());

  for (const One &one : dirs) {
    /* Library file name (without extension) equals the dir name segment,
             * case-insensitive; exactly one library per dir, otherwise skip before open. */
    const std::vector<std::string> libs = tc::mods::Loader::list(one.sub);
    if (libs.size() > 1) {
      init_log("skip=%s reason=dirname_multi_lib", one.dirname.c_str());
      ++skipped;
      continue;
    }
    if (libs.empty())
      continue; /* skip empty dir silently */
    /* Log only the file name; the base name identifies the plugin. */
    const std::string file = tc::mods::Loader::base_name(libs[0]);
    const std::string suffix = tc::mods::Loader::kSuffix;
    const std::string stem = file.substr(0, file.size() - suffix.size());
    if (!eq_ci(stem.c_str(), one.name.c_str())) {
      init_log("skip=%s reason=dirname_filename_mismatch", file.c_str());
      ++skipped;
      continue;
    }
    void *h = tc::mods::Loader::open(libs[0].c_str());
    if (h == nullptr) {
      init_log("skip=%s reason=open_failed", file.c_str());
      ++skipped;
      continue;
    }
    auto *fn = reinterpret_cast<const TcModsDesc *(*)(const TcModsEngine *)>(
        tc::mods::Loader::symbol(h, "tc_mods_desc_v1"));
    if (fn == nullptr) {
      init_log("skip=%s reason=no_symbol", file.c_str());
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    if (mods.size() >= kMaxMods) { /* fixed-size host view table */
      init_log("skip=%s reason=too_many(max=%u)", file.c_str(), kMaxMods);
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    /* Each mod gets its own host view instance: log() has no self argument, so
         * identity is by function pointer. mod_dir must be ready before desc fn
         * (mods store TcModsEngine* and read it later). The name is pre-registered
         * from the dir name so desc-fn logs carry the plugin name. */
    const auto idx = static_cast<std::uint32_t>(mods.size());
    g_mod_dir[idx] = one.sub;
    g_mod_name_storage[idx] = one.name;
    g_mod_name[idx] = g_mod_name_storage[idx].c_str();
    g_engines[idx].mod_dir = g_mod_dir[idx].c_str();
    const TcModsDesc *desc = fn(&g_engines[idx]);
    std::string why;
    if (!validate(desc, &why)) {
      init_log("skip=%s reason=%s", file.c_str(), why.c_str());
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    /* Remaining identity checks: dir begin/end equal desc absolute addresses, and
             * name equals desc.name (addresses numerically, name case-insensitive). */
    if (desc->addr_base != one.begin) {
      init_log("skip=%s reason=dirname_begin_mismatch", file.c_str());
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    if (desc->addr_end != one.end) {
      init_log("skip=%s reason=dirname_end_mismatch", file.c_str());
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    if (desc->name == nullptr || !eq_ci(desc->name, one.name.c_str())) {
      init_log("skip=%s reason=dirname_name_mismatch", file.c_str());
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }
    g_mod_name[idx] = desc->name;  /* point at mod's static name */
    const char *name = desc->name; /* non-null by identity check */
    const auto begin =
        static_cast<std::uint32_t>((desc->addr_base - kWindowBase) / 4);
    const auto end =
        static_cast<std::uint32_t>((desc->addr_end - kWindowBase) / 4);

    /* Conflict: scan occupancy of this range. One slot has one owner; reject the
             * whole mod, no partial load. */
    std::uint32_t clash = kNoOwner;
    for (std::uint32_t i = begin; i < end && clash == kNoOwner; ++i) {
      if (owner[i] != kNoOwner)
        clash = owner[i];
    }
    if (clash != kNoOwner) {
      init_log("skip=%s name=%s reason=overlap(kept by %s)", file.c_str(), name,
               (clash < mods.size() && mods[clash].desc->name != nullptr)
                   ? mods[clash].desc->name
                   : "?");
      tc::mods::Loader::close(h);
      ++skipped;
      continue;
    }

    for (std::uint32_t i = begin; i < end; ++i) {
      /* Only overwrite directions the mod supports; the other keeps the unclaimed handler. */
      if (desc->write != nullptr)
        g_wtable[i] = desc->write;
      if (desc->read != nullptr)
        g_rtable[i] = desc->read;
      owner[i] = idx;
    }
    mods.push_back(ModEntry{desc, begin, end});
    handles.push_back(h);

    init_log("load=%s version=%s 0x%llx..0x%llx %s%s", file.c_str(),
             desc->version != nullptr ? desc->version : "?",
             static_cast<unsigned long long>(desc->addr_base),
             static_cast<unsigned long long>(desc->addr_end),
             desc->write != nullptr ? "w" : "-",
             desc->read != nullptr ? "r" : "-");
  }

  /* Dispatch tables are filled (unclaimed defaults remain). Never dlclose so
       * table pointers stay valid; handles just keep references. */
  (void)handles;

  std::uint32_t used = 0;
  for (std::uint32_t i = 0; i < kSlotCount; ++i) {
    if (owner[i] != kNoOwner)
      ++used;
  }
  init_log("loaded=%u skipped=%ld slots used=%u/%u",
           static_cast<unsigned>(mods.size()), skipped, used, kSlotCount);
}

std::once_flag g_once;

} // namespace

void tc_mods_init(const char *dir) {
  std::call_once(g_once, [dir]() { init_locked(dir); });
}

void tc_mods_set_log_sink(void (*sink)(const char *)) {
  g_drain_sink.store(sink ? sink : &sink_stderr, std::memory_order_release);
}

/* Drain ring once per frame from the render thread; each line goes to
 * g_drain_sink or stderr. */
void tc_mods_drain_log(void) {
  drain_to(g_drain_sink.load(std::memory_order_acquire));
}

/* No extern "C": the shell and cli include mods_engine.hh and link C++
 * directly; these names are never looked up by name. Only plugin ABI and
 * codegen extern names need C linkage. */
void tc_mods_mmio_write(uint64_t comp_base, uint64_t comp_size, uint64_t addr,
                        uint64_t value) {
  const std::uint32_t slot =
      static_cast<std::uint32_t>(addr - kWindowBase) >> 2 & kSlotMask;
  g_wtable[slot](comp_base, comp_size, slot, static_cast<std::uint32_t>(value));
}

uint32_t tc_mods_mmio_read(uint64_t comp_base, uint64_t comp_size,
                           uint64_t addr) {
  const std::uint32_t slot =
      static_cast<std::uint32_t>(addr - kWindowBase) >> 2 & kSlotMask;
  return g_rtable[slot](comp_base, comp_size, slot);
}

/* Initialization is driven by the shell: compile_hook_win.cc mods_once_fn
 * (InitOnceExecuteOnce) and compile_hook_mac.cc resolve_once (pthread_once),
 * both on the first compile() on a non-JIT thread. A constructor would dlopen
 * under the loader lock (deadlock risk) and differ across platforms. */
