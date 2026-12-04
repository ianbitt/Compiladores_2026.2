
# Compilador Fun — Linux x86-64 / Atividade 10

## Requisitos
- Linux x86-64 (ou WSL2 com Ubuntu 24.04)
- clang
- make

## Grupo
- Ian Rocha Bittencourt — 20230012850
- João Vittor de Araújo Alves — 20230145919

## Compilar o compilador
```bash
make
```

## Compilar um programa Fun
```bash
./fun caminho/arquivo.fun
```
O compilador imprime os tokens, a AST e as mensagens das fases e gera `caminho/arquivo.s`.

## Montar e executar o Assembly gerado
O código usa `_start` e syscalls Linux, portanto deve ser ligado sem os arquivos de inicialização da libc:
```bash
clang -nostdlib -no-pie -o programa caminho/arquivo.s
./programa
```

## Executar os testes
```bash
make test
```

## Extensões da Atividade 10
O parser reconhece as construções novas e as reduz a nós já existentes da AST, para que o backend continue gerando apenas atribuições, `if`, `while`, operações binárias e chamadas:
- `x += E`, `x -= E`, `x *= E`, `x /= E` viram atribuições com operação binária.
- `x++` e `x--` viram atribuições `x = x + 1` e `x = x - 1`.
- `-E` vira `0 - E`; `!E` vira `1 - E`.
- `A <= B` vira `(A < B) + (A == B)`; `A >= B` vira `(A > B) + (A == B)`.
- `A && B` vira `(A + B) == 2`; `A || B` vira `(A + B) > 0`, sem curto-circuito.
- `if` sem `else` é representado sem ramo alternativo (equivalente a bloco vazio).
- `var x;` recebe inicialização com zero.
- `for (I; E; P) { C }` é reduzido a `I; while E { C; P; }`.

**Observação de implementação:** nesta versão, a redução das construções sintáticas é feita durante a análise sintática, quando os nós equivalentes são construídos. O enunciado recomenda concentrar o desugaring em uma etapa explícita após a análise semântica e antes da geração de código. O resultado executável é equivalente para os recursos implementados, mas a organização das fases ainda pode ser ajustada para seguir literalmente essa recomendação.

## Uso de LLM
A implementação foi feita com auxilio do claude para o makefile e os testes; o trecho de código que teve alteração com LLM foi revisado e compreendido pelos integrantes do grupo antes da entrega.
