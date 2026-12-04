.section .bss

.section .text
.globl _start
_start:
    mov $3, %rax
    push %rax
    mov $9, %rax
    push %rax
    call fun_f
    add $16, %rsp
    push %rax
    mov $3, %rax
    push %rax
    mov $7, %rax
    push %rax
    call fun_f
    add $16, %rsp
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    push %rax
    mov $3, %rax
    push %rax
    mov $1, %rax
    push %rax
    call fun_f
    add $16, %rsp
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    call imprime_num
    call sair

fun_f:
    push %rbp
    sub $8, %rsp
    mov %rsp, %rbp
    mov $0, %rax
    mov %rax, 0(%rbp)
    mov 24(%rbp), %rax
    push %rax
    mov 32(%rbp), %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setg %al
    movzbq %al, %rax
    push %rax
    mov 24(%rbp), %rax
    push %rax
    mov 32(%rbp), %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    push %rax
    mov $1, %rax
    push %rax
    mov 24(%rbp), %rax
    push %rax
    mov $7, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    mov %rax, %rcx
    pop %rax
    sub %rcx, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    push %rax
    mov $2, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    push %rax
    mov $0, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    push %rax
    mov $0, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setg %al
    movzbq %al, %rax
    mov %rax, 0(%rbp)
    mov 0(%rbp), %rax
    push %rax
    mov $10, %rax
    push %rax
    mov $1, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    mov %rax, %rcx
    pop %rax
    imul %rcx, %rax
    mov %rax, 0(%rbp)
    mov $0, %rax
    push %rax
    mov 0(%rbp), %rax
    mov %rax, %rcx
    pop %rax
    sub %rcx, %rax
    add $8, %rsp
    pop %rbp
    ret

.include "runtime.s"
