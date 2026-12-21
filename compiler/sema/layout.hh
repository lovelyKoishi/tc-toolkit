/* sema/layout.hh - struct layout and enum underlying width, implemented only here;
 * codegen looks the results up instead of recomputing them. Unverified cases are errors,
 * never guesses.
 *
 * Field offsets, padding and nested layouts follow `ceil(bits/8)`, declaration order and
 * no padding; struct-typed fields are rejected since `types::storage_bytes` has no Struct
 * branch. Composite literals default omitted fields to 0, match by name and evaluate in
 * source writing order; that belongs to `analyze.cc`, not layout.
 *
 * Enum underlying width has only two slots - up to 256 members is 1 byte, 257..65535 is
 * 2 bytes; the 4/8-byte slots are unreachable (the reference asserts at 65536 members),
 * so `enum_storage_bits` errors above 65535.
 */
#pragma once

#include <cstddef>
#include <string>
#include <utility>
#include <vector>

#include "hir.hh"
#include "types.hh"

namespace simplexc {
namespace sema {

/* Enum underlying width in bits: member count -> 8 / 16; above 65535 throws
 * `diag::CompileError`. */
int enum_storage_bits(std::size_t member_count);

/* Enum type object: `bits` is that underlying width, deliberately distinct from the
 * machine width of the value representation (`types::storage_bytes(Enum)` = 8). A value
 * occupies a full 64-bit word; the underlying width only drives `size()` and array
 * strides. */
types::TypeRef layout_enum(const std::string &name, std::size_t member_count);

/* A struct's layout. `ty` is the type object (width and field table), `fields` runs in
 * declaration order with byte offsets and is used directly as `Hir.structs[i].fields`.
 * An empty struct takes a 1-byte placeholder (`bits = 8`): zero-width allocas and globals
 * are unverified. */
struct StructLayout {
  types::TypeRef ty;
  std::vector<HirField> fields;
};

/* Throws `diag::CompileError` on a struct-typed field (nested layout unverified)
 * or a type with no byte width (`None`). `fields` must hold resolved types in
 * declaration order. */
StructLayout layout_struct(
    const std::string &name,
    const std::vector<std::pair<std::string, types::TypeRef>> &fields);

} // namespace sema
} // namespace simplexc
