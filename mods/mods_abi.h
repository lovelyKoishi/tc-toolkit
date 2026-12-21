/* mods_abi.h —— mod 插件 ABI */

#ifndef TC_MODS_ABI_H
#define TC_MODS_ABI_H

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#ifdef TC_MODS_ENGINE
#define TC_MODS_EXPORT
#elif defined(_WIN32)
#define TC_MODS_EXPORT __declspec(dllexport)
#else
#define TC_MODS_EXPORT __attribute__((visibility("default")))
#endif

/* MMIO 窗口 [0xFFFF0000, 0x100000000)，64 KiB，16384 个 4 字节槽。 */
#define TC_MODS_WINDOW_BASE 0xFFFF0000u
#define TC_MODS_WINDOW_END 0x100000000ull
#define TC_MODS_SLOT_COUNT 16384u

/* 引擎信息，通过 tc_mods_desc_v1 接口传递给 mod。 */
typedef struct TcModsEngine {
  const char *engine_version; /* 引擎版本串（诊断用） */
  const char *mod_dir;        /* 本插件子目录绝对路径（库 / assets 同层） */
  const char *game_dir;       /* compile.dll/dylib 所在目录（平台原生分隔符） */
  const char *platform;       /* "win" / "mac" */

  /* 配置查询，只在加载期调用。缺键：string 返回 ""，bool 返回 false。
   * get_config_string 的返回值在下次 reload() / 同键 set 前有效，长期使用需拷贝。 */
  const char *(*get_config_string)(const char *section, const char *key);
  bool (*get_config_bool)(const char *section, const char *key);

  /* 允许在 write/read 热路径调用；引擎自动加 mod src=<name> 前缀并截断，
   * msg 不要自带名字/时间。 */
  void (*log)(const char *msg);
} TcModsEngine;

/* mod 组件描述，通过 tc_mods_desc_v1 返回值传递给引擎。 */
typedef struct TcModsDesc {
  const char *name;        /* 名称（目录名、库名、本字段一致） */
  const char *author;      /* 作者（可 NULL） */
  const char *description; /* 一行功能说明（可 NULL） */
  const char *version;     /* 版本串（可 NULL） */
  uint64_t addr_base;      /* 接管窗口起点（含） */
  uint64_t addr_end;       /* 接管窗口终点（不含） */

  /*
   * comp_base：本次访问所属元件的内存基址。
   * comp_size：本次访问所属元件的内存总大小。
   * off：窗口内全局槽号，off = (addr - 0xFFFF0000) / 4，范围 0..16383；
   *     本地槽号 = off - (addr_base - TC_MODS_WINDOW_BASE) / 4。
   * value：写入值。
   */
  void (*write)(uint64_t comp_base, uint64_t comp_size, uint32_t off,
                uint32_t value);

  /*
   * 参数同 write；返回该槽读出的值。
   */
  uint32_t (*read)(uint64_t comp_base, uint64_t comp_size, uint32_t off);
} TcModsDesc;

TC_MODS_EXPORT const TcModsDesc *tc_mods_desc_v1(const TcModsEngine *engine);

#ifdef __cplusplus
}
#endif

#endif /* TC_MODS_ABI_H */