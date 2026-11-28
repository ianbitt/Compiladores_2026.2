//
// saida gerada pelo compilador Cmd
// versao arm64 + macOS
//
.global _main

.text
.align 2

_main:
    mov x0, #7
    str x0, [sp, #-16]!
    mov x0, #6
    ldr x1, [sp], #16
    mul x0, x1, x0

    bl imprime_num
    b sair

.include "runtime.s"

.bss
