/* product_setup_mac.cc - see product_setup_mac.hh for the contract.
 *
 * Two paths: in place, take one page of plain anonymous memory at "code base +
 * delta" (the normal path - the product keeps running inside the JIT region the
 * game gave it); if that address is already taken by another mapping, fall back
 * to relocation - reserve one large contiguous plain RW region, then carve the
 * code range out of it and remap that as MAP_JIT. The latter briefly disables
 * this thread's JIT write protection, which is safe because this function's
 * code sits in the dylib's ordinary executable pages.
 *
 * Why the permissions cannot just be fixed in place: on macOS 26 / Apple
 * silicon, mprotect(RW), mmap(MAP_FIXED) and munmap on MAP_JIT data pages all
 * fail with EINVAL; anonymous RWX without MAP_JIT fails with EACCES; and the
 * region is not executable while write protection is off (EXC_BAD_ACCESS).
 */
#include "product_setup_mac.hh"

#include <errno.h>
#include <libkern/OSCacheControl.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>

#include "support.hh"

/* One line per launch: for the "clock is 0 / thread is gone" case this line is
 * the only evidence that separates "the host never laid down the data page"
 * from "the program exited by itself".
 * Compiled out in release (TC_NO_CAPTURE): it runs on the simulation thread's
 * startup path and has to open/append a file. */
#ifdef TC_NO_CAPTURE
#define log_setup(...) ((void)0)
#else
static void log_setup(const char *fmt, ...) {
  char line[256];
  va_list ap;
  va_start(ap, fmt);
  vsnprintf(line, sizeof line, fmt, ap);
  va_end(ap);
  /* Output dir is compile/ next to this dylib (the same place as captures), so
     it does not depend on the repository location. */
  if (const std::string mod_dir = support::module_dir(); !mod_dir.empty()) {
    const std::string path = mod_dir + "compile";
    support::append_line(path.c_str(), "setup.log", line);
  }
}
#endif

typedef struct {
  uint32_t magic;
  uint32_t code_len;
  uint32_t entry_off;
  uint32_t data_len;
  uint32_t init_off;
  uint32_t init_len;
  uint32_t delta;
  uint32_t reserved;
} tc_mac_desc_t;

static const uint32_t kDescMagic =
    0x54434D31u; /* 'TCM1', matches the assembler */
static const uintptr_t kPage = 4096;

static size_t page_up(size_t v) { return (v + kPage - 1) & ~(kPage - 1); }

void tc_mac_product_returned(void) { log_setup("product-returned"); }

void *tc_mac_setup(const void *image, const void *desc) {
  const tc_mac_desc_t *d = (const tc_mac_desc_t *)desc;
  const char *base;
  size_t need;
  char *want;
  void *got;
  int attempt;

  if (image == NULL || d == NULL || d->magic != kDescMagic) {
    log_setup("fail bad-desc image=%p desc=%p magic=%#x", image,
              (const void *)d, d != NULL ? d->magic : 0u);
    return NULL;
  }

  base = (const char *)image;

  /* Nothing moved out of the image (delta == 0) or no data/bss at all: no work
     to do. */
  if (d->delta == 0 || d->data_len == 0) {
    log_setup("noop image=%p delta=%#x data_len=%#x", image, d->delta,
              d->data_len);
    return (void *)base;
  }

  need = page_up((size_t)d->data_len);
  want = (char *)base + d->delta;

  /* Path 1: take the page in place. mmap's address is only a hint; if the
     kernel picks another one, that range is occupied. */
  got = mmap(want, need, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
  if (got == want) {
    if (d->init_len != 0)
      memcpy(want, base + d->init_off, d->init_len);
    log_setup("inplace image=%p data=%p data_len=%#x init=%#x", image, want,
              d->data_len, d->init_len);
    return (void *)base;
  }
  if (got != MAP_FAILED)
    munmap(got, need);
  log_setup("inplace-miss image=%p want=%p got=%p errno=%d -> relocate", image,
            want, got, errno);

  /* Path 2: relocate. Reserve one contiguous plain RW region first, then carve
     the code range out and remap it as JIT.
     *
     * Why not mmap the data page + delta directly as MAP_JIT: the address is
     * only a hint and a kernel placement elsewhere wastes the whole round (on
     * real hardware 32 rounds all missed and tc_mac_setup returned NULL).
     * Taking the contiguous region first makes the placement deterministic. */
  for (attempt = 0; attempt < 8; ++attempt) {
    size_t code_span = page_up((size_t)d->code_len);
    size_t data_span = page_up((size_t)d->data_len);
    /* One contiguous region [code][...][data]: data lands exactly at code +
       delta. */
    void *region = mmap(NULL, code_span + (size_t)d->delta + data_span,
                        PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    char *code;
    char *data;
    void *got2;
    if (region == MAP_FAILED) {
      log_setup("fail region-mmap errno=%d attempt=%d", errno, attempt);
      return NULL;
    }
    code = (char *)region;
    data = code + d->delta;
    if (munmap(code, code_span) != 0) {
      log_setup("relocate munmap-fail errno=%d attempt=%d", errno, attempt);
      continue; /* leave the region alone: the next round gets a new address */
    }
    got2 = mmap(code, code_span, PROT_READ | PROT_WRITE | PROT_EXEC,
                MAP_PRIVATE | MAP_ANON | MAP_JIT, -1, 0);
    if (got2 != code) {
      log_setup("relocate jit-mmap-miss want=%p got=%p errno=%d attempt=%d",
                (void *)code, got2, errno, attempt);
      if (got2 != MAP_FAILED)
        munmap(got2, code_span);
      continue;
    }
    if (d->init_len != 0)
      memcpy(data, base + d->init_off, d->init_len);
    pthread_jit_write_protect_np(0);
    memcpy(code, base, d->code_len);
    sys_icache_invalidate(code, d->code_len);
    pthread_jit_write_protect_np(1);
    log_setup("relocate image=%p code=%p data=%p data_len=%#x", image, code,
              data, d->data_len);
    return code; /* the old address is stale after relocation; the shim
                    recomputes the program root from this base */
  }
  log_setup("fail relocate attempts=8 image=%p", image);
  return NULL;
}