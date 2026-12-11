//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    bl fun_suja
    str x0, [sp, #-16]!
    bl fun_conta
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao suja
fun_suja:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #48
    mov x29, sp
    add x2, x29, #0
    mov x3, #4
Lzera0:
    str xzr, [x2], #8
    subs x3, x3, #1
    b.ne Lzera0
    mov x0, #0
    str x0, [x29, #32]
    mov x0, #0
    str x0, [x29, #32]
Linicio1:
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #4
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim1
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #99
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #4
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #32]
    b Linicio1
Lfim1:
    mov x0, #0
    add sp, sp, #48
    ldp x29, x30, [sp], #16
    ret

// funcao conta
fun_conta:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #64
    mov x29, sp
    add x2, x29, #0
    mov x3, #4
Lzera2:
    str xzr, [x2], #8
    subs x3, x3, #1
    b.ne Lzera2
    mov x0, #0
    str x0, [x29, #32]
    mov x0, #0
    str x0, [x29, #48]
    mov x0, #2
    str x0, [sp, #-16]!
    mov x0, #7
    ldr x1, [sp], #16
    add x2, x29, #0
    mov x3, #4
    cmp x1, x3
    b.hs erro_indice
    str x0, [x2, x1, lsl #3]
    mov x0, #0
    str x0, [x29, #32]
Linicio3:
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #4
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    cmp x0, #0
    beq Lfim3
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    add x2, x29, #0
    mov x3, #4
    cmp x0, x3
    b.hs erro_indice
    ldr x0, [x2, x0, lsl #3]
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #48]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [x29, #32]
    b Linicio3
Lfim3:
    ldr x0, [x29, #48]
    add sp, sp, #64
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
