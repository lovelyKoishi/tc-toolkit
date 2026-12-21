/* support_mac.cc - macOS implementation of the mechanism layer (tc::support,
 * see support.hh). Same as the Windows version except system primitives:
 * dlopen/dlsym instead of LoadLibraryA/GetProcAddress, and the stand-in path
 * derives from this dylib via dladdr. hook.log bytes are identical (parsed by
 * libs/hook_log.py) except the line ending: \n here, \r\n on win; both are read.
 */
#define _DARWIN_C_SOURCE

#include "support.hh"

#include "paths.hh" /* tc::config::module_dir (base/config, no ini read) */

#include <CommonCrypto/CommonDigest.h>
#include <dirent.h>
#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#include <limits.h>

namespace tc::support {
namespace {

constexpr char kSep = '/';

/* Effective path table: injected by init (deep copy). */
Paths g_paths;

/* This dylib's own directory; dladdr reports the load path, so it works
 * wherever deployed. */
bool own_dir_fill(std::string &out) { /* trailing separator */
  Dl_info info;
  if (dladdr((void *)&module_dir, &info) == 0 || info.dli_fname == NULL)
    return false;
  const char *slash = strrchr(info.dli_fname, kSep);
  if (slash == NULL)
    return false;
  out.assign(info.dli_fname, slash - info.dli_fname + 1);
  return true;
}

std::string join(const char *dir,
                 const char *name) { /* dir has no trailing sep */
  return std::string(dir) + kSep + name;
}

static int path_join_buf(char *buf, size_t cap, const char *dir,
                         const char *name) {
  int n = snprintf(buf, cap, "%s%c%s", dir, kSep, name);
  return (n > 0 && (size_t)n < cap) ? 0 : -1;
}

static int make_dirs(const char *path) {
  char tmp[PATH_MAX];
  size_t n = strlen(path);
  if (n == 0 || n + 1 > sizeof tmp)
    return -1;
  memcpy(tmp, path, n + 1);
  for (char *p = tmp + 1; *p != '\0'; p++) {
    if (*p != kSep)
      continue;
    *p = '\0';
    if (mkdir(tmp, 0777) != 0 && errno != EEXIST)
      return -1;
    *p = kSep;
  }
  if (mkdir(tmp, 0777) != 0 && errno != EEXIST)
    return -1;
  return 0;
}

static int ends_with_ci(const char *name, const char *ext) {
  size_t ln = strlen(name), le = strlen(ext);
  if (ln < le)
    return 0;
  const char *tail = name + ln - le;
  for (size_t i = 0; i < le; i++) {
    char a = tail[i], b = ext[i];
    if (a >= 'A' && a <= 'Z')
      a = (char)(a + 32);
    if (b >= 'A' && b <= 'Z')
      b = (char)(b + 32);
    if (a != b)
      return 0;
  }
  return 1;
}

/* Loaded once; the first caller's name wins on purpose (one shell loads one
 * stand-in). The handle must stay alive: otherwise the dlopen refcount drops
 * to zero, the stand-in unloads, and later rawDealloc breaks. */
pthread_once_t g_load_once = PTHREAD_ONCE_INIT;
void *g_real = NULL;
char g_real_path[PATH_MAX];
const char *g_real_name = NULL;

void load_real_once() {
  std::string dir;
  if (!own_dir_fill(dir))
    return;
  /* `<dir>/<real_name>`: the stand-in sits next to this dylib. */
  snprintf(g_real_path, sizeof g_real_path, "%s%s", dir.c_str(), g_real_name);
  g_real = dlopen(g_real_path, RTLD_NOW | RTLD_LOCAL);
}

} // namespace

std::string module_dir() {
  /* Path logic lives in base/config (paths.hh), same as win. */
  return tc::config::module_dir();
}

void *load_real(const char *real_name) {
  if (real_name == NULL || real_name[0] == '\0')
    return NULL;
  g_real_name = real_name;
  pthread_once(&g_load_once, load_real_once);
  return g_real;
}

void *module_symbol(void *handle, const char *name) {
  if (handle == NULL || name == NULL)
    return NULL;
  return dlsym(handle, name);
}

long next_seq() {
  /* Kept in this layer, not in callers: capture file ids must be unique across
   * whichever layer is recording. */
  static long g_seq = 0;
  static pthread_mutex_t seq_lock = PTHREAD_MUTEX_INITIALIZER;
  pthread_mutex_lock(&seq_lock);
  long v = ++g_seq;
  pthread_mutex_unlock(&seq_lock);
  return v;
}

void init(const Paths &p) { g_paths = p; }
const Paths &paths() { return g_paths; }

int ensure_dir(const char *dir) {
  if (dir == NULL || dir[0] == '\0')
    return -1;
  return make_dirs(dir);
}

int write_file(const char *dir, const char *name, const void *data,
               size_t len) {
  if (dir == NULL || name == NULL || (data == NULL && len != 0))
    return -1;
  if (make_dirs(dir) != 0)
    return -1;

  char path[PATH_MAX];
  if (path_join_buf(path, sizeof path, dir, name) != 0)
    return -1;

  FILE *f = fopen(path, "wb");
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
  char path[PATH_MAX];
  if (path_join_buf(path, sizeof path, dir, name) != 0)
    return 1;
  return access(path, F_OK) == 0 ? 0 : 1;
}

int append_line(const char *dir, const char *name, const char *line) {
  if (dir == NULL || name == NULL || line == NULL)
    return -1;
  if (make_dirs(dir) != 0)
    return -1;

  char path[PATH_MAX];
  if (path_join_buf(path, sizeof path, dir, name) != 0)
    return -1;

  FILE *f = fopen(path, "a");
  if (f == NULL)
    return -1;
  int bad = fprintf(f, "%s\n", line) < 0;
  if (fclose(f) != 0)
    bad = 1;
  return bad ? -1 : 0;
}

int dump(const char *tag, const char *ext, const void *p, long long n,
         long seq) {
  /* No mac callers yet; same contract as win. */
  if (p == NULL || n <= 0 || n > (64LL << 20) || g_paths.dump_dir.empty())
    return 0;
  if (make_dirs(g_paths.dump_dir.c_str()) != 0)
    return 0;
  char digits[16];
  snprintf(digits, sizeof digits, "%03ld", seq);
  const std::string full =
      join(g_paths.dump_dir.c_str(),
           (std::string("hook_") + tag + "_" + digits + ext).c_str());
  FILE *f = fopen(full.c_str(), "wb");
  if (f == NULL)
    return 0;
  size_t wrote = fwrite(p, 1, (size_t)n, f);
  int bad = ferror(f) != 0;
  if (fclose(f) != 0)
    bad = 1;
  return (!bad && wrote == (size_t)n) ? 1 : 0;
}

/* Log tap (panel mirror): each line also goes to the consumer. Callback must
 * be fast, non-blocking, never throw; NULL detaches. */
static log_tap g_log_tap = nullptr;

void set_log_tap(log_tap tap) { g_log_tap = tap; }

void log_line(long seq, const char *payload) {
  if (payload == NULL || g_paths.log_dir.empty())
    return; /* log_dir not injected = service off: full no-op including tap */

  char tm32[32];
  time_t now = time(NULL);
  struct tm tmv;
  localtime_r(&now, &tmv);
  strftime(tm32, sizeof tm32, "%H:%M:%S", &tmv);

  char line[320];
  int n = snprintf(line, sizeof line, "%s-%03ld-%s", tm32, seq, payload);
  if (n <= 0 || (size_t)n >= sizeof line)
    return;
  /* Caller text may contain tabs: write spaces so the panel sees columns. */
  for (int i = 0; i < n; ++i) {
    if (line[i] == '\t')
      line[i] = ' ';
  }
  append_line(
      g_paths.log_dir.c_str(), "hook.log",
      line); /* no line ending here: append_line adds "\n" (win: "\r\n") */
  if (g_log_tap != NULL)
    g_log_tap(line);
}

void log(long seq, const char *event, const char *kv) {
  char payload[320];
  /* `%-4s`: left-align event to 4 columns by padding trailing spaces; callers
   * guarantee event <= 4 letters. */
  if (kv != NULL && kv[0] != '\0')
    snprintf(payload, sizeof payload, "%-4s %s", event, kv);
  else
    snprintf(payload, sizeof payload, "%-4s", event);
  log_line(seq, payload);
}

/* CommonCrypto: standard implementation, cross-checked with Python hashlib.
 * On failure out is untouched (CC_SHA256 cannot fail here, unlike win's CNG). */
void sha256_hex(const void *data, size_t len, char *out) {
  if (data == NULL || len == 0 || len > (64LL << 20)) {
    /* same as win: invalid or oversized input leaves out untouched */
    return;
  }
  static const char *hex = "0123456789abcdef";
  unsigned char digest[CC_SHA256_DIGEST_LENGTH];
  CC_SHA256(data, (CC_LONG)len, digest);
  for (int i = 0; i < CC_SHA256_DIGEST_LENGTH; i++) {
    out[i * 2] = hex[digest[i] >> 4];
    out[i * 2 + 1] = hex[digest[i] & 0x0F];
  }
  out[CC_SHA256_DIGEST_LENGTH * 2] = '\0';
}

/* Same semantics as win: ids restart at 1 per load, so stale files would
 * collide with new captures of the same id. Deletes only files in this dir,
 * no subdirs; on DT_UNKNOWN filesystems name matching is safe because capture
 * suffixes are plain file extensions. */
void purge_captures(const char *dir) {
  if (dir == NULL || dir[0] == '\0')
    return;
  DIR *d = opendir(dir);
  if (d == NULL)
    return; /* dir does not exist yet, nothing to clean */
  struct dirent *e;
  while ((e = readdir(d)) != NULL) {
    if (e->d_type == DT_DIR)
      continue; /* files in this dir only, no subdirs */
    if (strcmp(e->d_name, "hook.log") != 0 &&
        strcmp(e->d_name, "setup.log") != 0 &&
        !ends_with_ci(e->d_name, ".si") &&
        !ends_with_ci(e->d_name, ".bin") && !ends_with_ci(e->d_name, ".tsv") &&
        !ends_with_ci(e->d_name, ".ll"))
      continue;
    char path[PATH_MAX];
    if (path_join_buf(path, sizeof path, dir, e->d_name) != 0)
      continue;
    unlink(path); /* best effort: failures ignored, captures still work */
  }
  closedir(d);
}

int pin_current_thread_to_pcores() {
  /* macOS has no public P/E core selection API (affinity is only a hint). */
  return 0;
}

} // namespace tc::support
