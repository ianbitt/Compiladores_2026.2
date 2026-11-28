#!/usr/bin/env bash
# Testes automaticos do compilador Fun (Atividade 09).
# Programas validos: compila para .s, monta+linka com clang, executa
# e compara a saida com o valor esperado.
# Programas invalidos: confere que o compilador rejeita a entrada.

cd "$(dirname "$0")/.."
BIN=./fun
pass=0
fail=0

check_valido() {
    local desc="$1" nome="$2" esperado="$3"

    if ! "$BIN" "tests/$nome.fun" > /dev/null 2>&1; then
        echo "FAIL: $desc (compilador rejeitou um programa valido)"
        fail=$((fail + 1))
        return
    fi

    if ! clang -o "tests/out_$nome" "tests/$nome.s" 2> /dev/null; then
        echo "FAIL: $desc (falha ao montar/linkar tests/$nome.s)"
        fail=$((fail + 1))
        return
    fi

    saida=$("tests/out_$nome")
    if [[ "$saida" == "$esperado" ]]; then
        echo "PASS: $desc (resultado $saida)"
        pass=$((pass + 1))
    else
        echo "FAIL: $desc (esperado $esperado, obtido $saida)"
        fail=$((fail + 1))
    fi
}

check_invalido() {
    local desc="$1" nome="$2" esperado_substr="$3"

    out=$("$BIN" "tests/$nome.fun" 2>&1)
    status=$?
    if [[ "$status" -ne 0 && "$out" == *"$esperado_substr"* ]]; then
        echo "PASS: $desc"
        pass=$((pass + 1))
    else
        echo "FAIL: $desc (status=$status, saida: $out)"
        fail=$((fail + 1))
    fi
}

check_valido "funcao com local e if (abs do delta)"       abs                8
check_valido "recursao direta (fib(10))"                  fib                89
check_valido "exemplo do guia (f(42), duas locais)"       guia_f             131714583
check_valido "funcao sem parametros"                      sem_parametros     42
check_valido "ordem dos parametros (sub(10, 3))"          ordem_parametros   7
check_valido "funcao com quatro parametros"               quatro_parametros  1234
check_valido "funcao que chama outra funcao"              chama_outra        51
check_valido "recursao com chamada como argumento (mdc)"  mdc                6
check_valido "while e atribuicao a parametro (fatorial)"  fatorial           126
check_valido "parametro esconde global de mesmo nome"     escopo             106
check_valido "funcao altera variavel global"              global_alterada    60
check_valido "global inicializada com chamada"            global_usa_funcao  81
check_valido "nomes iguais a rotulos do runtime"          nomes_runtime      42

check_invalido "erro lexico"                      erro_lexico               "Erro lexico"
check_invalido "declaracao global sem 'var'"      erro_sem_var              "Erro sintatico"
check_invalido "funcao nao declarada"             erro_funcao_nao_declarada "Erro semantico"
check_invalido "numero errado de parametros"      erro_num_parametros       "Erro semantico"
check_invalido "local usada fora da funcao"       erro_local_fora           "Erro semantico"
check_invalido "variavel chamada como funcao"     erro_var_como_funcao      "Erro semantico"
check_invalido "funcao usada como variavel"       erro_funcao_como_var      "Erro semantico"
check_invalido "funcao declarada duas vezes"      erro_funcao_duplicada     "Erro semantico"
check_invalido "parametro repetido"               erro_parametro_repetido   "Erro semantico"

echo
echo "Total: $((pass + fail)) | OK: $pass | Falhas: $fail"
[[ $fail -eq 0 ]]
