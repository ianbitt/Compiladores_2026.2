#!/bin/sh
# Executa os testes do compilador Fun (etapa final, ARM64/macOS).
# Deve ser chamado a partir da raiz do projeto (make test faz isso).
# Para cada teste: compila (.fun -> .s), monta e liga com clang, executa e
# compara a saida.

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
    bin="tests/out_$nome"

    if ! ./fun "$src" > /dev/null 2> "tests/out_$nome.err"; then
        erro "$nome" "o compilador falhou"; return
    fi
    if ! clang -o "$bin" "$asm" 2>> "tests/out_$nome.err"; then
        erro "$nome" "falha ao montar/ligar"; return
    fi

    obtido=$("./$bin")
    if [ "$obtido" = "$esperado" ]; then
        ok "$nome"
    else
        erro "$nome" "esperado '$esperado', obtido '$obtido'"
    fi
}

# teste_exec_erro <nome> <trecho esperado na saida de erro>
# o programa compila, mas deve terminar com erro em tempo de execucao
teste_exec_erro() {
    nome=$1
    trecho=$2
    bin="tests/out_$nome"

    if ! ./fun "tests/$nome.fun" > /dev/null 2> "tests/out_$nome.err"; then
        erro "$nome" "o compilador falhou"; return
    fi
    if ! clang -o "$bin" "tests/$nome.s" 2>> "tests/out_$nome.err"; then
        erro "$nome" "falha ao montar/ligar"; return
    fi

    if "./$bin" > /dev/null 2> "tests/out_$nome.run"; then
        erro "$nome" "o programa deveria ter terminado com erro"; return
    fi

    if grep -q "$trecho" "tests/out_$nome.run"; then
        ok "$nome"
    else
        erro "$nome" "saida de erro sem '$trecho'"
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

# arrays (etapa final)
teste_exec arr_global          30
teste_exec arr_local_zerado    7
teste_exec arr_compostos       1319
teste_exec arr_ordena          123579
teste_exec arr_crivo           25
teste_exec arr_fib_memo        2880067194370816120
teste_exec arr_repassa         12
teste_exec arr_indice_expr     50
teste_exec arr_grande          46
teste_exec_erro arr_erro_limite        "fora dos limites"
teste_exec_erro arr_erro_negativo      "fora dos limites"
teste_exec_erro arr_erro_limite_param  "fora dos limites"
teste_erro arr_erro_sem_indice         "Erro semantico"
teste_erro arr_erro_indexa_escalar     "Erro semantico"
teste_erro arr_erro_atrib_array        "Erro semantico"
teste_erro arr_erro_espera_array       "Erro semantico"
teste_erro arr_erro_espera_escalar     "Erro semantico"
teste_erro arr_erro_tamanho_zero       "Erro sintatico"
teste_erro arr_erro_tamanho_variavel   "Erro sintatico"
teste_erro arr_erro_inicializado       "Erro sintatico"

# extensoes da Atividade 10
teste_exec t1_fatorial       120
teste_exec t2_for            45
teste_exec t3_logico         -11
teste_exec t4_for_composto   416
teste_erro erro_sintatico    "Erro sintatico"
teste_erro erro_semantico    "Erro semantico"

# regressao: programas da Atividade 09
teste_exec a9_abs                8
teste_exec a9_fib                89
teste_exec a9_guia_f             131714583
teste_exec a9_sem_parametros     42
teste_exec a9_ordem_parametros   7
teste_exec a9_quatro_parametros  1234
teste_exec a9_chama_outra        51
teste_exec a9_mdc                6
teste_exec a9_fatorial           126
teste_exec a9_escopo             106
teste_exec a9_global_alterada    60
teste_exec a9_global_usa_funcao  81
teste_exec a9_nomes_runtime      42
teste_erro a9_erro_lexico               "Erro lexico"
teste_erro a9_erro_sem_var              "Erro sintatico"
teste_erro a9_erro_funcao_nao_declarada "Erro semantico"
teste_erro a9_erro_num_parametros       "Erro semantico"
teste_erro a9_erro_local_fora           "Erro semantico"
teste_erro a9_erro_var_como_funcao      "Erro semantico"
teste_erro a9_erro_funcao_como_var      "Erro semantico"
teste_erro a9_erro_funcao_duplicada     "Erro semantico"
teste_erro a9_erro_parametro_repetido   "Erro semantico"

printf '\n%d passaram, %d falharam\n' "$passou" "$falhou"
[ "$falhou" -eq 0 ]
