/* codegen/host_features.cc - CPUID feature probe (see host_features.hh). */
#include "host_features.hh"

#include <cstdlib>
#include <cstring>

#if defined(__x86_64__) || defined(__i386__)
#include <cpuid.h>
#define SIMPLEXC_HOST_X86 1
#endif

namespace simplexc {
namespace codegen {
namespace {

#ifdef SIMPLEXC_HOST_X86
/* CPUID leaf 7 sub-leaf 0 EBX: bit 3 = BMI1 (andn / bextr / blsi / blsr / tzcnt), bit 8 = BMI2
 * (shlx / shrx / sarx / mulx / pdep / pext / bzhi).
 *
 * XCR0 is not checked: BMI only touches general registers, and shlx/shrx need no YMM state despite
 * their VEX encoding, so no OS AVX context support is required. */
constexpr unsigned kBitBmi = 1u << 3;
constexpr unsigned kBitBmi2 = 1u << 8;

const char *bmi_features(unsigned leaf7_ebx) {
  if (leaf7_ebx & kBitBmi)
    return (leaf7_ebx & kBitBmi2) ? "+bmi,+bmi2" : "+bmi";
  return (leaf7_ebx & kBitBmi2) ? "+bmi2" : "";
}
#endif

} // namespace

const char *host_target_features() {
  /* A/B override, not an opt.ini key: `off` disables, any other value is used verbatim as the
     features string (e.g. `+bmi2` alone). */
  if (const char *override_ = std::getenv("TC_CODEGEN_HOST_FEATURES")) {
    if (std::strcmp(override_, "off") == 0)
      return "";
    return override_;
  }
#ifdef SIMPLEXC_HOST_X86
  unsigned eax = 0, ebx = 0, ecx = 0, edx = 0;
  if (__get_cpuid_count(7, 0, &eax, &ebx, &ecx, &edx) == 0)
    return "";
  return bmi_features(ebx);
#else
  /* Non-x86 host (mac/arm64): the triple is arm64-apple-macos, BMI does not apply. */
  return "";
#endif
}

} // namespace codegen
} // namespace simplexc
