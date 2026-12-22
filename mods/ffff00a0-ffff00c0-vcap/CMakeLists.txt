add_library(mods_vcap MODULE
  "${CMAKE_CURRENT_LIST_DIR}/vcap_mod.c")
target_include_directories(mods_vcap PRIVATE
  "${MODS_DIR}")
target_compile_options(mods_vcap PRIVATE -O2 -Wall -Werror -fvisibility=hidden)
set_target_properties(mods_vcap PROPERTIES
  PREFIX "" OUTPUT_NAME "vcap" SUFFIX ".so" FOLDER "mods"
  LIBRARY_OUTPUT_DIRECTORY "${SIMPLEXC_BUILD}/mods/ffff00a0-ffff00c0-vcap")
