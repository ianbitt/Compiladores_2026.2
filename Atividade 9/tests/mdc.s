//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss

.global _main

.text
.align 2

_main:
    mov x0, #12
    str x0, [sp, #-16]!
    mov x0, #18
    str x0, [sp, #-16]!
    bl fun_mdc
    add sp, sp, #32

    bl imprime_num
    b sair

// funcao resto
fun_resto:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
Linicio0:
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, gt
    cmp x0, #0
    beq Lfim0
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    ldr x1, [sp], #16
    sub x0, x1, x0
    str x0, [x29, #16]
    b Linicio0
Lfim0:
    ldr x0, [x29, #16]
    ldp x29, x30, [sp], #16
    ret

// funcao mdc
fun_mdc:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #16
    mov x29, sp
    mov x0, #0
    str x0, [x29, #0]
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    mov x0, #0
    ldr x1, [sp], #16
    cmp x1, x0
    cset x0, eq
    cmp x0, #0
    beq Lfalso1
    ldr x0, [x29, #32]
    str x0, [x29, #0]
    b Lfim1
Lfalso1:
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    ldr x0, [x29, #32]
    str x0, [sp, #-16]!
    bl fun_resto
    add sp, sp, #32
    str x0, [sp, #-16]!
    ldr x0, [x29, #48]
    str x0, [sp, #-16]!
    bl fun_mdc
    add sp, sp, #32
    str x0, [x29, #0]
Lfim1:
    ldr x0, [x29, #0]
    add sp, sp, #16
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
