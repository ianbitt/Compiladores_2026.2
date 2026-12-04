# Runtime minimo para programas Fun (x86-64 Linux, sintaxe AT&T)
# imprime_num: imprime %rax como inteiro com sinal, seguido de '\n'
# sair:        encerra o processo com codigo 0

.text
imprime_num:
    push %rbx
    sub $32, %rsp
    lea 32(%rsp), %rsi
    dec %rsi
    movb $10, (%rsi)
    mov %rax, %rbx
    test %rax, %rax
    jns 1f
    neg %rax
1:
    mov $10, %rcx
2:
    xor %rdx, %rdx
    div %rcx
    add $48, %dl
    dec %rsi
    mov %dl, (%rsi)
    test %rax, %rax
    jnz 2b
    test %rbx, %rbx
    jns 3f
    dec %rsi
    movb $45, (%rsi)
3:
    lea 32(%rsp), %rdx
    sub %rsi, %rdx
    mov $1, %rax
    mov $1, %rdi
    syscall
    add $32, %rsp
    pop %rbx
    ret

sair:
    mov $60, %rax
    xor %rdi, %rdi
    syscall