.syntax unified
.cpu cortex-m0
.thumb

.section .vectors,"a",%progbits
.word __stack_top
.word reset
.rept 46
.word trap
.endr

.section .text.reset,"ax",%progbits
.thumb_func
.global reset
reset:
    cpsid i
    ldr r0, =__data_start
    ldr r1, =__data_end
    ldr r2, =__data_load
1:  cmp r0, r1
    bhs 2f
    ldm r2!, {r3}
    stm r0!, {r3}
    b 1b
2:  ldr r0, =__bss_start
    ldr r1, =__bss_end
    movs r3, #0
3:  cmp r0, r1
    bhs 4f
    stm r0!, {r3}
    b 3b
4:  ldr r0, =__stack_base
    ldr r1, =__stack_top
    ldr r3, =0xa5a5a5a5
5:  cmp r0, r1
    bhs 6f
    stm r0!, {r3}
    b 5b
6:  bl firmware
.thumb_func
trap:
    b trap

/* Dynamic shifts use the Thumb register-shift behavior at counts >=32.
 * The compiler supplies shift counts in 0..63. */
.section .text.helpers,"ax",%progbits
.thumb_func
.global __aeabi_llsl
__aeabi_llsl:
    lsls r1, r2
    movs r3, #32
    subs r3, r2
    push {r4}
    mov r4, r0
    lsrs r4, r3
    orrs r1, r4
    subs r3, r2, #0
    subs r3, #32
    mov r4, r0
    lsls r4, r3
    orrs r1, r4
    lsls r0, r2
    pop {r4}
    bx lr

.thumb_func
.global __aeabi_llsr
__aeabi_llsr:
    lsrs r0, r2
    movs r3, #32
    subs r3, r2
    push {r4}
    mov r4, r1
    lsls r4, r3
    orrs r0, r4
    subs r3, r2, #0
    subs r3, #32
    mov r4, r1
    lsrs r4, r3
    orrs r0, r4
    lsrs r1, r2
    pop {r4}
    bx lr

/* Unsigned long division for public frame dimensions and symbol counters.
 * Both helper entry points return quotient in r0 and remainder in r1. */
.thumb_func
.global __aeabi_uidiv
__aeabi_uidiv:
.thumb_func
.global __aeabi_uidivmod
__aeabi_uidivmod:
    cmp r1, #0
    beq divzero
    push {r4}
    movs r4, #32
    movs r2, #0
    movs r3, #0
1:  lsls r2, r2, #1
    lsls r0, r0, #1
    adcs r3, r3
    bcs 2f
    cmp r3, r1
    blo 3f
2:  subs r3, r1
    adds r2, #1
3:  subs r4, #1
    bne 1b
    mov r0, r2
    mov r1, r3
    pop {r4}
    bx lr
divzero:
    b trap
