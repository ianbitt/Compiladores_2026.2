.section .bss

.section .text
.globl _start
_start:
    mov $5, %rax
    push %rax
    call fun_fat
    add $8, %rsp
    call imprime_num
    call sair

fun_fat:
    push %rbp
    sub $8, %rsp
    mov %rsp, %rbp
    mov $1, %rax
    mov %rax, 0(%rbp)
    mov 24(%rbp), %rax
    push %rax
    mov $1, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setl %al
    movzbq %al, %rax
    push %rax
    mov 24(%rbp), %rax
    push %rax
    mov $1, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    cmp $0, %rax
    je Lfalso0
    mov $1, %rax
    mov %rax, 0(%rbp)
    jmp Lfim0
Lfalso0:
    mov 24(%rbp), %rax
    push %rax
    mov 24(%rbp), %rax
    push %rax
    mov $1, %rax
    mov %rax, %rcx
    pop %rax
    sub %rcx, %rax
    push %rax
    call fun_fat
    add $8, %rsp
    mov %rax, %rcx
    pop %rax
    imul %rcx, %rax
    mov %rax, 0(%rbp)
Lfim0:
    mov 0(%rbp), %rax
    add $8, %rsp
    pop %rbp
    ret

.include "runtime.s"
