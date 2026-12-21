/* rt_syscall_mac.S - arm64 runtime shim for `macos_syscall(...)`.
 *
 * codegen only knows HIR, so the syscall stays a normal external call and this function
 * does the register shuffling; the assembler links it in by symbol resolution.
 * Signature: `___tc_syscall(n, a0, a1, a2, a3, a4, a5)`, result in x0.
 * Convention: number in x16, `svc #0x80`, result in x0.
 */
        .text
        .globl  ___tc_syscall
        .p2align 4
___tc_syscall:
        mov     x16, x0                 /* syscall number -> x16 */
        mov     x0, x1                  /* shift args into x0..x5 */
        mov     x1, x2
        mov     x2, x3
        mov     x3, x4
        mov     x4, x5
        mov     x5, x6
        svc     #0x80
        ret