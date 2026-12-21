/* support_win.cc - Windows implementation of the mechanism layer (tc::support,
 * see support.hh). Byte format is frozen: hook.log line (`HH:MM:SS-<id>-` +
 * payload, tabs to spaces, CRLF), dump name (`hook_<tag>_<seq><ext>`), purge
 * list (hook.log + .si/.bin/.tsv/.ll); libs/hook_log.py parses the same bytes,
 * so any change is a contract change. purge_captures takes a dir (the shell
 * passes paths().dump_dir); an overlong log line is dropped whole and an empty
 * log_dir makes log_line a full no-op, same as mac.
 */
#include "support.hh"

/* clang-format off */
#include <windows.h>

#include "paths.hh" /* tc::config::module_dir (base/config, no ini read) */

#include <cstdio>
#include <cstring>
#include <vector>
/* clang-format on */

namespace tc::support {
namespace {

/* Effective path table injected by init; empty = service off, silent no-op. */
Paths g_paths;

constexpr char kSep = '\\';

std::string join(const char *dir,
                 const char *name) { /* dir has no trailing sep */
  return std::string(dir) + kSep + name;
}

/* Creates dirs level by level (same as mac's make_dirs, with '\\'). */
bool ensure_dirs(const char *path) {
  std::string tmp(path);
  if (tmp.empty())
    return false;
  tmp.push_back(kSep);
  for (size_t i = 1; i < tmp.size(); ++i) {
    if (tmp[i] != kSep)
      continue;
    tmp[i] = '\0';
    const bool ok = CreateDirectoryA(tmp.c_str(), NULL) ||
                    GetLastError() == ERROR_ALREADY_EXISTS;
    if (!ok)
      return false;
    tmp[i] = kSep;
  }
  return CreateDirectoryA(tmp.c_str(), NULL) ||
         GetLastError() == ERROR_ALREADY_EXISTS;
}

/* Case-insensitive file extension match. */
int ends_with_ci(const char *name, const char *ext) {
  int ln = lstrlenA(name), le = lstrlenA(ext);
  return ln >= le && lstrcmpiA(name + ln - le, ext) == 0;
}

/* System CNG (bcrypt.dll) bound on demand: sha256 does not link -lbcrypt,
 * which would need the toolchain import library. Only 7 functions, declared
 * here instead of including <bcrypt.h>: LoadLibrary + GetProcAddress once on
 * first use, then a static flag per call (same pattern as load_real).
 * Concurrent first use may load twice, harmless like load_real. */
#define CNG_DLL "bcrypt.dll"
#define CNG_SHA256 L"SHA256"
#define CNG_OBJECT_LENGTH L"ObjectLength"

typedef LONG(WINAPI *cng_open_t)(void **alg, LPCWSTR id, LPCWSTR impl,
                                 ULONG flags);
typedef LONG(WINAPI *cng_prop_t)(void *obj, LPCWSTR prop, PUCHAR out,
                                 ULONG outlen, ULONG *got, ULONG flags);
typedef LONG(WINAPI *cng_create_t)(void *alg, void **hash, PUCHAR buf,
                                   ULONG buflen, PUCHAR secret, ULONG secretlen,
                                   ULONG flags);
typedef LONG(WINAPI *cng_data_t)(void *hash, PUCHAR in, ULONG inlen,
                                 ULONG flags);
typedef LONG(WINAPI *cng_finish_t)(void *hash, PUCHAR out, ULONG outlen,
                                   ULONG flags);
typedef LONG(WINAPI *cng_destroy_t)(void *hash);
typedef LONG(WINAPI *cng_close_t)(void *alg, ULONG flags);

struct {
  int state; /* 0 = untried, 1 = ok, -1 = unavailable */
  cng_open_t open_alg;
  cng_prop_t get_prop;
  cng_create_t create_hash;
  cng_data_t hash_data;
  cng_finish_t finish_hash;
  cng_destroy_t destroy_hash;
  cng_close_t close_alg;
} g_cng;

bool cng_bind() {
  if (g_cng.state != 0)
    return g_cng.state > 0;
  HMODULE m = LoadLibraryA(CNG_DLL);
  if (m != NULL) {
    g_cng.open_alg =
        (cng_open_t)GetProcAddress(m, "BCryptOpenAlgorithmProvider");
    g_cng.get_prop = (cng_prop_t)GetProcAddress(m, "BCryptGetProperty");
    g_cng.create_hash = (cng_create_t)GetProcAddress(m, "BCryptCreateHash");
    g_cng.hash_data = (cng_data_t)GetProcAddress(m, "BCryptHashData");
    g_cng.finish_hash = (cng_finish_t)GetProcAddress(m, "BCryptFinishHash");
    g_cng.destroy_hash = (cng_destroy_t)GetProcAddress(m, "BCryptDestroyHash");
    g_cng.close_alg =
        (cng_close_t)GetProcAddress(m, "BCryptCloseAlgorithmProvider");
  }
  if (m == NULL || g_cng.open_alg == NULL || g_cng.get_prop == NULL ||
      g_cng.create_hash == NULL || g_cng.hash_data == NULL ||
      g_cng.finish_hash == NULL || g_cng.destroy_hash == NULL ||
      g_cng.close_alg == NULL) {
    g_cng.state = -1;
    if (m != NULL)
      FreeLibrary(m);
    return false;
  }
  g_cng.state = 1;
  return true;
}

} // namespace

std::string module_dir() {
  /* Path logic lives in base/config (paths.hh): UTF-8, trailing separator, no
   * ini read. */
  return tc::config::module_dir();
}

void *load_real(const char *real_name) {
  /* Must derive the dll dir from this module's own path, not just the
   * filename: relative paths resolve against the host CWD, which may differ
   * and broke offline calls. Concurrent first use may load twice, harmless
   * (+1 refcount). */
  HMODULE real = NULL;
  if (const std::string dir = module_dir(); !dir.empty()) {
    const std::string real_path = dir + real_name;
    real = LoadLibraryA(real_path.c_str());
  }
  if (real == NULL)
    real = LoadLibraryA(real_name); /* fallback: current directory */
  return (void *)real; /* on NULL the last error is 126/193, for the caller */
}

void *module_symbol(void *handle, const char *name) {
  if (handle == NULL || name == NULL)
    return NULL;
  return (void *)GetProcAddress((HMODULE)handle,
                                name); /* missing export = 127 */
}

long next_seq() {
  /* Kept in this layer, not in callers: capture file ids must be unique across
   * whichever layer is recording. */
  static LONG g_seq = 0;
  return InterlockedIncrement(&g_seq);
}

void init(const Paths &p) { g_paths = p; }
const Paths &paths() { return g_paths; }

int ensure_dir(const char *dir) {
  if (dir == NULL || dir[0] == '\0')
    return -1;
  return ensure_dirs(dir) ? 0 : -1;
}

int write_file(const char *dir, const char *name, const void *data,
               size_t len) {
  if (dir == NULL || name == NULL || (data == NULL && len != 0))
    return -1;
  if (!ensure_dirs(dir))
    return -1;
  const std::string full = join(dir, name);
  FILE *f =
      fopen(full.c_str(), "wb"); /* whole-byte overwrite (stdio, like mac) */
  if (f == NULL)
    return -1;
  size_t wrote = (len == 0) ? 0 : fwrite(data, 1, len, f);
  int bad = ferror(f) != 0;
  if (fclose(f) != 0)
    bad = 1;
  return (bad || wrote != len) ? -1 : 0;
}

int file_missing(const char *dir, const char *name) {
  if (dir == NULL || name == NULL)
    return 1;
  const DWORD attrs = GetFileAttributesA(join(dir, name).c_str());
  return (attrs != INVALID_FILE_ATTRIBUTES) ? 0 : 1;
}

int append_line(const char *dir, const char *name, const char *line) {
  if (dir == NULL || name == NULL || line == NULL)
    return -1;
  if (!ensure_dirs(dir))
    return -1;
  /* Append semantics come from FILE_APPEND_DATA / OPEN_ALWAYS: two processes
   * may write the same file without clobbering each other. */
  HANDLE h =
      CreateFileA(join(dir, name).c_str(), FILE_APPEND_DATA, FILE_SHARE_READ,
                  NULL, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
  if (h == INVALID_HANDLE_VALUE)
    return -1;
  const size_t len = strlen(line);
  DWORD w = 0;
  BOOL ok = WriteFile(h, line, (DWORD)len, &w, NULL) && w == (DWORD)len;
  const char nl = '\n';
  if (ok)
    ok = WriteFile(h, &nl, 1, &w, NULL) && w == 1;
  CloseHandle(h);
  return ok ? 0 : -1;
}

int dump(const char *tag, const char *ext, const void *p, long long n,
         long seq) {
  if (p == NULL || n <= 0 || n > (64LL << 20) || g_paths.dump_dir.empty())
    return 0;
  CreateDirectoryA(g_paths.dump_dir.c_str(), NULL); /* already exists = fine */

  /* Name (same as mac): `dump_dir/hook_<tag>_<seq><ext>`. */
  char digits[16];
  sprintf(digits, "%03ld", seq);
  const std::string full =
      join(g_paths.dump_dir.c_str(),
           (std::string("hook_") + tag + "_" + digits + ext).c_str());

  HANDLE h = CreateFileA(full.c_str(), GENERIC_WRITE, FILE_SHARE_READ, NULL,
                         CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
  if (h == INVALID_HANDLE_VALUE)
    return 0;
  DWORD written = 0;
  BOOL ok = WriteFile(h, p, (DWORD)n, &written, NULL);
  CloseHandle(h);
  return ok && written == (DWORD)n;
}

/* Log tap (panel mirror): each line also goes to the consumer, so the screen
 * shows the same content. Callback must be fast, non-blocking, never throw;
 * NULL detaches. */
static log_tap g_log_tap = nullptr;

void set_log_tap(log_tap tap) { g_log_tap = tap; }

void log_line(long seq, const char *payload) {
  if (payload == NULL || g_paths.log_dir.empty())
    return; /* log_dir not injected = service off: full no-op including tap */

  /* Header `HH:MM:SS-<id>-`; an overlong payload drops the whole line (the
   * 320-byte buffer is shared with the tap; mac's rule). */
  SYSTEMTIME st;
  GetLocalTime(&st);
  char line[320];
  int n = sprintf(line, "%02d:%02d:%02d-%03ld-%s", st.wHour, st.wMinute,
                  st.wSecond, seq, payload);
  if (n <= 0 || n >= (int)sizeof line)
    return;
  /* Caller detail may contain tabs: write spaces so the panel sees columns. */
  for (int i = 0; i < n; ++i) {
    if (line[i] == '\t')
      line[i] = ' ';
  }
  n += sprintf(line + n, "\r\n");

  /* Append (OPEN_ALWAYS + FILE_APPEND_DATA): two processes may write hook.log
   * at once and the system keeps appends atomic. Write failures never affect
   * the tap. */
  HANDLE h = CreateFileA(join(g_paths.log_dir.c_str(), "hook.log").c_str(),
                         FILE_APPEND_DATA, FILE_SHARE_READ, NULL, OPEN_ALWAYS,
                         FILE_ATTRIBUTE_NORMAL, NULL);
  if (h != INVALID_HANDLE_VALUE) {
    DWORD w = 0;
    WriteFile(h, line, (DWORD)n, &w, NULL);
    CloseHandle(h);
  }

  /* Tap runs after the file write (tap failures cannot affect hook.log); strip
   * the CR-LF. */
  if (g_log_tap != NULL && n > 0) {
    char tap[320];
    int m = n;
    while (m > 0 && (line[m - 1] == '\n' || line[m - 1] == '\r'))
      m--;
    if (m > 0) {
      memcpy(tap, line, (size_t)m);
      tap[m] = '\0';
      g_log_tap(tap);
    }
  }
}

void log(long seq, const char *event, const char *kv) {
  char payload[320];
  /* `%-4s`: pad event with trailing spaces to 4 columns (left aligned; `%4s`
   * would prepend spaces instead). Callers guarantee event <= 4 letters. */
  if (kv != NULL && kv[0] != '\0')
    sprintf(payload, "%-4s %s", event, kv);
  else
    sprintf(payload, "%-4s", event);
  log_line(seq, payload);
}

/* Lowercase SHA-256 hex (64 chars + NUL), failure leaves out untouched (the
 * caller's "-" stays). Uses system CNG so the fingerprint matches Python
 * hashlib character for character. */
void sha256_hex(const void *p, size_t n, char *out) {
  if (p == NULL || n == 0 || n > (64LL << 20))
    return;
  if (!cng_bind())
    return;
  void *alg = NULL;
  void *hash = NULL;
  PUCHAR obj = NULL;
  ULONG objlen = 0, got = 0;
  UCHAR digest[32];
  if (g_cng.open_alg(&alg, CNG_SHA256, NULL, 0) != 0)
    return;
  if (g_cng.get_prop(alg, CNG_OBJECT_LENGTH, (PUCHAR)&objlen, sizeof(objlen),
                     &got, 0) != 0)
    goto done;
  obj = (PUCHAR)HeapAlloc(GetProcessHeap(), 0, objlen);
  if (obj == NULL)
    goto done;
  if (g_cng.create_hash(alg, &hash, obj, objlen, NULL, 0, 0) != 0)
    goto done;
  if (g_cng.hash_data(hash, (PUCHAR)p, (ULONG)n, 0) != 0)
    goto done;
  if (g_cng.finish_hash(hash, digest, (ULONG)sizeof(digest), 0) != 0)
    goto done;
  {
    static const char *hex = "0123456789abcdef";
    for (int i = 0; i < 32; i++) {
      out[i * 2] = hex[digest[i] >> 4];
      out[i * 2 + 1] = hex[digest[i] & 0x0F];
    }
    out[64] = '\0';
  }
done:
  if (hash != NULL)
    g_cng.destroy_hash(hash);
  if (obj != NULL)
    HeapFree(GetProcessHeap(), 0, obj);
  g_cng.close_alg(alg, 0);
}

/* Ids restart at 1 per load: stale files from the previous session would
 * collide with new captures of the same id and be indistinguishable. Deletes
 * only files in this dir, no subdirs. Safe inside DllMain (FindFirstFile and
 * DeleteFile do not touch the loader), though the shell calls it before the
 * first compile. */
void purge_captures(const char *dir) {
  if (dir == NULL || dir[0] == '\0')
    return;
  char pat[MAX_PATH], path[MAX_PATH];
  WIN32_FIND_DATAA fd;
  lstrcpynA(pat, dir, (int)(sizeof pat - 2));
  lstrcatA(pat, "\\*");
  HANDLE h = FindFirstFileA(pat, &fd);
  if (h == INVALID_HANDLE_VALUE)
    return; /* dir does not exist yet, nothing to clean */
  do {
    if (fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)
      continue; /* skip subdirs */
    /* hook.log goes with the captures: it records one session (ids restart per
     * load), so keeping old same-id lines misattributes lookups. */
    if (lstrcmpiA(fd.cFileName, "hook.log") != 0 &&
        !ends_with_ci(fd.cFileName, ".si") &&
        !ends_with_ci(fd.cFileName, ".bin") &&
        !ends_with_ci(fd.cFileName, ".tsv") &&
        !ends_with_ci(fd.cFileName, ".ll"))
      continue; /* same list as captures */
    lstrcpynA(path, dir, (int)(sizeof path - 1));
    lstrcatA(path, "\\");
    lstrcatA(path, fd.cFileName);
    DeleteFileA(path);
  } while (FindNextFileA(h, &fd));
  FindClose(h);
}

/* Pins the current thread to P-cores: on hybrid CPUs P-cores have a higher
 * EfficiencyClass (larger value = faster on Windows; 14600KF: P=1, E=0). Keeps
 * only the higher tier in the current processor group. Returns 0 (no-op) when
 * not hybrid, topology is unavailable, or a call fails. Returns physical
 * P-core count, not logical. */
int pin_current_thread_to_pcores() {
  DWORD len = 0;
  ::GetLogicalProcessorInformationEx(RelationProcessorCore, nullptr, &len);
  if (::GetLastError() != ERROR_INSUFFICIENT_BUFFER || len == 0)
    return 0;
  std::vector<unsigned char> buf(len);
  auto *info =
      reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(buf.data());
  if (!::GetLogicalProcessorInformationEx(RelationProcessorCore, info, &len))
    return 0;

  /* Only bind when a P/E split exists: one EfficiencyClass means no split. */
  BYTE lo = 0, hi = 0;
  bool first = true;
  for (DWORD off = 0; off < len;) {
    auto *e = reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(
        buf.data() + off);
    if (e->Size == 0)
      break;
    if (e->Relationship == RelationProcessorCore) {
      const BYTE c = e->Processor.EfficiencyClass;
      if (first) {
        lo = hi = c;
        first = false;
      } else {
        if (c < lo)
          lo = c;
        if (c > hi)
          hi = c;
      }
    }
    off += e->Size;
  }
  if (first || lo == hi)
    return 0;

  GROUP_AFFINITY cur{};
  if (!::GetThreadGroupAffinity(::GetCurrentThread(), &cur))
    return 0;

  DWORD_PTR mask = 0;
  int cores = 0;
  for (DWORD off = 0; off < len;) {
    auto *e = reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(
        buf.data() + off);
    if (e->Size == 0)
      break;
    if (e->Relationship == RelationProcessorCore &&
        e->Processor.EfficiencyClass == hi) {
      for (WORD g = 0; g < e->Processor.GroupCount; ++g) {
        if (e->Processor.GroupMask[g].Group == cur.Group) {
          mask |= e->Processor.GroupMask[g].Mask;
          ++cores;
          break;
        }
      }
    }
    off += e->Size;
  }
  if (mask == 0 || cores == 0)
    return 0;
  if (::SetThreadAffinityMask(::GetCurrentThread(), mask) == 0)
    return 0;
  return cores;
}

} // namespace tc::support
