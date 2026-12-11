//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    bl fun_sete
    str x0, [sp, #-16]!
    mov x0, #6
    ldr x1, [sp], #16
    mul x0, x1, x0

    bl imprime_num
    b sair

// funcao sete
fun_sete:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov x0, #7
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
