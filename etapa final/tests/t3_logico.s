//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #9
    str x0, [sp, #-16]!
    bl fun_f
    add sp, sp, #32
    str x0, [sp, #-16]!
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #7
    str x0, [sp, #-16]!
    bl fun_f
    add sp, sp, #32
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #1
    str x0, [sp, #-16]!
    bl fun_f
    add sp, sp, #32
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao f
fun_f:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #16
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #1
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #7
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    ldr x1, [sp], #16
    sub x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    str x0, [x29, #0]
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    mov x0, #10
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [x29, #0]
    mov x0, #0
    str x0, [sp, #-16]!
    ldr x0, [x29, #0]
    ldr x1, [sp], #16
    sub x0, x1, x0
    add sp, sp, #16
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
