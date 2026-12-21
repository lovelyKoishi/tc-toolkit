/* entry_shim_mac.S - outermost entry jumped to by the game (arm64).
 * Game enters via jump, not call: align sp to 16, prepare data pages via
 * tc_mac_setup, then branch to the relocated program root.
 */
        .text
        .globl  __tc_entry
        .p2align 4
__tc_entry:
        mov     x29, sp
        and     x29, x29, #0xfffffffffffffff0    /* align via x29 */
        mov     sp, x29
        stp     x29, x30, [sp, #-0x20]!          /* preserve link after alignment */
        mov     x29, sp

        adrp    x2, _tc_main@PAGE                /* program root */
        add     x2, x2, _tc_main@PAGEOFF
        adrp    x3, __tc_image_base@PAGE         /* runtime image base */
        add     x3, x3, __tc_image_base@PAGEOFF
        sub     x2, x2, x3                       /* root offset */
        str     x2, [sp, #0x10]

        mov     x0, x3                           /* code base */
        adrp    x1, __tc_desc@PAGE               /* image descriptor */
        add     x1, x1, __tc_desc@PAGEOFF
        bl      _tc_mac_setup                    /* returns base to execute at */
        cbz     x0, 2f
        ldr     x2, [sp, #0x10]
        add     x0, x0, x2
        blr     x0                                /* root ends in thread_exit */
        bl      _tc_mac_product_returned           /* real return = run_sim break */

2:      bl      _thread_exit                      /* fallback cleanup */
1:      b       1b
