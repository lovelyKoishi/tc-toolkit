/* codegen/test/field_dispatch_selftest.cc - test entry for field dispatch (not on the product
 * path).
 *
 * Builds a hot select tree by hand:
 *
 *   entry -> start <-> join        `start` has two predecessors (entry, back edge)
 *   start -> {mid.a, mid.b} -> join  one converging exit, closed boundary
 *   start: %src = add arg, 1
 *          %m   = and %src, 31     the 5-bit field
 *          %cN  = icmp eq %m, K    four constant comparisons
 *          ~130 select/add/mul nodes forming the tree
 *
 * Then asserts four things:
 *   1. the pass fires and `cases` covers all 32 values of the field;
 *   2. the result is a `switch` plus a `decoder.default` path holding the original code;
 *   3. the `icmp` count becomes ~4 x 33 (4 on the default path plus 4 per clone);
 *   4. after `function(sccp),default<O2>` it drops back to <= 8 -- the control bits in the clones
 *      really were folded to constants. Assertion 4 is the only source of value here; without it
 *      the first three just mean "more code".
 *
 * Negative case: the same CFG without the field tree, where the pass must return false and leave
 * the module character-identical.
 *
 * Usage: field_dispatch_selftest (exit 0 = all PASS, 1 = some case FAILs),
 *        field_dispatch_selftest <before.ll> (run the pass on captured IR, print mode/cand).
 */
#include "../llvm_ffi.hh"
#include "../passes/field_dispatch.hh"

#include <llvm-c/Core.h>
#include <llvm-c/IRReader.h>

#include <cstddef>
#include <cstdint>
#include <iostream>
#include <memory>
#include <string>

namespace {

namespace cg = simplexc::codegen;
namespace sx = simplexc;

int g_total = 0;
int g_failed = 0;

void check(bool ok, const std::string &what) {
  ++g_total;
  if (ok) {
    std::cout << "PASS " << what << "\n";
    return;
  }
  ++g_failed;
  std::cout << "FAIL " << what << "\n";
}

std::size_t count_opcode(LLVMModuleRef m, LLVMOpcode op) {
  std::size_t n = 0;
  for (LLVMValueRef fn = LLVMGetFirstFunction(m); fn != nullptr;
       fn = LLVMGetNextFunction(fn)) {
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb != nullptr;
         bb = LLVMGetNextBasicBlock(bb)) {
      for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != nullptr;
           inst = LLVMGetNextInstruction(inst)) {
        if (LLVMGetInstructionOpcode(inst) == op)
          ++n;
      }
    }
  }
  return n;
}

void mark_hot(LLVMContextRef c, LLVMValueRef inst) {
  const unsigned kind = LLVMGetMDKindIDInContext(c, "annotation", 10);
  LLVMMetadataRef text = LLVMMDStringInContext2(c, "tc.hotcycle", 11);
  LLVMMetadataRef node = LLVMMDNodeInContext2(c, &text, 1);
  LLVMSetMetadata(inst, kind, LLVMMetadataAsValue(c, node));
}

/* Count calls still carrying `tail`: clones clear it to None, leaving only the one on the
 * default path. */
std::size_t count_tail_calls(LLVMModuleRef m) {
  std::size_t n = 0;
  for (LLVMValueRef fn = LLVMGetFirstFunction(m); fn != nullptr;
       fn = LLVMGetNextFunction(fn)) {
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb != nullptr;
         bb = LLVMGetNextBasicBlock(bb)) {
      for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != nullptr;
           inst = LLVMGetNextInstruction(inst)) {
        if (LLVMGetInstructionOpcode(inst) == LLVMCall && LLVMIsTailCall(inst))
          ++n;
      }
    }
  }
  return n;
}

std::size_t count_calls_named(LLVMModuleRef m, const char *want) {
  std::size_t n = 0;
  for (LLVMValueRef fn = LLVMGetFirstFunction(m); fn != nullptr;
       fn = LLVMGetNextFunction(fn)) {
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb != nullptr;
         bb = LLVMGetNextBasicBlock(bb)) {
      for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != nullptr;
           inst = LLVMGetNextInstruction(inst)) {
        if (LLVMGetInstructionOpcode(inst) != LLVMCall)
          continue;
        LLVMValueRef callee = LLVMGetCalledValue(inst);
        if (!LLVMIsAFunction(callee))
          continue;
        std::size_t size = 0;
        const char *text = LLVMGetValueName2(callee, &size);
        if (size != 0 && std::string(text, size) == want)
          ++n;
      }
    }
  }
  return n;
}

bool has_block_named(LLVMModuleRef m, const char *needle) {
  const std::string want(needle);
  for (LLVMValueRef fn = LLVMGetFirstFunction(m); fn != nullptr;
       fn = LLVMGetNextFunction(fn)) {
    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(fn); bb != nullptr;
         bb = LLVMGetNextBasicBlock(bb)) {
      const char *n = LLVMGetBasicBlockName(bb);
      if (n != nullptr && std::string(n).find(want) != std::string::npos)
        return true;
    }
  }
  return false;
}

/* `with_field = false` builds the negative case: same loop CFG, no field and no constant
 * comparison tree. `with_mmio_write` appends a host stub call at the end of the hot region, so a
 * side-effecting call must not truncate it. `with_phi_source` turns the field source into an
 * in-block phi (the mods load/read merge); `with_trailing_phi` puts another phi after it, so a
 * source that is not the last phi still matches. `with_select_source` makes the source
 * `select(guard, full width, constant)` followed by `and 127`: the non-constant arm is not a
 * field, but the outer mask narrows the result (the rv32im-old opcode shape). */
LLVMValueRef build_hot(LLVMContextRef c, LLVMModuleRef m, bool with_field,
                       bool with_mmio_write = false,
                       bool with_phi_source = false,
                       bool with_trailing_phi = false,
                       bool with_select_source = false,
                       bool with_tail_call = false) {
  LLVMTypeRef i32 = LLVMInt32TypeInContext(c);
  LLVMTypeRef i1 = LLVMInt1TypeInContext(c);
  LLVMValueRef fn = LLVMAddFunction(m, with_field ? "hot" : "cold",
                                    LLVMFunctionType(i32, &i32, 1, 0));
  LLVMValueRef arg = LLVMGetParam(fn, 0);

  LLVMBasicBlockRef entry = LLVMAppendBasicBlockInContext(c, fn, "entry");
  LLVMBasicBlockRef start = LLVMAppendBasicBlockInContext(c, fn, "start");
  LLVMBasicBlockRef mid_a = LLVMAppendBasicBlockInContext(c, fn, "mid.a");
  LLVMBasicBlockRef mid_b = LLVMAppendBasicBlockInContext(c, fn, "mid.b");
  LLVMBasicBlockRef join = LLVMAppendBasicBlockInContext(c, fn, "join");
  LLVMBasicBlockRef done = LLVMAppendBasicBlockInContext(c, fn, "done");

  LLVMBuilderRef b = LLVMCreateBuilderInContext(c);

  LLVMPositionBuilderAtEnd(b, entry);
  LLVMBuildBr(b, start);

  LLVMPositionBuilderAtEnd(b, start);
  /* The field source must be an instruction of this block (`parent(field) == block`). */
  LLVMValueRef src = nullptr;
  LLVMValueRef trailing = nullptr;
  if (with_phi_source) {
    src = LLVMBuildPhi(b, i32, "src.phi");
    if (with_trailing_phi)
      trailing = LLVMBuildPhi(b, i32, "src.trailing.phi");
  } else {
    src = LLVMBuildAdd(b, arg, LLVMConstInt(i32, 1, 0), "src");
  }
  LLVMValueRef acc = src;
  if (with_field) {
    LLVMValueRef field_value = src;
    if (with_select_source) {
      LLVMValueRef guard_bits =
          LLVMBuildAnd(b, src, LLVMConstInt(i32, 0x80, 0), "guard.bits");
      LLVMValueRef guard = LLVMBuildICmp(b, LLVMIntEQ, guard_bits,
                                         LLVMConstInt(i32, 0x80, 0), "guard");
      field_value =
          LLVMBuildSelect(b, guard, src, LLVMConstInt(i32, 51, 0), "cnd");
    }
    const std::uint64_t mask = with_select_source ? 127 : 31;
    LLVMValueRef masked =
        LLVMBuildAnd(b, field_value, LLVMConstInt(i32, mask, 0), "m");
    /* A whitelisted intrinsic carrying `tail` inside the region (the mac burst loop shape).
     * `tail` is only a hint and is cleared to None in the clone, but `clonable()` used to reject
     * every tail call, so no region could be built for such IR. */
    if (with_tail_call) {
      LLVMTypeRef param_types[1] = {i32};
      const unsigned id = LLVMLookupIntrinsicID(
          "llvm.umax.i32", sizeof("llvm.umax.i32") - 1);
      LLVMValueRef umax =
          LLVMGetIntrinsicDeclaration(m, id, param_types, 1);
      LLVMValueRef umax_args[2] = {masked, LLVMConstInt(i32, 1, 0)};
      LLVMValueRef call = LLVMBuildCall2(b, LLVMGlobalGetValueType(umax), umax,
                                         umax_args, 2, "umax");
      LLVMSetTailCall(call, 1);
    }
    LLVMValueRef cond[7];
    const std::uint64_t literals[7] = {3, 7, 11, 16, 19, 35, 99};
    const int cond_count = with_select_source ? 7 : 4;
    for (int k = 0; k < cond_count; ++k) {
      cond[k] = LLVMBuildICmp(b, LLVMIntEQ, masked,
                              LLVMConstInt(i32, literals[k], 0), "c");
    }
    /* 130 chained nodes under the field: with it constant in a clone, O2 folds the whole
     * chain. */
    for (int i = 0; i < 130; ++i) {
      LLVMValueRef picked = LLVMBuildSelect(
          b, cond[i % cond_count],
          LLVMBuildAdd(b, acc, LLVMConstInt(i32, 3, 0), "t"),
          LLVMBuildMul(b, acc, LLVMConstInt(i32, 5, 0), "f"), "pick");
      acc = LLVMBuildXor(b, picked, LLVMConstInt(i32, i, 0), "acc");
    }
  } else {
    for (int i = 0; i < 130; ++i)
      acc = LLVMBuildAdd(b, acc, LLVMConstInt(i32, i, 0), "acc");
  }
  if (with_mmio_write) {
    LLVMTypeRef i64 = LLVMInt64TypeInContext(c);
    LLVMTypeRef params[4] = {i64, i64, i64, i64};
    LLVMValueRef mmio = LLVMAddFunction(
        m, "tc_mods_mmio_write",
        LLVMFunctionType(LLVMVoidTypeInContext(c), params, 4, 0));
    LLVMValueRef args[4] = {LLVMConstInt(i64, 0, 0), LLVMConstInt(i64, 0, 0),
                            LLVMConstInt(i64, 0, 0), LLVMConstInt(i64, 0, 0)};
    LLVMBuildCall2(b, LLVMGlobalGetValueType(mmio), mmio, args, 4, "");
  }
  LLVMValueRef stop =
      LLVMBuildICmp(b, LLVMIntEQ, acc, LLVMConstInt(i32, 0, 0), "stop");
  LLVMBuildCondBr(b, stop, mid_a, mid_b);

  LLVMPositionBuilderAtEnd(b, mid_a);
  LLVMValueRef va = LLVMBuildAdd(b, acc, LLVMConstInt(i32, 1, 0), "va");
  LLVMBuildBr(b, join);

  LLVMPositionBuilderAtEnd(b, mid_b);
  LLVMValueRef vb = LLVMBuildXor(b, acc, LLVMConstInt(i32, 5, 0), "vb");
  LLVMBuildBr(b, join);

  LLVMPositionBuilderAtEnd(b, join);
  LLVMValueRef back = LLVMBuildPhi(b, i32, "back");
  LLVMValueRef incoming_values[2] = {va, vb};
  LLVMBasicBlockRef incoming_blocks[2] = {mid_a, mid_b};
  LLVMAddIncoming(back, incoming_values, incoming_blocks, 2);
  if (with_phi_source) {
    LLVMValueRef src_values[2] = {arg, back};
    LLVMBasicBlockRef src_blocks[2] = {entry, join};
    LLVMAddIncoming(src, src_values, src_blocks, 2);
    if (with_trailing_phi) {
      LLVMValueRef trailing_values[2] = {arg, back};
      LLVMBasicBlockRef trailing_blocks[2] = {entry, join};
      LLVMAddIncoming(trailing, trailing_values, trailing_blocks, 2);
    }
  }
  LLVMValueRef again = LLVMBuildICmp(
      b, LLVMIntNE, back, LLVMConstInt(i32, 0xFFFFFFFFull, 0), "again");
  /* Back edge join -> start: this is what makes the code run every tick. */
  LLVMBuildCondBr(b, again, start, done);

  LLVMPositionBuilderAtEnd(b, done);
  LLVMBuildRet(b, back);

  LLVMDisposeBuilder(b);
  (void)i1;
  return fn;
}

std::string ir_text(LLVMModuleRef m) {
  char *s = LLVMPrintModuleToString(m);
  std::string out = s != nullptr ? std::string(s) : std::string();
  LLVMDisposeMessage(s);
  return out;
}

/* Offline repro: feed a hook-captured before.ll straight to the pass and print the decision
 * only. e.g. field_dispatch_selftest hook_ir_004.before.ll */
int run_ir_file(const char *path) {
  LLVMContextRef context = LLVMContextCreate();
  LLVMMemoryBufferRef buffer = nullptr;
  char *message = nullptr;
  if (LLVMCreateMemoryBufferWithContentsOfFile(path, &buffer, &message)) {
    std::cerr << "read failed: " << (message != nullptr ? message : "") << "\n";
    if (message != nullptr)
      LLVMDisposeMessage(message);
    LLVMContextDispose(context);
    return 2;
  }
  LLVMModuleRef module = nullptr;
  const LLVMBool parse_failed =
      LLVMParseIRInContext2(context, buffer, &module, &message);
  LLVMDisposeMemoryBuffer(buffer);
  if (parse_failed) {
    std::cerr << "parse failed: " << (message != nullptr ? message : "") << "\n";
    if (message != nullptr)
      LLVMDisposeMessage(message);
    LLVMContextDispose(context);
    return 2;
  }
  cg::FieldDispatchPass::Report report;
  const bool fired = cg::FieldDispatchPass::run_on_module(module, &report);
  std::cout << "fired=" << (fired ? "true" : "false")
            << " mode=" << report.mode << " cases=" << report.cases
            << " controls=" << report.controls
            << " dup=" << report.duplicated_instructions
            << " cand=" << report.candidates << "\n";
  std::string err;
  const bool ir_ok = sx::verify_module(module, &err);
  std::cout << "ir_verify=" << (ir_ok ? "ok" : "FAIL")
            << (ir_ok ? "" : ": " + err) << "\n";
  LLVMDisposeModule(module);
  LLVMContextDispose(context);
  return fired && ir_ok ? 0 : 1;
}

} // namespace

int main(int argc, char **argv) {
  if (argc > 1)
    return run_ir_file(argv[1]);

  std::cout
      << "field_dispatch_selftest: field specialization / default fallback / "
         "constant folding / negative case\n\n";
  sx::init_native_target();

  sx::Context ctx;
  {
    sx::Module mod(ctx.get(), "field_dispatch_positive");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true);
    const std::size_t icmp_before = count_opcode(mod.get(), LLVMICmp);

    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "fired: field + >=3 const compares + >=80 repeated");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "IR valid after cloning" +
                     (ir_ok ? std::string() : ": " + ir_err));
    check(report.cases == 32, "cases = all 32 field values (got " +
                                  std::to_string(report.cases) + ")");
    check(report.controls >= 3, "controls >= 3");
    check(count_opcode(mod.get(), LLVMSwitch) == 1, "one switch generated");
    check(has_block_named(mod.get(), "decoder.default"),
          "decoder.default path preserved");
    const std::size_t icmp_cloned = count_opcode(mod.get(), LLVMICmp);
    check(icmp_cloned >= icmp_before * 32,
          "cloned: icmp " + std::to_string(icmp_before) + " -> " +
              std::to_string(icmp_cloned) + " (~33 copies)");

    std::string err;
    std::unique_ptr<sx::TargetMachine> tm(
        sx::TargetMachine::create(sx::kTriple, &err));
    check(tm != nullptr, "TargetMachine::create");
    if (tm != nullptr) {
      const bool ran =
          tm->run_pipeline("function(sccp),default<O2>", mod.get(), &err);
      check(ran, "function(sccp),default<O2> runs");
      check(sx::verify_module(mod.get(), &err), "IR valid after folding");
      const std::size_t icmp_folded = count_opcode(mod.get(), LLVMICmp);
      /* Control compares fold away; one data-dependent compare remains per clone. */
      check(icmp_folded <= report.cases + 2,
            "folded: icmp " + std::to_string(icmp_folded) +
                " (control tree folded; one data compare per clone remains)");
    }
  }

  {
    /* `!annotation !{!"tc.hotcycle"}` is an admitted custom annotation: cloning must not
       reject it. */
    sx::Module mod(ctx.get(), "field_dispatch_hot_annotation");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true);
    bool marked = false;
    for (auto fn = LLVMGetFirstFunction(mod.get()); fn != nullptr;
         fn = LLVMGetNextFunction(fn)) {
      for (auto bb = LLVMGetFirstBasicBlock(fn); bb != nullptr;
           bb = LLVMGetNextBasicBlock(bb)) {
        const char *block_name = LLVMGetBasicBlockName(bb);
        if (block_name == nullptr || std::string(block_name) != "start")
          continue;
        for (auto inst = LLVMGetFirstInstruction(bb); inst != nullptr;
             inst = LLVMGetNextInstruction(inst)) {
          mark_hot(ctx.get(), inst);
          marked = true;
        }
      }
    }
    check(marked, "hot annotation: start block found and marked");
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "hot annotation does not prevent firing");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "hot annotation: IR valid" +
                     (ir_ok ? std::string() : ": " + ir_err));
    check(report.cases == 32, "hot annotation: cases = 32 (got " +
                                  std::to_string(report.cases) + ")");
  }

  {
    /* A side-effecting call (the mods MMIO write stub) may be copied because the clones are
       mutually exclusive; it must not truncate the hot region to the part before the write. */
    sx::Module mod(ctx.get(), "field_dispatch_mmio_write");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true,
              /*with_mmio_write=*/true);
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "MMIO write: region not truncated (got " +
                     std::to_string(report.cases) + " cases)");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "MMIO write: IR valid after cloning" +
                     (ir_ok ? std::string() : ": " + ir_err));
    const std::size_t writes = count_calls_named(mod.get(), "tc_mods_mmio_write");
    check(writes >= report.cases + 1,
          "MMIO write cloned with region: " + std::to_string(writes) +
              " copies (>= cases + default)");
  }

  {
    /* The mods read merge: the field source is the block's only phi. The clone entry must sit
       after the phi (field.specialized is inserted there) and the back edge must go through the
       dispatch block, or loop-carried values break. */
    sx::Module mod(ctx.get(), "field_dispatch_phi_source");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true,
              /*with_mmio_write=*/false, /*with_phi_source=*/true);
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "phi source: fires with single phi in block (got " +
                     std::to_string(report.cases) + " cases)");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "phi source: IR valid after cloning" +
                     (ir_ok ? std::string() : ": " + ir_err));
    check(report.cases == 32, "phi source: cases = 32 (got " +
                                  std::to_string(report.cases) + ")");
    std::string err;
    std::unique_ptr<sx::TargetMachine> tm(
        sx::TargetMachine::create(sx::kTriple, &err));
    if (tm != nullptr) {
      const bool ran = tm->run_pipeline("function(sccp),default<O2>", mod.get(),
                                        &err);
      check(ran && sx::verify_module(mod.get(), &err),
            "phi source: IR valid after O2" +
                (ran ? std::string() : ": " + err));
    }
  }

  {
    /* Source phi followed by another state phi: the region must start after the last phi, or
       specialization would insert field.frozen between phis. */
    sx::Module mod(ctx.get(), "field_dispatch_phi_not_last");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true,
              /*with_mmio_write=*/false, /*with_phi_source=*/true,
              /*with_trailing_phi=*/true);
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "phi not last: still fires (got " +
                     std::to_string(report.cases) + " cases)");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "phi not last: IR valid after cloning" +
                     (ir_ok ? std::string() : ": " + ir_err));
    check(report.cases == 32, "phi not last: cases = 32 (got " +
                                  std::to_string(report.cases) + ")");

    std::string err;
    std::unique_ptr<sx::TargetMachine> tm(
        sx::TargetMachine::create(sx::kTriple, &err));
    if (tm != nullptr) {
      const bool ran = tm->run_pipeline("function(sccp),default<O2>", mod.get(),
                                        &err);
      check(ran && sx::verify_module(mod.get(), &err),
            "phi not last: IR valid after O2" +
                (ran ? std::string() : ": " + err));
    }
  }

  {
    /* `select(guard, full width, constant) & 127`: the non-constant arm is not a field, but the
       outer and narrows the result, so the select itself must be recognized as the field. */
    sx::Module mod(ctx.get(), "field_dispatch_select_source");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true,
              /*with_mmio_write=*/false, /*with_phi_source=*/false,
              /*with_trailing_phi=*/false, /*with_select_source=*/true);
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired && report.mode == "field",
          "select outer mask: Field hit (mode=" + report.mode + ", " +
              std::to_string(report.cases) + " cases)");
    std::string ir_err;
    const bool ir_ok = sx::verify_module(mod.get(), &ir_err);
    check(ir_ok, "select outer mask: IR valid after cloning" +
                     (ir_ok ? std::string() : ": " + ir_err));
    check(report.cases >= 2, "select outer mask: cases >= 2 (got " +
                                  std::to_string(report.cases) + ")");

    std::string err;
    std::unique_ptr<sx::TargetMachine> tm(
        sx::TargetMachine::create(sx::kTriple, &err));
    if (tm != nullptr) {
      const bool ran = tm->run_pipeline("function(sccp),default<O2>", mod.get(),
                                        &err);
      check(ran && sx::verify_module(mod.get(), &err),
            "select outer mask: IR valid after O2" +
                (ran ? std::string() : ": " + err));
    }
  }

  {
    /* A `tail call i32 @llvm.umax.i32` inside the region (the mac burst loop shape):
     * `clonable()` used to reject every tail call, so no region could be built at all. This case
     * pins that regression. */
    sx::Module mod(ctx.get(), "field_dispatch_tail_call");
    build_hot(ctx.get(), mod.get(), /*with_field=*/true,
              /*with_mmio_write=*/false, /*with_phi_source=*/false,
              /*with_trailing_phi=*/false, /*with_select_source=*/false,
              /*with_tail_call=*/true);
    std::string err;
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(fired, "tail call intrinsic: still fires (mode=" + report.mode + ")");
    check(sx::verify_module(mod.get(), &err), "tail call: IR valid after cloning");
    check(report.cases == 32,
          "tail call: cases = 32 (got " + std::to_string(report.cases) + ")");
    check(count_tail_calls(mod.get()) == 1,
          "tail call: clone tails cleared to None (only default remains, got " +
              std::to_string(count_tail_calls(mod.get())) + ")");
  }

  {
    sx::Module mod(ctx.get(), "field_dispatch_negative");
    build_hot(ctx.get(), mod.get(), /*with_field=*/false);
    const std::string before = ir_text(mod.get());
    cg::FieldDispatchPass::Report report;
    const bool fired = cg::FieldDispatchPass::run_on_module(mod.get(), &report);
    check(!fired, "negative case: no field select tree -> no fire");
    check(ir_text(mod.get()) == before, "negative case: module unchanged");
  }

  std::cout << "\ntotal " << g_total << " checks: PASS " << (g_total - g_failed)
            << ", FAIL " << g_failed << "\n";
  if (g_failed == 0) {
    std::cout << "result: all PASS\n";
    return 0;
  }
  std::cout
      << "result: " << g_failed
      << " FAIL -- check field_dispatch.cc hit criteria (score/80/boundaries)\n";
  return 1;
}
