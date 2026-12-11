//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #4
    str x0, [sp, #-16]!
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #1
    str x0, [sp, #-16]!
    bl fun_junta
    add sp, sp, #64

    bl imprime_num
    b sair

// funcao junta
fun_junta:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1000
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    mov x0, #10
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #64]
    ldr x1, [sp], #16
    add x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
