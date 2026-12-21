/* mods_loader_mac.cc - see mods_loader.hh. Uses dlopen/dlsym with RTLD_LOCAL
 * so plugin symbols do not leak into the global namespace. */
#include "mods_loader.hh"

#include <dirent.h>
#include <dlfcn.h>
#include <sys/stat.h>

#include <algorithm>

namespace tc::mods {
namespace {
/* dladdr needs an address inside this module; a local static function is safe
 * (member-function addresses are not reliable across TUs). */
void self_marker() {}
} // namespace

void *Loader::open(const char *path) {
  return ::dlopen(path, RTLD_NOW | RTLD_LOCAL);
}

void *Loader::symbol(void *handle, const char *name) {
  return handle ? ::dlsym(handle, name) : nullptr;
}

void Loader::close(void *handle) {
  if (handle)
    ::dlclose(handle);
}

std::string Loader::self_dir() {
  Dl_info info;
  if (::dladdr(reinterpret_cast<void *>(&self_marker), &info) == 0 ||
      info.dli_fname == nullptr) {
    return {};
  }
  const std::string path(info.dli_fname);
  const std::size_t slash = path.find_last_of('/');
  return slash == std::string::npos ? std::string() : path.substr(0, slash);
}

std::vector<std::string> Loader::list_dirs(const std::string &dir) {
  std::vector<std::string> out;
  DIR *d = ::opendir(dir.c_str());
  if (d == nullptr)
    return out;
  while (const dirent *e = ::readdir(d)) {
    if (e->d_name[0] == '.')
      continue; /* . / .. / hidden dirs */
    if (e->d_type != DT_DIR && e->d_type != DT_UNKNOWN)
      continue;
    const std::string full = join(dir, e->d_name);
    if (e->d_type == DT_UNKNOWN) { /* some filesystems leave d_type unset */
      struct stat st;
      if (::stat(full.c_str(), &st) != 0 || !S_ISDIR(st.st_mode))
        continue;
    }
    out.push_back(full);
  }
  ::closedir(d);
  std::sort(out.begin(), out.end());
  return out;
}

std::vector<std::string> Loader::list(const std::string &dir) {
  std::vector<std::string> out;
  DIR *d = ::opendir(dir.c_str());
  if (d == nullptr)
    return out;
  const std::string suffix(kSuffix);
  while (const dirent *e = ::readdir(d)) {
    const std::string name(e->d_name);
    if (name.size() <= suffix.size())
      continue;
    if (name.compare(name.size() - suffix.size(), suffix.size(), suffix) != 0)
      continue;
    out.push_back(join(dir, name));
  }
  ::closedir(d);
  /* Sorting full paths = sorting names in one dir; first loaded wins, logs reproducible. */
  std::sort(out.begin(), out.end());
  return out;
}

std::string Loader::base_name(const std::string &path) {
  const std::size_t slash = path.find_last_of('/');
  return slash == std::string::npos ? path : path.substr(slash + 1);
}

std::string Loader::join(const std::string &dir, const std::string &name) {
  if (dir.empty())
    return name;
  if (dir.back() == kSep)
    return dir + name;
  return dir + kSep + name;
}

} // namespace tc::mods