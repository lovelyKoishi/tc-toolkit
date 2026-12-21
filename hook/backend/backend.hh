/* backend.hh - backend entry declarations; the shell picks one at runtime.
 * simplexc::CompileContext / simplexc::compile live in compiler/simplexc_core.hh
 * and are included by the implementations, not here.
 */
#pragma once

#include <string_view>

namespace simplexc {
class
    CompileContext; /* the shell defines it on the stack and passes a reference */
}

/* The forwarded original: the renamed compile.dll/compile.dylib; the game-visible
 * names are taken by our shell. */
#if defined(_WIN32)
#define REAL_DLL "compile_real.dll"
#else
#define REAL_DLL "compile_real.dylib"
#endif

/* Per-compile accounting the backend fills for the shell; `attempted` decides
 * whether the shell emits a `warn` line. `blob` is a borrowed view, not ownership
 * (simplexc keeps its buffer until the next compile, reference's product is what
 * the original wrote into `out`). The game Result (`out`) is never written here:
 * both shells fill it from this struct (shape = tc_result in
 * hook/compile/game_result.hh). */
struct backend_run {
  void *
      blob; /* product buffer of this run; its owner is implementation-defined */
  long long blob_len;
  long long
      entry;     /* anchor offset in the product, from the machine code start */
  void *ret;     /* call return value the game sees; always NULL for simplexc */
  int attempted; /* the implementation ran its own path (0 for reference) */
};

/* Shared contract of both implementations (identical signatures; game-supplied
 * arguments first, shell-decoded after). Only forwarding implementations use
 * raw_out (the original writes the Result per the game ABI), raw_src (the
 * original takes the raw NimStr, not `src`) and raw_flags; simplexc decodes
 * nothing and forwards nothing. `src` is the decoded source (NimStr ptr+8 and
 * len) and may be empty - whether that is a failure is up to the implementation
 * (simplexc treats it as Internal). `ctx` and `r` are required: the shell builds
 * ctx and zeroes r before each call, the implementation folds kind + err into ctx
 * on failure (strings from simplexc::kind_string()) and fills r on success.
 *
 * Returns true on success. On failure r stays as the shell zeroed it, with no
 * half-written pointers (reference's missing-library case has no kind axis, so
 * err explains itself). On success blob/blob_len/entry are all set: for simplexc
 * the new buffer released at the next compile, for reference untouched. */
bool backend_simplexc_run(void *raw_out, void *raw_src, int raw_flags,
                          std::string_view src, simplexc::CompileContext &ctx,
                          backend_run &r);

bool backend_reference_run(void *raw_out, void *raw_src, int raw_flags,
                           std::string_view src, simplexc::CompileContext &ctx,
                           backend_run &r);
