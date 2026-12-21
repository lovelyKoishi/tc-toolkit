/* insert_mods_mmio.hh - rewrite 32-bit writes to memory components into an MMIO check:
 * indexes >= 0xffff0000 are mod requests and must not touch real memory.
 *
 * Strict shapes (leave the text untouched on any mismatch):
 *   - only inside `def mode_run(` (up to the next column-0 `def`);
 *   - component from `const #DATA_... = Ptr ...` with a `c_alloc(<n>)` size >= kMinSize
 *     in the same-line comment; an unknown size skips the component;
 *   - one `store(<comp> + Int ((U64 ((U<w> vid<K>))) & <mask>), (U32 vid<V>))` per
 *     `if Bool (U1 ...)` block, big-endian using `Int (<C> - (...))`, with `mask == size - 1`
 *     and C + 4 == size for big-endian;
 *   - the read path is a `load_port_<N>` + `let value_<N> = load(<U32>, ...)` pair; ports whose
 *     label comment contains inst / nomod, or the CJK instruction label, are left alone.
 *
 * Writes only append to the first and prefix the last line of a block, so line numbers stay
 * stable (semantic diagnostics and hot-slot attribution map by line).
 */
#pragma once

#include "pass.hh"

namespace tc::rewrite {

class InsertModsMmio final : public Pass {
public:
  std::string_view name() const override { return "insert_mods_mmio"; }
  bool run(std::string &text, const Log &log) const override;
};

} // namespace tc::rewrite