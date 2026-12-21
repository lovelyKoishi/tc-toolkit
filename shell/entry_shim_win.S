/* entry_shim_win.S - outermost entry jumped to by the game (x64).
 * Game enters via jmp, not call: registers are not cleared and stack alignment
 * is unknown. Align stack, reserve shadow space, then call tc_main.
 * Also provides ___chkstk_ms required by LLVM for large stack frames.
 * Must not clobber registers; use rcx as page-walk pointer.
 */
        .text

        .globl  __tc_entry
        .p2align 4
__tc_entry:
        andq    $-16, %rsp              /* align to 16 */
        subq    $32, %rsp               /* shadow space; rsp % 16 == 0 at call */
        call    tc_main
        xorl    %ecx, %ecx              /* fallback if root returns */
        call    thread_exit
        hlt

        .globl  ___chkstk_ms
        .p2align 4
___chkstk_ms:
        pushq   %rcx
        pushq   %rax
        cmpq    $0x1000, %rax
        leaq    24(%rsp), %rcx            /* caller rsp after two pushes */
        jb      2f
1:      subq    $0x1000, %rcx            /* touch each page */
        testl   $0, (%rcx)
        subq    $0x1000, %rax
        cmpq    $0x1000, %rax
        ja      1b
2:      popq    %rax
        popq    %rcx
        ret
