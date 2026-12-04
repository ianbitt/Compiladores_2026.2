
# Compilador Fun — Linux x86-64 / Atividade 10

## Requisitos
- Linux x86-64 (ou WSL2 com Ubuntu 24.04)
- clang
- make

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
A suíte contém os 22 testes originais da Atividade 9 e dois casos adicionais para a Atividade 10.

## Backend x86-64/Linux
- Sintaxe AT&T do GNU assembler.
- Resultado de expressões em `%rax`.
- Argumentos empilhados do último para o primeiro.
- Variáveis locais e parâmetros endereçados por `%rbp`.
- Globais na seção `.bss`, acessadas com endereçamento relativo a `%rip`.
- Entrada em `_start`; impressão e saída implementadas em `runtime.s` com syscalls Linux.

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
A implementação e a documentação foram elaboradas com auxílio de um modelo de linguagem; o código deve ser revisado e compreendido pelos integrantes do grupo antes da entrega.
