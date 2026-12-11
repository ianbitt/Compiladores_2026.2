//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_k, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #0
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    str x0, [x2]
    mov x0, #1
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    str x0, [x2]
Linicio0:
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    str x0, [sp, #-16]!
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    ldr x1, [sp], #16
    add x0, x1, x0
    cmp x0, #0
    beq Lfim0
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    mul x0, x1, x0
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    str x0, [x2]
    b Linicio0
Lfim0:
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #4
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso1
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    mul x0, x1, x0
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    str x0, [x2]
    b Lfim1
Lfalso1:
Lfim1:
    mov x0, #7
    str x0, [sp, #-16]!
    bl fun_soma
    add sp, sp, #16
    str x0, [sp, #-16]!
    adrp x2, var_k@PAGE
    add x2, x2, var_k@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao soma
fun_soma:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #32
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    mov x0, #0
    str x0, [x29, #16]
    ldr x0, [x29, #48]
    str x0, [x29, #0]
Linicio2:
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfim2
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #0]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #16]
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [x29, #0]
    b Linicio2
Lfim2:
    ldr x0, [x29, #16]
    add sp, sp, #32
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
