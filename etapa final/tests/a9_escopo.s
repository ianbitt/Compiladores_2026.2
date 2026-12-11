//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_x, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #100
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    str x0, [x2]
    mov x0, #5
    str x0, [sp, #-16]!
    bl fun_f
    add sp, sp, #16
    str x0, [sp, #-16]!
    adrp x2, var_x@PAGE
    add x2, x2, var_x@PAGEOFF
    ldr x0, [x2]
    ldr x1, [sp], #16
    add x0, x1, x0

    bl imprime_num
    b sair

// funcao f
fun_f:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x0, [x29, #16]
    str x0, [sp, #-16]!
    mov x0, #1
    ldr x1, [sp], #16
    add x0, x1, x0
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
