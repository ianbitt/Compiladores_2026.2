//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #5
    str x0, [sp, #-16]!
    bl fun_fat
    add sp, sp, #16

    bl imprime_num
    b sair

// funcao fat
fun_fat:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #16
    mov x29, sp
    mov x0, #1
    str x0, [x29, #0]
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, lt
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    ldr x1, [sp], #16
    add x0, x1, x0
    cmp x0, #0
    beq Lfalso0
    mov x0, #1
    str x0, [x29, #0]
    b Lfim0
Lfalso0:
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [sp, #-16]!
    bl fun_fat
    add sp, sp, #16
    ldr x1, [sp], #16
    mul x0, x1, x0
    str x0, [x29, #0]
Lfim0:
    ldr x0, [x29, #0]
    add sp, sp, #16
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
