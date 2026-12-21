/* sema/const_eval.cc - compile-time constant evaluation (`sema::const_eval`).
 *
 * `neg64` is used only by `arith` / `unary` and lives here, not copied. */
#include "const_eval.hh"

#include "diag/errors.hh"

namespace simplexc {
namespace sema {
namespace const_eval {
namespace {

/* 64-bit negation `z = -x` in unsigned two's-complement form: avoids the
 * undefined `-x` / `abs` on `INT64_MIN` (Python ints are arbitrary precision). */
uint64_t neg64(uint64_t x) { return ~x + 1; }

} // namespace

int64_t as_signed(uint64_t x, int bits) {
  x &= types::mask_of(bits);
  if (bits < 64 && ((x >> (bits - 1)) & 1)) {
    return static_cast<int64_t>(x) - static_cast<int64_t>(uint64_t{1} << bits);
  }
  return static_cast<int64_t>(x);
}

uint64_t arith(const std::string &op, uint64_t a, uint64_t b,
               const types::Type &ty, diag::Span span) {
  const int bits = ty.kind == types::TypeKind::Int ? ty.bits : 64;
  a &= types::mask_of(bits);
  b &= types::mask_of(bits);
  if (op == "+")
    return (a + b) & types::mask_of(bits);
  if (op == "-")
    return (a - b) & types::mask_of(bits);
  if (op == "*")
    return (a * b) & types::mask_of(bits);
  if (op == "&")
    return a & b;
  if (op == "|")
    return a | b;
  if (op == "^")
    return a ^ b;
  if (op == "<<")
    return (a << (b & types::shift_mask(ty, span))) & types::mask_of(bits);
  if (op == ">>") {
    /* `trunc_W(lshr(ext64(a), n & shift_mask))`; the extension follows signedness. */
    const uint64_t ext =
        ty.is_signed ? static_cast<uint64_t>(as_signed(a, bits)) : a;
    return (ext >> (b & types::shift_mask(ty, span))) & types::mask_of(bits);
  }
  if (op == "/" || op == "%") {
    if (b == 0)
      return op == "/"
                 ? 0
                 : a; /* division by zero does not trap: quotient 0, remainder = a */
    uint64_t q = 0, r = 0;
    if (ty.is_signed) {
      const int64_t sa = as_signed(a, bits);
      const int64_t sb = as_signed(b, bits);
      const uint64_t ma =
          sa < 0 ? neg64(static_cast<uint64_t>(sa)) : static_cast<uint64_t>(sa);
      const uint64_t mb =
          sb < 0 ? neg64(static_cast<uint64_t>(sb)) : static_cast<uint64_t>(sb);
      const uint64_t mq = mb != 0 ? ma / mb : 0;
      const uint64_t mr = mb != 0 ? ma % mb : 0;
      q = (sa < 0) != (sb < 0) ? neg64(mq) : mq;
      r = sa < 0 ? neg64(mr) : mr;
    } else {
      q = a / b;
      r = a % b;
    }
    return (op == "/" ? q : r) & types::mask_of(bits);
  }
  throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                           span, "operator " + op};
}

uint64_t unary(const std::string &op, uint64_t a, const types::Type &ty,
               diag::Span span) {
  const int bits = ty.kind == types::TypeKind::Int ? ty.bits : 64;
  a &= types::mask_of(bits);
  if (op == "-")
    return neg64(a) & types::mask_of(bits);
  if (op == "~")
    return (~a) & types::mask_of(bits);
  if (op == "+")
    return a;
  throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                           span, "unary operator " + op};
}

uint64_t cmp(const std::string &op, uint64_t a, uint64_t b,
             const types::Type &ty, diag::Span span) {
  const int bits = ty.kind == types::TypeKind::Int ? ty.bits : 64;
  uint64_t x = a & types::mask_of(bits);
  uint64_t y = b & types::mask_of(bits);
  bool r = false;
  if (ty.kind == types::TypeKind::Int && ty.is_signed) {
    const int64_t sx = as_signed(x, bits);
    const int64_t sy = as_signed(y, bits);
    if (op == "==")
      r = sx == sy;
    else if (op == "!=")
      r = sx != sy;
    else if (op == "<")
      r = sx < sy;
    else if (op == "<=")
      r = sx <= sy;
    else if (op == ">")
      r = sx > sy;
    else if (op == ">=")
      r = sx >= sy;
    else
      throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                               span, "comparison operator " + op};
  } else {
    if (op == "==")
      r = x == y;
    else if (op == "!=")
      r = x != y;
    else if (op == "<")
      r = x < y;
    else if (op == "<=")
      r = x <= y;
    else if (op == ">")
      r = x > y;
    else if (op == ">=")
      r = x >= y;
    else
      throw diag::CompileError{diag::Responsibility::OurBug, diag::Stage::Sema,
                               span, "comparison operator " + op};
  }
  return r ? 1 : 0;
}

} // namespace const_eval
} // namespace sema
} // namespace simplexc
