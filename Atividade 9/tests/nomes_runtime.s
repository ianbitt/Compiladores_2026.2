//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #41
    str x0, [sp, #-16]!
    bl fun_loop
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao loop
fun_loop:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
