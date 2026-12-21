/* reference.cc - backend two: the reference implementation, i.e. `compile` in
 * compile_real.dll / compile_real.dylib. Used when compiler=off: call the
 * original and hand its return value back to the game unchanged.
 *
 * One source for both platforms: the algorithm (lazy resolve -> cache -> call ->
 * pass through) is identical, and the only difference - getting the `compile`
 * symbol - lives in support::load_real / support::module_symbol. The original
 * takes the raw game arguments (raw_out / raw_src NimStr / raw_flags), so this
 * backend uses the raw triple instead of the decoded `src`: the NimStr layout is
 * decoded once, by the shell.
 */
#include "backend.hh"
#include "simplexc_core.hh" /* ctx member functions (not pulled in by backend.hh) */

#include "support.hh" /* support::load_real + support::module_symbol, platform-neutral */

namespace {

using compile_fn = void *(*)(void *out, void *src, int flags);

/* Resolve once and cache: both platform primitives are expensive (LoadLibrary on
 * win, dlsym on mac). A failed resolve is never cached - a missing original is a
 * deployment problem, so the next call retries. */
compile_fn real_compile() {
  static compile_fn sym = nullptr;
  if (sym != nullptr)
    return sym;
  void *handle = support::load_real(
      REAL_DLL); /* handle stays owned by support (mac crashes if it is not cached) */
  if (handle != nullptr)
    sym =
        reinterpret_cast<compile_fn>(support::module_symbol(handle, "compile"));
  return sym;
}

} // namespace

/* Failures land in ctx with kind + err both set; a missing library has no kind
 * axis, so err names the dll and the reason. */
bool backend_reference_run(void *raw_out, void *raw_src, int raw_flags,
                           std::string_view src, simplexc::CompileContext &ctx,
                           backend_run &r) {
  (void)src; /* the original takes the raw NimStr, not decoded data */
  compile_fn f = real_compile();
  if (f == nullptr) {
    ctx.set_err("compile_real not loadable (missing %s or no compile export)",
                REAL_DLL);
    /* kind already defaults to Internal; set it explicitly to match simplexc. */
    ctx.set_kind(simplexc::CompileKind::Internal);
    return false; /* library missing / no compile export */
  }
  r.ret =
      f(raw_out, raw_src,
        raw_flags); /* the original's return value goes to the game verbatim;
                           the product is recorded in out and read by the shell */
  return true;
}
