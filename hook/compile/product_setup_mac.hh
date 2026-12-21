/* product_setup_mac.hh - host callback that prepares the product's data region
 * at startup (macOS only).
 *
 * Contract (aligned with shell/entry_shim_mac.S):
 *   image  = address the game copied the machine code to (the code base, only
 *            known at runtime)
 *   desc   = MachODataDesc the assembler writes at the end of the image
 *   return = the base address to run from (image on the in-place path; the
 *            reserved JIT region address on the relocated path). The shim adds
 *            the program-root offset relative to the image and jumps there - it
 *            cannot jump to _tc_main directly, because the old address goes
 *            stale after relocation. NULL means setup failed and the shim calls
 *            thread_exit.
 *
 * Why the host does it: the thread running the product is under JIT write
 * protection, so the product cannot write its own image, and a MAP_JIT region
 * cannot be made writable in place (mprotect / MAP_FIXED / munmap are all
 * rejected with EINVAL). This dylib lives in ordinary executable pages, so it
 * can mmap a plain anonymous page, or briefly drop write protection and copy
 * the whole code into its own JIT region.
 */
#pragma once

void *tc_mac_setup(const void *image, const void *desc);

/* Called by the shim when the program root returns (normally never: run_sim is
 * an infinite loop ending in thread_exit). Returning only means the product
 * broke out of run_sim. One log line separates "the host never laid down the
 * data page" from "the program ran and then exited by itself". */
void tc_mac_product_returned(void);
