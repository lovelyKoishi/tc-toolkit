/* product_host_mac.cc - see product_host_mac.hh for the contract. */
#include "product_host_mac.hh"

#include <time.h>

void tc_host_nanosleep(int64_t seconds, int64_t nanoseconds) {
  struct timespec req;
  struct timespec rem;
  req.tv_sec = (time_t)seconds;
  req.tv_nsec = (long)nanoseconds;
  nanosleep(&req, &rem);
}

uint64_t tc_host_clock_gettime_ns(void) {
  struct timespec ts;
  if (clock_gettime(CLOCK_REALTIME, &ts) != 0)
    return 0;
  return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}