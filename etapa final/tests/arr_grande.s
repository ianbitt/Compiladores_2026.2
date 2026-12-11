//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #20
    str x0, [sp, #-16]!
    bl fun_g
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao g
fun_g:
    stp x29, x30, [sp, #-16]!
    mov x9, #40016
    sub sp, sp, x9
    mov x29, sp
    add x2, x29, #0
    mov x3, #5000
Lzera0:
    str xzr, [x2], #8
    subs x3, x3, #1
    b.ne Lzera0
    mov x0, #3
    mov x9, #40000
    add x2, x29, x9
    str x0, [x2]
    mov x0, #4999
    str x0, [sp, #-16]!
    mov x9, #40032
    add x2, x29, x9
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #5000
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #4999
    str x0, [sp, #-16]!
    mov x9, #40000
    add x2, x29, x9
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #5000
    cmp x1, x3
    b.hs erro_indice
    ldr x4, [x2, x1, lsl #3]
    add x0, x4, x0
    str x0, [x2, x1, lsl #3]
    mov x0, #4999
    add x2, x29, #0
    mov x3, #5000
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    str x0, [sp, #-16]!
    mov x9, #40032
    add x2, x29, x9
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x9, #40000
    add x2, x29, x9
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    mov x0, #0
    add x2, x29, #0
    mov x3, #5000
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0
    mov x9, #40016
    add sp, sp, x9
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
