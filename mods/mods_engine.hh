/* mods_engine.hh - engine interface used by the shell: load / drain log / set sink.
 * No extern "C": everything is C++ and linked directly. Only mods_abi.h (plugin
 * ABI) and mods_mmio_handler.hh (resolved by address in ExternResolver) need
 * special linkage. The generated-code MMIO entries tc_mods_mmio_write/read live
 * in mods_mmio_handler.hh; codegen emits their names as externs. */
#pragma once

/* Load plugins and fill the dispatch tables (idempotent, std::call_once).
 * dir == NULL uses <this dylib dir>/mods. Must run on a non-JIT thread: dlopen
 * takes the loader lock. The shell calls it once on the first compile()
 * (InitOnceExecuteOnce / pthread_once), never from DllMain or a constructor.
 * Before init the tables already hold the unclaimed defaults, so no lazy load. */
void tc_mods_init(const char *dir);

/* Drain the ring once per frame from the render thread; each line goes to the
 * sink (shell bridges to support::log_line -> hook.log + panel tap), or stderr
 * when unset. Hot-path JIT callbacks only write the ring. */
void tc_mods_drain_log(void);

/* Set the drain sink (called once by the shell). Only invoked on the drain side
 * (render thread) and may do file IO; never on the JIT hot path. NULL restores
 * the stderr fallback. */
void tc_mods_set_log_sink(void (*sink)(const char *));
