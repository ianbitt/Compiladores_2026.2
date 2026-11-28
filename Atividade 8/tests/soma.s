//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #1
    adrp x2, var_n@PAGE
    add x2, x2, var_n@PAGEOFF
    str x0, [x2]
    mov x0, #10
    adrp x2, var_m@PAGE
    add x2, x2, var_m@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_soma@PAGE
    add x2, x2, var_soma@PAGEOFF
    str x0, [x2]
Linicio0:
    adrp x2, var_n@PAGE
    add x2, x2, var_n@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_m@PAGE
    add x2, x2, var_m@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim0
    adrp x2, var_soma@PAGE
    add x2, x2, var_soma@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_n@PAGE
    add x2, x2, var_n@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_soma@PAGE
    add x2, x2, var_soma@PAGEOFF
    str x0, [x2]
    adrp x2, var_n@PAGE
    add x2, x2, var_n@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_n@PAGE
    add x2, x2, var_n@PAGEOFF
    str x0, [x2]
    b Linicio0
Lfim0:
    adrp x2, var_soma@PAGE
    add x2, x2, var_soma@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_n, 8, 3
    .lcomm var_m, 8, 3
    .lcomm var_soma, 8, 3
