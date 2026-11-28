//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #5
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    str x0, [sp, #-16]!
    mov x0, #5
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    str x0, [sp, #-16]!
    mov x0, #10
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #4
    str x0, [sp, #-16]!
    mov x0, #4
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #5
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    str x0, [sp, #-16]!
    mov x0, #1000
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    str x0, [sp, #-16]!
    mov x0, #1000
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

.include "runtime.s"

.bss
