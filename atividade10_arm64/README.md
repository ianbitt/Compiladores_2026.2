# Compilador Fun — ARM64 / macOS / Atividade 10

Versão ARM64 para macOS do compilador da Atividade 10 (pasta `atividade10`,
x86-64 Linux). A linguagem e as extensões são as mesmas; só a geração de
código e o registro de ativação (posições de 16 bytes) mudaram.

## Grupo
- Ian Rocha Bittencourt — 20230012850
- João Vittor de Araújo Alves — 20230145919

## Compilar o compilador
Requer `clang` (Xcode Command Line Tools).

    make

## Compilar e executar um programa Fun
    ./fun tests/t2_for.fun
    clang -o programa tests/t2_for.s
    ./programa

O compilador imprime os tokens, a árvore e as mensagens das fases e gera o
`.s`. O `clang` deve ser rodado nesta pasta, por causa do `.include "runtime.s"`.

## Executar os testes
    make test

Roda os testes da Atividade 10 e, como regressão, os programas da Atividade 09
(prefixo `a9_`).

## Extensões da Atividade 10
Reduzidas na análise sintática a nós já existentes da árvore:
- `x += E`, `x -= E`, `x *= E`, `x /= E` e `x++`, `x--`
- `-E` (vira `0 - E`) e `!E` (vira `1 - E`)
- `A <= B` e `A >= B`
- `A && B` e `A || B`, sem curto-circuito
- `if` sem `else`, `var x;` sem inicialização (vale zero) e `for (I; E; P) { C }`

## Uso de LLM
Claude (Anthropic) foi usado para portar a geração de código da versão x86-64
para ARM64 e para adaptar o script de testes. O código foi revisado pelo grupo.
