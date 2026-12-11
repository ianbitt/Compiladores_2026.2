# Compilador Fun — Projeto Final (ARM64 / macOS)

Compilador da linguagem Fun estendida da Atividade 10, com a extensão de
**arrays de inteiros**, gerando assembly ARM64 para macOS.

## Grupo
- Ian Rocha Bittencourt — 20230012850
- João Vittor de Araújo Alves — 20230145919

## Compilar o compilador
Requer `clang` (Xcode Command Line Tools).

    make

## Gerar o executável de um programa
    ./fun tests/arr_ordena.fun        # gera tests/arr_ordena.s
    clang -o programa tests/arr_ordena.s
    ./programa

O compilador imprime os tokens, a árvore sintática e as mensagens das fases.
O `clang` deve ser rodado nesta pasta, por causa do `.include "runtime.s"`.

## Executar os testes
    make test

Testes `arr_*`: arrays. Testes `t*`: extensões da Atividade 10. Testes `a9_*`:
programas da Atividade 09, como regressão.

## Extensão: arrays de inteiros

```
var v[10];              // global ou local, tamanho constante, começa zerado
v[i] = 5;  v[i] += 2;  v[i]++;
x = v[i] * 2;
fun soma(v[], n) { ... }   // parâmetro array (por referência)
soma(v, 10);               // na chamada, só o nome do array
```

- O índice é verificado em tempo de execução. Um índice fora de `0..N-1`
  (inclusive negativo) imprime `Erro: indice de array fora dos limites` e
  encerra o programa com código 1. Isso vale também para arrays recebidos
  como parâmetro, porque a chamada passa o endereço e o tamanho do array.
- Erros de compilação: array usado sem índice, indexar um escalar, atribuir
  direto a um array, passar escalar onde se espera array (e vice-versa) e
  tamanho que não é constante entre 1 e 100000.
- Arrays não têm inicialização na declaração e não podem ser retornados por
  funções.

## Uso de LLM
Claude (Anthropic) foi usado para implementar a extensão de arrays sobre o
compilador da Atividade 10 e para escrever os programas de teste. O código foi
revisado pelo grupo.
