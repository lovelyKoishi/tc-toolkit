/* sema/layout.cc - struct layout and enum underlying width; rules in the header.
 * Offsets and total width are the same accumulator read two ways, so this runs in one
 * pass instead of the reference's separate width and offset passes. */
#include "layout.hh"

#include "diag/errors.hh"

namespace simplexc {
namespace sema {
namespace {

[[noreturn]] void layout_error(int line, const std::string &detail) {
  diag::Span span;
  span.line = line;
  throw diag::CompileError(diag::Responsibility::Unimplemented,
                           diag::Stage::Sema, span, detail);
}

} // namespace

int enum_storage_bits(std::size_t member_count) {
  /* Two slots. The 4-byte slot is unreachable in the reference (it asserts at
   * 65536 members), so error out instead of returning an unverified width. */
  if (member_count <= 256)
    return 8;
  if (member_count <= 65535)
    return 16;
  layout_error(0,
               "enum has " + std::to_string(member_count) +
                   " members (the reference itself crashes above 65535; "
                   "the 4/8-byte slots are unreachable)");
}

types::TypeRef layout_enum(const std::string &name, std::size_t member_count) {
  /* `types::make_enum` is the only way to build an enum type, but it cannot set `bits`
     * (that needs the member count). `types::TypeRef` is `shared_ptr<const Type>`, so
     * copy the object to adjust it. */
  const types::TypeRef base = types::make_enum(name);
  auto sized = std::make_shared<types::Type>(*base);
  sized->bits = enum_storage_bits(member_count);
  return sized;
}

StructLayout layout_struct(
    const std::string &name,
    const std::vector<std::pair<std::string, types::TypeRef>> &fields) {
  StructLayout out;
  if (fields.empty()) {
    /* Empty struct (rv32im's `Input` / `Output`): 1-byte placeholder; zero-width
     * aggregates are unverified. */
    out.ty = types::make_struct(name, 8, {});
    return out;
  }
  int offset = 0;
  for (const auto &f : fields) {
    if (f.second->kind == types::TypeKind::Struct) {
      layout_error(0, "struct " + name + " field " + f.first + " is struct " +
                          f.second->name + " (nested layout unverified)");
    }
    int bytes = 0;
    /* If the field type has no byte width (`None`), `types::storage_bytes` throws;
     * rethrow naming the struct and field, since `layout_*` has no span of its own. */
    try {
      bytes = types::storage_bytes(*f.second, diag::Span{});
    } catch (const diag::CompileError &) {
      layout_error(0, "struct " + name + " field " + f.first + " is " +
                          types::kind_name(f.second->kind) +
                          " (no byte width)");
    }
    out.fields.push_back(HirField{f.first, f.second, offset});
    offset += bytes;
  }
  out.ty = types::make_struct(name, offset * 8, fields);
  return out;
}

} // namespace sema
} // namespace simplexc
