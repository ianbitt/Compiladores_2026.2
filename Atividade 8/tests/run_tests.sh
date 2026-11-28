#!/usr/bin/env bash
# Testes automaticos do compilador Cmd (Atividade 08).
# Programas validos: compila para .s, monta+linka com clang, executa
# e compara a saida com o valor esperado.
# Programas invalidos: confere que o compilador rejeita a entrada.

cd "$(dirname "$0")/.."
BIN=./cmd
pass=0
fail=0

check_valido() {
    local desc="$1" nome="$2" esperado="$3"

    if ! "$BIN" "tests/$nome.cmd" > /dev/null 2>&1; then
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

    out=$("$BIN" "tests/$nome.cmd" 2>&1)
    status=$?
    if [[ "$status" -ne 0 && "$out" == *"$esperado_substr"* ]]; then
        echo "PASS: $desc"
        pass=$((pass + 1))
    else
        echo "FAIL: $desc (status=$status, saida: $out)"
        fail=$((fail + 1))
    fi
}

check_valido "menor programa (return 7 * 6)"           minimo         42
check_valido "if/else: valor absoluto do delta"        delta          8
check_valido "while: soma de 1 a 9"                     soma           45
check_valido "while: resto de 10 por 4"                 resto          2
check_valido "while aninhado: mdc(18, 12)"              mdc            6
check_valido "operadores <, > e =="                     comparacoes    111
check_valido "comparacao com precedencia menor"         precedencia    1
check_valido "if dentro de while, else vazio"           pares          5
check_valido "while: fatorial de 5"                     fatorial       120
check_valido "variaveis com nomes do runtime"           nomes_runtime  12
check_valido "atribuicao com constante grande"          grande         100001

check_invalido "erro lexico (caractere invalido)"       erro_lexico               "Erro lexico"
check_invalido "erro sintatico (if sem else)"           erro_sintatico_else       "Erro sintatico"
check_invalido "erro sintatico (return dentro do if)"   erro_sintatico_return     "Erro sintatico"
check_invalido "atribuicao a variavel nao declarada"    erro_atrib_nao_declarada  "Erro semantico"
check_invalido "variavel nao declarada no lado direito" erro_rhs_nao_declarada    "Erro semantico"
check_invalido "declaracao duplicada"                   erro_duplicada            "Erro semantico"

echo
echo "Total: $((pass + fail)) | OK: $pass | Falhas: $fail"
[[ $fail -eq 0 ]]
