//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_a, 16, 3

.global _main

.text
.align 2

_main:
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #2
    stp x2, x3, [sp, #-16]!
    bl fun_f
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao f
fun_f:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov x0, #5
    add x2, x29, #16
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
