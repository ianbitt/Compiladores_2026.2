//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_v, 24, 3
    .lcomm var_i, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]

    bl imprime_num
    b sair

.include "runtime.s"
