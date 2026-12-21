/* sema/types.hh - type model and operations (`sema::types`).
 *
 * Constant folding lives in sema so codegen only reads folded `Const` nodes, and type
 * spelling, keys and widths (`key` / `size_bits`) have a single implementation.
 *
 * Layering: this file holds the type model and its constructors and queries;
 * `const_eval.hh` and `hir.hh` both depend on it, never the reverse. */
#pragma once

#include <cstddef>
#include <cstdint>
#include <memory>
#include <string>
#include <utility>
#include <vector>

#include "diag/span.hh"

namespace simplexc {
namespace sema {
namespace types {

/* Width is real semantics: `bits` can be any value from 1 to 64. */
enum class TypeKind { Void, Int, Ptr, Enum, Struct, Array, Str };

struct Type;
using TypeRef = std::shared_ptr<const Type>;

struct Type {
  TypeKind kind = TypeKind::Void;
  int bits = 64;
  bool is_signed = false;
  /* `Bool` and `U1` are equivalent in arithmetic but render differently in
     * interpolation: `Bool` prints `true`/`false` and `U1` prints `1`/`0`, so this
     * nominal flag has to stay. */
  bool is_bool = false;
  std::string name; /* Enum / Struct name */
  std::vector<std::pair<std::string, TypeRef>>
      fields;   /* Struct fields in declaration order */
  TypeRef elem; /* Array / Str element type */
};

/* Module-level singletons (`I64` / `BOOL` / `PTR` / `STR` / `SEED` / `TIME`). */
const TypeRef &void_type();
const TypeRef &i64_type();
const TypeRef &bool_type();
const TypeRef &ptr_type();
const TypeRef &str_type();
const TypeRef &seed_type();
const TypeRef &time_type();

TypeRef make_int(int bits, bool is_signed);
TypeRef make_enum(const std::string &name);
TypeRef make_struct(const std::string &name, int bits,
                    std::vector<std::pair<std::string, TypeRef>> fields);
TypeRef make_array(TypeRef elem);

inline constexpr uint64_t kMask64 = ~uint64_t{0};
uint64_t mask_of(int bits);
int storage_bytes(
    const Type &ty,
    diag::Span
        span); /* byte width in memory; Void / unknown kinds throw `diag::CompileError` */
/* Type spelling for instance keys and capture signatures; the only implementation. */
std::string key(const Type &ty);
/* Return value of `size(x)`, in bits. */
int size_bits(const Type &ty, diag::Span span);
/* Mask for `<<` / `>>` shift counts, shared by folding and codegen. It rounds the
 * storage width up to a power of two and subtracts one, not `W-1`; the two agree only
 * on power-of-two widths. */
uint64_t shift_mask(const Type &ty, diag::Span span);
const char *kind_name(TypeKind k);
inline bool is_int(const Type &ty) { return ty.kind == TypeKind::Int; }

/* Type equality for HIR nodes: compares every field that affects representation or
 * semantics, recursively.
 *
 * Comparing `key` is not enough: a struct key is its name only, so layout drift would go
 * unnoticed. `TypeRef` may be null (statement nodes, untyped constants), so this stays
 * a free function rather than a `Type` member. */
inline bool same_type(const TypeRef &a, const TypeRef &b) {
  if (a == b)
    return true;
  if (a == nullptr || b == nullptr || a->kind != b->kind)
    return false;
  switch (a->kind) {
  case TypeKind::Void:
  case TypeKind::Ptr:
  case TypeKind::Str:
    return true;
  case TypeKind::Int:
    return a->bits == b->bits && a->is_signed == b->is_signed &&
           a->is_bool == b->is_bool;
  case TypeKind::Enum:
    return a->name == b->name;
  case TypeKind::Struct:
    if (a->name != b->name || a->bits != b->bits ||
        a->fields.size() != b->fields.size()) {
      return false;
    }
    for (std::size_t i = 0; i < a->fields.size(); ++i) {
      if (a->fields[i].first != b->fields[i].first ||
          !same_type(a->fields[i].second, b->fields[i].second)) {
        return false;
      }
    }
    return true;
  case TypeKind::Array:
    return same_type(a->elem, b->elem);
  }
  return false;
}

} // namespace types
} // namespace sema
} // namespace simplexc
