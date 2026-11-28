# Compilador Cmd — Atividade 08 (comandos)

Compilador da linguagem Cmd (declarações, `if`/`else`, `while`, atribuição e
operadores `<`, `>`, `==`) gerando assembly ARM64 para macOS. Segue a
gramática do guia, sem alterações de sintaxe.

## Grupo
- Ian Rocha Bittencourt — 20230012850
- João Vittor de Araújo Alves — 20230145919

## Como compilar
Requer `clang` (Xcode Command Line Tools).

    make

## Como executar
    ./cmd tests/soma.cmd

Imprime os tokens, a árvore sintática e o resultado da análise semântica, e
gera `tests/soma.s`. Para obter o valor do programa:

    clang -o tests/soma tests/soma.s
    ./tests/soma

O comando `clang` deve ser rodado nesta pasta, por causa do `.include "runtime.s"`.

## Como executar os testes
    make test

Compila, monta e executa cada programa válido em `tests/` (if/else, while,
while aninhado, comparações, atribuições), comparando com o valor esperado.
Também confere que os programas com erro léxico, sintático e semântico
(atribuição ou uso de variável não declarada, declaração duplicada) são
rejeitados.

## Uso de LLMs
Claude (Anthropic) foi usado para adaptar o compilador da Atividade 07 para a
linguagem Cmd e para ARM64/macOS, e também para gerar os programas de teste,
o script de testes e o Makefile. O código foi revisado pelo grupo.
