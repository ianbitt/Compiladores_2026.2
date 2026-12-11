//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    bl fun_local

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
    mov x0, #0
    str x0, [x29, #0]
Linicio0:
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    ldr x0, [x29, #64]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim0
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #0]
    add x2, x29, #48
    ldr x3, [x2, #8]
    ldr x2, [x2]
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #16]
    ldr x0, [x29, #0]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #0]
    b Linicio0
Lfim0:
    ldr x0, [x29, #16]
    add sp, sp, #32
    ldp x29, x30, [sp], #16
    ret

// funcao dobro
fun_dobro:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    add x2, x29, #16
    ldr x3, [x2, #8]
    ldr x2, [x2]
    stp x2, x3, [sp, #-16]!
    bl fun_soma
    add sp, sp, #32
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    mul x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

// funcao local
fun_local:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #32
    mov x29, sp
    add x2, x29, #0
    mov x3, #3
Lzera1:
    str xzr, [x2], #8
    subs x3, x3, #1
    b.ne Lzera1
    mov x0, #0
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #1
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #3
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #3
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #3
    str x0, [sp, #-16]!
    add x2, x29, #0
    mov x3, #3
    stp x2, x3, [sp, #-16]!
    bl fun_dobro
    add sp, sp, #32
    add sp, sp, #32
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
