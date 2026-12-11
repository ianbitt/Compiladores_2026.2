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
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #10
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #5
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    add x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    mul x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #4
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    sub x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    sdiv x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #1
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    add x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #1
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    add x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    sub x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #100
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #1
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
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
    mov x0, #2
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #3
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

.include "runtime.s"
