/* mmiort_mod.c —— tc-compiler 的 mod 外壳（**非搬来文件**，可以改）。
 *
 * 把 tcmips-devkit 的 mmiort 实现（同目录 mmiort.c，原样搬入）接到 tc-compiler 的
 * mod 引擎上。两边只差三处约定，全部收在本文件里：
 *
 *   1. mod 引擎回调给的 `off` 是**全局槽号**（(addr - TC_MODS_WINDOW_BASE) / 4），
 *      mmiort 的入口 `mmio_rt_read/write` 收的是**绝对地址** —— 本文件只做这一次换算。
 *   2. 宿主 FP 环境：libm 算子复现的是 picolibc 的算法，要求 round-to-nearest 且
 *      FTZ/DAZ 关闭。游戏与其它 mod 都可能改过 MXCSR / FPCR，所以每次写 CMD 前
 *      归一，返回后原样还原 —— 既不污染游戏，也不让算子结果随游戏状态漂移。
 *   3. 调试开关：`[mods] mods_mmiort_verify = on` 打开上游的 `-mmiort=verify` 影子模型
 *      （每个 libm 算子用宿主 libm 独立再算一遍、逐位比对，不一致 abort）。
 *
 * 运算语义、寄存器布局、MAGIC、FLAGS 全在 mmiort.c 里，这里不复制任何运算逻辑。
 * 契约见同目录 mmiort.cmake / tcm_mmio_rt.h.in（搬来的，改不得）。
 */
#include <stddef.h>
#include <stdint.h>

#include "mods_abi.h"
#include "mmiort.h"
#include "mmiort.hh" /* 版本/作者 + tcm_mmio_rt.h（契约生成） */

/* ── 宿主 FP 环境 ────────────────────────────────────────────────────────
 * x86: MXCSR 的 FTZ(15) / DAZ(6) / 舍入控制(14:13)。arm64: FPCR 的
 * FZ(24) / FZ16(19) / RMode(23:22)。两边都只需要「清零回缺省」。
 * 保存-归-还原：热路径上多 2~4 条指令，相对一次 MMIO 回调可以忽略。 */
#if defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)
#include <xmmintrin.h>
typedef uint32_t mmiort_fp_t;
static mmiort_fp_t mmiort_fp_enter(void) {
  mmiort_fp_t saved = (mmiort_fp_t)_mm_getcsr();
  _mm_setcsr(saved & ~(0x6000u /* RC */ | 0x8000u /* FTZ */ |
                       0x0040u /* DAZ */));
  return saved;
}
static void mmiort_fp_leave(mmiort_fp_t saved) { _mm_setcsr(saved); }
#elif defined(__aarch64__) || defined(_M_ARM64)
typedef uint64_t mmiort_fp_t;
static mmiort_fp_t mmiort_fp_enter(void) {
  mmiort_fp_t saved;
  __asm__ volatile("mrs %0, fpcr" : "=r"(saved));
  __asm__ volatile("msr fpcr, %0" ::"r"(saved & ~((3ull << 22) /* RMode */ |
                                                  (1ull << 19) /* FZ16 */ |
                                                  (1ull << 24) /* FZ */)));
  return saved;
}
static void mmiort_fp_leave(mmiort_fp_t saved) {
  __asm__ volatile("msr fpcr, %0" ::"r"(saved));
}
#else
typedef int mmiort_fp_t;
static mmiort_fp_t mmiort_fp_enter(void) { return 0; }
static void mmiort_fp_leave(mmiort_fp_t saved) { (void)saved; }
#endif

/* 全局槽号 → 绝对地址。mmiort 窗口紧接 semihost，落在 [0xFFFF0020, 0xFFFF0060)。 */
static uint32_t abs_addr(uint32_t off) {
  return (uint32_t)(TC_MODS_WINDOW_BASE + off * 4u);
}

static void mod_write(uint64_t comp_base, uint64_t comp_size, uint32_t off,
                      uint32_t value) {
  (void)comp_base;
  (void)comp_size;
  /* 只有写 CMD 会真正执行运算；ARG 的写不碰浮点，不必归一。窗口外的地址由
     mmio_rt_write 自己拒绝（返回 false），这里不看返回值：mod 的 write 回调
     没有回执通道。 */
  const uint32_t addr = abs_addr(off);
  if (addr == TCM_MMIO_RT_CMD) {
    const mmiort_fp_t saved = mmiort_fp_enter();
    (void)mmio_rt_write(addr, value);
    mmiort_fp_leave(saved);
    return;
  }
  (void)mmio_rt_write(addr, value);
}

static uint32_t mod_read(uint64_t comp_base, uint64_t comp_size,
                         uint32_t off) {
  uint32_t value = 0;
  (void)comp_base;
  (void)comp_size;
  if (!mmio_rt_read(abs_addr(off), &value))
    return 0;
  return value;
}

TC_MODS_EXPORT const TcModsDesc *tc_mods_desc_v1(const TcModsEngine *engine) {
  /* 加载期（非 JIT 线程）reset 一次；之后热路径只有整数运算与移位。 */
  mmio_rt_init();
  /* 影子模型只在加载期开关一次：配置查询带锁，不能进热路径。开着它就是
     调试态 —— 上游的断言会 abort，这正是它该有的行为。 */
  if (engine != NULL && engine->get_config_bool != NULL)
    mmio_rt_set_verify(engine->get_config_bool("mods", "mods_mmiort_verify"));
  static const TcModsDesc desc = {
      .name = "mmiort",
      .author = TCM_AUTHOR_STRING,
      .description = "TCRV mmio-rt accelerator (soft-float / i64 builtins / libm)",
      .version = TCM_VERSION_STRING,
      .addr_base = TCM_MMIO_RT_BASE,
      .addr_end = TCM_MMIO_RT_END,
      .write = mod_write,
      .read = mod_read,
  };
  return &desc;
}
