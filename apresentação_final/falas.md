# Falas — apresentação final do compilador Fun

Duração estimada: 12 min 20 s, mais as perguntas.

- **João, slides 1 a 6** (~6 min 00 s): evolução da linguagem, da Atividade 6 à 10.
- **Ian, slides 7 a 12** (~6 min 20 s): port para ARM64, arrays e demonstração.
- Uma troca só, no início do slide 7.

## Antes de começar

- Abrir `slides.pdf` (ou `slides.html` no navegador: setas mudam de slide, `F` deixa em tela cheia).
- Deixar um terminal aberto na pasta `etapa final`, com `make` já rodado.
- Comandos da demonstração (slide 11):

```
make test
./fun tests/arr_crivo.fun
clang -o crivo tests/arr_crivo.s
./crivo            # 25

./fun tests/arr_ordena.fun && clang -o ordena tests/arr_ordena.s && ./ordena      # 123579
./fun tests/arr_fib_memo.fun && clang -o fib tests/arr_fib_memo.s && ./fib        # 2880067194370816120
```

## João

### 1. Capa (~30 s)

Boa tarde. Eu sou o João, este é o Ian, e vamos apresentar o nosso compilador da linguagem Fun. No seminário do Marco I mostramos o EC1, que só calculava expressões. Hoje mostramos o que veio depois: variáveis, comandos, funções e, no projeto final, arrays. Eu apresento a evolução da linguagem, da Atividade 6 até a 10. Depois o Ian mostra o port para ARM64 e a extensão de arrays, com uma demonstração.

### 2. Cinco passos até o projeto final (~1 min)

Esta é a linha do tempo. Nas Atividades 6 e 7 a linguagem ganhou variáveis. Na 8, comandos: if, while e comparações. Na 9, funções com parâmetros, variáveis locais e recursão. Na 10, uma série de atalhos de sintaxe. E no projeto final, arrays. Cada passo mexeu nas quatro fases do compilador: o léxico ganha tokens, o parser ganha regras, o semântico ganha verificações e a geração de código ganha instruções. O compilador saiu de umas 960 linhas de C para quase 2 mil. Na última linha de cada cartão está a plataforma: a gente revezou entre o meu Linux x86-64 e o Mac ARM64 do Ian, e a versão final é ARM64.

### 3. EV: variáveis e a primeira análise semântica (~1 min)

Começando pela EV, das Atividades 6 e 7. Um programa passa a ter declarações de variáveis antes da expressão final, que vem depois do sinal de igual. Com nomes, surgiu a primeira análise semântica: uma tabela de símbolos guarda as variáveis declaradas. As declarações são verificadas em ordem, e o lado direito é checado antes de o nome entrar na tabela. Por isso usar o y antes de declarar é erro, e declarar o x duas vezes também. Na geração de código, cada variável ocupa 8 bytes no segmento .bss.

### 4. Cmd: if, while e comparações (~1 min)

Com variáveis no lugar, o passo seguinte foi a Cmd, na Atividade 8: atribuição, if com else, while e as comparações menor, maior e igual. Com laço e desvio condicional, a linguagem fica Turing-completa. O exemplo calcula o fatorial de 5. No assembly à direita, a comparação é um cmp seguido de cset, que deixa 1 ou 0 em X0. O while vira dois rótulos: no início avaliamos a condição, e se ela der zero o beq salta para o fim; no fim do corpo, um b volta para o início. Os rótulos são numerados por um contador global, então laços aninhados não colidem.

### 5. Fun: funções, locais e recursão (~1 min 30 s)

Na Atividade 9 vieram as funções, com parâmetros, variáveis locais e recursão, como neste Fibonacci, que imprime 89. A parte mais delicada é o registro de ativação. Quem chama empilha os argumentos da direita para a esquerda, 16 bytes cada, e chama com bl, que guarda o endereço de retorno em X30. A função chamada salva X29 e X30, reserva espaço para as locais e aponta X29 para a base. A partir daí tudo tem deslocamento fixo em relação a X29: as locais embaixo, X29 e X30 salvos logo acima, e depois os argumentos. No semântico passamos a ter uma tabela global e uma tabela local por função. O nome da função entra na tabela antes do corpo, o que permite a recursão, e cada chamada tem o número de argumentos verificado.

### 6. Fun estendida: atalhos reescritos no parser (~1 min)

Por fim, a Atividade 10 acrescentou vários atalhos: atribuições compostas, incremento, menos unário, negação, menor ou igual, e e ou lógicos, for, if sem else e var sem valor inicial. A decisão foi resolver tudo no parser: cada construção nova é reescrita com nós que já existiam. Um for, por exemplo, vira a inicialização seguida de um while. Assim o semântico e a geração de código não mudaram nada, e isso facilitou muito o port que o Ian vai mostrar agora.

## Ian

### 7. x86-64 ↔ ARM64: só o back-end muda (~1 min)

Obrigado, João. Como a Atividade 10 foi feita em x86-64 no Linux, o primeiro passo do projeto final foi portar o compilador para ARM64 no Mac. A tabela mostra o que muda entre as duas arquiteturas. No x86, o push empilha 8 bytes; no ARM64, cada empilhamento ocupa 16, porque o sp precisa ficar alinhado em 16. O call do x86 guarda o retorno na pilha; o bl do ARM guarda em X30, então a função precisa salvar esse registrador. Uma global no ARM64 precisa de duas instruções, adrp e add, para montar o endereço. E no lugar de as e ld, usamos o clang. O importante é que só a geração de código e os deslocamentos da pilha mudaram: léxico, sintático e semântico ficaram iguais. É a separação entre front-end e back-end na prática.

### 8. Extensão: arrays de inteiros (~20 s)

Com o compilador em ARM64, partimos para a extensão do projeto final: arrays de inteiros, que o guia classifica como complexidade média. Mantivemos o escopo pequeno: arrays globais e locais.

### 9. O que a linguagem ganhou (~1 min 15 s)

Na linguagem, um array é declarado com var, o nome e o tamanho entre colchetes, e o tamanho precisa ser uma constante. Ele pode ser global, como o v, ou local de uma função, como o a, e sempre começa zerado. Cada elemento funciona como uma variável comum: pode ser lido, atribuído e usado com += e ++. Esse programa imprime 15. A extensão passou pelas quatro fases: o léxico ganhou os colchetes, o parser aceita v[i] em expressões e do lado esquerdo das atribuições, e o semântico marca cada nome como array ou escalar. Com isso, os erros da direita são pegos em tempo de compilação. Ficaram fora do escopo passar arrays para funções, inicializar na declaração e verificar o índice durante a execução, como em C.

### 10. Base em X2, índice multiplicado por 8 (~1 min 30 s)

Na geração de código, o acesso é sempre do mesmo jeito: o endereço base do array vai para X2, e o índice fica em X0 ou X1. A instrução ldr ou str com lsl 3 multiplica o índice por 8, o tamanho de um inteiro, e soma à base numa instrução só. O que muda é onde o array mora. O global é reservado no .bss com .lcomm, aqui 10 elementos, 80 bytes, e esse segmento já começa zerado. O local fica dentro do registro de ativação, e a base é X29 mais o deslocamento. Como a pilha guarda restos de chamadas anteriores, a função zera o array na entrada com este laço: str xzr grava zero e avança 8 bytes, até o contador chegar a zero.

### 11. make test e três programas com arrays (~2 min)

Para garantir que nada quebrou, temos 44 testes automáticos, que rodam com make test. 16 são de arrays: 8 programas que precisam imprimir o valor certo e 8 que o compilador precisa recusar com erro. Os outros 28 vêm das Atividades 9 e 10. [No terminal, na pasta etapa final, rodar make test.] Agora o crivo de Eratóstenes: compilo com o nosso compilador, ligo com o clang e executo. Ele conta os primos menores que 100: 25. [Se der tempo:] o bubble sort imprime 123579, os números ordenados lidos como um só, e o Fibonacci com memória calcula fib(90) na hora.

### 12. Obrigado! (~15 s)

Era isso. Obrigado, e estamos abertos a perguntas.

## Perguntas prováveis

1. **Por que 16 bytes por empilhamento no ARM64?** O sp precisa ficar alinhado em 16 bytes.
2. **Por que zerar o array local e não o global?** O .bss já começa zerado; a pilha guarda lixo de chamadas anteriores.
3. **E se o índice for negativo ou grande demais?** Não verificamos, como em C: o programa acessa a memória vizinha.
4. **Por que não dá para passar array para função?** Seria preciso passar o endereço em vez do valor, ou seja, passagem por referência. Ficou fora do escopo.
5. **Em v[i] += E, o índice é calculado duas vezes?** Não, uma vez só: ele fica em X1 enquanto o valor antigo é lido e o novo é gravado.
6. **Por que o limite de 100000 elementos?** É um limite nosso, para o registro de ativação não ficar gigante.
7. **Por que reescrever os atalhos da Atividade 10 no parser?** Assim o semântico e a geração de código não mudam, e o port para ARM64 ficou mais simples.
8. **O que mudou de verdade no port de x86-64 para ARM64?** Só a geração de código e os deslocamentos da pilha, que passaram de 8 para 16 bytes por espaço.
