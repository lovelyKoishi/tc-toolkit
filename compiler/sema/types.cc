/* sema/types.cc - implementation of the type model and operations (`sema::types`).
 * Constant folding lives in `const_eval.cc`, which depends on this file. */
#include "types.hh"

#include "diag/errors.hh"

namespace simplexc {
namespace sema {
namespace types {

TypeRef make_int(int bits, bool is_signed) {
  auto t = std::make_shared<Type>();
  t->kind = TypeKind::Int;
  t->bits = bits;
  t->is_signed = is_signed;
  return t;
}

TypeRef make_enum(const std::string &name) {
  auto t = std::make_shared<Type>();
  t->kind = TypeKind::Enum;
  t->name = name;
  return t;
}

TypeRef make_struct(const std::string &name, int bits,
                    std::vector<std::pair<std::string, TypeRef>> fields) {
  auto t = std::make_shared<Type>();
  t->kind = TypeKind::Struct;
  t->bits = bits;
  t->name = name;
  t->fields = std::move(fields);
  return t;
}

TypeRef make_array(TypeRef elem) {
  auto t = std::make_shared<Type>();
  t->kind = TypeKind::Array;
  t->elem = std::move(elem);
  return t;
}

const TypeRef &void_type() {
  static const TypeRef t = [] {
    auto x = std::make_shared<Type>();
    x->kind = TypeKind::Void;
    return TypeRef(x);
  }();
  return t;
}

const TypeRef &i64_type() {
  static const TypeRef t = make_int(64, true);
  return t;
}

const TypeRef &bool_type() {
  static const TypeRef t = [] {
    auto x = std::make_shared<Type>();
    x->kind = TypeKind::Int;
    x->bits = 1;
    x->is_bool = true;
    return TypeRef(x);
  }();
  return t;
}

const TypeRef &ptr_type() {
  static const TypeRef t = [] {
    auto x = std::make_shared<Type>();
    x->kind = TypeKind::Ptr;
    return TypeRef(x);
  }();
  return t;
}

const TypeRef &str_type() {
  static const TypeRef t = [] {
    auto x = std::make_shared<Type>();
    x->kind = TypeKind::Str;
    x->elem =
        make_int(8, false); /* `Str = Arr[Char]`, Char is one unsigned byte */
    return TypeRef(x);
  }();
  return t;
}

const TypeRef &seed_type() {
  static const TypeRef t = make_int(64, false);
  return t;
}

const TypeRef &time_type() {
  static const TypeRef t = make_int(64, false); /* `Time` is in nanoseconds */
  return t;
}

uint64_t mask_of(int bits) {
  return bits >= 64 ? kMask64 : (uint64_t{1} << bits) - 1;
}

const char *kind_name(TypeKind k) {
  switch (k) {
  case TypeKind::Void:
    return "void";
  case TypeKind::Int:
    return "int";
  case TypeKind::Ptr:
    return "ptr";
  case TypeKind::Enum:
    return "enum";
  case TypeKind::Struct:
    return "struct";
  case TypeKind::Array:
    return "array";
  case TypeKind::Str:
    return "str";
  }
  return "?";
}

int storage_bytes(const Type &ty, diag::Span span) {
  switch (ty.kind) {
  case TypeKind::Ptr:
  case TypeKind::Str:
  case TypeKind::Array:
  case TypeKind::Enum:
    return 8;
  case TypeKind::Int:
    /* Piecewise: `N <= 32` is `ceil(N/8)` bytes, `N > 32` is 8 bytes. The
     * larger widths cannot use `ceil(N/8)`: the reference always accesses `U33..U63` as
     * 8 bytes, so 5/6-byte stores would diverge from its output. */
    return ty.bits <= 32 ? (ty.bits + 7) / 8 : 8;
  default:
    throw diag::CompileError{
        diag::Responsibility::Unimplemented, diag::Stage::Sema, span,
        "type " + std::string(kind_name(ty.kind)) + " has no byte width"};
  }
}
/* Type spelling for instance keys and capture signatures; the only implementation. It
 * only has to keep the same variable apart under different widths or kinds: one name
 * bound to two types at two call sites reads and writes with different widths, so the
 * instance cannot be reused. */
std::string key(const Type &ty) {
  switch (ty.kind) {
  case TypeKind::Int:
    if (ty.is_bool)
      return "bool";
    return std::string(ty.is_signed ? "s" : "u") + std::to_string(ty.bits);
  case TypeKind::Ptr:
    return "ptr";
  case TypeKind::Str:
    return "str";
  case TypeKind::Enum:
    return "enum:" + ty.name;
  case TypeKind::Struct:
    return "struct:" + ty.name;
  case TypeKind::Array:
    return "arr:" + (ty.elem != nullptr ? key(*ty.elem) : std::string("?"));
  case TypeKind::Void:
    return "void";
  }
  return "?";
}

/* `size(x)` is in bits. Integers report the declared width (U5 -> 5, U33 -> 33,
 * U40 -> 40), not `storage_bytes * 8` (which would give 8/64/64). Other kinds match
 * `storage_bytes`. Enums are the exception: their underlying width has only 1- and
 * 2-byte slots while their storage width is one machine word, so error out
 * instead of silently returning 64. */
int size_bits(const Type &ty, diag::Span span) {
  if (ty.kind == TypeKind::Enum) {
    throw diag::CompileError{diag::Responsibility::Unimplemented,
                             diag::Stage::Sema, span, "size() on enum"};
  }
  if (ty.kind == TypeKind::Int)
    return ty.bits;
  return storage_bytes(ty, span) * 8;
}

uint64_t shift_mask(const Type &ty, diag::Span span) {
  const int bytes = ty.kind == TypeKind::Int ? storage_bytes(ty, span) : 8;
  int round = 1;
  while (round < bytes)
    round *= 2;
  return uint64_t(round) * 8 - 1;
}

} // namespace types
} // namespace sema
} // namespace simplexc
