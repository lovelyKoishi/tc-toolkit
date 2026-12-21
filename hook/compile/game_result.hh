/* game_result.hh - the single 40-byte Result shape shared by both platforms,
 * the shell and the lazy bridge.
 *
 * Result = { NimStr out; int32 entry_off; int32 reserved; NimStr err; } = 40
 * bytes, NimStr = { int64 len; const char* p; }. Product = [8-byte
 * header][machine code]; out.len includes the header and entry_off is relative
 * to the start of the machine code. On arm64 the Itanium C++ ABI returns it
 * through a hidden pointer (x8), so returning tc_result by value just works.
 */
#ifndef TC_GAME_RESULT_H
#define TC_GAME_RESULT_H

#include <stdint.h>

typedef struct {
  int64_t len;
  const char *p;
} tc_str;

typedef struct {
  tc_str out;        /* 16 B: product buffer, header included */
  int32_t entry_off; /* entry offset relative to the machine code start */
  int32_t reserved;  /* not read by the game; keep 0 */
  tc_str err;        /* error text; len=0 means success */
} tc_result;

static_assert(sizeof(tc_result) == 40,
              "Result must be 40 bytes (the game reads this layout)");
static_assert(sizeof(tc_str) == 16,
              "NimStr shape = {int64 len; const char* p;}");

/* Prototype of the entry the game dlsyms; exported by the shell, the bridge
 * may call it the same way. */
typedef tc_result (*tc_compile_fn)(int64_t src_len, const void *src_desc,
                                   int32_t flags);

#endif /* TC_GAME_RESULT_H */
