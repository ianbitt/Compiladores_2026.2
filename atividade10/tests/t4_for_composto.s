.section .bss
    .comm var_k, 8, 8

.section .text
.globl _start
_start:
    mov $0, %rax
    mov %rax, var_k(%rip)
    mov $1, %rax
    mov %rax, var_k(%rip)
Linicio0:
    mov var_k(%rip), %rax
    push %rax
    mov $3, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setl %al
    movzbq %al, %rax
    push %rax
    mov var_k(%rip), %rax
    push %rax
    mov $3, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    cmp $0, %rax
    je Lfim0
    mov var_k(%rip), %rax
    push %rax
    mov $2, %rax
    mov %rax, %rcx
    pop %rax
    imul %rcx, %rax
    mov %rax, var_k(%rip)
    jmp Linicio0
Lfim0:
    mov var_k(%rip), %rax
    push %rax
    mov $4, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmp $0, %rax
    je Lfalso1
    mov var_k(%rip), %rax
    push %rax
    mov $100, %rax
    mov %rax, %rcx
    pop %rax
    imul %rcx, %rax
    mov %rax, var_k(%rip)
    jmp Lfim1
Lfalso1:
Lfim1:
    mov $7, %rax
    push %rax
    call fun_soma
    add $8, %rsp
    push %rax
    mov var_k(%rip), %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    call imprime_num
    call sair

fun_soma:
    push %rbp
    sub $16, %rsp
    mov %rsp, %rbp
    mov $0, %rax
    mov %rax, 0(%rbp)
    mov $0, %rax
    mov %rax, 8(%rbp)
    mov 32(%rbp), %rax
    mov %rax, 0(%rbp)
Linicio2:
    mov 0(%rbp), %rax
    push %rax
    mov $0, %rax
    mov %rax, %rcx
    pop %rax
    cmp %rcx, %rax
    setg %al
    movzbq %al, %rax
    cmp $0, %rax
    je Lfim2
    mov 8(%rbp), %rax
    push %rax
    mov 0(%rbp), %rax
    mov %rax, %rcx
    pop %rax
    add %rcx, %rax
    mov %rax, 8(%rbp)
    mov 0(%rbp), %rax
    push %rax
    mov $2, %rax
    mov %rax, %rcx
    pop %rax
    sub %rcx, %rax
    mov %rax, 0(%rbp)
    jmp Linicio2
Lfim2:
    mov 8(%rbp), %rax
    add $16, %rsp
    pop %rbp
    ret

.include "runtime.s"
