# Compiler tool targets: CLI, AST dump, HIR source view. Not part of the product core.

if(WIN32)
  add_executable(simplexc_cli
    "${SIMPLEXC_ROOT}/compiler/tools/cli/simplexc_cli.cc"
    "${SIMPLEXC_ROOT}/compiler/tools/common/json.cc"
    "${SIMPLEXC_ROOT}/base/config/config.cc"
    ${SIMPLEXC_CORE_SOURCES}
    "${SIMPLEXC_EMBEDDED_PREFIX}"
    ${SIMPLEXC_EXTERN_RESOLVER_SOURCES}
    "${SIMPLEXC_OBJ}/coff.o")
  set_target_properties(simplexc_cli PROPERTIES EXCLUDE_FROM_ALL TRUE)
  target_include_directories(simplexc_cli PRIVATE "${SIMPLEXC_DIR}" "${SIMPLEXC_ROOT}/base/config")
  target_link_libraries(simplexc_cli PRIVATE simplexc_flags LLVM::LLVM bcrypt)
endif()

if(APPLE)
  add_executable(cli_mac
    "${SIMPLEXC_DIR}/tools/cli/cli_mac.cc"
    "${SIMPLEXC_ROOT}/base/config/config.cc"
    "${SIMPLEXC_DIR}/assemble/macho.cc"
    ${SIMPLEXC_CORE_SOURCES}
    ${SIMPLEXC_EXTERN_RESOLVER_SOURCES})
  target_include_directories(cli_mac PRIVATE
    "${SIMPLEXC_DIR}" "${SIMPLEXC_ROOT}/base/config")
  target_link_libraries(cli_mac PRIVATE simplexc_flags LLVM::LLVM mods_engine)
  add_dependencies(cli_mac simplexc_mac_objs)
endif()

# Front-end AST dump (no LLVM).
add_executable(ast_dump
  "${SIMPLEXC_ROOT}/compiler/tools/ast/ast_dump_main.cc"
  "${SIMPLEXC_ROOT}/compiler/tools/ast/ast_dump.cc"
  "${SIMPLEXC_ROOT}/compiler/tools/common/json.cc"
  "${SIMPLEXC_ROOT}/compiler/frontend/decls.cc"
  "${SIMPLEXC_ROOT}/compiler/frontend/lexer.cc"
  "${SIMPLEXC_ROOT}/compiler/frontend/parser.cc"
  "${SIMPLEXC_ROOT}/compiler/frontend/frontend.cc")
target_include_directories(ast_dump PRIVATE "${SIMPLEXC_DIR}/frontend")
simplexc_link_static(ast_dump)
target_link_libraries(ast_dump PRIVATE simplexc_flags)

# HIR text view: frontend + sema + module_build, no LLVM.
set(SIMPLEXC_HIR_SOURCE_SOURCES
  "${SIMPLEXC_ROOT}/compiler/tools/hir/hir_source_main.cc"
  "${SIMPLEXC_ROOT}/compiler/codegen/module_build.cc"
  ${SIMPLEXC_SEMA_SOURCES}
  ${SIMPLEXC_FRONTEND_SOURCES})
add_executable(hir_source EXCLUDE_FROM_ALL ${SIMPLEXC_HIR_SOURCE_SOURCES})
target_include_directories(hir_source PRIVATE "${SIMPLEXC_DIR}" "${SIMPLEXC_ROOT}")
simplexc_link_static(hir_source)
target_link_libraries(hir_source PRIVATE simplexc_flags)

simplexc_set_target_folder(simplexc_cli "compiler/tools")
simplexc_set_target_folder(cli_mac "compiler/tools")
simplexc_set_target_folder(ast_dump "compiler/tools")
simplexc_set_target_folder(hir_source "compiler/tools")
