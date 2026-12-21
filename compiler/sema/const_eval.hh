/* sema/const_eval.hh - compile-time constant evaluation (`sema::const_eval`).
 *
 * Separate from `types`: this depends on types.hh, never the reverse. Callers
 * decide whether to fold the expression into a `Const`; no HIR is touched. */
#pragma once

#include <cstdint>
#include <string>

#include "diag/span.hh"
#include "types.hh"

namespace simplexc {
namespace sema {
namespace const_eval {

/* The result is the type's bit pattern (`0 <= v < 2^bits`). Truncation applies to
 * the operation result, `>>` is lshr, and division takes its signedness from the
 * dividend, yielding quotient 0 and the dividend as remainder on /0. */
int64_t as_signed(uint64_t x, int bits);
/* `span` is the only location source for these throws (internal guards for a bad
 * operator). */
uint64_t arith(const std::string &op, uint64_t a, uint64_t b,
               const types::Type &ty, diag::Span span);
uint64_t unary(const std::string &op, uint64_t a, const types::Type &ty,
               diag::Span span);
uint64_t cmp(const std::string &op, uint64_t a, uint64_t b,
             const types::Type &ty, diag::Span span); /* 0 / 1 */

} // namespace const_eval
} // namespace sema
} // namespace simplexc
