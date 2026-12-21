/*
 * gfx transport platform layer.
 *
 * This file is intentionally self-contained (no emulator/platform.h) so the
 * same thread/mutex/cond implementation can be copied to the tc-compiler MOD.
 */
#ifndef TCM_GFX_PLATFORM_H
#define TCM_GFX_PLATFORM_H

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef void (*gfx_thread_fn_t)(void *arg);

typedef struct {
#if defined(_WIN32) || defined(_WIN64)
  void *handle;
#else
  void *tid; /* pthread_t */
#endif
} gfx_thread_t;

typedef struct {
#if defined(_WIN32) || defined(_WIN64)
  void *cs; /* CRITICAL_SECTION * */
#else
  void *mtx; /* pthread_mutex_t * */
#endif
} gfx_mutex_t;

typedef struct {
#if defined(_WIN32) || defined(_WIN64)
  void *cv; /* CONDITION_VARIABLE * */
#else
  void *cv; /* pthread_cond_t * */
#endif
  int monotonic; /* POSIX: condition variable uses CLOCK_MONOTONIC */
} gfx_cond_t;

bool gfx_thread_create(gfx_thread_t *t, gfx_thread_fn_t fn, void *arg);
void gfx_thread_join(gfx_thread_t *t);

bool gfx_mutex_init(gfx_mutex_t *m);
void gfx_mutex_lock(gfx_mutex_t *m);
void gfx_mutex_unlock(gfx_mutex_t *m);
void gfx_mutex_destroy(gfx_mutex_t *m);

bool gfx_cond_init(gfx_cond_t *c);
void gfx_cond_destroy(gfx_cond_t *c);
void gfx_cond_wait(gfx_cond_t *c, gfx_mutex_t *m);
bool gfx_cond_timedwait(gfx_cond_t *c, gfx_mutex_t *m, uint32_t timeout_ms);
void gfx_cond_signal(gfx_cond_t *c);
void gfx_cond_broadcast(gfx_cond_t *c);

/* Monotonic nanoseconds, used for worker wait deadlines. */
uint64_t gfx_platform_now_ns(void);

#ifdef __cplusplus
}
#endif

#endif /* TCM_GFX_PLATFORM_H */
