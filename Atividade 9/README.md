# Compilador Fun — Atividade 09 (funções)

Compilador da linguagem Fun (linguagem Cmd + funções com parâmetros,
variáveis locais e recursão) gerando assembly ARM64 para macOS. Segue a
gramática e as convenções de chamada do guia, sem alterações de sintaxe.

## Grupo
- Ian Rocha Bittencourt — 20230012850
- João Vittor de Araújo Alves — 20230145919

## Como compilar
Requer `clang` (Xcode Command Line Tools).

    make

## Como executar
    ./fun tests/fib.fun

Imprime os tokens, a árvore sintática e o resultado da análise semântica, e
gera `tests/fib.s`. Para obter o valor do programa:

    clang -o tests/fib tests/fib.s
    ./tests/fib

O comando `clang` deve ser rodado nesta pasta, por causa do `.include "runtime.s"`.

## Como executar os testes
    make test

Compila, monta e executa cada programa válido em `tests/`, comparando com o
valor esperado. Os programas cobrem: recursão (fib, mdc), funções que chamam
outras funções, funções com e sem parâmetros e variáveis locais, parâmetro que
esconde uma global e função que altera uma global. O script também confere que
programas com erros (função não declarada, número errado de parâmetros,
variável local usada fora da função, nomes duplicados etc.) são rejeitados.

## Uso de LLMs
Claude (Anthropic) foi usado para adaptar o compilador da Atividade 08 para a
linguagem Fun e para gerar os programas de teste, o script de testes e o
Makefile. O código foi revisado pelo grupo.
