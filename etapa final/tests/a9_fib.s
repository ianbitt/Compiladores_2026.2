//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #10
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao fib
fun_fib:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #16
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfalso0
    mov x0, #1
    str x0, [x29, #0]
    b Lfim0
Lfalso0:
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #0]
Lfim0:
    ldr x0, [x29, #0]
    add sp, sp, #16
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
