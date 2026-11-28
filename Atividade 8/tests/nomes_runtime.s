//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #3
    adrp x2, var_loop@PAGE
    add x2, x2, var_loop@PAGEOFF
    str x0, [x2]
    mov x0, #4
    adrp x2, var_buffer@PAGE
    add x2, x2, var_buffer@PAGEOFF
    str x0, [x2]
    adrp x2, var_loop@PAGE
    add x2, x2, var_loop@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso0
    adrp x2, var_buffer@PAGE
    add x2, x2, var_buffer@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_loop@PAGE
    add x2, x2, var_loop@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    adrp x2, var_buffer@PAGE
    add x2, x2, var_buffer@PAGEOFF
    str x0, [x2]
    b Lfim0
Lfalso0:
    mov x0, #0
    adrp x2, var_buffer@PAGE
    add x2, x2, var_buffer@PAGEOFF
    str x0, [x2]
Lfim0:
    adrp x2, var_buffer@PAGE
    add x2, x2, var_buffer@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_loop, 8, 3
    .lcomm var_buffer, 8, 3
