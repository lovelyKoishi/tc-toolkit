/* codegen/host_features.hh - instruction-set subset the host CPU supports (BMI1/BMI2 only).
 *
 * This is not an optimization switch but another encoding of the same semantics: it only changes
 * instruction selection, never values or memory access order, so it has no opt.ini key and takes
 * effect automatically. TC_CODEGEN_HOST_FEATURES (see the .cc) exists for A/B runs only.
 *
 * Output is host-dependent (the same `.si` differs in bytes, and the entry and stub tables may
 * move). Acceptable while compile and run share one process; offline precompilation would have to
 * pin the features to a constant, or old CPUs hit `#UD`. */
#pragma once

namespace simplexc {
namespace codegen {

/* Features string for `LLVMCreateTargetMachine`: "", "+bmi", "+bmi2" or "+bmi,+bmi2".
 * Non-x86 hosts return "": the target does not run here, so the output matches compiling on a
 * machine without BMI. */
const char *host_target_features();

} // namespace codegen
} // namespace simplexc
