/* recompile_mac.cc - panel button -> recompile on the game main thread (macOS/arm64).
 *
 * The game's code cannot be patched here (arm64 adhoc signing + W^X: mprotect on __TEXT is
 * EACCES, vm_protect fails or raises SIGBUS), so nothing is modified. Everything is derived
 * from the Nim symbol table and main's frame:
 *   _preorder_from_frontend__presenterZutilities_u17148(x0=board, x1=snapshot copy) is the
 *   recompile entry (same logic as on Windows). Both objects are locals of
 *   main__main_u1035 and sp_main is constant after its prologue, so
 *   sp_main = fp_main - 0x61E0, board = sp_main + 0x2A38 (0x380 bytes),
 *   snapshot = sp_main + 0x2DB8 (0x17E8 bytes, copied before the call).
 *
 * fp_main: the draw callback runs on the game render thread (= main thread) over a full
 * arm64 x29 chain, so we walk up until a frame's return address lies inside
 * main__main_u1035 and take the caller-fp it saved. If the walk fails we give up
 * (skip=no_frame) rather than call into the game with an unproven pointer.
 *
 * Protections (any failure: no install, game runs untouched): symbols are found by name in
 * the loaded images' LC_SYMTAB (no hardcoded RVAs, main exe first), main's first 64 bytes
 * are verified (they encode the frame offsets), and board / snapshot are checked readable
 * with mach_vm_region before the call.
 */
#include <atomic>
#include <mach-o/dyld.h>
#include <mach-o/loader.h>
#include <mach-o/nlist.h>
#include <mach/mach.h>
#include <mach/mach_vm.h>
#include <mach/vm_region.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#include "imgui_hook.hh" /* tc_ig_log_tap: log lines into the panel */
#include "recompile.hh"
#include "support.hh" /* support::append_line: same line into hook.log */

/* Symbol names (Nim-generated; the exe's __LINKEDIT carries the full local symbol table). */
#define SYM_MAIN "_main__main_u1035"
#define SYM_PREORDER "_preorder_from_frontend__presenterZutilities_u17148"

/* main frame layout, bound to the prologue bytes below: changing one means re-verifying both. */
#define MAIN_FRAME_FROM_FP                                                     \
  0x61E0ull /* sp_main = fp_main - this (0x6170 frame + 0x70 fp) */
#define MAIN_BOARD_OFF 0x2A38ull /* board = sp_main + this (0x380 bytes) */
#define MAIN_BOARD_BYTES 0x380ull
#define MAIN_SNAPSHOT_OFF 0x2DB8ull /* snapshot = sp_main + this */
#define SNAPSHOT_BYTES 0x17E8ull

/* First 64 bytes of main's prologue (the two sub sp instructions encode the frame offsets).
 * Current frame size is 0x6170: `mov w9,#0x6170` then straight adrp. */
static const unsigned char PAT_MAIN[64] = {
    0xEB, 0x2B, 0xB8, 0x6D, 0xE9, 0x23, 0x01, 0x6D, 0xFC, 0x6F, 0x02,
    0xA9, 0xFA, 0x67, 0x03, 0xA9, 0xF8, 0x5F, 0x04, 0xA9, 0xF6, 0x57,
    0x05, 0xA9, 0xF4, 0x4F, 0x06, 0xA9, 0xFD, 0x7B, 0x07, 0xA9, 0xFD,
    0xC3, 0x01, 0x91, 0x09, 0x2E, 0x8C, 0x52, 0x10, 0x0D, 0x00, 0xD0,
    0x10, 0xAE, 0x43, 0xF9, 0x00, 0x02, 0x3F, 0xD6, 0xFF, 0x1B, 0x40,
    0xD1, 0xFF, 0xC3, 0x05, 0xD1, 0xF8, 0x0B, 0x40, 0x91,
};
/* Per-word compare masks for PAT_MAIN. The adrp page and the ldr's GOT offset are
 * assigned by the linker: they move between game builds even when nothing in the
 * frame layout changes (2026-12-21 update moved the GOT page by 0x2000). Only
 * their opcode and registers are compared; every other word (saved regs, x29, frame
 * size, the two sub sp) stays exact. */
static const uint32_t MAIN_WORD_MASK[16] = {
    ~0u,         ~0u, ~0u, ~0u, ~0u,         ~0u,
    ~0u,         ~0u, ~0u, ~0u, 0x9F00001Fu, /* adrp x16: op + Rd */
    0xFFC003FFu, /* ldr x16, [x16, #imm]: op + Rn + Rt */
    ~0u,         ~0u, ~0u, ~0u,
};
static int main_prologue_matches(const unsigned char *p) {
  for (int i = 0; i < 16; ++i) {
    uint32_t got = 0, want = 0;
    memcpy(&got, p + i * 4, 4);
    memcpy(&want, PAT_MAIN + i * 4, 4);
    if ((got & MAIN_WORD_MASK[i]) != (want & MAIN_WORD_MASK[i]))
      return 0;
  }
  return 1;
}
/* First 24 bytes of preorder_from_frontend's prologue (frame setup + mov x23,x1 / x19,x0). */
static const unsigned char PAT_PREORDER[24] = {
    0xF8, 0x5F, 0xBC, 0xA9, 0xF6, 0x57, 0x01, 0xA9, 0xF4, 0x4F, 0x02, 0xA9,
    0xFD, 0x7B, 0x03, 0xA9, 0xFD, 0xC3, 0x00, 0x91, 0xF7, 0x03, 0x01, 0xAA,
};

typedef void (*preorder_fn)(void *board, void *snapshot);

static std::atomic<int> g_installed{0};
static std::atomic<int> g_pending{0};
static int g_install_tried = 0;

static uintptr_t g_main_lo =
    0; /* [lo, hi) of main__main_u1035: the backtrace predicate */
static uintptr_t g_main_hi = 0;
static preorder_fn g_preorder = NULL;
static uint8_t *g_snap_copy =
    NULL; /* copy of the snapshot (the game copies before passing too) */
static char g_log_dir[1024];

/* Log line: HH:MM:SS-000-recp  kv, same shape as support::log(0,"recp",kv) on Windows. */
static void recp_log(const char *kv) {
  char tm32[32];
  time_t now = time(NULL);
  struct tm tmv;
  localtime_r(&now, &tmv);
  strftime(tm32, sizeof tm32, "%H:%M:%S", &tmv);
  char line[400];
  int n = snprintf(line, sizeof line, "%s-%03d-%-4s %s", tm32, 0, "recp", kv);
  if (n <= 0 || (size_t)n >= sizeof line)
    return;
  if (g_log_dir[0])
    support::append_line(g_log_dir, "hook.log", line);
  tc_ig_log_tap(line);
}

void tc_recompile_set_log_dir(const char *dir) {
  if (dir && *dir)
    snprintf(g_log_dir, sizeof g_log_dir, "%s", dir);
}

/* Runtime readability check (same idea as lazy_plat_mem_readable in lazy_plat_mac.cc). */
static int mem_readable(const void *p, size_t n) {
  if (!p || n == 0)
    return 0;
  mach_vm_address_t addr = (mach_vm_address_t)(uintptr_t)p;
  size_t remain = n;
  while (remain > 0) {
    mach_vm_address_t q = addr;
    mach_vm_size_t rsize = 0;
    vm_region_basic_info_data_64_t info;
    mach_msg_type_number_t cnt = VM_REGION_BASIC_INFO_COUNT_64;
    mach_port_t obj = MACH_PORT_NULL;
    if (mach_vm_region(mach_task_self(), &q, &rsize, VM_REGION_BASIC_INFO_64,
                       (vm_region_info_t)&info, &cnt, &obj) != KERN_SUCCESS)
      return 0;
    if (obj != MACH_PORT_NULL)
      mach_port_deallocate(mach_task_self(), obj);
    if (!(info.protection & VM_PROT_READ))
      return 0;
    const size_t avail = (size_t)(q + rsize - addr);
    if (avail >= remain)
      return 1;
    remain -= avail;
    addr += (mach_vm_address_t)avail;
  }
  return 1;
}

/* File offset -> runtime address, resolved segment by segment. */
static uintptr_t file_to_addr(const uint64_t vmaddr, const uint64_t fileoff,
                              const uint64_t filesize, const uint64_t slide,
                              const uint64_t off) {
  if (off < fileoff || off >= fileoff + filesize)
    return 0;
  return (uintptr_t)(vmaddr + slide + (off - fileoff));
}

/* Look up a local symbol by name in one image's Mach-O symbol table. dlsym will not do:
 * Nim's symbols are local (nlist type t), absent from the dynamic symbol table, while the
 * exe's __LINKEDIT keeps the full LC_SYMTAB (what nm reads).
 *
 * Returns the symbol's runtime address (slide applied) and fills in the next larger symbol
 * address, which bounds the function range (nlist has no size field), plus the image's
 * symbol count for diagnostics. Returns 0 if not found. */
static uintptr_t lookup_in_image(const struct mach_header *hdr,
                                 const char *want, uintptr_t *out_next,
                                 uint32_t *out_nsyms) {
  if (!hdr || hdr->magic != MH_MAGIC_64)
    return 0;
  const struct mach_header_64 *h64 = (const struct mach_header_64 *)hdr;
  const uint8_t *cmd = (const uint8_t *)(h64 + 1);

  uint64_t first_vmaddr = 0;
  uint32_t symoff = 0, stroff = 0, nsyms = 0;
  int have_symtab = 0;
  struct {
    uint64_t vmaddr, fileoff, filesize;
  } segs[16];
  int nseg = 0;

  for (uint32_t i = 0; i < h64->ncmds; ++i) {
    const struct load_command *lc = (const struct load_command *)cmd;
    if (lc->cmd == LC_SEGMENT_64) {
      const struct segment_command_64 *sg =
          (const struct segment_command_64 *)lc;
      /* Image base = the segment with fileoff 0 and real content (usually __TEXT). Not
               the first LC_SEGMENT_64: that is __PAGEZERO (vmaddr 0, filesize 0), which
               would shift every symbol address by one base. */
      if (first_vmaddr == 0 && sg->fileoff == 0 && sg->filesize > 0)
        first_vmaddr = sg->vmaddr;
      if (nseg < 16) {
        segs[nseg].vmaddr = sg->vmaddr;
        segs[nseg].fileoff = sg->fileoff;
        segs[nseg].filesize = sg->filesize;
        ++nseg;
      }
    } else if (lc->cmd == LC_SYMTAB) {
      const struct symtab_command *st = (const struct symtab_command *)lc;
      symoff = st->symoff;
      stroff = st->stroff;
      nsyms = st->nsyms;
      have_symtab = 1;
    }
    cmd += lc->cmdsize;
  }
  if (!have_symtab || nsyms == 0 || nseg == 0 || first_vmaddr == 0)
    return 0;
  if (out_nsyms)
    *out_nsyms = nsyms;

  const uint64_t slide = (uint64_t)(uintptr_t)hdr - first_vmaddr;

  /* __LINKEDIT's fileoff and vmaddr are not a plain shift (earlier segments have
       vmsize > filesize), so symoff/stroff must be resolved per segment, not slide + off. */
  uintptr_t syms_a = 0, str_a = 0;
  for (int i = 0; i < nseg; ++i) {
    if (syms_a == 0)
      syms_a = file_to_addr(segs[i].vmaddr, segs[i].fileoff, segs[i].filesize,
                            slide, symoff);
    if (str_a == 0)
      str_a = file_to_addr(segs[i].vmaddr, segs[i].fileoff, segs[i].filesize,
                           slide, stroff);
  }
  if (syms_a == 0 || str_a == 0)
    return 0;
  if (!mem_readable((const void *)syms_a, (size_t)nsyms * 16))
    return 0;

  const struct nlist_64 *syms = (const struct nlist_64 *)syms_a;
  const char *strtab = (const char *)str_a;

  uintptr_t found = 0;
  uintptr_t next = 0; /* smallest symbol address greater than found */
  for (uint32_t i = 0; i < nsyms; ++i) {
    const struct nlist_64 *s = &syms[i];
    if (s->n_un.n_strx == 0)
      continue;
    if (s->n_type & N_STAB)
      continue;
    if ((s->n_type & N_TYPE) != N_SECT)
      continue; /* code sections only */
    const uintptr_t addr = (uintptr_t)(s->n_value + slide);
    if (found == 0) {
      if (strcmp(strtab + s->n_un.n_strx, want) == 0)
        found = addr;
      continue;
    }
    if (addr > found && (next == 0 || addr < next))
      next = addr;
  }
  if (found == 0)
    return 0;
  if (out_next)
    *out_next = next;
  return found;
}

/* Search all loaded images, main executable first. Returns 0 when not found.
 * out_diag: failure evidence string (images=N exe_nsyms=M want=...). */
static uintptr_t symtab_lookup(const char *want, uintptr_t *out_next,
                               char *out_diag, size_t diag_cap) {
  const uint32_t nimg = _dyld_image_count();
  uintptr_t addr = 0;
  uint32_t exe_nsyms = 0; /* main exe symbol count (0 = not read / absent) */
  for (int pass = 0; pass < 2 && addr == 0; ++pass) {
    /* pass 0 scans MH_EXECUTE only (Nim's symbols live there); pass 1 scans the rest. */
    for (uint32_t i = 0; i < nimg; ++i) {
      const struct mach_header *hdr = _dyld_get_image_header(i);
      if (!hdr || hdr->magic != MH_MAGIC_64)
        continue;
      if ((pass == 0) != (hdr->filetype == MH_EXECUTE))
        continue;
      uint32_t ns = 0;
      addr = lookup_in_image(hdr, want, out_next, &ns);
      if (pass == 0 && exe_nsyms == 0)
        exe_nsyms = ns;
      if (addr != 0)
        break;
    }
  }
  if (addr == 0 && out_diag) {
    snprintf(out_diag, diag_cap, "images=%u exe_nsyms=%u want=%s", nimg,
             exe_nsyms, want);
  }
  return addr;
}

/* Frame backtrace to find main's x29. Walk up from this function's frame pointer; a frame
 * whose return address lies inside main__main_u1035 was called by main directly, so the
 * caller-fp it saved is fp_main.
 *
 * Each step requires the 16-byte frame head to be readable and fp to increase (the stack
 * grows down, so the caller's fp is larger); anything else means not found. On failure the
 * walked return addresses go to out_diag (shows who the render thread is called from). */
static uintptr_t find_main_fp(char *out_diag, size_t diag_cap) {
  if (!g_main_lo)
    return 0;
  uintptr_t fp = (uintptr_t)__builtin_frame_address(0);
  char lrs[160];
  size_t used = 0;
  int depth = 0;
  for (; depth < 256 && fp != 0; ++depth) {
    if (fp & 0x7)
      break; /* stack frame pointers are 8-byte aligned */
    if (!mem_readable((const void *)fp, 16))
      break;
    const uintptr_t next_fp = *(const uintptr_t *)fp;
    const uintptr_t lr = *(const uintptr_t *)(fp + 8);
    if (depth < 6 && used + 20 < sizeof lrs) {
      used += (size_t)snprintf(lrs + used, sizeof lrs - used, "%s%p",
                               depth ? "," : "", (void *)lr);
    }
    if (lr >= g_main_lo && lr < g_main_hi)
      return next_fp; /* caller = main */
    if (next_fp <= fp)
      break; /* chain broken (or reached the thread entry) */
    fp = next_fp;
  }
  if (out_diag)
    snprintf(out_diag, diag_cap, "depth=%d lr=%s", depth, lrs);
  return 0;
}

int tc_recompile_install(void) {
  if (g_installed.load())
    return 1;
  if (g_install_tried)
    return 0;
  g_install_tried = 1;

  char diag[256] = {0};
  uintptr_t main_next = 0;
  const uintptr_t main_addr =
      symtab_lookup(SYM_MAIN, &main_next, diag, sizeof diag);
  if (!main_addr || !main_next) {
    char kv[320];
    snprintf(kv, sizeof kv, "skip=symbol_main_missing %s", diag);
    recp_log(kv);
    return 0;
  }
  uintptr_t pre_addr = symtab_lookup(SYM_PREORDER, NULL, diag, sizeof diag);
  if (!pre_addr) {
    char kv[320];
    snprintf(kv, sizeof kv, "skip=symbol_preorder_missing %s", diag);
    recp_log(kv);
    return 0;
  }

  if (!mem_readable((const void *)main_addr, sizeof PAT_MAIN) ||
      !mem_readable((const void *)pre_addr, sizeof PAT_PREORDER)) {
    recp_log("skip=prologue_unreadable");
    return 0;
  }
  if (!main_prologue_matches((const unsigned char *)main_addr)) {
    const unsigned char *b = (const unsigned char *)main_addr;
    char kv[160];
    snprintf(kv, sizeof kv,
             "skip=prologue_mismatch(main) at=%p b0=%02X%02X%02X%02X",
             (const void *)main_addr, b[0], b[1], b[2], b[3]);
    recp_log(kv);
    return 0;
  }
  if (memcmp((const void *)pre_addr, PAT_PREORDER, sizeof PAT_PREORDER) != 0) {
    recp_log("skip=prologue_mismatch(preorder)");
    return 0;
  }

  g_snap_copy = (uint8_t *)malloc((size_t)SNAPSHOT_BYTES);
  if (!g_snap_copy) {
    recp_log("skip=nosnapshotbuf");
    return 0;
  }

  g_main_lo = main_addr;
  g_main_hi = main_next;
  g_preorder = (preorder_fn)pre_addr;
  g_installed.store(1);
  {
    char kv[128];
    snprintf(kv, sizeof kv, "hook=on(backtrace) main=%p hi=%p pre=%p",
             (void *)main_addr, (void *)main_next, (void *)pre_addr);
    recp_log(kv);
  }
  return 1;
}

void tc_recompile_request(void) { g_pending.store(1); }

void tc_recompile_frame(void) {
  if (!g_pending.exchange(0))
    return;
  if (!g_installed.load() || !g_preorder || !g_snap_copy) {
    recp_log("skip=no_state");
    return;
  }

  char diag[192] = {0};
  const uintptr_t fp_main = find_main_fp(diag, sizeof diag);
  if (!fp_main) {
    char kv[256];
    snprintf(kv, sizeof kv, "skip=no_frame %s", diag);
    recp_log(kv);
    return;
  }

  const uintptr_t sp_main = fp_main - (uintptr_t)MAIN_FRAME_FROM_FP;
  void *board = (void *)(sp_main + (uintptr_t)MAIN_BOARD_OFF);
  const void *snapshot = (const void *)(sp_main + (uintptr_t)MAIN_SNAPSHOT_OFF);

  /* Last gate: both regions must really be readable. */
  if (!mem_readable(board, (size_t)MAIN_BOARD_BYTES) ||
      !mem_readable(snapshot, (size_t)SNAPSHOT_BYTES)) {
    char kv[160];
    snprintf(kv, sizeof kv, "skip=unreadable board=%p snap=%p", board,
             snapshot);
    recp_log(kv);
    return;
  }

  /* Same shape as the game's own call site: copy the snapshot, then hand over the copy. */
  memcpy(g_snap_copy, snapshot, (size_t)SNAPSHOT_BYTES);

  recp_log("trigger=ui");
  g_preorder(board, g_snap_copy);
}