#!/bin/sh
# Executa os testes do compilador Fun.
# Deve ser chamado a partir da raiz do projeto (make test faz isso).
# Para cada teste: compila (.fun -> .s), monta, liga, executa e compara a saida.

cd "$(dirname "$0")/.." || exit 1

passou=0
falhou=0

ok()   { printf 'PASSOU  %s\n' "$1"; passou=$((passou + 1)); }
erro() { printf 'FALHOU  %s (%s)\n' "$1" "$2"; falhou=$((falhou + 1)); }

# teste_exec <nome> <saida esperada>
# o programa deve compilar e imprimir exatamente a saida esperada
teste_exec() {
    nome=$1
    esperado=$2
    src="tests/$nome.fun"
    asm="tests/$nome.s"
    obj="tests/out_$nome.o"
    bin="tests/out_$nome"

    if ! ./fun "$src" > /dev/null 2> "tests/out_$nome.err"; then
        erro "$nome" "o compilador falhou"; return
    fi
    if ! as --64 -I . -o "$obj" "$asm" 2>> "tests/out_$nome.err"; then
        erro "$nome" "falha ao montar"; return
    fi
    if ! ld -o "$bin" "$obj" 2>> "tests/out_$nome.err"; then
        erro "$nome" "falha ao ligar"; return
    fi

    obtido=$("./$bin")
    if [ "$obtido" = "$esperado" ]; then
        ok "$nome"
    else
        erro "$nome" "esperado '$esperado', obtido '$obtido'"
    fi
}

# teste_erro <nome> <trecho esperado na mensagem de erro>
# o compilador deve falhar e a mensagem deve conter o trecho
teste_erro() {
    nome=$1
    trecho=$2

    if ./fun "tests/$nome.fun" > /dev/null 2> "tests/out_$nome.err"; then
        erro "$nome" "o compilador deveria ter falhado"; return
    fi

    if grep -q "$trecho" "tests/out_$nome.err"; then
        ok "$nome"
    else
        erro "$nome" "mensagem sem '$trecho'"
    fi
}

teste_exec t1_fatorial       120
teste_exec t2_for            45
teste_exec t3_logico         -11
teste_exec t4_for_composto   416
teste_erro erro_sintatico    "Erro sintatico"
teste_erro erro_semantico    "Erro semantico"

printf '\n%d passaram, %d falharam\n' "$passou" "$falhou"
[ "$falhou" -eq 0 ]