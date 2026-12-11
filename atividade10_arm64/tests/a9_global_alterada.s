//
// saida gerada pelo compilador Fun
// versao arm64 + macOS
//

.bss
    .lcomm var_g, 8, 3

.global _main

.text
.align 2

_main:
    mov x0, #10
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    str x0, [x2]
    bl fun_dobra
    str x0, [sp, #-16]!
    bl fun_dobra
    ldr x1, [sp], #16
    add x0, x1, x0
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    str x0, [x2]
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    ldr x0, [x2]

    bl imprime_num
    b sair

// funcao dobra
fun_dobra:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    ldr x0, [x2]
    str x0, [sp, #-16]!
    mov x0, #2
    ldr x1, [sp], #16
    mul x0, x1, x0
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    str x0, [x2]
    adrp x2, var_g@PAGE
    add x2, x2, var_g@PAGEOFF
    ldr x0, [x2]
    ldp x29, x30, [sp], #16
    ret

.include "runtime.s"
