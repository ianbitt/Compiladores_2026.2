//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #42
    str x0, [sp, #-16]!
    bl fun_f
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao f
fun_f:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #32
    mov x29, sp
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #7
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #0]
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #9
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [x29, #16]
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    ldr x1, [sp], #16
    mul x0, x1, x0
    add sp, sp, #32
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
