/* codegen/passes/field_dispatch.cc - value specialization on a control bit-field.
 *
 * Finds the integer field driving a tree of comparisons and muxes in a hot loop, enumerates the
 * keys those comparisons test, clones the region once per key (plus a `default` version holding
 * the original instructions) and dispatches with a `switch`. Tiers, in order: field (one
 * bit-field, optionally with a packed `extra` field), clustered (several masks over one source
 * re-encoded as one key space) and single (one plain enumerated value).
 *
 * A clone only replaces the comparisons the analysis proved; every unenumerated value keeps
 * running through `default`. The dispatch and the residual share one `freeze`d value, so undef
 * or poison cannot make them disagree.
 */

#include "field_dispatch.hh"
#include "field_dispatch_clonable.hh"
#include "field_dispatch_field_for.hh"
#include "field_dispatch_valuation.hh"

#include <llvm/ADT/SmallVector.h>
#include <llvm/IR/BasicBlock.h>
#include <llvm/IR/CFG.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Metadata.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Value.h>
#include <llvm/Support/Casting.h>

#include <algorithm>
#include <bit>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <map>
#include <optional>
#include <set>
#include <string>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace simplexc::codegen {

/* Internal to this TU: the three tiers plus the counters they report. */
enum class DecoderDispatchMode { Off, Single, Clustered, Field };

struct DecoderDispatchReport {
  std::size_t cases;
  std::size_t controls;
  std::size_t duplicated_instructions;
  std::size_t clustered_tests;
};

namespace {

using Block = llvm::BasicBlock *;
using Value = llvm::Value *;
using Blocks = std::vector<Block>;
using Values = std::vector<Value>;
using Report = FieldDispatchPass::Report;

/* Budgets and limits of the three tiers; exceeding any of them rejects the candidate. */
constexpr std::size_t kInstructionBudget = 4096;
constexpr std::size_t kMaxCases = 8;
constexpr std::size_t kMaxClusterClasses = 12;
constexpr std::size_t kMaxClusterCaseKeys = 32;
constexpr int kMaxClusterBits = 7;
constexpr std::size_t kMaxClusterTests = 32;

/* One `(source & mask) == constant` test; `negated` is the `!=` form, which flips the outcome
 * bit the test contributes. */
struct MaskTest {
  Value compare;
  std::uint64_t mask;
  std::uint64_t constant;
  bool negated;
};

/* Tests over one source the clustered tier merges; `classes` maps an outcome vector to the keys
 * producing it. */
struct MaskCluster {
  Value source;
  std::uint64_t mask = 0;
  std::vector<MaskTest> tests;
  std::map<std::uint64_t, std::vector<std::uint64_t>> classes;
  std::uint64_t default_class = 0;
};

std::string name(const llvm::Value *value) { return value->getName().str(); }

/* Literals are built in the dispatch input's own integer type; `ConstantInt::get` truncates to
 * that width like `LLVMConstInt`. */
llvm::ConstantInt *integer_literal(llvm::Type *type, std::uint64_t value) {
  return llvm::ConstantInt::get(llvm::cast<llvm::IntegerType>(type), value,
                                false);
}

/* Successor/predecessor lists built once per function; entries exist even for blocks without
 * edges so `.at()` never throws. */
struct FunctionGraph {
  Blocks blocks;
  std::unordered_map<Block, Blocks> successors;
  std::unordered_map<Block, Blocks> predecessors;

  explicit FunctionGraph(llvm::Function &function) {
    for (llvm::BasicBlock &block : function) {
      blocks.push_back(&block);
      for (llvm::BasicBlock *successor : llvm::successors(&block)) {
        successors[&block].push_back(successor);
        predecessors[successor].push_back(&block);
      }
      successors.try_emplace(&block);
      predecessors.try_emplace(&block);
    }
  }
};

/* The standard `!annotation` kind with a `tc.hotcycle` payload marks a hot loop: InstCombine
 * copies `MD_annotation` on purpose, unlike a custom metadata kind. */
bool block_has_hot(Block block) {
  for (const llvm::Instruction &inst : *block) {
    if (detail::annotation_is_hot(inst))
      return true;
  }
  return false;
}

bool function_has_hot(const FunctionGraph &graph) {
  for (auto *block : graph.blocks) {
    if (block_has_hot(block))
      return true;
  }
  return false;
}

/* The captured tree: entry instruction and block, the join, interior blocks, exit edges into the
 * join, escaping values and the per-tier payload. */
struct Region {
  llvm::Instruction *first;
  Block start;
  Block join;
  Blocks blocks;
  Blocks exits;
  Values live_out;
  std::map<std::uint64_t, Value> cases;
  std::size_t instructions = 0;
  std::size_t controls = 0;

  bool repeated = false;
  /* Widened through a select (`en ? sentinel : field`): the mask holds the sentinel bit, so
   * exhaustive enumeration would clone unreachable keys. */
  bool padded = false;
  std::optional<MaskCluster> cluster;
  Value field = nullptr;
  /* Matched against `best` exactly; never logged. */
  std::uint64_t mask = 0;
  std::uint64_t extra = 0;
  std::optional<std::uint64_t> extra_guard;
  std::vector<std::uint64_t> keys;

  Region(llvm::Instruction *first_instruction, Block join_block)
      : first(first_instruction), start(first_instruction->getParent()),
        join(join_block) {}

  /* Region comparison, most significant first: repeated, controls, cases, then fewer live-outs
   * and instructions. */
  auto score() const {
    return std::tuple(repeated, controls, cases.size(),
                      -static_cast<long long>(live_out.size()),
                      -static_cast<long long>(instructions));
  }
};

/* `source` may be a phi: the region must start after the block's last phi, or `specialize()`
 * would insert `field.frozen` / `field.key` between phis (illegal IR). */
llvm::Instruction *region_entry(Value source) {
  auto *first = llvm::cast<llvm::Instruction>(source)->getNextNode();
  while (first != nullptr && llvm::isa<llvm::PHINode>(first))
    first = first->getNextNode();
  return first;
}
/* Collect the blocks reachable from `start` until `join`: every instruction must be clonable
 * (field whitelist in field mode) and the total must stay inside `limit`. `visited` is the memo
 * table, which is what makes a loop collectable. */
bool collect_region(const FunctionGraph &graph, Region &region, Block block,
                    std::unordered_map<Block, bool> &visited,
                    std::size_t limit) {
  if (block == region.join)
    return true;
  const auto [position, inserted] = visited.try_emplace(block, false);
  if (!inserted)
    return position->second;
  const auto &successors = graph.successors.at(block);
  if (successors.empty() && !(region.field && llvm::isa<llvm::UnreachableInst>(
                                                  block->getTerminator())))
    return false;
  auto *inst = block == region.start ? region.first : &*block->begin();
  for (; inst; inst = inst->getNextNode()) {
    if (!field_dispatch_can_clone(*inst, region.field != nullptr) ||
        ++region.instructions > limit)
      return false;
  }
  region.blocks.push_back(block);
  for (auto *successor : successors) {
    if (!collect_region(graph, region, successor, visited, limit))
      return false;
  }
  visited.at(block) = true;
  return true;
}

/* `root == constant` / `root != constant` with either operand order; nullptr for everything
 * else (other predicates, or a non-constant other side). */
Value compared_constant(Value compare, Value root) {
  const auto *icmp = llvm::dyn_cast<llvm::ICmpInst>(compare);
  if (icmp == nullptr)
    return nullptr;
  const auto predicate = icmp->getPredicate();
  if (predicate != llvm::CmpInst::ICMP_EQ &&
      predicate != llvm::CmpInst::ICMP_NE)
    return nullptr;
  Value left = icmp->getOperand(0);
  Value right = icmp->getOperand(1);
  if (right == root)
    std::swap(left, right);
  return left == root ? llvm::dyn_cast<llvm::ConstantInt>(right) : nullptr;
}

/* Inside the region: in `start` at or after the entry instruction, or in any collected block.
 * Phis in front of the entry point are never part of the tree. */
bool in_region(Value value, const Region &region,
               const std::unordered_map<Block, bool> &visited) {
  auto *inst = llvm::dyn_cast<llvm::Instruction>(value);
  if (inst == nullptr)
    return false;
  auto *block = inst->getParent();
  if (block != region.start)
    return visited.count(block) != 0;
  for (auto *i = region.first; i; i = i->getNextNode()) {
    if (i == value)
      return true;
  }
  return false;
}

/* Count the controls driven by `value` inside the region: a select/switch/branch on it is a
 * control and stops the walk, while a 1-bit and/or/xor/freeze/phi/select carries the same
 * control bit and is walked through. */
void count_controls(const Region &region, Value value,
                    std::unordered_set<Value> &controls,
                    std::unordered_set<Value> &visited_values,
                    const std::unordered_map<Block, bool> &visited_blocks) {
  if (!visited_values.insert(value).second)
    return;
  for (llvm::Use &use : value->uses()) {
    auto *user = use.getUser();
    if (!in_region(user, region, visited_blocks))
      continue;
    auto *inst = llvm::cast<llvm::Instruction>(user);
    const unsigned opcode = inst->getOpcode();
    if (((opcode == llvm::Instruction::Select ||
          opcode == llvm::Instruction::Switch) &&
         inst->getOperand(0) == value) ||
        (opcode == llvm::Instruction::CondBr &&
         llvm::cast<llvm::CondBrInst>(inst)->getCondition() == value)) {
      controls.insert(user);
    }
    if (opcode == llvm::Instruction::And || opcode == llvm::Instruction::Or ||
        opcode == llvm::Instruction::Xor ||
        opcode == llvm::Instruction::Freeze ||
        opcode == llvm::Instruction::PHI ||
        opcode == llvm::Instruction::Select) {
      if (inst->getType()->isIntegerTy() &&
          inst->getType()->getIntegerBitWidth() == 1) {
        count_controls(region, user, controls, visited_values, visited_blocks);
      }
    }
  }
}

/* Reachability from `start` to `goal` with one block removed: proves an escaping value has no
 * other path after the join, and detects a loop (start reachable from the join). */
bool reaches_block_without(const FunctionGraph &graph, Block start, Block goal,
                           Block excluded) {
  Blocks pending{start};
  std::unordered_set<Block> visited;
  while (!pending.empty()) {
    const auto block = pending.back();
    pending.pop_back();
    if (block == excluded || !visited.insert(block).second)
      continue;
    if (block == goal)
      return true;
    const auto &successors = graph.successors.at(block);
    pending.insert(pending.end(), successors.begin(), successors.end());
  }
  return false;
}

/* Harmless use: an incoming edge of a join phi whose predecessor is inside the region; the phi
 * merge rewrites exactly those. */
bool is_region_exit_use(const llvm::Use &use, Value value, const Region &region,
                        const std::unordered_map<Block, bool> &visited) {
  auto *phi = llvm::dyn_cast<llvm::PHINode>(value);
  if (phi == nullptr || phi->getParent() != region.join)
    return false;
  for (unsigned i = 0; i < phi->getNumIncomingValues(); ++i) {
    if (&phi->getOperandUse(i) == &use)
      return visited.count(phi->getIncomingBlock(i)) != 0;
  }
  return false;
}

/* Boundary check: the region is entered only through `start`, no interior block is named by
 * `blockaddress`, and every escaping value is safe -- either the join is closed or the escaping
 * block is the only path from start to join. Escaping values land in `live_out`; `repeated`
 * records whether the region is a loop body. */
bool check_region_boundaries(const FunctionGraph &graph, Region &region,
                             const std::unordered_map<Block, bool> &visited) {
  const auto start = region.start;
  const auto join = region.join;
  bool closed_join = true;
  for (auto *predecessor : graph.predecessors.at(join)) {
    if (visited.count(predecessor))
      region.exits.push_back(predecessor);
    else
      closed_join = false;
  }
  for (auto *block : region.blocks) {
    if (block != start) {
      for (auto *predecessor : graph.predecessors.at(block)) {
        if (!visited.count(predecessor))
          return false;
      }
    }
    for (llvm::Use &use : block->uses()) {
      if (llvm::isa<llvm::BlockAddress>(use.getUser()))
        return false;
    }
    auto *inst = block == start ? region.first : &*block->begin();
    for (; inst; inst = inst->getNextNode()) {
      bool escapes = false;
      for (llvm::Use &use : inst->uses()) {
        auto *user = use.getUser();
        if (!llvm::isa<llvm::Instruction>(user))
          return false;
        if (in_region(user, region, visited))
          continue;
        if (is_region_exit_use(use, user, region, visited))
          continue;
        escapes = true;
      }
      if (!escapes)
        continue;
      /* There can be no other way to reach a use after the join with its value undefined. */
      if (!closed_join || reaches_block_without(graph, start, join, block))
        return false;
      region.live_out.push_back(inst);
    }
  }
  region.repeated = reaches_block_without(graph, join, start, nullptr);
  return true;
}
/* Single tier: one source compared against >=2 constants in a closed region. Collection gets
 * half the budget so the clones still fit. */
std::optional<Region> analyze_region(const FunctionGraph &graph, Value root,
                                     Block join, std::size_t budget) {
  auto *first = region_entry(root);
  if (first == nullptr)
    return std::nullopt;
  Region region(first, join);
  std::unordered_map<Block, bool> visited;
  if (region.start == join ||
      !collect_region(graph, region, region.start, visited, budget / 2)) {
    return std::nullopt;
  }
  /* Every in-region comparison of `root` is a case; the selects and branches it drives are its
   * controls. */
  std::unordered_set<Value> controls;
  std::unordered_set<Value> visited_values;
  for (llvm::Use &use : root->uses()) {
    auto *compare = use.getUser();
    if (!in_region(compare, region, visited))
      continue;
    if (auto *constant = compared_constant(compare, root)) {
      region.cases.emplace(
          llvm::cast<llvm::ConstantInt>(constant)->getZExtValue(), constant);
      count_controls(region, compare, controls, visited_values, visited);
    }
  }
  region.controls = controls.size();
  /* Needs 2..kMaxCases cases, >=2 controls, a closed region and clones that fit the budget. */
  if (region.cases.size() < 2 || region.cases.size() > kMaxCases ||
      region.controls < 2 ||
      region.cases.size() > budget / region.instructions ||
      !check_region_boundaries(graph, region, visited))
    return std::nullopt;
  const auto added = region.cases.size() * (region.instructions + 1) +
                     region.live_out.size() + 2;
  if (added > budget)
    return std::nullopt;
  return region;
}

/* Single tier search: every integer instruction is a source and every block a join; the
 * best-scoring closed region wins. Without any `tc.hotcycle` annotation the hot gate stays off. */
std::optional<Region> find_region(llvm::Module *module,
                                  llvm::Function *only = nullptr) {
  std::optional<Region> best;
  llvm::Module *M = module != nullptr ? module : only->getParent();
  for (llvm::Function &function : *M) {
    if (only != nullptr && &function != only)
      continue;
    if (function.empty())
      continue;
    const FunctionGraph graph(function);
    const bool hot_gate = function_has_hot(graph);
    for (auto *block : graph.blocks) {
      if (hot_gate && !block_has_hot(block))
        continue;
      for (auto *root = &*block->begin(); root; root = root->getNextNode()) {
        auto *type = root->getType();
        if (!type->isIntegerTy() || type->getIntegerBitWidth() > 64 ||
            root->isTerminator() || llvm::isa<llvm::PHINode>(root))
          continue;
        std::unordered_set<Value> constants;
        for (llvm::Use &use : root->uses()) {
          if (auto *value = compared_constant(use.getUser(), root))
            constants.insert(value);
        }
        if (constants.size() < 2)
          continue;
        for (auto *join : graph.blocks) {
          auto region = analyze_region(graph, root, join, kInstructionBudget);
          if (region && (!best || region->score() > best->score()))
            best = std::move(region);
        }
      }
    }
  }
  return best;
}

/* `(source & mask) == constant` (`!=` allowed): the mask is non-zero and at most
 * `kMaxClusterBits` bits wide, the constant lies inside it. `source` is returned so the caller
 * can group by it. */
std::optional<MaskTest> masked_test(Value compare, Value &source) {
  const auto *icmp = llvm::dyn_cast<llvm::ICmpInst>(compare);
  if (icmp == nullptr)
    return std::nullopt;
  const auto predicate = icmp->getPredicate();
  if (predicate != llvm::CmpInst::ICMP_EQ &&
      predicate != llvm::CmpInst::ICMP_NE)
    return std::nullopt;
  Value masked = icmp->getOperand(0);
  Value constant = icmp->getOperand(1);
  if (llvm::isa<llvm::ConstantInt>(masked))
    std::swap(masked, constant);
  auto *literal_constant = llvm::dyn_cast<llvm::ConstantInt>(constant);
  auto *and_inst = llvm::dyn_cast<llvm::Instruction>(masked);
  if (literal_constant == nullptr ||
      literal_constant->getType()->getIntegerBitWidth() > 64 ||
      and_inst == nullptr || and_inst->getOpcode() != llvm::Instruction::And) {
    return std::nullopt;
  }
  source = and_inst->getOperand(0);
  Value literal = and_inst->getOperand(1);
  if (llvm::isa<llvm::ConstantInt>(source))
    std::swap(source, literal);
  auto *literal_int = llvm::dyn_cast<llvm::ConstantInt>(literal);
  if (literal_int == nullptr)
    return std::nullopt;
  const auto mask = literal_int->getZExtValue();
  const auto bits = literal_constant->getZExtValue();
  if (mask == 0 || std::popcount(mask) > kMaxClusterBits ||
      (bits & ~mask) != 0) {
    return std::nullopt;
  }
  return MaskTest{compare, mask, bits, predicate == llvm::CmpInst::ICMP_NE};
}

/* Enumerate the key space and group keys by outcome vector (one bit per test). The largest
 * class becomes `default_class`: the `switch` default already covers it, so it is not cloned. */
bool collect_classes(MaskCluster &cluster) {
  std::size_t default_size = 0;
  for (std::uint64_t key = cluster.mask;; key = (key - 1) & cluster.mask) {
    std::uint64_t outcomes = 0;
    for (std::size_t i = 0; i < cluster.tests.size(); ++i) {
      const auto &test = cluster.tests[i];
      if (((key & test.mask) == test.constant) != test.negated) {
        outcomes |= std::uint64_t{1} << i;
      }
    }
    auto &keys = cluster.classes[outcomes];
    keys.push_back(key);
    if (cluster.classes.size() > kMaxClusterClasses)
      return false;
    if (keys.size() > default_size) {
      cluster.default_class = outcomes;
      default_size = keys.size();
    }
    if (key == 0)
      break;
  }
  const auto explicit_keys =
      (std::size_t{1} << std::popcount(cluster.mask)) - default_size;
  return cluster.classes.size() > 1 && explicit_keys <= kMaxClusterCaseKeys;
}
/* Clustered tier: several masks over one source merge into one key space, so one key
 * comparison replaces the whole chain of tests. */
std::optional<Region> find_cluster_region(llvm::Module *module,
                                          llvm::Function *only = nullptr) {
  std::optional<Region> best;
  const auto score = [](const Region &region) {
    return std::tuple(
        region.repeated, region.controls,
        -static_cast<long long>((region.cluster->classes.size() - 1) *
                                region.instructions));
  };
  llvm::Module *M = module != nullptr ? module : only->getParent();
  for (llvm::Function &function : *M) {
    if (only != nullptr && &function != only)
      continue;
    if (function.empty())
      continue;
    const FunctionGraph graph(function);
    const bool hot_gate = function_has_hot(graph);
    /* Masked tests of the function grouped by source: only tests over the same value can share
     * a key space. */
    std::unordered_map<Value, std::vector<MaskTest>> by_source;
    for (auto *block : graph.blocks) {
      for (auto *inst = &*block->begin(); inst; inst = inst->getNextNode()) {
        Value source = nullptr;
        if (const auto test = masked_test(inst, source))
          by_source[source].push_back(*test);
      }
    }
    for (auto *block : graph.blocks) {
      if (hot_gate && !block_has_hot(block))
        continue;
      for (auto *first = &*block->begin(); first;
           first = first->getNextNode()) {
        Value source = nullptr;
        const auto first_test = masked_test(first, source);
        if (!first_test)
          continue;
        const auto &tests = by_source.at(source);
        /* Candidate masks are unions of this test's mask with an overlapping one: disjoint masks
         * cannot share a key. The union must stay inside `kMaxClusterBits`. */
        std::vector<std::uint64_t> unions;
        for (const auto &test : tests) {
          const auto combined = first_test->mask | test.mask;
          if (test.mask != first_test->mask &&
              (test.mask & first_test->mask) != 0 &&
              std::popcount(combined) <= kMaxClusterBits &&
              std::ranges::find(unions, combined) == unions.end()) {
            unions.push_back(combined);
          }
        }
        if (unions.empty())
          continue;
        for (auto *join : graph.blocks) {
          Region region(first, join);
          std::unordered_map<Block, bool> visited;
          if (block == join || !collect_region(graph, region, block, visited,
                                               kInstructionBudget / 2))
            continue;
          /* Keep tests whose mask fits the candidate and which live inside the region; the
           * cluster only pays off with at least two different masks. */
          for (auto mask : unions) {
            MaskCluster cluster{source, mask, {}, {}, 0};
            std::unordered_set<Value> controls;
            std::unordered_set<Value> visited_values;
            bool different_masks = false;
            for (const auto &test : tests) {
              if ((test.mask & ~mask) != 0 ||
                  !in_region(test.compare, region, visited)) {
                continue;
              }
              cluster.tests.push_back(test);
              different_masks |= test.mask != first_test->mask;
              count_controls(region, test.compare, controls, visited_values,
                             visited);
            }
            if (!different_masks || cluster.tests.size() > kMaxClusterTests ||
                controls.size() < 2)
              continue;
            if (!collect_classes(cluster))
              continue;
            auto candidate = region;
            candidate.controls = controls.size();
            if (!check_region_boundaries(graph, candidate, visited))
              continue;
            /* Clone budget: classes - 1 clones of the region plus the live-out phis. */
            const auto clones = cluster.classes.size() - 1;
            const auto added = clones * (candidate.instructions + 1) +
                               candidate.live_out.size() + 2;
            if (added > kInstructionBudget)
              continue;
            candidate.cluster = std::move(cluster);
            if (!best || score(candidate) > score(*best))
              best = std::move(candidate);
          }
        }
      }
    }
  }
  return best;
}

/* The pre-folding budget bounds compile time even if no clone simplifies. */
constexpr std::size_t kMaxFieldInstructions = 2048;
constexpr std::size_t kMaxFieldCopies = 128;
constexpr std::size_t kFieldBudget = 98304;

/* Bits the packed key needs: from the lowest set bit to the highest. */
unsigned span(std::uint64_t mask) {
  return static_cast<unsigned>(std::bit_width(mask >> std::countr_zero(mask)));
}

/* Enumerate the keys to clone for the field tier and decide whether a packed `extra` field
 * folds into the same key. Exhaustive enumeration is allowed only for `popcount(mask) <= 6` and
 * never for a padded field, so an unreachable value always keeps the `default` path. */
bool plan_keys(Region &r) {
  std::uint64_t singles = 0;
  std::map<std::uint64_t, std::uint64_t> gated;
  std::vector<std::pair<std::uint64_t, std::uint64_t>> patterns;
  /* Pass 1: collect (a) single-bit fields tested on their own (candidates for `extra`), (b) the
   * multi-bit patterns bounding the key set and (c) gated subdecoders
   * `select(field == k, field & bits)`, whose `bits` fold into the key space under key `k`. */
  for (auto *block : r.blocks) {
    for (auto *i = block == r.start ? r.first : &*block->begin(); i;
         i = i->getNextNode()) {
      const unsigned op = i->getOpcode();
      if (op == llvm::Instruction::Trunc || op == llvm::Instruction::And) {
        auto field = field_dispatch_field_for(i);
        if (field && field->source == r.field &&
            std::has_single_bit(field->mask))
          singles |= field->mask;
      }
      if (op == llvm::Instruction::Select) {
        auto *select = llvm::cast<llvm::SelectInst>(i);
        const auto *cond =
            llvm::dyn_cast<llvm::ICmpInst>(select->getCondition());
        const auto *constant =
            cond != nullptr
                ? llvm::dyn_cast<llvm::ConstantInt>(cond->getOperand(1))
                : nullptr;
        if (cond != nullptr && constant != nullptr) {
          const auto pred = cond->getPredicate();
          if (pred == llvm::CmpInst::ICMP_EQ ||
              pred == llvm::CmpInst::ICMP_NE) {
            auto guard = field_dispatch_field_for(cond->getOperand(0));
            auto arm = field_dispatch_field_for(
                select->getOperand(pred == llvm::CmpInst::ICMP_EQ ? 1 : 2));
            if (guard && guard->source == r.field && guard->mask == r.mask &&
                arm && arm->source == r.field && !(arm->mask & r.mask)) {
              auto key = constant->getZExtValue() << guard->shift;
              gated[key] |= arm->mask;
            }
          }
        }
      }
      /* A `switch` on the field tests each case constant for equality; collect them like
       * `icmp eq/ne`. */
      if (op == llvm::Instruction::Switch) {
        auto *sw = llvm::cast<llvm::SwitchInst>(i);
        auto field = field_dispatch_field_for(sw->getCondition());
        if (field && field->source == r.field) {
          if (std::has_single_bit(field->mask))
            singles |= field->mask;
          if (!(field->mask & ~r.mask) &&
              std::popcount(r.mask ^ field->mask) <= 2) {
            for (auto &c : sw->cases()) {
              const auto *ci =
                  llvm::dyn_cast<llvm::ConstantInt>(c.getCaseValue());
              if (ci != nullptr)
                patterns.emplace_back(field->mask, ci->getZExtValue()
                                                       << field->shift);
            }
          }
        }
        continue;
      }
      if (op != llvm::Instruction::ICmp)
        continue;
      const auto *icmp = llvm::cast<llvm::ICmpInst>(i);
      const auto *constant =
          llvm::dyn_cast<llvm::ConstantInt>(icmp->getOperand(1));
      if (constant == nullptr)
        continue;
      auto field = field_dispatch_field_for(icmp->getOperand(0));
      if (!field || field->source != r.field)
        continue;
      if (std::has_single_bit(field->mask))
        singles |= field->mask;
      /* Expand a partial test into at most four primary keys. */
      if ((field->mask & ~r.mask) || std::popcount(r.mask ^ field->mask) > 2)
        continue;
      patterns.emplace_back(field->mask, constant->getZExtValue()
                                             << field->shift);
    }
  }
  /* Pass 2: expand the key space, keeping the clone count inside `kMaxFieldCopies` and
   * `kFieldBudget`. */
  const auto limit =
      std::min(kMaxFieldCopies, kFieldBudget / (r.instructions + 2));
  for (auto key = r.mask;; key = (key - 1) & r.mask) {
    /* A padded field carries the sentinel bit in its mask (`en ? 8 : field`), so exhaustive
     * enumeration would clone unreachable values; keep only the keys a comparison pattern hits. */
    bool match = !r.padded && std::popcount(r.mask) <= 6;
    for (auto [mask, bits] : patterns)
      match |= (key & mask) == bits;
    if (match)
      r.keys.push_back(key);
    if (!key)
      break;
  }
  if (r.keys.size() < 2 || r.keys.size() > limit)
    return false;

  /* Pass 3: pick the packed `extra` field from disjoint single-bit enables whose span fits the
   * original integer; at most four bits, and the key count stays under `limit`. */
  singles &= ~r.mask;
  while (singles) {
    const auto start = std::countr_zero(singles);
    const auto len = std::min(std::countr_one(singles >> start), 4);
    if (len >= 2 && len > std::popcount(r.extra) &&
        span(r.mask) + static_cast<unsigned>(len) <=
            r.field->getType()->getIntegerBitWidth() &&
        (r.keys.size() << len) <= limit) {
      r.extra = ((std::uint64_t{1} << len) - 1) << start;
    }
    singles &= singles - 1;
  }
  /* A gated subdecoder is only taken when its guard is already a key, its span is narrower than
   * the packed one and it is dense enough not to blow up the key count. */
  if (!r.extra) {
    for (auto [key, bits] : gated) {
      if (std::ranges::find(r.keys, key) == r.keys.end() || span(bits) < 2 ||
          span(bits) > 6 || std::popcount(bits) <= std::popcount(r.extra) ||
          span(bits) != static_cast<unsigned>(std::popcount(bits)) ||
          span(bits) + span(r.mask) >
              r.field->getType()->getIntegerBitWidth() ||
          r.keys.size() + (std::size_t{1} << span(bits)) - 1 > limit)
        continue;
      r.extra = bits;
      r.extra_guard = key;
    }
  }

  /* Pass 4: cross `extra` with the primary keys. Keys whose primary part is not the guard carry
   * no extra bits, so the ungated variants stay reachable. */
  if (r.extra) {
    const auto primary = std::move(r.keys);
    r.keys.clear();
    for (auto k = r.mask | r.extra;; k = (k - 1) & (r.mask | r.extra)) {
      const auto main = k & r.mask;
      if (r.extra_guard && main != *r.extra_guard && (k & r.extra))
        continue;
      if (std::ranges::find(primary, main) != primary.end())
        r.keys.push_back(k);
      if (!k)
        break;
    }
  }
  return true;
}

/* One field-mode candidate as the diagnostics see it: the numbers are computed before the hot
 * and score filters, so a rejected candidate can still report them. */
struct FieldCandidate {
  Value source;
  Block block;
  /* Only for exact matching against `best`; not logged. */
  std::uint64_t mask = 0;
  std::size_t cases = 0;
  std::size_t controls = 0;
  std::size_t dup = 0;
  /* `cold` = hot gate; `low` = score<3; `skip` = a higher score exists; `novalid` =
   * region/plan_keys failed; `valid` = passed but may be outranked. The chosen one is `*`. */
  std::string status;
  bool chosen = false;
};

/* Evaluate one field candidate with the same region / plan_keys machinery as the top-level
 * selection. The longest region wins; `r.instructions < 80` is the floor below which the
 * dispatch costs more than it saves. */
std::optional<Region> evaluate_field(const FunctionGraph &graph, Block block,
                                     const Field &field, std::size_t score) {
  std::optional<Region> longest;
  for (auto *join : graph.blocks) {
    if (block == join)
      continue;
    auto *first = region_entry(field.source);
    if (first == nullptr)
      continue;
    Region r(first, join);
    r.field = field.source;
    r.mask = field.mask;
    r.padded = field.padded;
    r.controls = score;
    std::unordered_map<Block, bool> visited;
    if (!collect_region(graph, r, block, visited, kMaxFieldInstructions) ||
        r.instructions < 80 ||
        (longest && r.instructions <= longest->instructions) ||
        !check_region_boundaries(graph, r, visited) || !r.repeated ||
        r.exits.empty())
      continue;
    longest = std::move(r);
  }
  if (longest && plan_keys(*longest))
    return longest;
  return std::nullopt;
}
/* Emit `cases-controls-dup[-status]`: the chosen candidate (`*`) plus the top four others by
 * score. Names and block numbers stay out of the log. */
std::string format_field_candidates(const std::vector<FieldCandidate> &all) {
  const auto status_rank = [](const std::string &status) {
    if (status == "valid")
      return 0;
    if (status == "cold")
      return 1;
    if (status == "novalid")
      return 2;
    if (status == "skip")
      return 3;
    if (status == "low")
      return 4;
    return 5;
  };

  std::vector<const FieldCandidate *> sorted;
  sorted.reserve(all.size());

  for (const auto &candidate : all)
    sorted.push_back(&candidate);
  std::sort(sorted.begin(), sorted.end(),
            [&](const FieldCandidate *a, const FieldCandidate *b) {
              if (a->chosen != b->chosen)
                return a->chosen;
              if (a->controls != b->controls)
                return a->controls > b->controls;
              if (a->cases != b->cases)
                return a->cases > b->cases;
              if (a->dup != b->dup)
                return a->dup > b->dup;
              return status_rank(a->status) < status_rank(b->status);
            });

  std::vector<const FieldCandidate *> shown;
  std::set<std::tuple<std::size_t, std::size_t, std::size_t>> seen;
  for (const FieldCandidate *candidate : sorted) {
    if (!candidate->chosen)
      continue;
    shown.push_back(candidate);
    seen.insert({candidate->cases, candidate->controls, candidate->dup});
  }

  std::size_t extra = 0;
  for (const FieldCandidate *candidate : sorted) {
    if (candidate->chosen)
      continue;
    /* Candidates with identical counters tell the decision nothing apart, keep only one. */
    if (!seen.insert({candidate->cases, candidate->controls, candidate->dup})
             .second)
      continue;
    if (extra++ >= 4)
      break;
    shown.push_back(candidate);
  }

  std::string out;
  for (const FieldCandidate *candidate : shown) {
    if (!out.empty())
      out += ',';
    if (candidate->chosen)
      out += '*';
    out += std::to_string(candidate->cases);
    out += '-';
    out += std::to_string(candidate->controls);
    out += '-';
    out += std::to_string(candidate->dup);
    if (!candidate->chosen && !candidate->status.empty()) {
      out += '-';
      out += candidate->status;
    }
  }
  return out;
}

/* Field tier search: a block with more than one predecessor starts a mux tree; every comparison
 * of a >=2-bit field defined in that same block is a candidate, and it needs >=3 controlled
 * comparisons to be evaluated at all. */
std::optional<Region>
find_field_region(llvm::Module *module, llvm::Function *only = nullptr,
                  std::vector<FieldCandidate> *candidates_out = nullptr) {
  std::optional<Region> best;
  std::vector<FieldCandidate> candidates;
  llvm::Module *M = module != nullptr ? module : only->getParent();
  for (llvm::Function &function : *M) {
    if (only != nullptr && &function != only)
      continue;
    if (function.empty())
      continue;
    const FunctionGraph graph(function);
    const bool hot_gate = function_has_hot(graph);
    /* Field tests can be spread over several blocks (HIR LCM's ternary expansion + sinking turns
     * some into `switch`es), so the same-block score alone under-counts the tree. Collect every
     * `icmp eq/ne` and `switch` case constant on a field value in the function. */
    std::vector<Field> all_tests;
    for (auto *b : graph.blocks) {
      for (auto *i = &*b->begin(); i; i = i->getNextNode()) {
        if (auto *icmp = llvm::dyn_cast<llvm::ICmpInst>(i)) {
          const auto pred = icmp->getPredicate();
          if (pred != llvm::CmpInst::ICMP_EQ && pred != llvm::CmpInst::ICMP_NE)
            continue;
          if (!llvm::isa<llvm::ConstantInt>(icmp->getOperand(1)))
            continue;
          if (auto f = field_dispatch_field_for(icmp->getOperand(0)))
            all_tests.push_back(*f);
        } else if (auto *sw = llvm::dyn_cast<llvm::SwitchInst>(i)) {
          if (auto f = field_dispatch_field_for(sw->getCondition())) {
            for (unsigned k = 0; k < sw->getNumCases(); ++k)
              all_tests.push_back(*f);
          }
        }
      }
    }
    for (auto *block : graph.blocks) {
      if (graph.predecessors.at(block).size() < 2)
        continue;
      const bool hot = block_has_hot(block);
      std::vector<Field> fields;
      for (auto *i = &*block->begin(); i; i = i->getNextNode()) {
        const auto *icmp = llvm::dyn_cast<llvm::ICmpInst>(i);
        if (icmp == nullptr ||
            !llvm::isa<llvm::ConstantInt>(icmp->getOperand(1)))
          continue;
        auto field = field_dispatch_field_for(icmp->getOperand(0));
        if (field &&
            llvm::cast<llvm::Instruction>(field->source)->getParent() == block)
          fields.push_back(*field);
      }
      std::set<std::pair<Value, std::uint64_t>> recorded;
      for (auto field : fields) {
        if (std::popcount(field.mask) < 2)
          continue;
        std::size_t score = 0;
        for (auto other : fields) {
          if (field.source == other.source && !(other.mask & ~field.mask))
            ++score;
        }
        /* Fallback for a block with too few local tests: score against every function-wide field
         * test sharing the source with a subset mask. */
        if (score < 3) {
          score = 0;
          for (const auto &other : all_tests) {
            if (field.source == other.source && !(other.mask & ~field.mask))
              ++score;
          }
        }
        /* Evaluate first, filter afterwards, so a skipped candidate still reports its
         * `cases-controls-dup`. Cold blocks are the exception: once the function carries a hot
         * annotation they are known-irrelevant and recorded as `0-<score>-0-cold` instead. */
        const bool cold = hot_gate && !hot;
        std::optional<Region> evaluated;
        if (score >= 3 && !cold)
          evaluated = evaluate_field(graph, block, field, score);
        const std::size_t cand_cases = evaluated ? evaluated->keys.size() : 0;
        const std::size_t cand_dup =
            evaluated ? cand_cases * evaluated->instructions : 0;
        /* The same (source, mask) shows up once per icmp in `fields`; the diagnostics record it
         * once while the score still counts the whole list. */
        const bool is_new = recorded.insert({field.source, field.mask}).second;
        if (is_new) {
          candidates.push_back({field.source, block, field.mask, cand_cases,
                                score, cand_dup, "", false});
        }
        const auto mark = [&](const char *status) {
          if (is_new)
            candidates.back().status = status;
        };
        if (cold) {
          mark("cold");
          continue;
        }
        if (score < 3) {
          mark("low");
          continue;
        }
        if (!evaluated) {
          mark("novalid");
          continue;
        }
        if (best) {
          const FieldValue candidate{score, cand_cases, cand_dup};
          const FieldValue current{best->controls, best->keys.size(),
                                   best->keys.size() * best->instructions};
          if (!field_dispatch_candidate_beats(candidate, current)) {
            mark("skip");
            continue;
          }
        }
        best = std::move(*evaluated);
        mark("valid");
      }
    }
  }
  if (best) {
    for (auto &candidate : candidates) {
      /* One block/source may yield several mask candidates; the mask has to be compared too, or
       * all of them would be marked chosen. */
      if (candidate.block == best->start && candidate.source == best->field &&
          candidate.mask == best->mask) {
        candidate.chosen = true;
        candidate.status.clear();
      }
    }
  }
  if (candidates_out != nullptr)
    *candidates_out = std::move(candidates);
  return best;
}
/* A loop latch can hold the final muxes and the stop condition. Its terminator stays in place,
 * so the tail instructions move into a fresh block in front of the join instead of splitting
 * the join. */
bool extend_region(Region &region, llvm::LLVMContext &context) {
  auto *join = region.join;
  auto *function = join->getParent();
  const FunctionGraph graph(*function);
  if (graph.predecessors.at(join).size() != region.exits.size())
    return true;
  auto *term = join->getTerminator();
  auto *end = &*join->begin();
  auto length = region.instructions + 1;
  while (end != term && field_dispatch_can_clone(*end, true)) {
    if (++length > kMaxFieldInstructions ||
        (length + 2) * region.keys.size() > kFieldBudget)
      return true;
    end = end->getNextNode();
  }
  if (end == &*join->begin() || llvm::isa<llvm::PHINode>(end))
    return true;
  for (llvm::Use &use : join->uses()) {
    if (llvm::isa<llvm::BlockAddress>(use.getUser()))
      return true;
  }
  auto *tail = llvm::BasicBlock::Create(context, "field.tail", function, join);
  for (auto *pred : region.exits) {
    auto *branch = pred->getTerminator();
    for (unsigned k = 0; k < branch->getNumSuccessors(); ++k) {
      if (branch->getSuccessor(k) == join)
        branch->setSuccessor(k, tail);
    }
  }
  llvm::IRBuilder<> builder(context);
  builder.SetInsertPoint(tail);
  for (auto *inst = &*join->begin(); inst != end;) {
    auto *next = inst->getNextNode();
    inst->removeFromParent();
    builder.Insert(inst);
    inst = next;
  }
  builder.CreateBr(join);
  Region fresh(region.first, join);
  std::unordered_map<Block, bool> visited;
  FunctionGraph updated(*function);
  fresh.field = region.field;
  if (!collect_region(updated, fresh, fresh.start, visited,
                      kMaxFieldInstructions) ||
      !check_region_boundaries(updated, fresh, visited))
    return false;
  fresh.mask = region.mask;
  fresh.padded = region.padded;
  fresh.extra = region.extra;
  fresh.extra_guard = region.extra_guard;
  fresh.keys = region.keys;
  fresh.controls = region.controls;
  region = std::move(fresh);
  return true;
}

struct Version {
  std::unordered_map<Block, Block> blocks;
  std::unordered_map<Value, Value> values;

  Value value(Value original) const {
    if (auto found = values.find(original); found != values.end())
      return found->second;
    if (auto *block = llvm::dyn_cast<llvm::BasicBlock>(original)) {
      if (auto found = blocks.find(block); found != blocks.end())
        return found->second;
    }
    return original;
  }

  Block block(Block original) const {
    return llvm::cast<llvm::BasicBlock>(value(original));
  }
};

void add_incoming(llvm::PHINode *phi, Value value, Block block) {
  phi->addIncoming(value, block);
}

void copy_incoming(llvm::PHINode *phi, llvm::PHINode *original,
                   const Version &version) {
  for (unsigned i = 0; i < original->getNumIncomingValues(); ++i) {
    add_incoming(phi, version.value(original->getIncomingValue(i)),
                 version.block(original->getIncomingBlock(i)));
  }
}
void specialize(const Region &region, llvm::LLVMContext &context) {
  llvm::IRBuilder<> builder(context);
  auto *function = region.start->getParent();
  auto *first = region.first;
  builder.SetInsertPoint(first);
  Value selector = nullptr;
  Value residual = nullptr;
  Value ungated = nullptr;
  if (region.field) {
    // The dispatch and the residual must see the same value even for undef.
    auto *frozen = builder.CreateFreeze(region.field, "field.frozen");
    const auto literal = [type = frozen->getType()](std::uint64_t n) {
      return integer_literal(type, n);
    };
    selector = builder.CreateAnd(frozen, literal(region.mask), "field.key");
    if (region.extra) {
      auto *part =
          builder.CreateAnd(frozen, literal(region.extra), "field.extra");
      auto *low = builder.CreateLShr(
          selector, literal(std::countr_zero(region.mask)), "field.low");
      auto *high = builder.CreateLShr(
          part, literal(std::countr_zero(region.extra)), "field.high");
      auto *shifted =
          builder.CreateShl(high, literal(span(region.mask)), "field.shift");
      if (region.extra_guard) {
        auto *match = builder.CreateICmpEQ(
            selector, literal(*region.extra_guard), "field.enable");
        shifted =
            builder.CreateSelect(match, shifted, literal(0), "field.enabled");
        ungated =
            builder.CreateAnd(frozen, literal(~region.mask), "field.ungated");
      }
      selector = builder.CreateOr(low, shifted, "field.id");
    }
    residual = builder.CreateAnd(frozen, literal(~(region.mask | region.extra)),
                                 "field.rest");
  } else if (region.cluster) {
    const auto &cluster = *region.cluster;
    // Freeze the dispatch input once. Each version substitutes only the proven comparisons.
    auto *frozen =
        builder.CreateFreeze(cluster.source, "decoder.cluster.frozen");
    selector = builder.CreateAnd(
        frozen, integer_literal(frozen->getType(), cluster.mask),
        "decoder.cluster.key");
  } else {
    auto *root = first->getPrevNode();
    // Switch cannot consume poison. Freeze all uses so case substitutions stay consistent.
    selector = builder.CreateFreeze(root, "decoder.frozen");
    root->replaceAllUsesWith(selector);
    llvm::cast<llvm::FreezeInst>(selector)->setOperand(0, root);
  }

  auto *fallback =
      llvm::BasicBlock::Create(context, "decoder.default", function);
  std::vector<Version> versions;
  std::vector<Values> case_keys;
  std::unordered_map<Value, Value> default_values;

  const auto clone_version = [&](Version version, const std::string &prefix,
                                 Values keys,
                                 std::uint64_t specialization = 0) {
    for (auto *block : region.blocks) {
      const auto label =
          block == region.start ? prefix : prefix + "." + name(block);
      auto *clone = llvm::BasicBlock::Create(context, label, function);
      version.blocks.emplace(block, clone);
      builder.SetInsertPoint(clone);
      if (block == region.start && region.field) {
        auto *bits = integer_literal(selector->getType(), specialization);
        bool skip_extra = region.extra_guard &&
                          (specialization & region.mask) != *region.extra_guard;
        auto *value = builder.CreateOr(skip_extra ? ungated : residual, bits,
                                       "field.specialized");
        version.values.emplace(region.field, value);
      }
      for (auto *inst = block == region.start ? first : &*block->begin(); inst;
           inst = inst->getNextNode()) {
        if (version.values.contains(inst))
          continue;
        Value copy;
        if (auto *phi = llvm::dyn_cast<llvm::PHINode>(inst)) {
          copy = builder.CreatePHI(phi->getType(), 0, "decoder.phi");
        } else {
          copy = inst->clone();
          builder.Insert(copy);
          /* The clone sits at a different position now, so the `tail` hint no longer holds; it is
           * legal to clear. `musttail` was already rejected in `field_dispatch_can_clone()`. */
          if (auto *call = llvm::dyn_cast<llvm::CallInst>(copy))
            call->setTailCallKind(llvm::CallInst::TCK_None);
        }
        version.values.emplace(inst, copy);
      }
    }
    for (const auto &[original, copy] : version.values) {
      if (original == region.field || !llvm::isa<llvm::Instruction>(copy))
        continue;
      if (auto *phi = llvm::dyn_cast<llvm::PHINode>(original)) {
        copy_incoming(llvm::cast<llvm::PHINode>(copy), phi, version);
      } else {
        auto *inst = llvm::cast<llvm::Instruction>(copy);
        for (unsigned i = 0; i < inst->getNumOperands(); ++i) {
          inst->setOperand(i, version.value(inst->getOperand(i)));
        }
      }
    }
    versions.push_back(std::move(version));
    case_keys.push_back(std::move(keys));
  };
  if (region.field) {

    for (auto bits : region.keys) {
      auto key = bits;
      if (region.extra) {
        auto low = (bits & region.mask) >> std::countr_zero(region.mask);
        auto high = (bits & region.extra) >> std::countr_zero(region.extra);
        key = low | (high << span(region.mask));
      }
      clone_version(Version{}, "field." + std::to_string(key),
                    {integer_literal(selector->getType(), key)}, bits);
    }
  } else if (region.cluster) {
    const auto &cluster = *region.cluster;
    for (const auto &[outcomes, keys] : cluster.classes) {
      Version version;
      for (std::size_t i = 0; i < cluster.tests.size(); ++i) {
        auto *compare = cluster.tests[i].compare;
        const bool result = (outcomes & (std::uint64_t{1} << i)) != 0;
        version.values.emplace(compare,
                               integer_literal(compare->getType(), result));
      }
      if (outcomes == cluster.default_class) {
        default_values = std::move(version.values);
        continue;
      }
      Values literals;
      for (auto key : keys)
        literals.push_back(integer_literal(selector->getType(), key));
      clone_version(std::move(version),
                    "decoder.cluster." + std::to_string(outcomes),
                    std::move(literals));
    }
  } else {
    for (const auto &[constant, literal] : region.cases) {
      clone_version(Version{{}, {{selector, literal}}},
                    "decoder.case." + std::to_string(constant), {literal});
    }
  }

  builder.SetInsertPoint(fallback);
  for (auto *inst = first; inst;) {
    auto *next = inst->getNextNode();
    const auto label = name(inst);
    inst->removeFromParent();
    builder.Insert(inst, label);
    inst = next;
  }

  builder.SetInsertPoint(region.start);
  unsigned key_count = 0;
  for (const auto &keys : case_keys)
    key_count += static_cast<unsigned>(keys.size());
  auto *dispatch = builder.CreateSwitch(selector, fallback, key_count);
  for (std::size_t i = 0; i < versions.size(); ++i) {
    for (auto key : case_keys[i]) {
      dispatch->addCase(llvm::cast<llvm::ConstantInt>(key),
                        versions[i].block(region.start));
    }
  }

  const Version original{{{region.start, fallback}}, {}};
  const std::unordered_set<Block> exits(region.exits.begin(),
                                        region.exits.end());
  for (auto *phi = llvm::dyn_cast<llvm::PHINode>(&*region.join->begin());
       phi;) {
    auto *next = llvm::dyn_cast<llvm::PHINode>(phi->getNextNode());
    builder.SetInsertPoint(phi);
    auto *replacement =
        builder.CreatePHI(phi->getType(), 0, "decoder.join.phi");
    copy_incoming(replacement, phi, original);
    for (unsigned i = 0; i < phi->getNumIncomingValues(); ++i) {
      auto *predecessor = phi->getIncomingBlock(i);
      if (!exits.count(predecessor))
        continue;
      for (const auto &version : versions) {
        add_incoming(replacement, version.value(phi->getIncomingValue(i)),
                     version.block(predecessor));
      }
    }
    phi->replaceAllUsesWith(replacement);
    phi->eraseFromParent();
    phi = next;
  }

  std::unordered_set<Block> inside(region.blocks.begin(), region.blocks.end());
  inside.erase(region.start);
  inside.insert(fallback);
  builder.SetInsertPoint(&*region.join->begin());
  for (auto *value : region.live_out) {
    auto *merged = builder.CreatePHI(value->getType(), 0, "decoder.liveout");
    llvm::Use *use = value->use_empty() ? nullptr : &*value->use_begin();
    for (; use != nullptr;) {
      llvm::Use *next_use = use->getNext();
      auto *user = use->getUser();
      auto *parent = llvm::cast<llvm::Instruction>(user)->getParent();
      if (!inside.count(parent) &&
          !(parent == region.join && llvm::isa<llvm::PHINode>(user))) {
        for (unsigned i = 0; i < user->getNumOperands(); ++i) {
          if (&user->getOperandUse(i) == use)
            user->setOperand(i, merged);
        }
      }
      use = next_use;
    }
    for (auto *predecessor : region.exits) {
      add_incoming(merged, value, original.block(predecessor));
      for (const auto &version : versions) {
        add_incoming(merged, version.value(value), version.block(predecessor));
      }
    }
  }
  for (auto *block : region.blocks) {
    if (block == region.start)
      continue;
    for (auto *phi = llvm::dyn_cast<llvm::PHINode>(&*block->begin()); phi;) {
      auto *next = llvm::dyn_cast<llvm::PHINode>(phi->getNextNode());
      for (unsigned i = 0; i < phi->getNumIncomingValues(); ++i) {
        if (phi->getIncomingBlock(i) != region.start)
          continue;
        builder.SetInsertPoint(phi);
        auto *replacement =
            builder.CreatePHI(phi->getType(), 0, "decoder.default.phi");
        copy_incoming(replacement, phi, original);
        phi->replaceAllUsesWith(replacement);
        phi->eraseFromParent();
        break;
      }
      phi = next;
    }
  }
  for (const auto &[compare, outcome] : default_values) {
    compare->replaceAllUsesWith(outcome);
    llvm::cast<llvm::Instruction>(compare)->eraseFromParent();
  }
}
/* Per-function entry: fall back through the tiers Field -> Clustered -> Single. When nothing
 * fires the module is left untouched, byte for byte. */
std::optional<Report> run_on_function(llvm::Function &function) {
  std::vector<FieldCandidate> candidates;
  auto region = find_field_region(nullptr, &function, &candidates);
  const char *mode = region ? "field" : "";
  if (!region) {
    region = find_cluster_region(nullptr, &function);
    mode = region ? "clustered" : "";
  }
  if (!region) {
    region = find_region(nullptr, &function);
    mode = region ? "single" : "";
  }
  if (!region)
    return std::nullopt;
  /* `region_entry` already guarantees a non-phi insertion point; this is the backstop. */
  if (llvm::isa<llvm::PHINode>(region->first))
    return std::nullopt;
  auto &context = function.getContext();
  if (region->field && !extend_region(*region, context))
    return std::nullopt;
  specialize(*region, context);
  const auto cases = region->field     ? region->keys.size()
                     : region->cluster ? region->cluster->classes.size() - 1
                                       : region->cases.size();
  const auto dup = cases * region->instructions;
  /* `extend_region` may have merged the loop tail in; the diagnostics must use the
   * post-extension numbers to agree with the summary `dup`. */
  for (auto &candidate : candidates) {
    if (!candidate.chosen)
      continue;
    candidate.cases = cases;
    candidate.controls = region->controls;
    candidate.dup = dup;
  }
  Report report{cases, region->controls, dup};
  report.mode = mode;
  report.candidates = format_field_candidates(candidates);
  return report;
}

} // namespace

std::optional<DecoderDispatchReport>
version_decoder_dispatch(LLVMModuleRef module, DecoderDispatchMode mode) {
  if (mode == DecoderDispatchMode::Off)
    return std::nullopt;
  auto &M = *llvm::unwrap(module);
  auto region = mode == DecoderDispatchMode::Field ? find_field_region(&M)
                : mode == DecoderDispatchMode::Clustered
                    ? find_cluster_region(&M)
                    : find_region(&M);
  if (!region)
    return std::nullopt;
  /* Same as `run_on_function`: the insertion point must be a non-phi after the last phi. */
  if (llvm::isa<llvm::PHINode>(region->first))
    return std::nullopt;
  if (region->field && !extend_region(*region, M.getContext()))
    return std::nullopt;
  specialize(*region, M.getContext());
  const auto cases = region->field     ? region->keys.size()
                     : region->cluster ? region->cluster->classes.size() - 1
                                       : region->cases.size();
  return DecoderDispatchReport{
      cases, region->controls, cases * region->instructions,
      region->cluster ? region->cluster->tests.size() : 0};
}

llvm::PreservedAnalyses
FieldDispatchPass::run(llvm::Function &F, llvm::FunctionAnalysisManager &) {
  if (F.getName() != target)
    return llvm::PreservedAnalyses::all();
  auto result = run_on_function(F);
  if (!result)
    return llvm::PreservedAnalyses::all();
  if (fired != nullptr)
    *fired = true;
  if (stats != nullptr) {
    /* Counters live in `Report`; the log keeps only the tier that fired and the candidates. */
    if (!result->mode.empty())
      stats->kv.push_back({"mode", result->mode});
    /* Candidate diagnostics: `*` = chosen, `-status` = cold/low/skip/novalid/valid. */
    if (!result->candidates.empty())
      stats->kv.push_back({"cand", result->candidates});
  }
  return llvm::PreservedAnalyses::none();
}

bool FieldDispatchPass::run_on_module(LLVMModuleRef module, Report *report) {
  /* Compat entry (selftest / offline tools): runs the same machinery function by function. The
   * product path goes through `FieldDispatchPass`. */
  Report total{};
  bool any = false;
  auto &M = *llvm::unwrap(module);
  for (llvm::Function &function : M) {
    if (function.empty())
      continue;
    if (auto result = run_on_function(function)) {
      any = true;
      total.cases += result->cases;
      total.controls += result->controls;
      total.duplicated_instructions += result->duplicated_instructions;
      if (!result->mode.empty()) {
        if (!total.mode.empty())
          total.mode += ',';
        total.mode += result->mode;
      }
      if (!result->candidates.empty()) {
        if (!total.candidates.empty())
          total.candidates += ';';
        total.candidates += result->candidates;
      }
    }
  }
  if (!any)
    return false;
  if (report != nullptr)
    *report = total;
  return true;
}

} // namespace simplexc::codegen
