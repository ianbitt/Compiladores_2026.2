//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_p, 800, 3
    .lcomm var_i, 8, 3
    .lcomm var_j, 8, 3
    .lcomm var_primos, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_primos@PAGE
    add x2, x2, var_primos@PAGEOFF
    str x0, [x2]
    mov x0, #2
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
Linicio0:
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim0
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_p@PAGE
    add x2, x2, var_p@PAGEOFF
    mov x3, #100
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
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
    mov x0, #2
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
Linicio1:
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim1
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_p@PAGE
    add x2, x2, var_p@PAGEOFF
    mov x3, #100
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso2
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    mul x0, x1, x0
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    str x0, [x2]
Linicio3:
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim3
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    adrp x2, var_p@PAGE
    add x2, x2, var_p@PAGEOFF
    mov x3, #100
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_j@PAGE
    add x2, x2, var_j@PAGEOFF
    str x0, [x2]
    b Linicio3
Lfim3:
    b Lfim2
Lfalso2:
Lfim2:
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
    b Linicio1
Lfim1:
    mov x0, #2
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    str x0, [x2]
Linicio4:
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim4
    adrp x2, var_primos@PAGE
    add x2, x2, var_primos@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    adrp x2, var_i@PAGE
    add x2, x2, var_i@PAGEOFF
    ldr x0, [x2]
    adrp x2, var_p@PAGE
    add x2, x2, var_p@PAGEOFF
    mov x3, #100
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_primos@PAGE
    add x2, x2, var_primos@PAGEOFF
    str x0, [x2]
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
    b Linicio4
Lfim4:
    adrp x2, var_primos@PAGE
    add x2, x2, var_primos@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

.include "runtime.s"
