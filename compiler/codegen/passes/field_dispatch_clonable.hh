/* codegen/passes/field_dispatch_clonable.hh - "may this instruction be copied?" policy.
 *
 * Uses the LLVM C++ API: opcodes from `Instruction::Opcode`, builtins from `Intrinsic::ID` (no
 * name-prefix matching, so overload suffixes do not matter), call constraints from `Attribute`
 * and `isMustTailCall()`.
 *
 * Two layers: (1) metadata - debug records and every attachment except `tc.hotcycle` are
 * rejected, since copying would carry them into the clones (`tc.hotcycle` is pure provenance and
 * safe to copy); (2) instruction whitelist - integer arithmetic / memory / CFG pass, calls pass
 * only when they carry no operand bundle, are not `musttail`, declare neither `noduplicate` nor
 * `convergent`, and target a whitelisted intrinsic; field mode additionally allows the MMIO
 * shims and the bit-manipulation family.
 */
#pragma once

#include <llvm/ADT/SmallVector.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/InstrTypes.h>
#include <llvm/IR/Instruction.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/Intrinsics.h>
#include <llvm/IR/Metadata.h>
#include <llvm/IR/Value.h>

#include <utility>

namespace simplexc {
namespace codegen {
namespace detail {

constexpr const char *kHotCycleAnnotation = "tc.hotcycle";

inline bool annotation_is_hot(const llvm::Instruction &inst) {
  const llvm::MDNode *md = inst.getMetadata(llvm::LLVMContext::MD_annotation);
  if (md == nullptr)
    return false;

  for (const llvm::MDOperand &op : md->operands()) {
    const auto *text = llvm::dyn_cast<llvm::MDString>(op.get());
    if (text != nullptr && text->getString() == kHotCycleAnnotation)
      return true;
  }

  return false;
}

/* Conservative copying rule: debug records and every metadata attachment other than
 * `tc.hotcycle` are rejected; `tc.hotcycle` is pure provenance, so it can be copied. */
inline bool has_unsafe_metadata(const llvm::Instruction &inst) {
  if (inst.hasDbgRecords())
    return true;

  llvm::SmallVector<std::pair<unsigned, llvm::MDNode *>, 4> metadata;
  inst.getAllMetadata(metadata);
  for (const auto &[kind, node] : metadata) {
    (void)node;
    if (kind == llvm::LLVMContext::MD_annotation && annotation_is_hot(inst))
      continue;
    return true;
  }

  return false;
}

/* `noduplicate` / `convergent`: a call site or callee declaring one forbids duplication. */
inline bool has_duplication_constraint(const llvm::CallBase &call,
                                       const llvm::Function &callee) {
  for (auto kind :
       {llvm::Attribute::NoDuplicate, llvm::Attribute::Convergent}) {
    if (call.hasFnAttr(kind) || callee.hasFnAttribute(kind))
      return true;
  }

  return false;
}

} // namespace detail

inline bool field_dispatch_can_clone(const llvm::Instruction &inst,
                                     bool field = false) {
  if (detail::has_unsafe_metadata(inst))
    return false;

  switch (inst.getOpcode()) {
  /* Pure computation, memory access and CFG: cloning is safe, since exactly one version (or the
   * default path) runs per dynamic execution. */
  case llvm::Instruction::PHI:
  case llvm::Instruction::UncondBr:
  case llvm::Instruction::CondBr:
  case llvm::Instruction::Switch:
  case llvm::Instruction::Add:
  case llvm::Instruction::Sub:
  case llvm::Instruction::Mul:
  case llvm::Instruction::UDiv:
  case llvm::Instruction::SDiv:
  case llvm::Instruction::URem:
  case llvm::Instruction::SRem:
  case llvm::Instruction::Shl:
  case llvm::Instruction::LShr:
  case llvm::Instruction::AShr:
  case llvm::Instruction::And:
  case llvm::Instruction::Or:
  case llvm::Instruction::Xor:
  case llvm::Instruction::Trunc:
  case llvm::Instruction::ZExt:
  case llvm::Instruction::SExt:
  case llvm::Instruction::PtrToInt:
  case llvm::Instruction::IntToPtr:
  case llvm::Instruction::BitCast:
  case llvm::Instruction::GetElementPtr:
  case llvm::Instruction::ICmp:
  case llvm::Instruction::Select:
  case llvm::Instruction::Freeze:
  case llvm::Instruction::Load:
  case llvm::Instruction::Store:
    return true;

  case llvm::Instruction::Unreachable:
    return field;

  case llvm::Instruction::Call:
  case llvm::Instruction::Invoke:
  case llvm::Instruction::CallBr: {
    const auto &call = llvm::cast<llvm::CallBase>(inst);
    if (call.getNumOperandBundles() != 0)
      return false;

    /* `tail` is a codegen hint only, so clearing it in the clone keeps the semantics (at most one
     * missed tail-call optimization). `musttail` is a semantic guarantee (tail position, matching
     * signatures, followed by `ret`), and cloning inserts join phis/branches inside the region,
     * so only the latter is rejected. */
    if (call.isMustTailCall())
      return false;

    const llvm::Function *callee = call.getCalledFunction();
    if (callee == nullptr || detail::has_duplication_constraint(call, *callee))
      return false;

    /* MMIO read/write: the mods injection rewrites the memory operation into a host stub. The
     * write stub has side effects, but field-mode versions are mutually exclusive, so it still
     * runs at most once per tick and is equivalent to not cloning (stores are admitted on the
     * same grounds). Reads are additionally wrapped as a `load / tc_mods_mmio_read` phi. Field
     * mode only. */
    if (field && (callee->getName() == "tc_mods_mmio_read" ||
                  callee->getName() == "tc_mods_mmio_write"))
      return true;

    switch (callee->getIntrinsicID()) {
    case llvm::Intrinsic::umin:
    case llvm::Intrinsic::umax:
    case llvm::Intrinsic::smin:
    case llvm::Intrinsic::smax:
      return true;

    /* Bit-manipulation family plus bswap: field mode only (mutually exclusive clones). */
    case llvm::Intrinsic::bswap:
    case llvm::Intrinsic::fshl:
    case llvm::Intrinsic::fshr:
    case llvm::Intrinsic::ctlz:
    case llvm::Intrinsic::cttz:
    case llvm::Intrinsic::ctpop:
    case llvm::Intrinsic::bitreverse:
    case llvm::Intrinsic::abs:
      return field;

    default:
      return false;
    }
  }

  default:
    return false;
  }
}

} // namespace codegen
} // namespace simplexc
