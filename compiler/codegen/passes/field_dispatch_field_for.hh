/* codegen/passes/field_dispatch_field_for.hh - bit-field recognition for the field mode
 * (pure analysis).
 *
 * Answers one question: can an SSA value `v` be seen as a bit-field, and what are its source,
 * mask and shift? It does not touch the CFG, regions or key planning.
 *
 * Plain LLVM C++ (`llvm::Value *`) throughout: the kernel that consumes `Field` is C++ too.
 */
#pragma once

#include <llvm/IR/Constants.h>
#include <llvm/IR/Instruction.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/Value.h>

#include <bit>
#include <cstdint>
#include <optional>

namespace simplexc {
namespace codegen {

struct Field {
  llvm::Value *source = nullptr;
  std::uint64_t mask = 0;
  unsigned shift = 0;
  bool padded = false;
};

namespace detail {

inline std::uint64_t full_mask(const llvm::Value &value) {
  return UINT64_MAX >> (64 - value.getType()->getIntegerBitWidth());
}

/* Non-integer values and integers wider than 64 bits are out of scope: the mask has to fit a
 * `uint64_t`. */
inline bool wide_integer(const llvm::Value &value) {
  return !value.getType()->isIntegerTy() ||
         value.getType()->getIntegerBitWidth() > 64;
}

/* Conservative upper bound on the field width of a value assembled by `or`/`shl`
 * (`opcode | funct3 << 7`). Such a value cannot be written as one `and`/`lshr` chain, but it is
 * still a bit-field: the mask is the set of bits that may be non-zero, and the key space comes
 * from the actual comparison patterns rather than exhaustive enumeration. */
constexpr int kMaxComposedFieldBits = 16;

inline std::uint64_t type_bits(const llvm::Type *type) {
  if (!type->isIntegerTy())
    return 0;
  const unsigned width = type->getIntegerBitWidth();
  return width >= 64 ? UINT64_MAX : (std::uint64_t{1} << width) - 1;
}

/* `getZExtValue()` asserts above 64 bits. A wider operand only shows up under a `trunc`, where
 * the low 64 bits are all the field sees, so the whole 64-bit mask stays sound. */
inline bool literal_bits(const llvm::ConstantInt *literal,
                         std::uint64_t *bits) {
  if (literal->getType()->getIntegerBitWidth() > 64)
    return false;
  *bits = literal->getZExtValue();
  return true;
}

/* Bits that may be non-zero in `value` (over-approximation); `depth` bounds phi/select
 * recursion, a cycle degrading to the full mask. */
inline std::uint64_t possible_bits(const llvm::Value *value,
                                   unsigned depth = 0) {
  if (value == nullptr)
    return 0;
  const auto full = type_bits(value->getType());
  if (full == 0)
    return 0;
  if (const auto *literal = llvm::dyn_cast<llvm::ConstantInt>(value)) {
    std::uint64_t bits = 0;
    if (!literal_bits(literal, &bits))
      return full;
    return bits & full;
  }
  const auto *inst = llvm::dyn_cast<llvm::Instruction>(value);
  if (inst == nullptr || depth > 6)
    return full;

  const auto operand = [inst](unsigned index) {
    return inst->getOperand(index);
  };
  switch (inst->getOpcode()) {
  case llvm::Instruction::And: {
    const auto bits = possible_bits(operand(0), depth + 1);
    const auto *literal = llvm::dyn_cast<llvm::ConstantInt>(operand(1));
    if (literal == nullptr)
      return bits & possible_bits(operand(1), depth + 1);
    std::uint64_t constant = 0;
    if (!literal_bits(literal, &constant))
      return full;
    return bits & constant;
  }
  case llvm::Instruction::Or:
  case llvm::Instruction::Xor:
    return possible_bits(operand(0), depth + 1) |
           possible_bits(operand(1), depth + 1);
  case llvm::Instruction::Shl:
  case llvm::Instruction::LShr: {
    const auto *literal = llvm::dyn_cast<llvm::ConstantInt>(operand(1));
    std::uint64_t shift = 0;
    if (literal == nullptr || !literal_bits(literal, &shift))
      return full;
    if (shift >= inst->getType()->getIntegerBitWidth())
      return full; /* poison: every bit may be anything */
    const auto bits = possible_bits(operand(0), depth + 1);
    return (inst->getOpcode() == llvm::Instruction::Shl ? bits << shift
                                                        : bits >> shift) &
           full;
  }
  case llvm::Instruction::Trunc:
  case llvm::Instruction::ZExt:
  case llvm::Instruction::Freeze:
    return possible_bits(operand(0), depth + 1) & full;
  case llvm::Instruction::BitCast: {
    /* A bitcast from a non-integer (or differently sized) source has unknown bits: 0 would
     * under-approximate once the value is `or`-ed with a real field. */
    const auto *source = operand(0)->getType();
    if (!source->isIntegerTy() ||
        source->getIntegerBitWidth() != inst->getType()->getIntegerBitWidth())
      return full;
    return possible_bits(operand(0), depth + 1) & full;
  }
  case llvm::Instruction::Select:
    return (possible_bits(operand(1), depth + 1) |
            possible_bits(operand(2), depth + 1)) &
           full;
  case llvm::Instruction::PHI: {
    const auto *phi = llvm::cast<llvm::PHINode>(inst);
    std::uint64_t bits = 0;
    for (unsigned i = 0; i < phi->getNumIncomingValues(); ++i)
      bits |= possible_bits(phi->getIncomingValue(i), depth + 1);
    return bits & full;
  }
  default:
    return full;
  }
}

} // namespace detail

/* Only a profitability hint: an unhelpful guess still tests the actual bits. */
inline std::optional<Field> field_dispatch_field_for(llvm::Value *value) {
  if (value == nullptr || detail::wide_integer(*value))
    return {};

  unsigned offset = 0;
  auto mask = detail::full_mask(*value);
  llvm::Value *v = value;
  while (llvm::isa<llvm::Instruction>(v) && mask != 0) {
    auto *inst = llvm::cast<llvm::Instruction>(v);
    const unsigned opcode = inst->getOpcode();

    /* Only and/lshr read operand 1 and `getOperand` asserts on an out-of-range index, so gate on
     * the opcode before touching it. */
    const auto *constant =
        (opcode == llvm::Instruction::And || opcode == llvm::Instruction::LShr)
            ? llvm::dyn_cast<llvm::ConstantInt>(inst->getOperand(1))
            : nullptr;

    if (opcode == llvm::Instruction::And && constant != nullptr) {
      mask &= constant->getZExtValue();
    } else if (opcode == llvm::Instruction::LShr && constant != nullptr) {
      const std::uint64_t shift = constant->getZExtValue();
      if (shift >= 64 - offset)
        return {};
      offset += static_cast<unsigned>(shift);
      mask <<= shift;
    } else if (opcode == llvm::Instruction::Select) {
      /* This repo's lowering keeps `en ? 8 : (field & 7)` as a select, which the upstream rule
       * stops at, leaving the chained comparisons in the hot loop invisible. Unwrap only the "one
       * constant arm, one field arm" shape: attribute the source to the select result, take the
       * mask from the result's value domain and reset the shift. Unenumerated values (e.g. the
       * sentinel 8) keep the original `default` path. */
      auto *when_true = inst->getOperand(1);
      auto *when_false = inst->getOperand(2);
      const llvm::ConstantInt *literal = nullptr;
      llvm::Value *arm = nullptr;

      if (const auto *c = llvm::dyn_cast<llvm::ConstantInt>(when_true)) {
        literal = c;
        arm = when_false;
      } else if (const auto *c =
                     llvm::dyn_cast<llvm::ConstantInt>(when_false)) {
        literal = c;
        arm = when_true;
      }

      if (arm != nullptr) {
        if (auto inner = field_dispatch_field_for(arm)) {
          const auto value_mask = inner->mask >> inner->shift;
          const auto merged = value_mask | literal->getZExtValue();
          if (merged != 0 && std::popcount(merged) <= 8)
            return Field{v, merged, 0, true};
        }

        /* The non-constant arm is not a bit-field by itself, but the outer and/lshr/trunc already
         * bounds the select result: the select is the field, with mask/shift from the outer chain
         * (e.g. `select(..., ld, 51)` in front of `(ld & 127)`). */
        if (mask != 0 && std::popcount(mask) <= 8)
          return Field{v, mask, offset, false};
      }

      return {};
    } else if (opcode != llvm::Instruction::Trunc &&
               opcode != llvm::Instruction::ZExt) {
      /* Anything else can be the source of a bit-field (phi included: `region_entry()` lands
       * after the block's last phi). */
      if (std::popcount(mask) <= 8)
        return Field{v, mask, offset};
      /* A value assembled by `or`/`shl` (opcode plus funct bits) is a bit-field of itself: keep
       * the bits that may be non-zero and let the comparison patterns bound the key set. */
      const auto possible = detail::possible_bits(v) & mask;
      if (possible != 0 &&
          std::popcount(possible) <= detail::kMaxComposedFieldBits)
        return Field{v, possible, offset};
      return {};
    }

    /* trunc/zext, and the narrowing cases above: keep walking up the operand chain. */
    v = inst->getOperand(0);
    if (detail::wide_integer(*v))
      return {};
    mask &= detail::full_mask(*v);
  }

  return {};
}

} // namespace codegen
} // namespace simplexc
