/* sema/builtins.hh - builtin numbering table.
 *
 * Builtins resolve to an `HBuiltin` id in sema, so HIR keeps no source name. The
 * id is part of the Hir (it reaches golden dumps): native ids are contiguous from
 * 0 and append-only at the end, while our own extensions start at
 * `HBuiltin::BUILTIN_EXTEND_START` with a gap in between, so `builtin_is_ext()`
 * is a single comparison.
 *
 * This is not every builtin in the source, only the ones wired up. The rest error
 * out explicitly in sema rather than guessing or silently degrading.
 *
 * Operand (`kids`) shapes:
 *   Load / Store / RawCast   see their declarations below
 *   Asr(x, n)                [x, n->x.ty]; saturation is codegen's business
 *   Clz(x) / Ctz(x)          [x]; counts within the declared operand width
 *   Ror(x, n) / Rol(x, n)    [x, n]; the two paths differ, see `call_rot`
 *   Min(a, b) / Max(a, b)    [a, b], already unified and converted on both sides
 *   Array(<T>, n)            [Const n]; ty is Arr[T], one private global per site
 *   Random([m])              [Global seed] or [Global seed, m]; the seed global id
 *                            must be a kid, never looked up by name in codegen
 *   Len(obj) / Ms(obj)       [obj]; targets of `.len()` / `.ms()` sugar
 */
#pragma once

namespace simplexc {
namespace sema {

enum class HBuiltin {
  /* Native range: also known to the reference compiler; contiguous from 0, append only. */
  /* `load(<T>, p)` / `load(type_of(x), p)`: `ty` is the type read (codegen derives
     * slot width and alignment from it); the single argument is the address. */
  Load = 0,
  /* `store(p, v)`: result type is `None`. */
  Store = 1,
  /* `raw_cast(<T>, v)`: bit reinterpretation, same as `Cast{Raw}`, spelled as a call. */
  RawCast = 2,
  /* Appended ids, grouped by family: shifts/bit ops, min/max, aggregates/state,
     * method sugar. */
  Asr =
      3, /* `asr(x, n)`: arithmetic shift right over W bits, saturating for n >= W */
  Clz = 4, /* `clz(x)`: leading zeros within the declared operand width */
  /* kids = `[x]`, trailing zeros within the declared operand width;
     * `ctz(0)` = width (symmetric with `clz(0)`). */
  Ctz = 5,
  Ror =
      6, /* `ror(x, n)`: rotate right (constant folding and runtime differ, see `call_rot`) */
  /* Mirrors `Ror`: 64-bit folding when constant, W bits at runtime, and `n >= W`
     * yields 0 (barrel shift: shifted-out bits do not wrap). */
  Rol = 7,
  Min =
      8, /* `min(a, b)`: narrow-side typing per `builtin_minmax` (unify, then convert both) */
  Max = 9,
  Array =
      10, /* `array(<T>, n)`: returns `Arr[T]`, one private global per call site */
  Random =
      11, /* `random([m])`: prefix xorshift recurrence, state is the `global_seed` global */
  /* Len/Ms are the two method-sugar builtins: HIR keeps no method name, and they
     * are not lowered into existing nodes either: expanding `.len()` into
     * inttoptr/ptrtoint arithmetic would lose the `gep -8` IR shape, and the output
     * must stay byte-identical without relying on O2 folding. */
  /* `.len()`: result `I64`, kids = `[obj]` (`Str` or `Arr`). Reads the 8-byte header
     * at `p[-8]` and shifts right by 16 (the header is `len << 16`). Receivers are
     * Str or Arr only. */
  Len = 12,
  /* `.ms()`: result `Time` (same type as `U64`), kids = `[obj]` (an already computed
     * Int value, not pre-converted). Semantics: `obj * 1000000` ns. Whether it folds
     * is codegen's decision. */
  Ms = 13,

  /* Extension range: unknown to the reference compiler. */
  /* Extension boundary: `index >= BUILTIN_EXTEND_START` means the reference
     * compiler does not know the id. 100 leaves a gap as headroom for native ids;
     * detection is a single comparison. */
  BUILTIN_EXTEND_START = 100,
  /* `builtin_handle_mods_mmio_write(base, size, addr, value)`: mod MMIO print
     * stub. Writes the device, so it is impure under any "may hoist or sink freely"
     * rule; this entry records facts only, and which passes may move, delete or
     * merge it is each pass's own policy (`opt/`).
     * The read stub `ModsMmioRead` returns a value without writing memory,
     * allocating or calling back, but it reads the *device*, so its order relative
     * to memory writes must be defined; mods-rewritten source often wraps it in a
     * ternary, where unbinding the value from the condition would read the device
     * unconditionally every tick. */
  ModsMmioWrite =
      BUILTIN_EXTEND_START, /* write: builtin_handle_mods_mmio_write(base, size, addr, value) */
  ModsMmioRead =
      101, /* read: builtin_handle_mods_mmio_read(addr) -> U32; pure, but reads the device */
};

/* `index >= HBuiltin::BUILTIN_EXTEND_START` <=> the reference compiler does not know this id. */
constexpr bool builtin_is_ext(int index) {
  return index >= static_cast<int>(HBuiltin::BUILTIN_EXTEND_START);
}

static_assert(static_cast<int>(HBuiltin::Ms) <
                  static_cast<int>(HBuiltin::BUILTIN_EXTEND_START),
              "native builtins must stay below the extension range");

/* Side-effect facts
 *
 * What each builtin touches at runtime: facts only, not whether a pass may hoist or
 * expand it; that policy is built from these bits in each pass.
 *
 * `builtin_effects` is an exhaustive switch over `HBuiltin` with no `default`, so a
 * new id left unregistered fails to compile under `-Wswitch`: the only
 * compile-time check that codegen and pass whitelists stay in sync. */
enum class BuiltinEffect : unsigned {
  None = 0,
  ReadsMemory = 1u
      << 0, /* Load / Len: reads the address space (ordering handled by the store barrier) */
  WritesMemory = 1u << 1, /* Store: writes the address space */
  ReadsDevice = 1u
      << 2, /* ModsMmioRead: reads the device (no ordering side effect is a mod-side convention) */
  WritesDevice = 1u << 3, /* ModsMmioWrite: writes the device */
  Allocates = 1u
      << 4, /* Array: one private global per call site (an output allocation, not the heap) */
  TouchesGlobal = 1u
      << 5, /* Random: read-modify-writes the `global_seed` global */
};

constexpr BuiltinEffect operator|(BuiltinEffect a, BuiltinEffect b) {
  return static_cast<BuiltinEffect>(static_cast<unsigned>(a) |
                                    static_cast<unsigned>(b));
}

/* True when `effects` intersects `mask`. */
constexpr bool has_effect(BuiltinEffect effects, BuiltinEffect mask) {
  return (static_cast<unsigned>(effects) & static_cast<unsigned>(mask)) != 0;
}

constexpr BuiltinEffect builtin_effects(HBuiltin b) {
  switch (b) {
  case HBuiltin::Load:
  case HBuiltin::Len: /* reading the `p[-8]` object header also reads memory */
    return BuiltinEffect::ReadsMemory;
  case HBuiltin::Store:
    return BuiltinEffect::WritesMemory;
  case HBuiltin::ModsMmioRead:
    return BuiltinEffect::ReadsDevice;
  case HBuiltin::ModsMmioWrite:
    return BuiltinEffect::WritesDevice;
  case HBuiltin::Array:
    return BuiltinEffect::Allocates;
  case HBuiltin::Random:
    return BuiltinEffect::TouchesGlobal;
  case HBuiltin::RawCast:
  case HBuiltin::Asr:
  case HBuiltin::Clz:
  case HBuiltin::Ctz:
  case HBuiltin::Ror:
  case HBuiltin::Rol:
  case HBuiltin::Min:
  case HBuiltin::Max:
  case HBuiltin::Ms:
    return BuiltinEffect::None;
  }
  return BuiltinEffect::None;
}

/* Spelling for dumps and diagnostics; `hir_dump` uses ids only, the name is for humans. */
inline const char *hbuiltin_name(HBuiltin b) {
  switch (b) {
  case HBuiltin::Load:
    return "load";
  case HBuiltin::Store:
    return "store";
  case HBuiltin::RawCast:
    return "raw_cast";
  case HBuiltin::Asr:
    return "asr";
  case HBuiltin::Clz:
    return "clz";
  case HBuiltin::Ctz:
    return "ctz";
  case HBuiltin::Ror:
    return "ror";
  case HBuiltin::Rol:
    return "rol";
  case HBuiltin::Min:
    return "min";
  case HBuiltin::Max:
    return "max";
  case HBuiltin::Array:
    return "array";
  case HBuiltin::Random:
    return "random";
  case HBuiltin::Len:
    return "len";
  case HBuiltin::Ms:
    return "ms";
  case HBuiltin::ModsMmioWrite:
    return "builtin_handle_mods_mmio_write";
  case HBuiltin::ModsMmioRead:
    return "builtin_handle_mods_mmio_read";
  }
  return "?";
}

} // namespace sema
} // namespace simplexc
