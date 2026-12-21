/* network.cc - NETWORK (op 6) host side: non-blocking sockets + bounded loops,
 * all state static.
 * SEND/RECV use one deadline loop (try, EAGAIN -> poll; no two-phase), so
 * -TIMEOUT only appears when zero bytes moved. ip is the integer form of the
 * dotted address (127.0.0.1 = 0x7F000001); BIND ip=0 maps to loopback or any
 * by policy. CONNECT failure destroys the handle; other failures keep it.
 * Accepted fds must re-enable non-blocking (not inherited). Policy off = -PERM
 * for all of op 6. SIGPIPE handled (SO_NOSIGPIPE / MSG_NOSIGNAL); Windows uses
 * select, not WSAPoll. */
#include "network.hh"

#include <cstdint>
#include <cstdio>
#include <cstring>

#include "semihost.hh"

/* clang-format off */
#ifdef _WIN32
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
/* GetTickCount64 needs a Vista+ declaration; pin _WIN32_WINNT so the build
   * does not depend on toolkit defaults. */
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0600
#endif
#include <windows.h>
#include <winsock2.h>
#include <ws2tcpip.h>
#else
#include <arpa/inet.h>
#include <cerrno>
#include <fcntl.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <sys/socket.h>
#include <time.h>
#include <unistd.h>
#endif
/* clang-format on */

namespace tcm {
namespace {

enum class Policy { kOff, kLoopback, kAny };
Policy g_policy = Policy::kLoopback;
const TcModsEngine *g_engine =
    nullptr; /* only used in network_init (load time) */

/* Budget caps are compile-time constants (no env knobs). */
constexpr std::uint32_t kCapLoopbackMs = 100;
constexpr std::uint32_t kCapAnyMs = 1000;

constexpr std::uint32_t kLoopbackIp = TCM_SEMIHOST_IP_LOOPBACK;

using Fd = std::intptr_t;
constexpr Fd kNoFd = -1;

/* Socket arg type: int on POSIX, 64-bit SOCKET on Windows; always cast via
   * SockArg (int would truncate handles). */
#if defined(_WIN32)
using SockArg = SOCKET;
#else
using SockArg = int;
#endif

#if defined(_WIN32)

WSADATA g_wsa;
bool g_wsa_ok = false;
bool g_wsa_tried = false;
int g_wsa_err = 0;

bool ensure_wsa() {
  if (!g_wsa_tried) {
    g_wsa_tried = true;
    g_wsa_err = ::WSAStartup(MAKEWORD(2, 2), &g_wsa);
    g_wsa_ok = g_wsa_err == 0;
  }
  return g_wsa_ok;
}

/* Wall-clock ms in 64-bit: 32-bit long would truncate GetTickCount64 after
   * 24.9 days; keep POSIX the same width. */
std::int64_t now_ms() { return static_cast<std::int64_t>(::GetTickCount64()); }

int last_err() { return ::WSAGetLastError(); }

/* Open a TCP socket; on failure store the platform error in *err (0 on
   * success). WSAStartup returns its error instead of setting WSAGetLastError. */
Fd open_tcp(int *err) {
  if (!ensure_wsa()) {
    *err = g_wsa_err;
    return kNoFd;
  }
  const SOCKET s = ::socket(AF_INET, SOCK_STREAM, 0);
  if (s == INVALID_SOCKET) {
    *err = ::WSAGetLastError();
    return kNoFd;
  }
  *err = 0;
  return static_cast<Fd>(s);
}

void close_fd(Fd fd) { ::closesocket(static_cast<SOCKET>(fd)); }

bool set_nonblock(Fd fd) {
  u_long mode = 1;
  return ::ioctlsocket(static_cast<SOCKET>(fd), FIONBIO, &mode) == 0;
}

void tune_socket(Fd fd) {
  int one = 1;
  ::setsockopt(static_cast<SOCKET>(fd), IPPROTO_TCP, TCP_NODELAY,
               reinterpret_cast<const char *>(&one), sizeof one);
}

/* Event bits are only a "something happened" flag (0 / non-zero); real
   * errors come from SO_ERROR or the syscall. No Winsock POLL*. */
constexpr int kPollIn = 0x1;
constexpr int kPollOut = 0x2;
constexpr int kPollErr = 0x4;

/* poll -> select shim. Returns event bits (0 none / -1 error); errors go via
   * SO_ERROR. Pass exceptfds too: Winsock non-blocking connect reports failure
   * there, not in writefds (POSIX poll reports POLLERR unconditionally). */
int poll_fd(Fd fd, bool rd, bool wr, int timeout_ms) {
  const SOCKET s = static_cast<SOCKET>(fd);
  fd_set rs, ws, es;
  FD_ZERO(&rs);
  FD_ZERO(&ws);
  FD_ZERO(&es);
  if (rd)
    FD_SET(s, &rs);
  if (wr) {
    FD_SET(s, &ws);
    FD_SET(s, &es); /* connect failure shows up here */
  }
  timeval tv{timeout_ms / 1000, (timeout_ms % 1000) * 1000};
  int n = ::select(0, rd ? &rs : nullptr, wr ? &ws : nullptr,
                   wr ? &es : nullptr, &tv);
  if (n <= 0)
    return (n < 0 && ::WSAGetLastError() != WSAEINTR) ? -1 : 0;
  int bits = 0;
  if (rd && FD_ISSET(s, &rs))
    bits |= kPollIn;
  if (wr && FD_ISSET(s, &ws))
    bits |= kPollOut;
  if (wr && FD_ISSET(s, &es))
    bits |= kPollErr; /* non-zero makes caller check SO_ERROR */
  return bits;
}

int raw_send(Fd fd, const char *p, std::uint32_t n) {
  return static_cast<int>(
      ::send(static_cast<SOCKET>(fd), p, static_cast<int>(n), 0));
}

int raw_recv(Fd fd, char *p, std::uint32_t n) {
  return static_cast<int>(
      ::recv(static_cast<SOCKET>(fd), p, static_cast<int>(n), 0));
}

constexpr int kErrAgain = WSAEWOULDBLOCK;
constexpr int kErrProgress = WSAEWOULDBLOCK; /* connect in progress */
/* Interrupted (POSIX EINTR): retry, not an error; shared code must not use
   * EINTR (different error domain). */
constexpr int kErrIntr = WSAEINTR;

/* socket() resource failures map to NOMEM; everything else (incl. WSAStartup failure) to NOSYS. */
constexpr int kErrNoMem1 = WSAEMFILE;
constexpr int kErrNoMem2 = WSAENOBUFS;

int map_err(int e) {
  switch (e) {
  case WSAECONNREFUSED:
    return TCM_SEMIHOST_E_REFUSED;
  case WSAECONNRESET:
  case WSAECONNABORTED:
    return TCM_SEMIHOST_E_RESET;
  case WSAENETUNREACH:
  case WSAEHOSTUNREACH:
    return TCM_SEMIHOST_E_UNREACH;
  case WSAEADDRINUSE:
    return TCM_SEMIHOST_E_ADDRINUSE;
  case WSAENOTCONN:
  case WSAESHUTDOWN:
    return TCM_SEMIHOST_E_NOTCONN;
  case WSAENOBUFS:
    return TCM_SEMIHOST_E_NOMEM;
  case WSAENETDOWN:
    return TCM_SEMIHOST_E_NOSYS; /* matches POSIX ENETDOWN */
  case WSAEINVAL:
    return TCM_SEMIHOST_E_INVAL;
  default:
    return TCM_SEMIHOST_E_GENERIC;
  }
}

#else /* POSIX (mac / linux) */

/* Wall-clock ms in 64-bit, same width as Windows. */
std::int64_t now_ms() {
  timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return static_cast<std::int64_t>(ts.tv_sec) * 1000 + ts.tv_nsec / 1000000;
}

int last_err() { return errno; }

/* Open a TCP socket; on failure store errno in *err (0 on success). */
Fd open_tcp(int *err) {
  const int fd = ::socket(AF_INET, SOCK_STREAM, 0);
  *err = (fd < 0) ? errno : 0;
  return static_cast<Fd>(fd);
}

void close_fd(Fd fd) { ::close(static_cast<int>(fd)); }

bool set_nonblock(Fd fd) {
  int fl = ::fcntl(static_cast<int>(fd), F_GETFL, 0);
  if (fl < 0)
    return false;
  return ::fcntl(static_cast<int>(fd), F_SETFL, fl | O_NONBLOCK) == 0;
}

void tune_socket(Fd fd) {
  int one = 1;
  ::setsockopt(static_cast<int>(fd), IPPROTO_TCP, TCP_NODELAY, &one,
               sizeof one);
#ifdef SO_NOSIGPIPE
  ::setsockopt(static_cast<int>(fd), SOL_SOCKET, SO_NOSIGPIPE, &one,
               sizeof one);
#endif
}

/* Event bits (0 none / -1 error); EINTR maps to 0 so the caller retries. */
int poll_fd(Fd fd, bool rd, bool wr, int timeout_ms) {
  pollfd p;
  p.fd = static_cast<int>(fd);
  p.events = static_cast<short>((rd ? POLLIN : 0) | (wr ? POLLOUT : 0));
  p.revents = 0;
  int n = ::poll(&p, 1, timeout_ms);
  if (n < 0)
    return errno == EINTR ? 0 : -1;
  return n == 0 ? 0 : static_cast<int>(p.revents);
}

int raw_send(Fd fd, const char *p, std::uint32_t n) {
  int flags = 0;
#if defined(__linux__)
  flags |= MSG_NOSIGNAL;
#endif
  return static_cast<int>(::send(static_cast<int>(fd), p, n, flags));
}

int raw_recv(Fd fd, char *p, std::uint32_t n) {
  return static_cast<int>(::recv(static_cast<int>(fd), p, n, 0));
}

constexpr int kErrAgain = EAGAIN;
constexpr int kErrProgress = EINPROGRESS;
constexpr int kErrIntr = EINTR; /* mirror of WSAEINTR on Windows */

/* socket() resource failures map to NOMEM; otherwise (incl. sandbox deny) NOSYS. */
constexpr int kErrNoMem1 = EMFILE;
constexpr int kErrNoMem2 = ENFILE;

int map_err(int e) {
  switch (e) {
  case ECONNREFUSED:
    return TCM_SEMIHOST_E_REFUSED;
  case EPIPE:
  case ECONNRESET:
  case ECONNABORTED: /* Windows WSAECONNABORTED -> RESET too */
    return TCM_SEMIHOST_E_RESET;
  case ENETUNREACH:
  case EHOSTUNREACH:
    return TCM_SEMIHOST_E_UNREACH;
  case ENETDOWN:
    return TCM_SEMIHOST_E_NOSYS; /* matches Windows WSAENETDOWN */
  case EADDRINUSE:
    return TCM_SEMIHOST_E_ADDRINUSE;
  case ENOTCONN:
  case ESHUTDOWN:
    return TCM_SEMIHOST_E_NOTCONN;
  case ENOBUFS:
  case ENOMEM:
    return TCM_SEMIHOST_E_NOMEM;
  case EINVAL:
    return TCM_SEMIHOST_E_INVAL;
  default:
    return TCM_SEMIHOST_E_GENERIC;
  }
}

#endif

struct Slot {
  Fd fd = kNoFd;
  bool bound = false;
  bool listening = false;
};
Slot g_slot[9]; /* 1..8; 0 unused; single-threaded callbacks, no lock */

constexpr std::uint32_t kSlotMin = 1;
constexpr std::uint32_t kSlotMax = 8;

Slot *get_slot(std::uint32_t h) {
  return (h >= kSlotMin && h <= kSlotMax) ? &g_slot[h] : nullptr;
}

int find_free_index() {
  for (int i = static_cast<int>(kSlotMin); i <= static_cast<int>(kSlotMax); ++i)
    if (g_slot[i].fd == kNoFd)
      return i;
  return -1;
}

void drop_slot(Slot &s) {
  if (s.fd != kNoFd)
    close_fd(s.fd);
  s = Slot{};
}

bool eq_ci(const char *a, const char *b) {
  while (*a != '\0' && *b != '\0') {
    char ca = *a, cb = *b;
    if (ca >= 'A' && ca <= 'Z')
      ca = static_cast<char>(ca + 32);
    if (cb >= 'A' && cb <= 'Z')
      cb = static_cast<char>(cb + 32);
    if (ca != cb)
      return false;
    ++a;
    ++b;
  }
  return *a == '\0' && *b == '\0';
}

/* Budget: sentinel before clamp; 0 = policy default; clamp to upper bound. */
std::int64_t budget_ms(std::uint32_t a4) {
  if (a4 == TCM_SEMIHOST_BUDGET_IMMEDIATE)
    return 0;
  const std::uint32_t cap =
      (g_policy == Policy::kAny) ? kCapAnyMs : kCapLoopbackMs;
  if (a4 == 0 || a4 > cap)
    return static_cast<std::int64_t>(cap);
  return static_cast<std::int64_t>(a4);
}

void mk_addr(std::uint32_t ip, std::uint16_t port, sockaddr_in *sa) {
  std::memset(sa, 0, sizeof *sa);
  sa->sin_family = AF_INET;
  sa->sin_port = htons(port);
  /* BIND ip=0 follows policy: any -> INADDR_ANY, loopback -> 127.0.0.1.
     * CONNECT rejects ip=0 earlier. */
  if (ip == 0)
    sa->sin_addr.s_addr =
        (g_policy == Policy::kAny) ? INADDR_ANY : htonl(kLoopbackIp);
  else
    sa->sin_addr.s_addr = htonl(ip);
}

/* Shared buf/len check: len==0 -> INVAL (EOF semantics), out of range -> TOOBIG;
   * add in 64-bit. */
std::uint32_t check_buf(std::uint64_t ram_base, std::uint64_t ram_size,
                        std::uint32_t a2, std::uint32_t len, char **out) {
  if (len == 0)
    return TCM_SEMIHOST_E_INVAL;
  if (static_cast<std::uint64_t>(a2) + len > ram_size)
    return TCM_SEMIHOST_E_TOOBIG;
  *out = reinterpret_cast<char *>(static_cast<std::uintptr_t>(ram_base) + a2);
  return 0;
}

std::uint32_t op_open() {
  const int idx = find_free_index();
  if (idx < 0)
    return TCM_SEMIHOST_E_NOMEM;
  int err = 0;
  const Fd fd = open_tcp(&err);
  if (fd == kNoFd) {
    /* Cannot get a socket = host stack unavailable (WSAStartup/EAFNOSUPPORT/
           * sandbox); fd table full is NOMEM. */
    return (err == kErrNoMem1 || err == kErrNoMem2) ? TCM_SEMIHOST_E_NOMEM
                                                    : TCM_SEMIHOST_E_NOSYS;
  }
  if (!set_nonblock(fd)) {
    close_fd(fd);
    return TCM_SEMIHOST_E_GENERIC;
  }
  tune_socket(fd);
  Slot &s = g_slot[idx];
  s.fd = fd;
  s.bound = false;
  s.listening = false;
  return static_cast<std::uint32_t>(idx);
}

std::uint32_t op_close(std::uint32_t h) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  drop_slot(*s);
  return 0;
}

std::uint32_t op_bind(std::uint32_t h, std::uint32_t ip, std::uint32_t port) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  if (s->bound || s->listening)
    return TCM_SEMIHOST_E_INVAL;
  /* loopback: target/BIND restricted to 127.0.0.1; BIND ip=0 handled in mk_addr */
  if (g_policy == Policy::kLoopback && ip != 0 && ip != kLoopbackIp)
    return TCM_SEMIHOST_E_PERM;
  if (port > 0xFFFFu)
    return TCM_SEMIHOST_E_INVAL; /* never truncate: 65536 would bind a random port */
  sockaddr_in sa;
  mk_addr(ip, static_cast<std::uint16_t>(port), &sa);
  const SockArg fd = static_cast<SockArg>(s->fd);
  if (::bind(fd, reinterpret_cast<sockaddr *>(&sa), sizeof sa) < 0) {
    /* Keep handle on BIND failure: port collision is retryable */
    return map_err(last_err());
  }
  sockaddr_in got;
  socklen_t gl = sizeof got;
  if (::getsockname(fd, reinterpret_cast<sockaddr *>(&got), &gl) < 0)
    return TCM_SEMIHOST_E_GENERIC;
  s->bound = true;
  return ntohs(got.sin_port); /* success always has port >= 1 */
}

std::uint32_t op_listen(std::uint32_t h) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  if (!s->bound)
    return TCM_SEMIHOST_E_NOTCONN; /* LISTEN before BIND */
  if (s->listening)
    return TCM_SEMIHOST_E_INVAL;
  if (::listen(static_cast<SockArg>(s->fd), 128) < 0) /* OS clamps somaxconn */
    return map_err(last_err());
  s->listening = true;
  return 0;
}

std::uint32_t op_connect(std::uint32_t h, std::uint32_t ip, std::uint32_t port,
                         std::uint32_t a4) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  /* CONNECT needs a real target: ip=0 would become 0.0.0.0 (localhost on
       * macOS/Linux, EADDRNOTAVAIL on Windows). Port is not truncated either; any
       * CONNECT failure destroys the handle. */
  if (ip == 0 || port > 0xFFFFu) {
    drop_slot(*s);
    return TCM_SEMIHOST_E_INVAL;
  }
  /* Validate once at CONNECT; failure destroys the handle. */
  if (g_policy == Policy::kLoopback && ip != kLoopbackIp) {
    drop_slot(*s);
    return TCM_SEMIHOST_E_PERM;
  }
  sockaddr_in sa;
  mk_addr(ip, static_cast<std::uint16_t>(port), &sa);
  const Fd fd = s->fd;
  if (::connect(static_cast<SockArg>(fd), reinterpret_cast<sockaddr *>(&sa),
                sizeof sa) == 0)
    return 0;
  int e = last_err();
#if !defined(_WIN32)
  if (e == kErrIntr)
    e = kErrProgress; /* connect still in progress after EINTR */
#endif
  if (e != kErrProgress && e != kErrAgain) {
    drop_slot(*s);
    return map_err(e);
  }
  const std::int64_t deadline = now_ms() + budget_ms(a4);
  for (;;) {
    const std::int64_t left = deadline - now_ms();
    if (left <= 0) {
      drop_slot(
          *s); /* timeout also destroys: cannot roll back connecting state */
      return TCM_SEMIHOST_E_TIMEOUT;
    }
    const int pv = poll_fd(fd, false, true, static_cast<int>(left));
    if (pv < 0) {
      /* Grab error before destroying: close may overwrite errno / WSA error. */
      const int pe = last_err();
      drop_slot(*s);
      return map_err(pe);
    }
    if (pv == 0)
      continue;
    int so = 0;
    socklen_t sl = sizeof so;
    if (::getsockopt(static_cast<SockArg>(fd), SOL_SOCKET, SO_ERROR,
                     reinterpret_cast<char *>(&so), &sl) < 0)
      so = last_err();
    if (so == 0)
      return 0;
    drop_slot(*s);
    return map_err(so);
  }
}

std::uint32_t op_accept(std::uint32_t h, std::uint32_t a4) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  if (!s->listening)
    return TCM_SEMIHOST_E_NOTCONN;
  const Fd fd = s->fd;
  const std::int64_t deadline = now_ms() + budget_ms(a4);
  for (;;) {
    sockaddr_in peer;
    socklen_t pl = sizeof peer;
    const Fd c = static_cast<Fd>(::accept(
        static_cast<SockArg>(fd), reinterpret_cast<sockaddr *>(&peer), &pl));
    if (c != kNoFd) {
      /* Errors handled above; re-set non-blocking on the new fd (not inherited) */
      if (!set_nonblock(c)) {
        close_fd(c);
        return TCM_SEMIHOST_E_GENERIC; /* listener kept */
      }
      tune_socket(c);
      const int idx = find_free_index();
      if (idx < 0) {
        close_fd(c); /* drop new conn, keep listener */
        return TCM_SEMIHOST_E_NOMEM;
      }
      Slot &ns = g_slot[idx];
      ns.fd = c;
      ns.bound = false;
      ns.listening = false;
      return static_cast<std::uint32_t>(idx);
    }
    const int e = last_err();
    /* read-ready but accept EAGAIN (peer reset after handshake): retry within budget */
    bool retry = false;
#if defined(_WIN32)
    retry = (e == kErrAgain || e == kErrIntr || e == WSAECONNABORTED);
#else
    retry =
        (e == kErrAgain || e == kErrIntr || e == EPROTO || e == ECONNABORTED);
#endif
    if (retry) {
      const std::int64_t left = deadline - now_ms();
      if (left <= 0)
        return TCM_SEMIHOST_E_TIMEOUT;
      /* Ignoring the result would spin until deadline on persistent poll errors (POLLNVAL / WSAENOTSOCK). */
      if (poll_fd(fd, true, false, static_cast<int>(left)) < 0)
        return map_err(last_err());
      continue;
    }
    return map_err(e);
  }
}

std::uint32_t op_send(std::uint64_t ram_base, std::uint64_t ram_size,
                      std::uint32_t h, std::uint32_t a2, std::uint32_t a3,
                      std::uint32_t a4) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  char *buf = nullptr;
  const std::uint32_t bad = check_buf(ram_base, ram_size, a2, a3, &buf);
  if (bad != 0)
    return bad;
  const Fd fd = s->fd;
  const std::int64_t deadline = now_ms() + budget_ms(a4);
  for (;;) {
    const int r = raw_send(fd, buf, a3);
    if (r > 0) /* any bytes moved go out; n is well-defined */
      return static_cast<std::uint32_t>(r);
    if (r == 0)
      return TCM_SEMIHOST_E_GENERIC; /* send with n>0 never returns 0 */
    const int e = last_err();
    if (e == kErrAgain || e == kErrIntr) {
      const std::int64_t left = deadline - now_ms();
      if (left <= 0)
        return TCM_SEMIHOST_E_TIMEOUT; /* zero bytes moved here */
      if (poll_fd(fd, false, true, static_cast<int>(left)) < 0)
        return map_err(last_err());
      continue;
    }
    return map_err(e); /* EPIPE/ECONNRESET -> RESET etc. */
  }
}

std::uint32_t op_recv(std::uint64_t ram_base, std::uint64_t ram_size,
                      std::uint32_t h, std::uint32_t a2, std::uint32_t a3,
                      std::uint32_t a4) {
  Slot *s = get_slot(h);
  if (s == nullptr || s->fd == kNoFd)
    return TCM_SEMIHOST_E_NOENT;
  char *buf = nullptr;
  const std::uint32_t bad = check_buf(ram_base, ram_size, a2, a3, &buf);
  if (bad != 0)
    return bad;
  const Fd fd = s->fd;
  const std::int64_t deadline = now_ms() + budget_ms(a4);
  for (;;) {
    const int r = raw_recv(fd, buf, a3);
    if (r > 0)
      return static_cast<std::uint32_t>(r);
    if (r == 0)
      return 0; /* EOF */
    const int e = last_err();
    if (e == kErrAgain || e == kErrIntr) {
      const std::int64_t left = deadline - now_ms();
      if (left <= 0)
        return TCM_SEMIHOST_E_TIMEOUT;
      if (poll_fd(fd, true, false, static_cast<int>(left)) < 0)
        return map_err(last_err());
      continue;
    }
    return map_err(e);
  }
}

std::uint32_t op_reset_all() {
  std::uint32_t n = 0;
  for (int i = static_cast<int>(kSlotMin); i <= static_cast<int>(kSlotMax);
       ++i) {
    if (g_slot[i].fd != kNoFd) {
      drop_slot(g_slot[i]);
      ++n;
    }
  }
  return n;
}

void log_line(const char *msg) {
  if (g_engine != nullptr && g_engine->log != nullptr)
    g_engine->log(msg);
}

} // namespace

void network_init(const TcModsEngine *engine) {
  g_engine = engine;
  const char *v = (engine != nullptr && engine->get_config_string != nullptr)
                      ? engine->get_config_string("mods", "mods_network")
                      : "";
  const char *named =
      "loopback"; /* missing/empty/unknown -> loopback (logged) */
  if (eq_ci(v, "off")) {
    g_policy = Policy::kOff;
    named = "off";
  } else if (eq_ci(v, "any")) {
    g_policy = Policy::kAny;
    named = "any";
  } else if (v[0] == '\0' || eq_ci(v, "loopback")) {
    g_policy = Policy::
        kLoopback; /* missing key also lands here; single policy log line below */
  } else {
    g_policy = Policy::kLoopback;
    char line[96];
    std::snprintf(line, sizeof line,
                  "network unknown value '%.24s', using loopback", v);
    log_line(line);
  }
  char line[48];
  std::snprintf(line, sizeof line, "network policy=%s", named);
  log_line(line);
}

std::uint32_t network_dispatch(std::uint64_t ram_base, std::uint64_t ram_size,
                               std::uint32_t sub, std::uint32_t a1,
                               std::uint32_t a2, std::uint32_t a3,
                               std::uint32_t a4) {
  if (g_policy == Policy::kOff)
    return TCM_SEMIHOST_E_PERM; /* all of op 6 is -PERM (incl. NOOP) */
  switch (sub) {
  case TCM_SEMIHOST_NETWORK_SUB_NOOP:
    return 0;
  case TCM_SEMIHOST_NETWORK_SUB_OPEN:
    return op_open();
  case TCM_SEMIHOST_NETWORK_SUB_CLOSE:
    return op_close(a1);
  case TCM_SEMIHOST_NETWORK_SUB_BIND:
    return op_bind(a1, a2, a3);
  case TCM_SEMIHOST_NETWORK_SUB_LISTEN:
    return op_listen(a1);
  case TCM_SEMIHOST_NETWORK_SUB_CONNECT:
    return op_connect(a1, a2, a3, a4);
  case TCM_SEMIHOST_NETWORK_SUB_ACCEPT:
    return op_accept(a1, a4);
  case TCM_SEMIHOST_NETWORK_SUB_SEND:
    return op_send(ram_base, ram_size, a1, a2, a3, a4);
  case TCM_SEMIHOST_NETWORK_SUB_RECV:
    return op_recv(ram_base, ram_size, a1, a2, a3, a4);
  case TCM_SEMIHOST_NETWORK_SUB_RESET_ALL:
    return op_reset_all();
  default:
    return TCM_SEMIHOST_E_NOSUPPORT; /* unknown sub (unknown op handled in semihost.cc) */
  }
}

} // namespace tcm
