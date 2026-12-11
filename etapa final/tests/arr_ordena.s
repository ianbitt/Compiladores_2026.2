//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_a, 48, 3
    .lcomm var_r, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #0
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #5
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #1
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #9
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #4
    str x0, [sp, #-16]!
    mov x0, #7
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #5
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #6
    str x0, [sp, #-16]!
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    stp x2, x3, [sp, #-16]!
    bl fun_ordena
    add sp, sp, #32
    adrp x2, var_r@PAGE
    add x2, x2, var_r@PAGEOFF
    str x0, [x2]
    mov x0, #0
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    ldr x0, =100000
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #1
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #10000
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #2
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #1000
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #3
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #4
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #10
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #5
    adrp x2, var_a@PAGE
    add x2, x2, var_a@PAGEOFF
    mov x3, #6
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao ordena
fun_ordena:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #48
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    mov x0, #0
    str x0, [x29, #16]
    mov x0, #0
    str x0, [x29, #32]
    mov x0, #0
    str x0, [x29, #0]
Linicio0:
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    ldr x0, [x29, #80]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim0
    mov x0, #0
    str x0, [x29, #16]
Linicio1:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #80]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #0]
    ldr x1, [sp], #16
    sub x0, x1, x0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim1
    ldr x0, [x29, #16]
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfalso2
    ldr x0, [x29, #16]
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [x29, #32]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    ldr x1, [sp], #16
    add x2, x29, #64
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    b Lfim2
Lfalso2:
Lfim2:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #16]
    b Linicio1
Lfim1:
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #0]
    b Linicio0
Lfim0:
    mov x0, #0
    add sp, sp, #48
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
