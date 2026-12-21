/* mmiort_host_shims.c —— 宿主侧补齐（**非搬来文件**，可以改）。
 *
 * libm_ref 是从 picolibc 逐字搬来的，它假定 C 库提供几个 picolibc 内部符号。
 * 上游的 tcm_ref_compat.c 补了其中两个（finite/__finite、__issignaling[f]），
 * 但漏了 long double 那一支：picolibc 的 `issignaling()` 宏是**运行期**按
 * sizeof 分派的，
 *
 *     (sizeof(x) == sizeof(float))  ? __issignalingf(x)
 *   : (sizeof(x) == sizeof(double)) ? __issignaling((double)x)
 *                                   : __issignalingl((long double)x)
 *
 * 三个分支都会被编译，所以 `__issignalingl` 是硬引用 —— 缺它时：
 *   - mac 的 executable（判据程序）直接链接失败；
 *   - mac 的 bundle（mod 本体）能过链接，但留下一个未定义符号，第一次调
 *     hypot/hypotf 时 dyld 报 "symbol not found"；
 *   - mingw 上 C 库也没有这个符号。
 * 放在这里而不是改 tcm_ref_compat.c：搬来文件保持逐字同步，本仓库的补充
 * 单独成文件，上游哪天补齐了直接删掉本文件即可。
 */
/* 不 include <string.h>：本文件与 libm_ref 共用 picolibc 的头文件闭包，
 * 那份 <string.h> 是 guest 的，宿主上编不过。直接用内建。 */
int __issignalingl(long double x);

/* sNaN = 阶码全 1 + 尾数非 0 + quiet 位为 0。按位判断，不依赖 FPU。 */
int __issignalingl(long double x) {
  unsigned char b[sizeof x];
  __builtin_memcpy(b, &x, sizeof x);

  if (sizeof x == sizeof(double)) {
    /* long double 与 double 同宽（macOS）：按 binary64 布局判断。 */
    unsigned long long u = 0;
    for (int i = 7; i >= 0; i--)
      u = (u << 8) | b[i];
    return (u & 0x7ff0000000000000ull) == 0x7ff0000000000000ull &&
           (u & 0x000fffffffffffffull) != 0 &&
           (u & 0x0008000000000000ull) == 0;
  }

#if defined(__i386__) || defined(__x86_64__)
  /* x87 80 位（MinGW 的 long double，在 16 字节槽里小端存放）：
     b[0..7] = 尾数（b[7] 的 bit7 是整数位、bit6 是 quiet 位），
     b[8..9] = 符号 + 15 位阶码。 */
  {
    unsigned long long m = 0;
    for (int i = 7; i >= 0; i--)
      m = (m << 8) | b[i];
    const unsigned exp = (unsigned)b[8] | ((unsigned)b[9] << 8);
    const int quiet = (m & (1ull << 62)) != 0;
    return (exp & 0x7fffu) == 0x7fffu && (m & 0x3fffffffffffffffull) != 0 &&
           !quiet;
  }
#else
  (void)0;
  return 0;
#endif
}
