/* net_selftest.cc - offline host self-test for NETWORK (op 6).
 * dlopen's the real semihost.dylib, takes tc_mods_desc_v1 and drives the MMIO
 * registers via TcModsDesc.write/read; no game process, no mod-side threads
 * (the peer thread belongs to the test).
 * Config bridge is real: links base/config/config.cc, reads opt.ini from this
 * binary's dir (fixtures in the sandbox), env TC_MODS_MODS_NETWORK overrides,
 * priority set > env > ini > empty.
 * Run all: python tools/perf_opt/cli.py net-selftest.
 * Single case: net_selftest <semihost.dylib> <mod dir> <case>.
 * Output: "FAIL <case>:<line> <expr>" per failure, final
 * "net_selftest ok=N fail=M case=<name>", rc=0 when all pass. */

#include <cstdint>
#include <cstdio>
#include <cstring>

#include "config.hh"
#include "mods_abi.h"
#include "semihost.hh"

#include <atomic>
#include <chrono>
#include <string_view>
#include <thread>
#include <vector>

#ifdef _WIN32
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>
#include <winsock2.h>
#include <ws2tcpip.h>
#define LOAD_LIB(p) ::LoadLibraryA(p)
#define LOAD_SYM(h, n) reinterpret_cast<void *>(::GetProcAddress(          \
                            static_cast<HMODULE>(h), n))
#define CLOSE_LIB(h) ::FreeLibrary(static_cast<HMODULE>(h))
using LibHandle = HMODULE;
#else
#include <dlfcn.h>
#include <arpa/inet.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <sys/socket.h>
#include <unistd.h>
#define LOAD_LIB(p) ::dlopen(p, RTLD_NOW)
#define LOAD_SYM(h, n) ::dlsym(h, n)
#define CLOSE_LIB(h) ::dlclose(h)
using LibHandle = void *;
#endif

/* Peer-side platform shim. fd must not be int: Windows SOCKET is 64-bit and
 * truncating handles breaks; close, shutdown direction and readable wait also
 * differ per platform. */
#ifdef _WIN32
using PeerFd = std::intptr_t;
using SockArg = SOCKET;
constexpr int kShutWr = SD_SEND;
constexpr int kShutBoth = SD_BOTH;
#else
using PeerFd = int;
using SockArg = int;
constexpr int kShutWr = SHUT_WR;
constexpr int kShutBoth = SHUT_RDWR;
#endif
constexpr PeerFd kBadPeer = -1;

namespace {


using TcModsDescFn = const TcModsDesc *(*)(const TcModsEngine *);

const TcModsDesc *g_desc = nullptr;
const char *g_case_name = "?";

std::uint8_t g_ram[4096]; /* guest component memory; bounds checks use this size */

static void cfg_log(const char *msg) { std::printf("[mod] %s\n", msg); }

/* Config bridge - same shape as mods_engine.cc (get_config_string points at
 * internal storage; copy into the static buffer). */
char g_cfg_buf[128];
constexpr char kCfgEmpty[] = "";

const char *cfg_string_bridge(const char *section, const char *key) {
  const std::string_view v =
      tc::config::Config::instance().get_string(section, key);
  if (v.empty())
    return kCfgEmpty;
  std::snprintf(g_cfg_buf, sizeof g_cfg_buf, "%.*s",
                static_cast<int>(v.size()), v.data());
  return g_cfg_buf;
}

bool cfg_bool_bridge(const char *section, const char *key) {
  return tc::config::Config::instance().get_bool(section, key);
}

/* MMIO access: off is the window-local slot index. */
void wr(std::uint32_t addr, std::uint32_t value) {
  g_desc->write(reinterpret_cast<std::uint64_t>(g_ram), sizeof g_ram,
                (addr - TC_MODS_WINDOW_BASE) / 4u, value);
}

std::uint32_t rd(std::uint32_t addr) {
  return g_desc->read(reinterpret_cast<std::uint64_t>(g_ram), sizeof g_ram,
                      (addr - TC_MODS_WINDOW_BASE) / 4u);
}

constexpr std::uint32_t kRegMagicAddr = 0xFFFF0000u;
constexpr std::uint32_t kRegResultAddr = 0xFFFF0004u;
constexpr std::uint32_t kRegCmdAddr = 0xFFFF0008u;
constexpr std::uint32_t kRegArgBase = 0xFFFF000Cu; /* ARG0..ARG4 */

void set_arg(int n, std::uint32_t v) { wr(kRegArgBase + 4u * n, v); }

std::uint32_t call_op(std::uint32_t op, std::uint32_t a0 = 0, std::uint32_t a1 = 0,
                      std::uint32_t a2 = 0, std::uint32_t a3 = 0,
                      std::uint32_t a4 = 0) {
  set_arg(0, a0);
  set_arg(1, a1);
  set_arg(2, a2);
  set_arg(3, a3);
  set_arg(4, a4);
  wr(kRegCmdAddr, op);
  return rd(kRegResultAddr);
}

std::uint32_t call_net(std::uint32_t sub, std::uint32_t a1 = 0,
                       std::uint32_t a2 = 0, std::uint32_t a3 = 0,
                       std::uint32_t a4 = 0) {
  return call_op(TCM_SEMIHOST_OP_NETWORK, sub, a1, a2, a3, a4);
}

bool is_err(std::uint32_t r) { return r >= 0xFFFF0000u; }


std::int32_t g_pass = 0, g_fail = 0;

void check(bool ok, int line, const char *expr) {
  if (ok) {
    ++g_pass;
    return;
  }
  ++g_fail;
  std::printf("FAIL %s:%d %s\n", g_case_name, line, expr);
}

#define CHECK(cond) check(static_cast<bool>(cond), __LINE__, #cond)
#define CHECK_EQU(r, expect) check((r) == (expect), __LINE__, #r " == " #expect)
#define CHECK_ERR(r, code) check((r) == (code), __LINE__, #r " == " #code)


bool peer_init() {
#ifdef _WIN32
  WSADATA w;
  return ::WSAStartup(MAKEWORD(2, 2), &w) == 0;
#else
  return true;
#endif
}

/* Peer sockets also ignore SIGPIPE: tests write to closed connections and the
 * default would kill the test process. */
void peer_protect(PeerFd fd) {
#ifdef SO_NOSIGPIPE
  int one = 1;
  ::setsockopt(static_cast<SockArg>(fd), SOL_SOCKET,
               SO_NOSIGPIPE, reinterpret_cast<const char *>(&one), sizeof one);
#else
  (void)fd;
#endif
}

void peer_close(PeerFd fd) {
#ifdef _WIN32
  ::closesocket(static_cast<SOCKET>(fd));
#else
  ::close(fd);
#endif
}

void peer_shutdown(PeerFd fd, int how) {
  ::shutdown(static_cast<SockArg>(fd), how);
}

/* Wait until readable (or timeout); POSIX poll vs Windows select. */
bool peer_wait_readable(PeerFd fd, int timeout_ms) {
#ifdef _WIN32
  fd_set rs;
  FD_ZERO(&rs);
  FD_SET(static_cast<SOCKET>(fd), &rs);
  timeval tv{timeout_ms / 1000, (timeout_ms % 1000) * 1000};
  return ::select(0, &rs, nullptr, nullptr, &tv) > 0;
#else
  pollfd p;
  p.fd = static_cast<int>(fd);
  p.events = POLLIN;
  p.revents = 0;
  return ::poll(&p, 1, timeout_ms) > 0;
#endif
}

PeerFd peer_listen(std::uint16_t *port_out) {
  const PeerFd fd = static_cast<PeerFd>(::socket(AF_INET, SOCK_STREAM, 0));
  if (fd == kBadPeer)
    return kBadPeer;
  peer_protect(fd);
  /* Pin the receive buffer small (macOS doubles 4096 to 8 KiB); accepted
     * connections inherit it, which is what lets send_pressure block reliably. */
  int rcvbuf = 4096;
  ::setsockopt(static_cast<SockArg>(fd), SOL_SOCKET, SO_RCVBUF,
               reinterpret_cast<const char *>(&rcvbuf), sizeof rcvbuf);
  sockaddr_in sa;
  std::memset(&sa, 0, sizeof sa);
  sa.sin_family = AF_INET;
  sa.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
  sa.sin_port = 0;
  if (::bind(static_cast<SockArg>(fd), reinterpret_cast<sockaddr *>(&sa),
             sizeof sa) < 0) {
    peer_close(fd);
    return kBadPeer;
  }
  if (::listen(static_cast<SockArg>(fd), 16) < 0) {
    peer_close(fd);
    return kBadPeer;
  }
  socklen_t len = sizeof sa;
  ::getsockname(static_cast<SockArg>(fd), reinterpret_cast<sockaddr *>(&sa), &len);
  *port_out = ntohs(sa.sin_port);
  return fd;
}

PeerFd peer_accept(PeerFd lfd, const std::atomic<bool> &stop, int timeout_ms) {
  for (;;) {
    sockaddr_in sa;
    socklen_t len = sizeof sa;
    const PeerFd c = static_cast<PeerFd>(
        ::accept(static_cast<SockArg>(lfd), reinterpret_cast<sockaddr *>(&sa), &len));
    if (c != kBadPeer) {
      peer_protect(c);
      return c;
    }
    if (stop.load(std::memory_order_relaxed))
      return kBadPeer;
    peer_wait_readable(lfd, timeout_ms);
  }
}

PeerFd peer_connect(std::uint32_t port) {
  const PeerFd fd = static_cast<PeerFd>(::socket(AF_INET, SOCK_STREAM, 0));
  if (fd == kBadPeer)
    return kBadPeer;
  peer_protect(fd);
  sockaddr_in sa;
  std::memset(&sa, 0, sizeof sa);
  sa.sin_family = AF_INET;
  sa.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
  sa.sin_port = htons(static_cast<std::uint16_t>(port));
  if (::connect(static_cast<SockArg>(fd), reinterpret_cast<sockaddr *>(&sa),
                sizeof sa) < 0) {
    peer_close(fd);
    return kBadPeer;
  }
  return fd;
}

void peer_shutdown_rw(PeerFd fd) { peer_shutdown(fd, kShutWr); }

bool peer_recv_exact(PeerFd fd, char *buf, int n) {
  int got = 0;
  while (got < n) {
    const int r = static_cast<int>(
        ::recv(static_cast<SockArg>(fd), buf + got, n - got, 0));
    if (r <= 0)
      return false;
    got += r;
  }
  return true;
}

bool peer_send_all(PeerFd fd, const char *buf, int n) {
  int off = 0;
  while (off < n) {
    const int r = static_cast<int>(
        ::send(static_cast<SockArg>(fd), buf + off, n - off, 0));
    if (r <= 0)
      return false;
    off += r;
  }
  return true;
}

std::int64_t wall_ms() {
  return std::chrono::duration_cast<std::chrono::milliseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}


void case_probe() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_NOOP), 0u);
  /* Unknown op/sub -> -NOSUPPORT; NOOP probe is rechecked in policy cases */
  CHECK_ERR(call_op(88u), TCM_SEMIHOST_E_NOSUPPORT);
  CHECK_ERR(call_net(200u), TCM_SEMIHOST_E_NOSUPPORT);
  /* STDOUT out-of-range -> -TOOBIG (same rule applies to non-op-6) */
  CHECK_ERR(call_op(TCM_SEMIHOST_OP_STDOUT, 4090u, 100u),
            TCM_SEMIHOST_E_TOOBIG);
  CHECK_EQU(call_op(TCM_SEMIHOST_OP_STDERR, 0u, 0u), 0u); /* len=0 -> 0 */
  CHECK_EQU(call_op(TCM_SEMIHOST_OP_STDERR, 0u, 5u), 5u); /* normal write to stderr */
  /* wrap guard: 32-bit buf+len wraps, 64-bit check must report -TOOBIG */
  CHECK_ERR(call_op(TCM_SEMIHOST_OP_STDOUT, 0xFFFFFFFFu, 0x20u),
            TCM_SEMIHOST_E_TOOBIG);
}

void case_handles() {
  std::uint32_t seen = 0;
  for (int i = 0; i < 8; ++i) {
    std::uint32_t r = call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN);
    CHECK(!is_err(r) && r >= 1u && r <= 8u);
    CHECK((seen & (1u << r)) == 0); /* unique */
    seen |= 1u << r;
  }
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN),
            TCM_SEMIHOST_E_NOMEM); /* 9th handle: exhausted */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 3u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 3u),
            TCM_SEMIHOST_E_NOENT); /* double CLOSE */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 0u),
            TCM_SEMIHOST_E_NOENT); /* 0 is always invalid */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 9u),
            TCM_SEMIHOST_E_NOENT);
  std::uint32_t r = call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN);
  CHECK_EQU(r, 3u); /* reuses the freed slot */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_RESET_ALL), 8u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u); /* cleanup */
}

/* STDOUT bounds rules are covered in case_probe. */
void case_bounds() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  const std::uint32_t h = 1;
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, h, 4090u, 16u),
            TCM_SEMIHOST_E_TOOBIG);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, h, 4090u, 16u),
            TCM_SEMIHOST_E_TOOBIG);
  /* 32-bit wrap: buf=0xFFFFFFF0+len=0x20 wraps; must still report TOOBIG */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, h, 0xFFFFFFF0u, 0x20u),
            TCM_SEMIHOST_E_TOOBIG);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, h, 0xFFFFFFF0u, 0x20u),
            TCM_SEMIHOST_E_TOOBIG);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, h, 0u, 0u),
            TCM_SEMIHOST_E_INVAL); /* len==0: avoid faking EOF */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, h, 0u, 0u),
            TCM_SEMIHOST_E_INVAL);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, 9u, 0u, 4u),
            TCM_SEMIHOST_E_NOENT);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 9u, 0u, 4u),
            TCM_SEMIHOST_E_NOENT);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, h, 0u, 4u),
            TCM_SEMIHOST_E_NOTCONN); /* SEND before connect */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, h, 0u, 4u),
            TCM_SEMIHOST_E_NOTCONN); /* RECV before connect */
  /* CONNECT ip has no 0 meaning (BIND only): -INVAL and destroys the handle */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, h, 0u, 5555u),
            TCM_SEMIHOST_E_INVAL);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, h),
            TCM_SEMIHOST_E_NOENT);
}

void case_bind_listen() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  /* BIND(0) -> actual port >= 1; loopback maps 0 to 127.0.0.1 */
  std::uint32_t r = call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u,
                             TCM_SEMIHOST_IP_LOOPBACK, 0u);
  CHECK(!is_err(r) && r >= 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, r),
            TCM_SEMIHOST_E_INVAL); /* duplicate BIND */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_LISTEN, 1u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_LISTEN, 1u),
            TCM_SEMIHOST_E_INVAL); /* duplicate LISTEN */
  /* explicit 127.0.0.1 allowed */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 2u);
  std::uint32_t p2 = call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 2u,
                              TCM_SEMIHOST_IP_LOOPBACK, 0u);
  CHECK(!is_err(p2));
  /* non-loopback address denied by policy (fresh handle: bound handle hits state check first) */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 3u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 3u, 0x0A000001u, 0u),
            TCM_SEMIHOST_E_PERM); /* 10.0.0.1 */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 3u, TCM_SEMIHOST_IP_LOOPBACK,
                     0x10000u),
            TCM_SEMIHOST_E_INVAL); /* port > 16 bits: never truncate to random port */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 3u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 2u), 0u);
  /* LISTEN before BIND and ACCEPT before listen -> -NOTCONN */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 2u);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_LISTEN, 2u),
            TCM_SEMIHOST_E_NOTCONN);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_ACCEPT, 2u, 0u),
            TCM_SEMIHOST_E_NOTCONN);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 2u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
}

/* Loopback echo: peer receives and sends back to EOF. */
void case_echo() {
  std::atomic<bool> stop{false};
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  std::thread th([lfd, &stop] {
    PeerFd c = peer_accept(lfd, stop, 200);
    if (c == kBadPeer)
      return;
    std::uint8_t buf[1024];
    for (;;) {
      /* Winsock recv takes char* (POSIX void*): cast explicitly. */
      int r = static_cast<int>(
          ::recv(c, reinterpret_cast<char *>(buf), sizeof buf, 0));
      if (r <= 0)
        break;
      peer_send_all(c, reinterpret_cast<char *>(buf), r);
      if (stop.load(std::memory_order_relaxed))
        break;
    }
    peer_close(c);
  });

  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            0u);
  const char msg[] = "ping123";
  std::memcpy(g_ram, msg, sizeof msg - 1);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, 1u, 0u,
                     sizeof msg - 1, 100u),
            sizeof msg - 1);
  std::uint32_t n = call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 64u, 300u);
  CHECK_EQU(n, sizeof msg - 1);
  CHECK(std::memcmp(g_ram, msg, sizeof msg - 1) == 0);
  /* no more data: immediate -TIMEOUT */
  const std::int64_t t0 = wall_ms();
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 64u,
                     TCM_SEMIHOST_BUDGET_IMMEDIATE),
            TCM_SEMIHOST_E_TIMEOUT);
  CHECK(wall_ms() - t0 < 50);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);

  stop.store(true);
  peer_shutdown(lfd, kShutBoth);
  peer_close(lfd);
  th.join();
}

/* partial packet: RECV returns available bytes (n<len) */
void case_partial() {
  std::atomic<bool> stop{false};
  std::atomic<bool> more{false};
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  std::thread th([lfd, &stop, &more] {
    PeerFd c = peer_accept(lfd, stop, 500);
    if (c == kBadPeer)
      return;
    peer_send_all(c, "0123456789abcdefghijklmnopqrstuvwxyz0", 37);
    while (!more.load(std::memory_order_relaxed) &&
           !stop.load(std::memory_order_relaxed))
      std::this_thread::sleep_for(std::chrono::milliseconds(5));
    if (more.load(std::memory_order_relaxed))
      peer_send_all(c, "XY", 2);
    std::this_thread::sleep_for(std::chrono::milliseconds(50));
    peer_close(c);
  });

  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            0u);
  std::uint32_t n = call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 100u, 300u);
  CHECK_EQU(n, 37u); /* return what is available */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 100u,
                     TCM_SEMIHOST_BUDGET_IMMEDIATE),
            TCM_SEMIHOST_E_TIMEOUT); /* no new data within budget */
  more.store(true);
  n = call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 100u, 300u);
  CHECK_EQU(n, 2u);
  CHECK(std::memcmp(g_ram, "XY", 2) == 0);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  stop.store(true);
  peer_shutdown(lfd, kShutBoth);
  peer_close(lfd);
  th.join();
}

/* connect to a closed port -> REFUSED, handle destroyed (CLOSE -> -NOENT) */
void case_refused() {
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  peer_close(lfd); /* listened then closed: RST */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            TCM_SEMIHOST_E_REFUSED);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u),
            TCM_SEMIHOST_E_NOENT); /* CONNECT failure destroyed the handle */
}

/* peer half-close: read pending n, next read is 0 = EOF */
void case_eof() {
  std::atomic<bool> stop{false};
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  std::thread th([lfd, &stop] {
    PeerFd c = peer_accept(lfd, stop, 500);
    if (c == kBadPeer)
      return;
    peer_send_all(c, "ab", 2);
    peer_shutdown_rw(c);
    std::this_thread::sleep_for(std::chrono::milliseconds(100));
    peer_close(c);
  });
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 64u, 300u), 2u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 64u, 300u),
            0u); /* EOF is not an error */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  stop.store(true);
  peer_shutdown(lfd, kShutBoth);
  peer_close(lfd);
  th.join();
}

/* peer RST: RECV gets -RESET (SO_LINGER(0) close sends RST) */
void case_rst() {
  std::atomic<bool> stop{false};
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  std::thread th([lfd, &stop] {
    PeerFd c = peer_accept(lfd, stop, 500);
    if (c == kBadPeer)
      return;
    linger lg;
    lg.l_onoff = 1;
    lg.l_linger = 0;
    ::setsockopt(static_cast<SockArg>(c), SOL_SOCKET, SO_LINGER,
                 reinterpret_cast<const char *>(&lg), sizeof lg);
    peer_close(c); /* RST */
  });
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            0u);
  std::this_thread::sleep_for(std::chrono::milliseconds(30));
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, 1u, 0u, 64u, 500u),
            TCM_SEMIHOST_E_RESET);
  /* SIGPIPE path: send to a RESET connection must not crash; error is RESET
     * or NOTCONN, and a further send still returns an error. */
  CHECK(is_err(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, 1u, 0u, 4u, 100u)));
  CHECK(is_err(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, 1u, 0u, 4u, 100u)));
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  stop.store(true);
  peer_shutdown(lfd, kShutBoth);
  peer_close(lfd);
  th.join();
}

/* after ACCEPT timeout the handle stays usable; accepted conn can send/recv */
void case_accept_flow() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  std::uint32_t port = call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u,
                                TCM_SEMIHOST_IP_LOOPBACK, 0u);
  CHECK(!is_err(port));
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_LISTEN, 1u), 0u);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_ACCEPT, 1u, 0u, 0u, 20u),
            TCM_SEMIHOST_E_TIMEOUT); /* timeout before connect: handle kept */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_LISTEN, 1u),
            TCM_SEMIHOST_E_INVAL); /* still a listener */

  std::atomic<bool> stop{false};
  std::thread th([port] {
    PeerFd c = peer_connect(port);
    if (c == kBadPeer)
      return;
    peer_send_all(c, "hi", 2);
    std::uint8_t echo[2] = {0, 0};
    bool ok = peer_recv_exact(c, reinterpret_cast<char *>(echo), 2);
    if (ok && echo[0] == 'y' && echo[1] == 'o')
      peer_send_all(c, "K", 1); /* reply matches RECV data */
    std::this_thread::sleep_for(std::chrono::milliseconds(20));
    peer_close(c);
  });
  std::uint32_t c =
      call_net(TCM_SEMIHOST_NETWORK_SUB_ACCEPT, 1u, 0u, 0u, 500u);
  CHECK(!is_err(c) && c <= 8u && c != 1u); /* new handle */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_RECV, c, 0u, 32u, 300u), 2u);
  CHECK(std::memcmp(g_ram, "hi", 2) == 0);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, c, 0u, 2u, 100u), 2u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, c), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  stop.store(true);
  th.join();
}

/* send buffer full: bounded loop ends with -TIMEOUT */
void case_send_pressure() {
  static const std::uint32_t kChunk = 4000u; /* < ram(4096) */
  std::atomic<bool> stop{false};
  std::uint16_t port = 0;
  PeerFd lfd = peer_listen(&port);
  CHECK(lfd != kBadPeer);
  std::thread th([lfd, &stop] {
    PeerFd c = peer_accept(lfd, stop, 500);
    if (c == kBadPeer)
      return;
    for (int i = 0; i < 50 && !stop.load(std::memory_order_relaxed); ++i)
      std::this_thread::sleep_for(std::chrono::milliseconds(20)); /* do not read */
    peer_close(c);
  });
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u,
                     TCM_SEMIHOST_IP_LOOPBACK, port, 300u),
            0u);
  std::memset(g_ram, 'P', kChunk);
  std::uint32_t total = 0, last = 0;
  /* 30 ms per round: unlimited buffer keeps succeeding, blockage ends with
     * -TIMEOUT. 512 x 4 KB = 2 MB exceeds loopback kernel buffers. */
  for (int i = 0; i < 512; ++i) {
    last = call_net(TCM_SEMIHOST_NETWORK_SUB_SEND, 1u, 0u, kChunk, 30u);
    if (is_err(last))
      break;
    total += last;
  }
  CHECK(total > 0);
  CHECK_ERR(last, TCM_SEMIHOST_E_TIMEOUT);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  stop.store(true);
  peer_shutdown(lfd, kShutBoth);
  peer_close(lfd);
  th.join();
}

/* RESET_ALL closes listener and accepted handles. */
void case_reset_all() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 2u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 2u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 2u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_RESET_ALL), 2u);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u),
            TCM_SEMIHOST_E_NOENT);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
}

/* any policy: non-loopback targets allowed; blackhole times out and destroys handle */
void case_sockets_any() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  std::uint32_t r = call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u, 0x0A000001u,
                             0u); /* 10.0.0.1: allowed under any */
  CHECK(r != TCM_SEMIHOST_E_PERM);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u), 0u);
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  r = call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u, 0xCB007101u, 9u,
               200u); /* 203.0.113.1:9 (TEST-NET blackhole) */
  CHECK(is_err(r));
  if (r != TCM_SEMIHOST_E_TIMEOUT) {
    /* REFUSED/UNREACH both valid; only require not PERM/0 */
    CHECK(r == TCM_SEMIHOST_E_REFUSED || r == TCM_SEMIHOST_E_UNREACH);
  }
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u),
            TCM_SEMIHOST_E_NOENT); /* failure destroys handle */
}


/* default loopback/any before off: OPEN works, non-loopback denied. */
void case_policy_loopback() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_NOOP), 0u); /* probe = network present */
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), 1u);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u, 0x0A000001u, 0u),
            TCM_SEMIHOST_E_PERM);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CONNECT, 1u, 0xCB007101u, 9u, 0u),
            TCM_SEMIHOST_E_PERM);
  /* any CONNECT error destroys the handle; CLOSE -> -NOENT */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_CLOSE, 1u),
            TCM_SEMIHOST_E_NOENT);
}

void case_policy_off() {
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_NOOP),
            TCM_SEMIHOST_E_PERM); /* off: all of op 6 is -PERM (including probe) */
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN), TCM_SEMIHOST_E_PERM);
  CHECK_ERR(call_net(TCM_SEMIHOST_NETWORK_SUB_RESET_ALL), TCM_SEMIHOST_E_PERM);
}

void case_policy_any() {
  CHECK_EQU(call_net(TCM_SEMIHOST_NETWORK_SUB_NOOP), 0u);
  CHECK(!is_err(call_net(TCM_SEMIHOST_NETWORK_SUB_OPEN)));
  const std::uint32_t r =
      call_net(TCM_SEMIHOST_NETWORK_SUB_BIND, 1u, 0x0A000001u, 0u);
  CHECK(r != TCM_SEMIHOST_E_PERM); /* any: address check relaxed */
  call_net(TCM_SEMIHOST_NETWORK_SUB_RESET_ALL);
}

void case_magic() {
  CHECK_EQU(rd(kRegMagicAddr), TCM_SEMIHOST_MAGIC_MOD);
}

const struct {
  const char *name;
  void (*fn)();
} kCases[] = {
    {"magic", case_magic},
    {"probe", case_probe},
    {"handles", case_handles},
    {"bounds", case_bounds},
    {"bind_listen", case_bind_listen},
    {"echo", case_echo},
    {"partial", case_partial},
    {"refused", case_refused},
    {"eof", case_eof},
    {"rst", case_rst},
    {"accept_flow", case_accept_flow},
    {"send_pressure", case_send_pressure},
    {"reset_all", case_reset_all},
    {"sockets_any", case_sockets_any},
    {"policy_loopback", case_policy_loopback},
    {"policy_off", case_policy_off},
    {"policy_any", case_policy_any},
};

} // namespace

int main(int argc, char **argv) {
  if (argc < 4) {
    std::printf("usage: net_selftest <semihost.dylib> <mod dir> <case>\n");
    return 2;
  }
  if (!peer_init()) {
    std::printf("FAIL peer WSAStartup\n");
    return 2;
  }
  LibHandle lib = LOAD_LIB(argv[1]);
  if (lib == nullptr) {
#ifdef _WIN32
    std::printf("FAIL dlopen %s\n", argv[1]);
#else
    std::printf("FAIL dlopen %s: %s\n", argv[1], ::dlerror());
#endif
    return 2;
  }
  TcModsDescFn entry =
      reinterpret_cast<TcModsDescFn>(LOAD_SYM(lib, "tc_mods_desc_v1"));
  if (entry == nullptr) {
    std::printf("FAIL symbol tc_mods_desc_v1 missing\n");
    return 2;
  }

  static TcModsEngine engine{};
  engine.engine_version = "net_selftest";
  engine.mod_dir = argv[2];
  engine.game_dir = "";
  engine.platform =
#if defined(_WIN32)
      "win";
#else
      "mac";
#endif
  engine.get_config_string = &cfg_string_bridge;
  engine.get_config_bool = &cfg_bool_bridge;
  engine.log = &cfg_log;

  g_desc = entry(&engine);
  if (g_desc == nullptr) {
    std::printf("FAIL desc NULL\n");
    return 2;
  }
  if (g_desc->addr_base != 0xFFFF0000u ||
      g_desc->addr_end != 0xFFFF0020u) {
    std::printf("FAIL desc window\n");
    return 2;
  }
  if (g_desc->write == nullptr || g_desc->read == nullptr) {
    std::printf("FAIL desc callbacks NULL\n");
    return 2;
  }

  for (const auto &c : kCases) {
    if (std::strcmp(c.name, argv[3]) == 0) {
      g_case_name = c.name;
      c.fn();
      std::printf("net_selftest ok=%d fail=%d case=%s\n", g_pass, g_fail,
                  c.name);
      return g_fail == 0 ? 0 : 1;
    }
  }
  std::printf("FAIL unknown case %s\n", argv[3]);
  return 2;
}
