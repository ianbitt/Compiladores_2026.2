//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #1
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_pares@PAGE
    add x2, x2, var_pares@PAGEOFF
    str x0, [x2]
Linicio0:
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #11
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    sdiv x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso1
    adrp x2, var_pares@PAGE
    add x2, x2, var_pares@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_pares@PAGE
    add x2, x2, var_pares@PAGEOFF
    str x0, [x2]
    b Lfim1
Lfalso1:
Lfim1:
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
    b Linicio0
Lfim0:
    adrp x2, var_pares@PAGE
    add x2, x2, var_pares@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_i, 8, 3
    .lcomm var_pares, 8, 3
