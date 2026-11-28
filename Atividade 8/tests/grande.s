//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    ldr x0, =100000
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    str x0, [x2]
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    str x0, [x2]
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_x, 8, 3
