/* mods_loader_win.cc - see mods_loader.hh. Win32 primitives: LoadLibraryA /
 * GetProcAddress / GetModuleHandleExA. ANSI paths only, matching other Win32
 * code in the repo; plugin paths are ASCII directory names. */
#include "mods_loader.hh"

/* clang-format off */
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <algorithm>
/* clang-format on */

namespace tc::mods {
namespace {
/* GetModuleHandleExA(FROM_ADDRESS) needs an address inside this module; use a
 * local static function. */
void self_marker() {}

std::string dir_of(const char *path, std::size_t len) {
  const std::string p(path, len);
  const std::size_t slash = p.find_last_of("\\/");
  return slash == std::string::npos ? std::string() : p.substr(0, slash);
}
} // namespace

void *Loader::open(const char *path) {
  return reinterpret_cast<void *>(::LoadLibraryA(path));
}

void *Loader::symbol(void *handle, const char *name) {
  if (handle == nullptr)
    return nullptr;
  return reinterpret_cast<void *>(
      ::GetProcAddress(reinterpret_cast<HMODULE>(handle), name));
}

void Loader::close(void *handle) {
  if (handle)
    ::FreeLibrary(reinterpret_cast<HMODULE>(handle));
}

std::string Loader::self_dir() {
  HMODULE self = nullptr;
  if (::GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                               GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                           reinterpret_cast<LPCSTR>(&self_marker),
                           &self) == 0) {
    return {};
  }
  char buf[MAX_PATH];
  const DWORD n = ::GetModuleFileNameA(self, buf, MAX_PATH);
  if (n == 0 || n >= MAX_PATH)
    return {};
  return dir_of(buf, n);
}

std::vector<std::string> Loader::list_dirs(const std::string &dir) {
  std::vector<std::string> out;
  WIN32_FIND_DATAA fd;
  HANDLE h = ::FindFirstFileA(join(dir, "*").c_str(), &fd);
  if (h == INVALID_HANDLE_VALUE)
    return out;
  do {
    if ((fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) == 0)
      continue;
    if (fd.cFileName[0] == '.')
      continue; /* . / .. */
    out.push_back(join(dir, fd.cFileName));
  } while (::FindNextFileA(h, &fd) != 0);
  ::FindClose(h);
  std::sort(out.begin(), out.end());
  return out;
}

std::vector<std::string> Loader::list(const std::string &dir) {
  std::vector<std::string> out;
  WIN32_FIND_DATAA fd;
  const std::string pattern = join(dir, std::string("*") + kSuffix);
  HANDLE h = ::FindFirstFileA(pattern.c_str(), &fd);
  if (h == INVALID_HANDLE_VALUE)
    return out;
  do {
    if ((fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0)
      continue;
    out.push_back(join(dir, fd.cFileName));
  } while (::FindNextFileA(h, &fd) != 0);
  ::FindClose(h);
  std::sort(out.begin(), out.end());
  return out;
}

std::string Loader::base_name(const std::string &path) {
  const std::size_t slash = path.find_last_of("\\/");
  return slash == std::string::npos ? path : path.substr(slash + 1);
}

std::string Loader::join(const std::string &dir, const std::string &name) {
  if (dir.empty())
    return name;
  if (dir.back() == kSep || dir.back() == '/')
    return dir + name;
  return dir + kSep + name;
}

} // namespace tc::mods