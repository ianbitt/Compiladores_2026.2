//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_v, 24, 3

.global _main

.text
.align 2

_main:
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #0

    bl imprime_num
    b sair

.include "runtime.s"
