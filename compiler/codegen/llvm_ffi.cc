/* llvm_ffi.cc - implementation of the LLVM-C wrapper declared in llvm_ffi.hh. */
#include "llvm_ffi.hh"

namespace simplexc {

namespace {

/* DWARF type encoding (`DW_ATE_*`); the C API takes a bare unsigned here. */
constexpr unsigned kDwAteAddress = 0x01;

} // namespace

DebugInfo::DebugInfo(LLVMContextRef ctx, LLVMModuleRef mod,
                     const std::string &file)
    : ctx_(ctx) {
  db_ = LLVMCreateDIBuilder(mod);
  file_ = LLVMDIBuilderCreateFile(db_, file.c_str(), file.size(), nullptr, 0);
  /* The CU needs no handle: DIBuilder already attached it to the module's `llvm.dbg.cu` named
     metadata. */
  (void)LLVMDIBuilderCreateCompileUnit(
      db_, LLVMDWARFSourceLanguageC, file_, "compiler", 8, /*isOptimized=*/1,
      nullptr, 0,
      /*RuntimeVer=*/0, nullptr, 0, LLVMDWARFEmissionFull, /*DWOId=*/0,
      /*SplitDebugInlining=*/1, /*DebugInfoForProfiling=*/0, nullptr, 0,
      nullptr, 0);
  /* Subroutine type = no params, no return: codegen only feeds line numbers, and DWARF types for
     * HIR values (i64 bit patterns) would be fake. */
  LLVMMetadataRef int_ty = LLVMDIBuilderCreateBasicType(
      db_, "i64", 3, 64, kDwAteAddress, LLVMDIFlagZero);
  LLVMMetadataRef param_types[] = {int_ty};
  sub_ty_ = LLVMDIBuilderCreateSubroutineType(db_, file_, param_types, 0,
                                              LLVMDIFlagZero);

  LLVMTypeRef i32 = LLVMInt32TypeInContext(ctx);
  LLVMAddModuleFlag(mod, LLVMModuleFlagBehaviorWarning, "Debug Info Version",
                    18, LLVMValueAsMetadata(LLVMConstInt(i32, 3, 0)));
  LLVMAddModuleFlag(mod, LLVMModuleFlagBehaviorWarning, "Dwarf Version", 13,
                    LLVMValueAsMetadata(LLVMConstInt(i32, 4, 0)));
}

DebugInfo::~DebugInfo() {
  /* Finalize before disposing even on the exception path: an un-finalized builder leaks, and this
     * class is the sole owner of the debug info. */
  if (db_ != nullptr) {
    if (!finalized_)
      LLVMDIBuilderFinalize(db_);
    LLVMDisposeDIBuilder(db_);
  }
}

LLVMMetadataRef DebugInfo::attach_subprogram(LLVMValueRef fn,
                                             const std::string &name,
                                             int decl_line) {
  const unsigned line = decl_line >= 1 ? static_cast<unsigned>(decl_line) : 1u;
  LLVMMetadataRef sp = LLVMDIBuilderCreateFunction(
      db_, file_, name.c_str(), name.size(), name.c_str(), name.size(), file_,
      line, sub_ty_,
      /*IsLocalToUnit=*/1, /*IsDefinition=*/1, line, LLVMDIFlagZero,
      /*IsOptimized=*/1);
  LLVMSetSubprogram(fn, sp);
  return sp;
}

void DebugInfo::set_loc(LLVMBuilderRef bd, LLVMMetadataRef scope, int line) {
  if (bd == nullptr)
    return;
  if (scope == nullptr || line < 1) {
    LLVMSetCurrentDebugLocation2(bd, nullptr);
    return;
  }
  const auto key = std::make_pair(scope, line);
  auto it = locs_.find(key);
  if (it == locs_.end()) {
    it = locs_
             .emplace(key, LLVMDIBuilderCreateDebugLocation(
                               ctx_, static_cast<unsigned>(line), /*Column=*/0,
                               scope,
                               /*InlinedAt=*/nullptr))
             .first;
  }
  LLVMSetCurrentDebugLocation2(bd, it->second);
}

void DebugInfo::finalize() {
  if (db_ == nullptr || finalized_)
    return;
  LLVMDIBuilderFinalize(db_);
  finalized_ = true;
}

void init_native_target() {
#if defined(__APPLE__)
  LLVMInitializeAArch64TargetInfo();
  LLVMInitializeAArch64Target();
  LLVMInitializeAArch64TargetMC();
  LLVMInitializeAArch64AsmPrinter();
  /* `asm aarch64 { ... }` emits through the MC assembler; without AsmParser registration
   * emission fails with `Inline asm not supported ... no asm parser`. */
  LLVMInitializeAArch64AsmParser();
#else
  LLVMInitializeX86TargetInfo();
  LLVMInitializeX86Target();
  LLVMInitializeX86TargetMC();
  LLVMInitializeX86AsmPrinter();
  /* Inline asm (`asm x86_64 { ... }`) emits through the MC assembler: without AsmParser
   * registration emission fails with `Inline asm not supported by this streamer because we don't
   * have an asm parser for this target`. The C API leaves AsmParser out of the four standard
   * initializers, so it is called separately here. */
  LLVMInitializeX86AsmParser();
#endif
}

TargetMachine *TargetMachine::create(const char *triple, std::string *err) {
  return create(triple, "", err);
}

TargetMachine *TargetMachine::create(const char *triple, const char *features,
                                     std::string *err) {
  LLVMTargetRef tgt = nullptr;
  Message msg;
  if (LLVMGetTargetFromTriple(triple, &tgt, msg.out())) {
    *err = "GetTargetFromTriple(" + std::string(triple) + "): " + msg.str();
    return nullptr;
  }
  LLVMTargetMachineRef tm = LLVMCreateTargetMachine(
      tgt, triple, "generic", features != nullptr ? features : "",
      LLVMCodeGenLevelDefault, kRelocMode, LLVMCodeModelSmall);
  if (tm == nullptr) {
    *err = "CreateTargetMachine returned NULL";
    return nullptr;
  }
  return new TargetMachine(tm);
}

bool TargetMachine::run_pipeline(const char *pipeline, LLVMModuleRef m,
                                 std::string *err) {
  LLVMPassBuilderOptionsRef opts = LLVMCreatePassBuilderOptions();
  LLVMErrorRef e = LLVMRunPasses(m, pipeline, tm_, opts);
  LLVMDisposePassBuilderOptions(opts);
  if (e != nullptr) {
    *err = std::string("RunPasses(") + pipeline + "): " + error_message(e);
    return false;
  }
  return true;
}

bool TargetMachine::run_default_o2(LLVMModuleRef m, std::string *err) {
  return run_pipeline("default<O2>", m, err);
}

bool TargetMachine::emit_object(LLVMModuleRef m, std::vector<uint8_t> *out,
                                std::string *err) {
  LLVMMemoryBufferRef buf = nullptr;
  Message msg;
  if (LLVMTargetMachineEmitToMemoryBuffer(tm_, m, LLVMObjectFile, msg.out(),
                                          &buf)) {
    *err = "EmitToMemoryBuffer: " + msg.str();
    return false;
  }
  const char *p = LLVMGetBufferStart(buf);
  const size_t n = LLVMGetBufferSize(buf);
  const uint8_t *b = reinterpret_cast<const uint8_t *>(p);
  out->assign(b, b + n);
  LLVMDisposeMemoryBuffer(buf);
  return true;
}

std::string print_module(LLVMModuleRef m) {
  char *s = LLVMPrintModuleToString(m);
  std::string out = s != nullptr ? std::string(s) : std::string();
  LLVMDisposeMessage(s);
  return out;
}

bool verify_module(LLVMModuleRef m, std::string *err) {
  char *s = nullptr;
  if (LLVMVerifyModule(m, LLVMReturnStatusAction, &s)) {
    *err =
        s != nullptr ? std::string(s) : std::string("IR verification failed");
    LLVMDisposeMessage(s);
    return false;
  }
  return true;
}

} // namespace simplexc
