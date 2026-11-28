//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #18
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    str x0, [x2]
    mov x0, #12
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
Linicio0:
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfim0
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
    b Linicio0
Lfim0:
Linicio1:
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfim1
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    str x0, [x2]
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    str x0, [x2]
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
Linicio2:
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfim2
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
    b Linicio2
Lfim2:
    b Linicio1
Lfim1:
    adrp x2, var_b@PAGE
    add x2, x2, var_b@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"

.bss
    .lcomm var_a, 8, 3
    .lcomm var_b, 8, 3
    .lcomm var_r, 8, 3
