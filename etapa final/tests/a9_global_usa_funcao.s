//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_q, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #9
    str x0, [sp, #-16]!
    bl fun_quadrado
    add sp, sp, #16
    adrp x2, var_q@PAGE
    add x2, x2, var_q@PAGEOFF
    str x0, [x2]
    adrp x2, var_q@PAGE
    add x2, x2, var_q@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

// funcao quadrado
fun_quadrado:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
