#include "gfx_platform.h"

#include <stdlib.h>

#if defined(_WIN32) || defined(_WIN64)
#include <windows.h>
#else
#include <errno.h>
#include <pthread.h>
#include <time.h>
#endif

#if defined(_WIN32) || defined(_WIN64)

typedef struct {
  gfx_thread_fn_t fn;
  void *arg;
} gfx_thread_start_t;

static DWORD WINAPI gfx_thread_trampoline(LPVOID arg) {
  gfx_thread_start_t *s = (gfx_thread_start_t *)arg;
  s->fn(s->arg);
  free(s);
  return 0;
}

bool gfx_thread_create(gfx_thread_t *t, gfx_thread_fn_t fn, void *arg) {
  gfx_thread_start_t *s = (gfx_thread_start_t *)malloc(sizeof(*s));
  if (!s)
    return false;
  s->fn = fn;
  s->arg = arg;
  t->handle = NULL;
  t->handle = CreateThread(NULL, 0, gfx_thread_trampoline, s, 0, NULL);
  if (!t->handle) {
    free(s);
    return false;
  }
  return true;
}

void gfx_thread_join(gfx_thread_t *t) {
  if (t->handle) {
    WaitForSingleObject(t->handle, INFINITE);
    CloseHandle(t->handle);
    t->handle = NULL;
  }
}

bool gfx_mutex_init(gfx_mutex_t *m) {
  m->cs = HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY,
                    sizeof(CRITICAL_SECTION));
  if (!m->cs)
    return false;
  InitializeCriticalSection((CRITICAL_SECTION *)m->cs);
  return true;
}

void gfx_mutex_lock(gfx_mutex_t *m) {
  EnterCriticalSection((CRITICAL_SECTION *)m->cs);
}

void gfx_mutex_unlock(gfx_mutex_t *m) {
  LeaveCriticalSection((CRITICAL_SECTION *)m->cs);
}

void gfx_mutex_destroy(gfx_mutex_t *m) {
  if (m->cs) {
    DeleteCriticalSection((CRITICAL_SECTION *)m->cs);
    HeapFree(GetProcessHeap(), 0, m->cs);
    m->cs = NULL;
  }
}

bool gfx_cond_init(gfx_cond_t *c) {
  c->cv = HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY,
                    sizeof(CONDITION_VARIABLE));
  c->monotonic = 0;
  if (!c->cv)
    return false;
  InitializeConditionVariable((CONDITION_VARIABLE *)c->cv);
  return true;
}

void gfx_cond_destroy(gfx_cond_t *c) {
  if (c->cv) {
    HeapFree(GetProcessHeap(), 0, c->cv);
    c->cv = NULL;
  }
}

void gfx_cond_wait(gfx_cond_t *c, gfx_mutex_t *m) {
  SleepConditionVariableCS((CONDITION_VARIABLE *)c->cv,
                           (CRITICAL_SECTION *)m->cs, INFINITE);
}

bool gfx_cond_timedwait(gfx_cond_t *c, gfx_mutex_t *m, uint32_t timeout_ms) {
  return SleepConditionVariableCS((CONDITION_VARIABLE *)c->cv,
                                  (CRITICAL_SECTION *)m->cs,
                                  (DWORD)timeout_ms) != 0;
}

void gfx_cond_signal(gfx_cond_t *c) {
  WakeConditionVariable((CONDITION_VARIABLE *)c->cv);
}

void gfx_cond_broadcast(gfx_cond_t *c) {
  WakeAllConditionVariable((CONDITION_VARIABLE *)c->cv);
}

uint64_t gfx_platform_now_ns(void) {
  LARGE_INTEGER freq, count;
  uint64_t f, c, whole, rem, frac = 0, ns;
  int i;
  if (!QueryPerformanceFrequency(&freq) || freq.QuadPart <= 0 ||
      !QueryPerformanceCounter(&count))
    return 0;
  f = (uint64_t)freq.QuadPart;
  c = (uint64_t)count.QuadPart;
  /* Split into whole seconds + decimal fraction before scaling: multiplying
   * count by 1e9 overflows uint64 after ~30.7 min at a 10 MHz QPC. */
  whole = c / f;
  rem = c % f;
  if (f <= UINT64_MAX / 10u) {
    for (i = 0; i < 9; i++) {
      rem *= 10u;
      frac = frac * 10u + rem / f;
      rem %= f;
    }
  } else {
    frac = (uint64_t)(((double)rem * 1000000000.0) / (double)f);
  }
  ns = whole * 1000000000ull + frac;
  return ns;
}

#else /* POSIX */

#if defined(__APPLE__)
#define GFX_COND_USE_RELATIVE 1
#elif defined(CLOCK_MONOTONIC) &&                                         \
    (defined(__linux__) || defined(__FreeBSD__) || defined(__NetBSD__) || \
     defined(__OpenBSD__) || defined(__DragonFly__))
#define GFX_COND_USE_MONOTONIC 1
#endif

typedef struct {
  gfx_thread_fn_t fn;
  void *arg;
} gfx_thread_start_t;

static void *gfx_thread_trampoline(void *arg) {
  gfx_thread_start_t *s = (gfx_thread_start_t *)arg;
  s->fn(s->arg);
  free(s);
  return NULL;
}

bool gfx_thread_create(gfx_thread_t *t, gfx_thread_fn_t fn, void *arg) {
  gfx_thread_start_t *s = (gfx_thread_start_t *)malloc(sizeof(*s));
  if (!s)
    return false;
  t->tid = malloc(sizeof(pthread_t));
  if (!t->tid) {
    free(s);
    return false;
  }
  s->fn = fn;
  s->arg = arg;
  if (pthread_create((pthread_t *)t->tid, NULL, gfx_thread_trampoline, s) !=
      0) {
    free(s);
    free(t->tid);
    t->tid = NULL;
    return false;
  }
  return true;
}

void gfx_thread_join(gfx_thread_t *t) {
  if (t->tid) {
    pthread_join(*(pthread_t *)t->tid, NULL);
    free(t->tid);
    t->tid = NULL;
  }
}

bool gfx_mutex_init(gfx_mutex_t *m) {
  m->mtx = malloc(sizeof(pthread_mutex_t));
  if (!m->mtx)
    return false;
  if (pthread_mutex_init((pthread_mutex_t *)m->mtx, NULL) != 0) {
    free(m->mtx);
    m->mtx = NULL;
    return false;
  }
  return true;
}

void gfx_mutex_lock(gfx_mutex_t *m) {
  pthread_mutex_lock((pthread_mutex_t *)m->mtx);
}

void gfx_mutex_unlock(gfx_mutex_t *m) {
  pthread_mutex_unlock((pthread_mutex_t *)m->mtx);
}

void gfx_mutex_destroy(gfx_mutex_t *m) {
  if (m->mtx) {
    pthread_mutex_destroy((pthread_mutex_t *)m->mtx);
    free(m->mtx);
    m->mtx = NULL;
  }
}

bool gfx_cond_init(gfx_cond_t *c) {
  c->cv = malloc(sizeof(pthread_cond_t));
  c->monotonic = 0;
  if (!c->cv)
    return false;
#if defined(GFX_COND_USE_MONOTONIC)
  {
    pthread_condattr_t attr;
    if (pthread_condattr_init(&attr) == 0) {
      int rc = pthread_condattr_setclock(&attr, CLOCK_MONOTONIC);
      if (rc == 0) {
        int init_rc = pthread_cond_init((pthread_cond_t *)c->cv, &attr);
        pthread_condattr_destroy(&attr);
        if (init_rc != 0) {
          free(c->cv);
          c->cv = NULL;
          return false;
        }
        c->monotonic = 1;
        return true;
      }
      pthread_condattr_destroy(&attr);
    }
  }
#endif
  if (pthread_cond_init((pthread_cond_t *)c->cv, NULL) != 0) {
    free(c->cv);
    c->cv = NULL;
    return false;
  }
  return true;
}

void gfx_cond_destroy(gfx_cond_t *c) {
  if (c->cv) {
    pthread_cond_destroy((pthread_cond_t *)c->cv);
    free(c->cv);
    c->cv = NULL;
  }
}

void gfx_cond_wait(gfx_cond_t *c, gfx_mutex_t *m) {
  pthread_cond_wait((pthread_cond_t *)c->cv, (pthread_mutex_t *)m->mtx);
}

bool gfx_cond_timedwait(gfx_cond_t *c, gfx_mutex_t *m, uint32_t timeout_ms) {
  struct timespec ts;
#if defined(GFX_COND_USE_RELATIVE)
  /* Darwin has no pthread_condattr_setclock; the relative wait is immune to
   * wall-clock changes and matches the monotonic deadline in the caller. */
  ts.tv_sec = (time_t)(timeout_ms / 1000u);
  ts.tv_nsec = (long)(timeout_ms % 1000u) * 1000000L;
  return pthread_cond_timedwait_relative_np((pthread_cond_t *)c->cv,
                                            (pthread_mutex_t *)m->mtx,
                                            &ts) == 0;
#else
#if defined(GFX_COND_USE_MONOTONIC)
  if (clock_gettime(c->monotonic ? CLOCK_MONOTONIC : CLOCK_REALTIME, &ts) != 0)
    return false;
#else
  if (clock_gettime(CLOCK_REALTIME, &ts) != 0)
    return false;
#endif
  ts.tv_sec += (time_t)(timeout_ms / 1000u);
  ts.tv_nsec += (long)(timeout_ms % 1000u) * 1000000L;
  if (ts.tv_nsec >= 1000000000L) {
    ts.tv_sec++;
    ts.tv_nsec -= 1000000000L;
  }
  return pthread_cond_timedwait((pthread_cond_t *)c->cv,
                                (pthread_mutex_t *)m->mtx, &ts) == 0;
#endif
}

void gfx_cond_signal(gfx_cond_t *c) {
  pthread_cond_signal((pthread_cond_t *)c->cv);
}

void gfx_cond_broadcast(gfx_cond_t *c) {
  pthread_cond_broadcast((pthread_cond_t *)c->cv);
}

uint64_t gfx_platform_now_ns(void) {
  struct timespec ts;
  if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0)
    return 0;
  return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}

#endif
