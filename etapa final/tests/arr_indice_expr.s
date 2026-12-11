//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_v, 32, 3

.global _main

.text
.align 2

_main:
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #3
    str x0, [sp, #-16]!
    mov x0, #40
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    bl fun_dois
    str x0, [sp, #-16]!
    mov x0, #5
    ldr x1, [sp], #16
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    bl fun_dois
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #0
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    adrp x2, var_v@PAGE
    add x2, x2, var_v@PAGEOFF
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao dois
fun_dois:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov x0, #2
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
