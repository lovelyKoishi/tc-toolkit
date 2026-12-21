/* imgui_hook_win.cc - imgui frame hook mechanism for Windows x64.
 *
 * Patches the real body of game_engine!igEndFrame (the export thunk is decoded
 * first: the render loop calls the real body in-module, so patching the thunk
 * would miss it) with a 13-byte `mov r11, tramp; jmp r11` detour and a
 * trampoline.
 *
 * Trampoline, one RWX block: [0,cov) the relocated prologue, [cov,cov+STUB) the
 * stub, then draw_slot (hot-swapped by set_draw), ret_slot (real+cov) and a
 * verbatim copy of the original bytes for uninstall.
 *
 * Invariants: (A) cov >= DETOUR_LEN and ends on an instruction boundary, else
 * the jump back lands inside the detour imm64; (B) a moved rip-relative disp32
 * must be relocated (disp_new = old target - new instruction end); (C) disp32
 * is signed 32-bit, so the trampoline is alloc_near() within 1GB and a
 * relocation that does not fit returns -1 instead of a truncated displacement.
 *
 * Stub alignment: rsp is 8 (mod 16) on entry and the moved `push rbx;
 * sub rsp,0x30` brings it to 0 before `call rax`; a different target prologue
 * needs matching padding. r11 (caller-saved, unread by the prologue) carries the
 * trampoline address because a 5-byte jmp rel32 can overflow at this distance.
 *
 * The detour is written while every other thread is suspended and confirmed
 * stopped by GetThreadContext, then all are resumed; any failed step returns 0
 * without writing a byte.
 */
/* clang-format off */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include <tlhelp32.h>

#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "imgui_api.hh"
#include "imgui_hook.hh"
#include "inline_hook.hh"
/* clang-format on */

/* ImGui C API table, filled by name during a successful install. */
tc_imgui_api tc_ig;

/* Hook state. */
static struct {
  int installed;
  BYTE *target; /* real function body VA */
  int cov; /* covered bytes = moved instruction length (>= DETOUR_LEN, boundary) */
  BYTE *tramp;     /* RWX: code + data slots + backup */
  BYTE *draw_slot; /* tramp + cov + STUB */
  BYTE *ret_slot;  /* draw_slot + 8 */
  BYTE *saved;     /* ret_slot + 8: original cov bytes, for uninstall */
} g;

#define STUB 23  /* stub code length, see layout above */
#define SLOTS 16 /* draw_slot(8) + ret_slot(8) */
#define DETOUR_LEN                                                             \
  13 /* detour itself: mov r11,imm64 + jmp r11 = 13; writes cov (>=13) */

/* Minimal x64 decoder for prologues: any unknown opcode returns 0, which makes
 * install refuse. A moved instruction with rip-relative addressing needs its
 * disp32 relocated; rel8/rel32 branches and calls are rejected outright since
 * they do not belong in a prologue and their shift is not computed here.
 */

/* Displacement bytes after ModRM (SIB base=disp32 included); -1 = bad SIB. */
static int modrm_disp(const BYTE *p, int avail, int has_sib_seen) {
  (void)has_sib_seen;
  int mod = p[0] >> 6, rm = p[0] & 7;
  if (mod == 0) {
    if (rm == 5)
      return 4;    /* rip-rel disp32 */
    if (rm == 4) { /* SIB follows */
      if (avail < 2)
        return -1;
      return ((p[1] & 7) == 5) ? 4 : 0;
    }
    return 0;
  }
  if (mod == 1)
    return 1;
  if (mod == 2)
    return 4;
  return 0; /* mod==3: register direct, no displacement */
}

/* Decodes one instruction; 0 = unknown (install refused). If it carries a
 * rip-relative disp32, its offset inside the instruction goes to *ripdisp_off
 * (<0 = none) and the absolute target address to *ripdst. */
static int decode_ins(const BYTE *p, int avail, const BYTE *insn_start,
                      int *ripdisp_off, BYTE **ripdst) {
  *ripdisp_off = -1;
  *ripdst = NULL;
  if (avail < 1)
    return 0;
  int i = 0;
  /* REX prefix (0x40..0x4F) is a prefix in 64-bit mode too (there is no bare
       inc r32), so it is consumed before the opcode; treating 0x40 as an
       instruction would split `40 53` (push rbx) in two. */
  if ((p[0] & 0xF0) == 0x40)
    i = 1;
  if (avail < i + 1)
    return 0;
  BYTE op = p[i];

  /* Single-byte and short instructions without ModRM. */
  if ((op >= 0x50 && op <= 0x5F) || op == 0x90) /* push/pop r64, nop */
    return i + 1;
  /* rel8/rel32 branches and calls: not expected in a prologue, rejected. */
  if (op == 0xEB || (op >= 0x70 && op <= 0x7F) || op == 0xE8 || op == 0xE9)
    return 0;
  /* mov r32/r64, imm32/imm64 (B8..BF): large stack frames start with one
       (`mov eax, frame size`), and a prologue that does not decode past 13 bytes
       would leave the second hook kind uninstallable. REX.W selects imm64. */
  if (op >= 0xB8 && op <= 0xBF) {
    int imm = ((i == 1) && (p[0] & 0x08)) ? 8 : 4;
    int total = i + 1 + imm;
    return (total > avail) ? 0 : total;
  }

  /* Everything else carries a ModRM byte. */
  if (avail < i + 2)
    return 0;
  int modrm_pos = i + 1;
  int disp = modrm_disp(p + modrm_pos, avail - modrm_pos, 0);
  if (disp < 0)
    return 0;

  int imm = 0;
  switch (op) {
  case 0x83:
    imm = 1;
    break; /* grp1 r/m, imm8 */
  case 0x81:
    imm = 4;
    break; /* grp1 r/m, imm32 */
  case 0x80:
    imm = 1;
    break;
  case 0xC6:
    imm = 1;
    break; /* mov r/m8, imm8 */
  case 0xC7:
    imm = 4;
    break; /* mov r/m64, imm32 */
  case 0x69:
    imm = 4;
    break; /* imul r, r/m, imm32 */
  case 0x6B:
    imm = 1;
    break;
  case 0xC0:
  case 0xC1:
    imm = 1;
    break; /* shift r/m, imm8 */
  case 0x88:
  case 0x89:
  case 0x8A:
  case 0x8B: /* mov r/m, r */
  case 0x8D:
  case 0x39:
  case 0x3B:
  case 0x38: /* lea / cmp r,r / cmp r,m */
    imm = 0;
    break;
  default:
    return 0; /* unknown opcode: refuse to install */
  }
  int total = i + 2 + disp + imm;
  if (total > avail)
    return 0; /* not enough bytes: treat as unknown */

  /* rip-relative: mod==0 with rm==5 (no SIB) or SIB base==5; disp==4 means it.
       The disp32 offset is REX + opcode + ModRM [+ SIB], i.e. modrm_pos+1[+1]. */
  if (disp == 4) {
    BYTE modrm = p[modrm_pos];
    int mod = modrm >> 6, rm = modrm & 7;
    if (mod == 0 && rm == 5) {
      *ripdisp_off = modrm_pos + 1;
      int32_t d32;
      memcpy(&d32, p + *ripdisp_off, 4);
      *ripdst =
          (BYTE *)(insn_start + total) + d32; /* absolute target address */
    } else if (mod == 0 && rm == 4) {
      BYTE sib = p[modrm_pos + 1];
      if ((sib & 7) == 5) {
        *ripdisp_off = modrm_pos + 2;
        int32_t d32;
        memcpy(&d32, p + *ripdisp_off, 4);
        *ripdst = (BYTE *)(insn_start + total) + d32;
      }
    }
  }
  return total;
}

/* Decodes and copies instructions to dst, relocating rip-relative disp32.
 * Returns the moved byte count, or -1 when a relocation does not fit int32.
 * dst == NULL measures the length only (no copy, no relocation, no range check)
 * and yields the same count; it sizes cov before the trampoline exists. */
static int decode_and_relocate(BYTE *dst, const BYTE *src, int limit) {
  int off = 0;
  while (off < limit) {
    int ripdisp_off = -1;
    BYTE *ripdst = NULL;
    int n =
        decode_ins(src + off, limit - off, src + off, &ripdisp_off, &ripdst);
    if (n <= 0)
      break;
    if (dst)
      memcpy(dst + off, src + off,
             (size_t)n);           /* copy verbatim (original disp) */
    if (dst && ripdisp_off >= 0) { /* then relocate the rip-relative disp32 */
      int64_t d =
          (int64_t)(intptr_t)ripdst - (int64_t)(intptr_t)(dst + off + n);
      if (d < INT32_MIN || d > INT32_MAX)
        return -1; /* beyond +/-2GB: refuse to install */
      int32_t d_new = (int32_t)d;
      memcpy(dst + off + ripdisp_off, &d_new, 4);
    }
    off += n;
    if (off >= DETOUR_LEN)
      break;
  }
  return off;
}

static int patch_bytes(BYTE *va, const void *bytes, int n) {
  DWORD old = 0;
  if (!VirtualProtect(va, (SIZE_T)n, PAGE_EXECUTE_READWRITE, &old))
    return 0;
  memcpy(va, bytes, (size_t)n);
  VirtualProtect(va, (SIZE_T)n, old, &old);
  FlushInstructionCache(GetCurrentProcess(), va, (SIZE_T)n);
  return 1;
}

/* Suspends every other thread, runs do_patch while they are confirmed stopped,
 * then resumes all of them - even on failure, since a thread left suspended
 * would freeze the game. Returns what do_patch returned.
 * GetThreadContext is the stop confirmation: it only succeeds once the thread
 * has stopped running (CONTEXT_FULL with ContextFlags initialized is enough).
 * The render thread may be inside Present when suspended; it finishes that
 * frame after resuming, a one-frame freeze has no consequence. */
static int suspend_others_and(int (*do_patch)(void), int verbose) {
  (void)verbose;
  DWORD self = GetCurrentThreadId();
  HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
  if (snapshot == INVALID_HANDLE_VALUE)
    return 0;

  /* Handles to suspend; capped to keep the stack frame small. */
  enum { MAX_SUSP = 64 };
  HANDLE sus[MAX_SUSP];
  DWORD sus_id[MAX_SUSP];
  int nsus = 0;

  THREADENTRY32 te;
  te.dwSize = sizeof te;
  int ok = 1;
  if (!Thread32First(snapshot, &te))
    ok = 0;
  while (ok && nsus < MAX_SUSP) {
    if (te.th32OwnerProcessID == GetCurrentProcessId() &&
        te.th32ThreadID != self) {
      HANDLE h = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT |
                                THREAD_SET_CONTEXT,
                            FALSE, te.th32ThreadID);
      if (h) {
        if (SuspendThread(h) != (DWORD)-1) {
          /* Stop confirmation: GetThreadContext succeeds at once when suspended. */
          CONTEXT ctx;
          memset(&ctx, 0, sizeof ctx);
          ctx.ContextFlags = CONTEXT_FULL;
          if (GetThreadContext(h, &ctx)) {
            sus[nsus] = h;
            sus_id[nsus] = te.th32ThreadID;
            nsus++;
            continue; /* stopped, recorded */
          }
          /* context failed (thread may be terminating): resume it, do not record */
          ResumeThread(h);
        }
        CloseHandle(h); /* suspend or context failed: drop this thread */
      }
    }
    if (!Thread32Next(snapshot, &te))
      ok = 0;
  }
  CloseHandle(snapshot);

  /* Window: every suspended thread is confirmed stopped. */
  int patched = do_patch ? do_patch() : 0;

  /* Resume all, whether the patch succeeded or not. */
  for (int i = 0; i < nsus; i++) {
    while (ResumeThread(sus[i]) >
           1) { /* count can be >1 (rare): resume until zero */
    }
    CloseHandle(sus[i]);
  }
  (void)sus_id;
  return patched;
}

/* Context for the patch callback used by install (static: C has no closures). */
static struct {
  BYTE *va;
  BYTE bytes[16];
  int n;
} g_patch;

static int do_write_detour(void) {
  return patch_bytes(g_patch.va, g_patch.bytes, g_patch.n);
}
/* Signature must match do_patch: int(void). */

/* Export thunk -> real function body. */
static BYTE *resolve_real(const char *module, const char *sym) {
  HMODULE h = GetModuleHandleA(
      module); /* the exe loads it at link time, no LoadLibrary needed */
  if (!h)
    return NULL;
  BYTE *va = (BYTE *)GetProcAddress(h, sym);
  if (!va)
    return NULL;
  if (va[0] == 0xE9) { /* forward thunk: e9 rel32 */
    int rel;
    memcpy(&rel, va + 1, 4);
    return va + 5 + rel;
  }
  return va; /* already the real body (e.g. igText) */
}

/* Allocates the trampoline within 1GB of the target (invariant C): the moved
 * rip-relative instructions get disp32 relocated toward the original targets,
 * and disp32 is signed 32-bit, so the block must sit close. VirtualAlloc(NULL)
 * does not guarantee that - it returned addresses terabytes away from
 * game_engine, which truncates the relocation into garbage.
 * Scans up and down from the target on allocation granularity and takes the
 * first free slot; 1GB instead of 2GB leaves headroom for targets elsewhere in
 * the module. NULL on failure, which makes install refuse. */
static BYTE *alloc_near(const BYTE *anchor, size_t size) {
  SYSTEM_INFO si;
  GetSystemInfo(&si);
  size_t gran =
      si.dwAllocationGranularity ? si.dwAllocationGranularity : 0x10000;
  const uintptr_t radius = (uintptr_t)0x40000000; /* 1GB */
  uintptr_t base = (uintptr_t)anchor & ~(uintptr_t)(gran - 1);
  uintptr_t low_lim = (base > radius + 0x10000) ? base - radius : 0x10000;
  for (uintptr_t step = 0; step <= radius; step += gran) {
    if (base >= step && base - step >= low_lim) { /* search downward first */
      BYTE *p = (BYTE *)VirtualAlloc((void *)(base - step), size,
                                     MEM_COMMIT | MEM_RESERVE,
                                     PAGE_EXECUTE_READWRITE);
      if (p)
        return p;
    }
    BYTE *p =
        (BYTE *)VirtualAlloc((void *)(base + step), size, /* then upward */
                             MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
    if (p)
      return p;
  }
  return NULL;
}

/* Install / uninstall. */

int tc_imgui_hook_install(const char *module, const char *sym,
                          tc_imgui_draw_fn draw) {
  if (g.installed)
    return 1;

  BYTE *real = resolve_real(module, sym);
  if (!real)
    return 0;
  if (real[0] == 0xE9) { /* chained thunk: decode one more layer */
    int rel;
    memcpy(&rel, real + 1, 4);
    real += 5 + rel;
  }

  /* Decode, move and relocate the rip-relative disp32 in one pass.
     * cov < DETOUR_LEN (prologue too short, unknown opcode, rel branch) refuses. */
  int cov;
  /* cov depends on the trampoline address (relocation needs the new base), so
       size it first with a length-only sweep (dst == NULL), then allocate, then
       move for real. */
  cov = decode_and_relocate(NULL, real, DETOUR_LEN);
  /* Short of the detour boundary, out-of-range relocation (-1) or cov past the
     16-byte detour buffer: refuse, write nothing. */
  if (cov < DETOUR_LEN || cov > 16)
    return 0;

  /* One allocation: code (cov+STUB) + slots (SLOTS) + backup (cov). Must come
       from alloc_near (invariant C) - VirtualAlloc(NULL) lands too far away for
       the relocated disp32 to fit. */
  size_t total = (size_t)cov + STUB + SLOTS + (size_t)cov;
  BYTE *tramp = alloc_near(real, total);
  if (!tramp)
    return 0;

  BYTE *code = tramp;
  BYTE *slots = code + cov + STUB;
  BYTE *draw_slot = slots;
  BYTE *ret_slot = slots + 8;
  BYTE *saved =
      slots +
      SLOTS; /* verbatim copy of the original cov bytes, for uninstall */

  /* [0,cov) is the executable copy with rip-relative relocation; saved keeps
     * the original bytes verbatim so uninstall can restore them without
     * relocating. cov matches the detour length, so jumping back to real+cov
     * continues on a valid instruction boundary. */
  int cov2 = decode_and_relocate(code, real, DETOUR_LEN);
  if (cov2 != cov) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    return 0;
  } /* both decodes must agree */
  memcpy(saved, real, (size_t)cov);

  /* Stub, entirely rip-relative. */
  BYTE *p = code + cov;
  /* mov rax, [rip+rel] : 48 8B 05 rel32 */
  p[0] = 0x48;
  p[1] = 0x8B;
  p[2] = 0x05;
  {
    int rel = (int)((BYTE *)draw_slot - (p + 7));
    memcpy(p + 3, &rel, 4);
  }
  p += 7;
  /* test rax, rax : 48 85 C0 */
  p[0] = 0x48;
  p[1] = 0x85;
  p[2] = 0xC0;
  p += 3;
  /* je +2 : 74 02 (skips the 2-byte call when draw is NULL) */
  p[0] = 0x74;
  p[1] = 0x02;
  p += 2;
  /* call rax : FF D0 */
  p[0] = 0xFF;
  p[1] = 0xD0;
  p += 2;
  /* mov rcx, [rip+rel] : 48 8B 0D rel32 */
  p[0] = 0x48;
  p[1] = 0x8B;
  p[2] = 0x0D;
  {
    int rel = (int)((BYTE *)ret_slot - (p + 7));
    memcpy(p + 3, &rel, 4);
  }
  p += 7;
  /* jmp rcx : FF E1 */
  p[0] = 0xFF;
  p[1] = 0xE1;
  p += 2;

  if ((int)(p - (code + cov)) != STUB) { /* stub length must match STUB */
    VirtualFree(tramp, 0, MEM_RELEASE);
    return 0;
  }

  /* Initial slot values. */
  memcpy(draw_slot, &draw, sizeof draw);
  {
    BYTE *ret = real + cov;
    memcpy(ret_slot, &ret, sizeof ret);
  }

  /* Detour over cov bytes: mov r11, <tramp>; jmp r11 (13 bytes), nop-padded when
     * cov > 13. Invariant A guarantees cov >= DETOUR_LEN and that all cov bytes
     * move to the trampoline, which jumps back to real+cov. */
  BYTE detour[16];
  memset(detour, 0x90, sizeof detour); /* pad the rest with nop */
  detour[0] = 0x49;
  detour[1] = 0xBB; /* mov r11, imm64 */
  memcpy(detour + 2, &tramp, 8);
  detour[10] = 0x41;
  detour[11] = 0xFF;
  detour[12] = 0xE3; /* jmp r11       */

  /* The write must go through the suspend protocol: the render thread is most
     * likely inside igEndFrame, and writing the 13 bytes directly could execute a
     * half-written detour. */
  g_patch.va = real;
  memcpy(g_patch.bytes, detour, (size_t)cov);
  g_patch.n = cov;
  if (!suspend_others_and(do_write_detour, 1)) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    char e2[64];
    snprintf(e2, sizeof e2,
             "[tc] imgui hook: suspend+patch FAILED, detour NOT written\n");
    OutputDebugStringA(e2);
    return 0;
  }

  g.target = real;
  g.cov = cov;
  g.tramp = tramp;
  g.draw_slot = draw_slot;
  g.ret_slot = ret_slot;
  g.saved = saved;
  g.installed = 1;

  /* Resolve the ImGui C API too (same module, GetProcAddress is cheap). */
  HMODULE ge = GetModuleHandleA(module);
  memset(&tc_ig, 0, sizeof tc_ig);
  if (ge) {
    tc_ig.igBegin =
        (int (*)(const char *, int *, int))GetProcAddress(ge, "igBegin");
    tc_ig.igEnd = (void (*)(void))GetProcAddress(ge, "igEnd");
    tc_ig.igTextUnformatted = (void (*)(
        const char *, const char *))GetProcAddress(ge, "igTextUnformatted");
    tc_ig.igSetNextWindowPos = (void (*)(
        tc_imvec2, int, tc_imvec2))GetProcAddress(ge, "igSetNextWindowPos");
    tc_ig.igSetNextWindowSize =
        (void (*)(tc_imvec2, int))GetProcAddress(ge, "igSetNextWindowSize");
    tc_ig.igOpenPopup_Str =
        (void (*)(const char *, int))GetProcAddress(ge, "igOpenPopup_Str");
    tc_ig.igBeginPopupModal = (int (*)(const char *, int *, int))GetProcAddress(
        ge, "igBeginPopupModal");
    tc_ig.igEndPopup = (void (*)(void))GetProcAddress(ge, "igEndPopup");
    tc_ig.igCloseCurrentPopup =
        (void (*)(void))GetProcAddress(ge, "igCloseCurrentPopup");
    tc_ig.igPushStyleVar_Vec2 =
        (void (*)(int, tc_imvec2))GetProcAddress(ge, "igPushStyleVar_Vec2");
    tc_ig.igBeginChild_Str =
        (int (*)(const char *, tc_imvec2, int, int))GetProcAddress(
            ge, "igBeginChild_Str");
    tc_ig.igEndChild = (void (*)(void))GetProcAddress(ge, "igEndChild");
    tc_ig.igSetScrollHereY =
        (void (*)(float))GetProcAddress(ge, "igSetScrollHereY");
    tc_ig.igGetScrollY = (float (*)(void))GetProcAddress(ge, "igGetScrollY");
    tc_ig.igGetScrollMaxY =
        (float (*)(void))GetProcAddress(ge, "igGetScrollMaxY");
    tc_ig.igGetTextLineHeight =
        (float (*)(void))GetProcAddress(ge, "igGetTextLineHeight");
    tc_ig.igSetNextWindowBgAlpha =
        (void (*)(float))GetProcAddress(ge, "igSetNextWindowBgAlpha");
    tc_ig.igGetMainViewport =
        (tc_imgui_viewport * (*)(void)) GetProcAddress(ge, "igGetMainViewport");
    tc_ig.igPushFont =
        (void (*)(void *, float))GetProcAddress(ge, "igPushFont");
    tc_ig.igPopFont = (void (*)(void))GetProcAddress(ge, "igPopFont");
    tc_ig.igGetFontSize = (float (*)(void))GetProcAddress(ge, "igGetFontSize");
    /* The only export that really changes the font size (igPushFont in this
           cimgui build is a 1-arg wrapper that drops the size, verified by
           disassembly on the mac side, see imgui_api.hh). Falls back to PushFont. */
    tc_ig.igSetWindowFontScale =
        (void (*)(float))GetProcAddress(ge, "igSetWindowFontScale");
    tc_ig.igGetCurrentContext =
        (void *(*)(void))GetProcAddress(ge, "igGetCurrentContext");
    tc_ig.igImFontAtlas_AddFontFromFileTTF = (void *(*)(
        void *, const char *, float, const void *, const unsigned short *))
        GetProcAddress(ge, "ImFontAtlas_AddFontFromFileTTF");
    tc_ig.igGetCurrentWindow =
        (void *(*)(void))GetProcAddress(ge, "igGetCurrentWindow");
    tc_ig.igBringWindowToDisplayFront =
        (void (*)(void *))GetProcAddress(ge, "igBringWindowToDisplayFront");
    tc_ig.igIsWindowCollapsed =
        (int (*)(void))GetProcAddress(ge, "igIsWindowCollapsed");
    tc_ig.igIsWindowDocked =
        (int (*)(void))GetProcAddress(ge, "igIsWindowDocked");
    tc_ig.igSetNextWindowCollapsed =
        (void (*)(int, int))GetProcAddress(ge, "igSetNextWindowCollapsed");
    tc_ig.igGetWindowPos =
        (void (*)(tc_imvec2 *))GetProcAddress(ge, "igGetWindowPos");
    tc_ig.igGetWindowSize =
        (void (*)(tc_imvec2 *))GetProcAddress(ge, "igGetWindowSize");
    tc_ig.igSetWindowPos_WindowPtr = (void (*)(
        void *, tc_imvec2, int))GetProcAddress(ge, "igSetWindowPos_WindowPtr");
    tc_ig.igButton =
        (int (*)(const char *, tc_imvec2))GetProcAddress(ge, "igButton");
    tc_ig.igSameLine = (void (*)(void))GetProcAddress(ge, "igSameLine");
    tc_ig.igSetCursorPosX =
        (void (*)(float))GetProcAddress(ge, "igSetCursorPosX");
    tc_ig.igSetCursorPos =
        (void (*)(tc_imvec2))GetProcAddress(ge, "igSetCursorPos");
    tc_ig.igGetCursorPos =
        (void (*)(tc_imvec2 *))GetProcAddress(ge, "igGetCursorPos");
    tc_ig.igGetItemRectMax =
        (void (*)(tc_imvec2 *))GetProcAddress(ge, "igGetItemRectMax");
    tc_ig.igPushStyleVar_Float =
        (void (*)(int, float))GetProcAddress(ge, "igPushStyleVar_Float");
    tc_ig.igPopStyleVar = (void (*)(int))GetProcAddress(ge, "igPopStyleVar");
    tc_ig.igIsItemHovered = (int (*)(int))GetProcAddress(ge, "igIsItemHovered");
    tc_ig.igPushStyleColor_Vec4 =
        (void (*)(int, tc_imvec4))GetProcAddress(ge, "igPushStyleColor_Vec4");
    tc_ig.igPopStyleColor =
        (void (*)(int))GetProcAddress(ge, "igPopStyleColor");
    tc_ig.igGetStyle = (void *(*)(void))GetProcAddress(ge, "igGetStyle");
    tc_ig.igGetStyleColorName =
        (const char *(*)(int))GetProcAddress(ge, "igGetStyleColorName");
    tc_ig.igCheckbox =
        (int (*)(const char *, int *))GetProcAddress(ge, "igCheckbox");
  }
  char msg[192];
  snprintf(msg, sizeof msg,
           "[tc] imgui hook: %s!%s real=%p tramp=%p (dist=%lld) cov=%d "
           "(prologue %02x %02x %02x %02x) igBegin=%p\n",
           module ? module : "?", sym ? sym : "?", (void *)real, (void *)tramp,
           (long long)((intptr_t)tramp - (intptr_t)real), cov, saved[0],
           saved[1], saved[2], saved[3], (void *)tc_ig.igBegin);
  OutputDebugStringA(msg);
  return 1;
}

/* Second target kind: generic inline hook with a two-argument callback.
 *
 * A prologue may start with `mov eax, frame size` followed by a call that still
 * needs rax, and the stub above would clobber it. This stub saves every volatile
 * register plus flags, calls the callback, restores them and only then runs the
 * moved prologue.
 *
 * Entry contract: the 13-byte detour enters the trampoline with rsp == 8 (mod
 * 16). The stub pushes 9 qwords (flags + 8 registers) = 72 bytes, so rsp == 0
 * at the call as Windows x64 requires. rcx and rdx reach the callback unchanged
 * (pushes only move rsp). After the callback the prologue runs, then
 * `jmp qword ptr [rip+ret_slot]` returns to target+cov.
 */
#define AUX_STUB_FIXED 40 /* save(13) + mov/test/je/call(14) + restore(13) */
#define AUX_JMP_LEN 6     /* jmp qword ptr [rip+disp32] */

typedef struct {
  int installed;
  BYTE *target;
  int cov;
  BYTE *tramp;
  BYTE *cb_slot;
  BYTE *ret_slot;
  BYTE *saved;
} tc_aux_hook_state;

static tc_aux_hook_state g_aux;

/* Writes the save/call/restore part; returns bytes written (== AUX_STUB_FIXED). */
static int aux_emit_stub(BYTE *p, BYTE *cb_slot) {
  BYTE *begin = p;
  /* pushfq; push rax; push rcx; push rdx; push r8..r11; push rbx:
       9 qwords (72 B), entry rsp == 8 -> rsp == 0 before the call. */
  p[0] = 0x9C;
  p += 1;
  p[0] = 0x50;
  p += 1;
  p[0] = 0x51;
  p += 1;
  p[0] = 0x52;
  p += 1;
  p[0] = 0x41;
  p[1] = 0x50;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x51;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x52;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x53;
  p += 2;
  p[0] = 0x53;
  p += 1;
  /* mov rax, [rip+cb_slot] */
  p[0] = 0x48;
  p[1] = 0x8B;
  p[2] = 0x05;
  {
    int rel = (int)((BYTE *)cb_slot - (p + 7));
    memcpy(p + 3, &rel, 4);
  }
  p += 7;
  /* test rax, rax; je +2; call rax */
  p[0] = 0x48;
  p[1] = 0x85;
  p[2] = 0xC0;
  p += 3;
  p[0] = 0x74;
  p[1] = 0x02;
  p += 2;
  p[0] = 0xFF;
  p[1] = 0xD0;
  p += 2;
  /* pop rbx; pop r11; pop r10; pop r9; pop r8; pop rdx; pop rcx; pop rax; popfq */
  p[0] = 0x5B;
  p += 1;
  p[0] = 0x41;
  p[1] = 0x5B;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x5A;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x59;
  p += 2;
  p[0] = 0x41;
  p[1] = 0x58;
  p += 2;
  p[0] = 0x5A;
  p += 1;
  p[0] = 0x59;
  p += 1;
  p[0] = 0x58;
  p += 1;
  p[0] = 0x9D;
  p += 1;
  return (int)(p - begin);
}

int tc_inline_hook_install_at(void *target, tc_inline_cb cb) {
  if (g_aux.installed)
    return 1;
  BYTE *real = (BYTE *)target;
  if (!real || !cb)
    return 0;

  int cov = decode_and_relocate(NULL, real, DETOUR_LEN);
  if (cov < DETOUR_LEN || cov > 16)
    return 0;

  int code_total = AUX_STUB_FIXED + cov + AUX_JMP_LEN;
  size_t total = (size_t)code_total + 16 + (size_t)cov;
  BYTE *tramp = alloc_near(real, total);
  if (!tramp)
    return 0;

  BYTE *code = tramp;
  BYTE *slots = code + code_total;
  BYTE *cb_slot = slots;
  BYTE *ret_slot = slots + 8;
  BYTE *saved = slots + 16;

  int stub = aux_emit_stub(code, cb_slot);
  if (stub != AUX_STUB_FIXED) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    return 0;
  }

  /* Move the covered prologue (with rip-relative relocation). */
  int cov2 = decode_and_relocate(code + AUX_STUB_FIXED, real, DETOUR_LEN);
  if (cov2 != cov) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    return 0;
  }
  memcpy(saved, real, (size_t)cov);

  /* After the prologue: jmp qword ptr [rip+ret_slot] (FF 25 disp32). */
  BYTE *p = code + AUX_STUB_FIXED + cov;
  p[0] = 0xFF;
  p[1] = 0x25;
  {
    int rel = (int)((BYTE *)ret_slot - (p + 6));
    memcpy(p + 2, &rel, 4);
  }
  p += AUX_JMP_LEN;
  if ((int)(p - code) != code_total) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    return 0;
  }

  memcpy(cb_slot, &cb, sizeof cb);
  {
    BYTE *ret = real + cov;
    memcpy(ret_slot, &ret, sizeof ret);
  }

  /* Detour over cov bytes (mov r11, tramp; jmp r11), rest nop. */
  BYTE detour[16];
  memset(detour, 0x90, sizeof detour);
  detour[0] = 0x49;
  detour[1] = 0xBB;
  memcpy(detour + 2, &tramp, 8);
  detour[10] = 0x41;
  detour[11] = 0xFF;
  detour[12] = 0xE3;

  g_patch.va = real;
  memcpy(g_patch.bytes, detour, (size_t)cov);
  g_patch.n = cov;
  if (!suspend_others_and(do_write_detour, 1)) {
    VirtualFree(tramp, 0, MEM_RELEASE);
    OutputDebugStringA(
        "[tc] inline hook: suspend+patch FAILED, detour NOT written\n");
    return 0;
  }

  g_aux.target = real;
  g_aux.cov = cov;
  g_aux.tramp = tramp;
  g_aux.cb_slot = cb_slot;
  g_aux.ret_slot = ret_slot;
  g_aux.saved = saved;
  g_aux.installed = 1;
  {
    char msg[160];
    snprintf(msg, sizeof msg,
             "[tc] inline hook: target=%p tramp=%p cov=%d (prologue %02x %02x "
             "%02x %02x)\n",
             (void *)real, (void *)tramp, cov, saved[0], saved[1], saved[2],
             saved[3]);
    OutputDebugStringA(msg);
  }
  return 1;
}

int tc_inline_hook_uninstall_at(void) {
  if (!g_aux.installed)
    return 1;
  g_patch.va = g_aux.target;
  memcpy(g_patch.bytes, g_aux.saved, (size_t)g_aux.cov);
  g_patch.n = g_aux.cov;
  if (!suspend_others_and(do_write_detour, 1))
    return 0;
  VirtualFree(g_aux.tramp, 0, MEM_RELEASE);
  memset(&g_aux, 0, sizeof g_aux);
  return 1;
}

int tc_inline_hook_installed_at(void) { return g_aux.installed; }

/* Cursor position, independent of whether the game still feeds ImGui input.
 *
 * Once the draw UI is up the game may stop feeding io.MousePos, so judging
 * "pointer over our panel" from io always answers no - and that is the
 * precondition for taking the topmost window back.
 *
 * The host window is the largest client area of this pid (multi-viewport ImGui
 * also opens small windows, so the first match is not enough). Coordinates are
 * client pixels scaled by viewport.size / client_size, since ImGui units are
 * not necessarily pixels. */
static HWND g_host_hwnd;

static BOOL CALLBACK find_host_window(HWND h, LPARAM lp) {
  DWORD pid = 0;
  RECT rc;
  GetWindowThreadProcessId(h, &pid);
  if (pid != GetCurrentProcessId() || !IsWindowVisible(h) ||
      GetWindow(h, GW_OWNER))
    return TRUE;
  if (!GetClientRect(h, &rc))
    return TRUE;
  long long area = (long long)rc.right * rc.bottom;
  if (area < 64 * 64)
    return TRUE;
  HWND *best = (HWND *)lp;
  RECT brc;
  long long best_area = 0;
  if (*best && GetClientRect(*best, &brc))
    best_area = (long long)brc.right * brc.bottom;
  if (!*best || area > best_area)
    *best = h;
  return TRUE;
}

int tc_imgui_cursor_pos(float *x, float *y) {
  if (!x || !y)
    return 0;
  if (!g_host_hwnd || !IsWindow(g_host_hwnd)) {
    g_host_hwnd = NULL;
    EnumWindows(find_host_window, (LPARAM)&g_host_hwnd);
    if (!g_host_hwnd)
      return 0;
  }
  RECT rc;
  POINT p;
  if (!GetClientRect(g_host_hwnd, &rc) || rc.right < 2 || rc.bottom < 2)
    return 0;
  if (!GetCursorPos(&p) || !ScreenToClient(g_host_hwnd, &p))
    return 0;
  if (p.x < 0 || p.y < 0 || p.x >= rc.right || p.y >= rc.bottom)
    return 0; /* pointer outside the client area */
  float sx = 1.0f, sy = 1.0f;
  if (tc_ig.igGetMainViewport) {
    const tc_imgui_viewport *vp = tc_ig.igGetMainViewport();
    if (vp && vp->size.x > 1.0f && vp->size.y > 1.0f) {
      sx = vp->size.x / (float)rc.right;
      sy = vp->size.y / (float)rc.bottom;
    }
  }
  *x = (float)p.x * sx;
  *y = (float)p.y * sy;
  return 1;
}

/* Diagnostics: append one line to <dll dir>/imgui_state.log. */
void tc_imgui_diag(const char *line) {
  if (!line)
    return;
  static char dir[MAX_PATH]; /* resolved once: this dll directory */
  if (!dir[0]) {
    HMODULE self = NULL;
    if (!GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                                GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                            (LPCSTR)(void *)&tc_imgui_diag, &self))
      return;
    DWORD n = GetModuleFileNameA(self, dir, sizeof dir);
    if (n == 0 || n >= sizeof dir) {
      dir[0] = 0;
      return;
    }
    char *slash = strrchr(dir, '\\');
    if (!slash) {
      dir[0] = 0;
      return;
    }
    slash[1] = 0;
  }
  char path[MAX_PATH];
  if (snprintf(path, sizeof path, "%simgui_state.log", dir) <= 0)
    return;
  HANDLE h = CreateFileA(path, FILE_APPEND_DATA, FILE_SHARE_READ, NULL,
                         OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
  if (h == INVALID_HANDLE_VALUE)
    return;
  SYSTEMTIME st;
  GetLocalTime(&st);
  char buf[512];
  int n = snprintf(buf, sizeof buf, "%02d:%02d:%02d %s\r\n", st.wHour,
                   st.wMinute, st.wSecond, line);
  if (n > 0) {
    DWORD w = 0;
    WriteFile(h, buf, (DWORD)n, &w, NULL);
  }
  CloseHandle(h);
}

int tc_imgui_hook_uninstall(void) {
  if (!g.installed)
    return 1;
  /* Restoring the header writes an entry the render thread walks through too -
        same race as install, same suspend protocol. Order: restore first, free
        the trampoline after (resuming a thread into a freed tramp would crash). */
  g_patch.va = g.target;
  memcpy(g_patch.bytes, g.saved, (size_t)g.cov);
  g_patch.n = g.cov;
  /* The result does not change g.installed: this is a simplification, since
        install is the crash-critical path and uninstall is only used by the
        shell's switch path, where keeping the hook installed is safer than
        reporting a clean removal that left a half-restored header. */
  (void)suspend_others_and(do_write_detour, 0);
  VirtualFree(g.tramp, 0, MEM_RELEASE);
  g.installed = 0;
  g.tramp = NULL;
  return 1;
}

int tc_imgui_hook_installed(void) { return g.installed; }

void tc_imgui_hook_set_draw(tc_imgui_draw_fn draw) {
  /* Hot swap: write the draw slot; the trampoline reads it next frame. */
  if (g.draw_slot)
    memcpy(g.draw_slot, &draw, sizeof draw);
}
