//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_memo, 728, 3

.global _main

.text
.align 2

_main:
    mov x0, #90
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao fib
fun_fib:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #16
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfalso0
    ldr x0, [x29, #32]
    str x0, [x29, #0]
    b Lfim0
Lfalso0:
    ldr x0, [x29, #32]
    adrp x2, var_memo@PAGE
    add x2, x2, var_memo@PAGEOFF
    mov x3, #91
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso1
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    bl fun_fib
    add sp, sp, #16
    ldr x1, [sp], #16
    add x0, x1, x0
    ldr x1, [sp], #16
    adrp x2, var_memo@PAGE
    add x2, x2, var_memo@PAGEOFF
    mov x3, #91
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    b Lfim1
Lfalso1:
Lfim1:
    ldr x0, [x29, #32]
    adrp x2, var_memo@PAGE
    add x2, x2, var_memo@PAGEOFF
    mov x3, #91
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [x29, #0]
Lfim0:
    ldr x0, [x29, #0]
    add sp, sp, #16
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
