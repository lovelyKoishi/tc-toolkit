/* codegen/passes/field_dispatch_valuation.hh - candidate valuation for the field tier.
 *
 * `find_field_region` only consults `field_dispatch_candidate_beats()`: the caller computes
 * cases/controls/dup for each candidate and this file decides whether it replaces the best, so a
 * different rule is a change to this file only.
 */
#pragma once

#include <cstddef>

namespace simplexc {
namespace codegen {

struct FieldValue {
  std::size_t controls = 0;
  std::size_t cases = 0;
  std::size_t dup = 0;
};

/* true = `candidate` beats `current`; never called with an empty `current`. Rule: controls x
 * cases. `dup` is for the log only and takes no part in the ordering. */
inline bool field_dispatch_candidate_beats(const FieldValue &candidate,
                                           const FieldValue &current) {
  (void)candidate.dup;
  (void)current.dup;
  return (candidate.controls + 1) * candidate.cases >
         (current.controls + 1) * current.cases;
}

} // namespace codegen
} // namespace simplexc
