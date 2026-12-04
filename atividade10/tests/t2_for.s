.section .bss
    .comm var_soma, 8, 8
    .comm var_x, 8, 8

.section .text
.globl _start
_start:
    mov $0, %rax
    mov %rax, var_soma(%rip)
    mov $0, %rax
    mov %rax, var_x(%rip)
    mov $0, %rax
    mov %rax, var_x(%rip)
Linicio0:
    mov var_x(%rip), %rax
    push %rax
    mov $10, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmp $0, %rax
    je Lfim0
    mov var_soma(%rip), %rax
    push %rax
    mov var_x(%rip), %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    mov %rax, var_soma(%rip)
    mov var_x(%rip), %rax
    push %rax
    mov $1, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    mov %rax, var_x(%rip)
    jmp Linicio0
Lfim0:
    mov var_soma(%rip), %rax
    call imprime_num
    call sair

.include "runtime.s"
