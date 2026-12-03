/* Invoke a no-argument C callback on a caller-owned, 16-byte-aligned stack.
 * No callbacks or unwinding may escape the measured frame. */
#ifdef __APPLE__
#define CALL_NAME _pqs_stack_call
#else
#define CALL_NAME pqs_stack_call
#endif
.text
.globl CALL_NAME
#if defined(__aarch64__)
.p2align 2
CALL_NAME:
    stp x19,x30,[sp,#-16]!
    mov x19,sp
    mov sp,x0
    blr x1
    mov sp,x19
    ldp x19,x30,[sp],#16
    ret
#elif defined(__x86_64__)
CALL_NAME:
    pushq %r12
    movq %rsp,%r12
    movq %rdi,%rsp
    call *%rsi
    movq %r12,%rsp
    popq %r12
    ret
#else
#error stack instrumentation needs a port to this ABI
#endif
#if defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
