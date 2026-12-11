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
    mov x0, #10
    str x0, [sp, #-16]!
    bl fun_sub
    add sp, sp, #32

    bl imprime_num
    b sair

// funcao sub
fun_sub:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    ldr x1, [sp], #16
    sub x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
