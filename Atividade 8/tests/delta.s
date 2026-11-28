//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #1
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    str x0, [x2]
    mov x0, #2
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    str x0, [x2]
    mov x0, #3
    adrp x2, var_c@PAGE
    add x2, x2, var_c@PAGEOFF
    str x0, [x2]
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #4
    str x0, [sp, #-16]!
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    adrp x2, var_c@PAGE
    add x2, x2, var_c@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    str x0, [x2]
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfalso0
    mov x0, #0
    str x0, [sp, #-16]!
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    str x0, [x2]
    b Lfim0
Lfalso0:
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    str x0, [x2]
Lfim0:
    adrp x2, var_delta@PAGE
    add x2, x2, var_delta@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_a, 8, 3
    .lcomm var_b, 8, 3
    .lcomm var_c, 8, 3
    .lcomm var_delta, 8, 3
