#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

/*
   Compilador para a linguagem Cmd (Atividade 08)
   Gera assembly ARM64 para macOS.

   programa ::= decl* '{' cmd* 'return' exp ';' '}'
   decl     ::= id '=' exp ';'
   cmd      ::= if | while | atrib
   if       ::= 'if' exp '{' cmd* '}' 'else' '{' cmd* '}'
   while    ::= 'while' exp '{' cmd* '}'
   atrib    ::= id '=' exp ';'
   exp      ::= exp_a (('<' | '>' | '==') exp_a)*
   exp_a    ::= exp_m (('+' | '-') exp_m)*
   exp_m    ::= prim (('*' | '/') prim)*
   prim     ::= num | id | '(' exp ')'
*/

static void *aloca(size_t n) {
    void *p = calloc(1, n);

    if (!p) {
        fprintf(stderr, "Erro de memoria.\n");
        exit(1);
    }

    return p;
}

static char *copia_lexema(const char *src, int inicio, int fim) {
    int n = fim - inicio;
    char *s = aloca(n + 1);

    memcpy(s, src + inicio, n);
    s[n] = '\0';

    return s;
}

static char *copia_str(const char *s) {
    return copia_lexema(s, 0, (int)strlen(s));
}

// Analise lexica

typedef enum {
    TK_NUMERO,
    TK_IDENT,
    TK_IF,
    TK_ELSE,
    TK_WHILE,
    TK_RETURN,
    TK_SOMA,
    TK_SUB,
    TK_MULT,
    TK_DIV,
    TK_MENOR,
    TK_MAIOR,
    TK_IGUALDADE,
    TK_IGUAL,
    TK_PONTO_VIRGULA,
    TK_PAREN_ESQ,
    TK_PAREN_DIR,
    TK_CHAVE_ESQ,
    TK_CHAVE_DIR,
    TK_EOF,
    TK_ERRO
} TipoToken;

typedef struct {
    TipoToken tipo;
    char *lexema;
    int posicao;
} Token;

static const char *nome_tipo(TipoToken t) {
    switch (t) {
        case TK_NUMERO:         return "Numero";
        case TK_IDENT:          return "Identificador";
        case TK_IF:             return "If";
        case TK_ELSE:           return "Else";
        case TK_WHILE:          return "While";
        case TK_RETURN:         return "Return";
        case TK_SOMA:           return "Soma";
        case TK_SUB:            return "Sub";
        case TK_MULT:           return "Mult";
        case TK_DIV:            return "Div";
        case TK_MENOR:          return "Menor";
        case TK_MAIOR:          return "Maior";
        case TK_IGUALDADE:      return "Igualdade";
        case TK_IGUAL:          return "Igual";
        case TK_PONTO_VIRGULA:  return "PontoVirgula";
        case TK_PAREN_ESQ:      return "ParenEsq";
        case TK_PAREN_DIR:      return "ParenDir";
        case TK_CHAVE_ESQ:      return "ChaveEsq";
        case TK_CHAVE_DIR:      return "ChaveDir";
        case TK_EOF:            return "EOF";
        default:                return "ErroLexico";
    }
}

// palavras-chave sao reconhecidas como identificadores e depois testadas
static TipoToken tipo_palavra(const char *lexema) {
    if (strcmp(lexema, "if") == 0)     return TK_IF;
    if (strcmp(lexema, "else") == 0)   return TK_ELSE;
    if (strcmp(lexema, "while") == 0)  return TK_WHILE;
    if (strcmp(lexema, "return") == 0) return TK_RETURN;
    return TK_IDENT;
}

static Token *analisa_lexico(const char *src, int *out_n) {
    int cap = 16;
    int n = 0;
    Token *toks = malloc(cap * sizeof(Token));
    int i = 0;

    if (!toks) {
        fprintf(stderr, "Erro de memoria.\n");
        exit(1);
    }

    for (;;) {
        while (isspace((unsigned char)src[i])) {
            i++;
        }

        if (n >= cap) {
            cap *= 2;
            Token *novo = realloc(toks, cap * sizeof(Token));

            if (!novo) {
                fprintf(stderr, "Erro de memoria.\n");
                exit(1);
            }

            toks = novo;
        }

        Token *t = &toks[n++];
        char c = src[i];
        int j = i;

        t->posicao = i;

        if (c == '\0') {
            t->tipo = TK_EOF;
            t->lexema = copia_lexema(src, i, i);
            break;
        }

        if (isalpha((unsigned char)c)) {
            while (isalnum((unsigned char)src[j])) j++;

            t->lexema = copia_lexema(src, i, j);
            t->tipo = tipo_palavra(t->lexema);
            i = j;
            continue;
        }

        if (isdigit((unsigned char)c)) {
            while (isdigit((unsigned char)src[j])) j++;

            // numero seguido de letra (ex: 237axy) e erro lexico
            if (isalpha((unsigned char)src[j])) {
                while (isalnum((unsigned char)src[j])) j++;

                t->tipo = TK_ERRO;
                t->lexema = copia_lexema(src, i, j);
                break;
            }

            t->tipo = TK_NUMERO;
            t->lexema = copia_lexema(src, i, j);
            i = j;
            continue;
        }

        // '==' e '=' sao diferenciados olhando o proximo caractere
        if (c == '=' && src[i + 1] == '=') {
            t->tipo = TK_IGUALDADE;
            t->lexema = copia_lexema(src, i, i + 2);
            i += 2;
            continue;
        }

        switch (c) {
            case '+': t->tipo = TK_SOMA; break;
            case '-': t->tipo = TK_SUB; break;
            case '*': t->tipo = TK_MULT; break;
            case '/': t->tipo = TK_DIV; break;
            case '<': t->tipo = TK_MENOR; break;
            case '>': t->tipo = TK_MAIOR; break;
            case '=': t->tipo = TK_IGUAL; break;
            case ';': t->tipo = TK_PONTO_VIRGULA; break;
            case '(': t->tipo = TK_PAREN_ESQ; break;
            case ')': t->tipo = TK_PAREN_DIR; break;
            case '{': t->tipo = TK_CHAVE_ESQ; break;
            case '}': t->tipo = TK_CHAVE_DIR; break;
            default:  t->tipo = TK_ERRO; break;
        }

        t->lexema = copia_lexema(src, i, i + 1);
        i++;

        if (t->tipo == TK_ERRO) break;
    }

    *out_n = n;
    return toks;
}

// Arvore de sintaxe abstrata

typedef enum {
    ND_CONST,
    ND_VAR,
    ND_OPBIN
} TipoExp;

// op: '+', '-', '*', '/', '<', '>' ou 'e' (igualdade ==)
typedef struct Exp {
    TipoExp tipo;
    long valor;
    char op;
    char *nome;
    struct Exp *esq;
    struct Exp *dir;
} Exp;

typedef enum {
    CMD_ATRIB,
    CMD_IF,
    CMD_WHILE
} TipoCmd;

/*
   atrib: nome = exp
   if:    if exp { corpo } else { senao }
   while: while exp { corpo }
*/
typedef struct Cmd {
    TipoCmd tipo;
    char *nome;
    Exp *exp;
    struct Cmd *corpo;
    struct Cmd *senao;
    struct Cmd *prox;
} Cmd;

typedef struct Declaracao {
    char *nome;
    Exp *expressao;
    struct Declaracao *prox;
} Declaracao;

typedef struct {
    Declaracao *decls;
    Cmd *cmds;
    Exp *resultado;
} Programa;

static Exp *novo_const(long valor) {
    Exp *e = aloca(sizeof(Exp));
    e->tipo = ND_CONST;
    e->valor = valor;
    return e;
}

static Exp *novo_var(const char *nome) {
    Exp *e = aloca(sizeof(Exp));
    e->tipo = ND_VAR;
    e->nome = copia_str(nome);
    return e;
}

static Exp *novo_opbin(char op, Exp *esq, Exp *dir) {
    Exp *e = aloca(sizeof(Exp));
    e->tipo = ND_OPBIN;
    e->op = op;
    e->esq = esq;
    e->dir = dir;
    return e;
}

static void libera_exp(Exp *e) {
    if (!e) return;

    libera_exp(e->esq);
    libera_exp(e->dir);
    free(e->nome);
    free(e);
}

static void libera_cmds(Cmd *c) {
    while (c) {
        Cmd *prox = c->prox;

        free(c->nome);
        libera_exp(c->exp);
        libera_cmds(c->corpo);
        libera_cmds(c->senao);
        free(c);

        c = prox;
    }
}

static void libera_programa(Programa *p) {
    if (!p) return;

    Declaracao *d = p->decls;

    while (d) {
        Declaracao *prox = d->prox;
        free(d->nome);
        libera_exp(d->expressao);
        free(d);
        d = prox;
    }

    libera_cmds(p->cmds);
    libera_exp(p->resultado);
    free(p);
}

// Analise sintatica (descendente recursiva)

static Token *toks_global;
static int idx_global;
static int erro_sintatico;
static char erro_msg[256];

static Token *token_atual(void) {
    return &toks_global[idx_global];
}

static Token *avanca(void) {
    Token *t = &toks_global[idx_global];

    if (t->tipo != TK_EOF) {
        idx_global++;
    }

    return t;
}

static void reporta_erro_sintatico(Token *tok, const char *esperado) {
    if (erro_sintatico) return;

    erro_sintatico = 1;

    snprintf(
        erro_msg,
        sizeof(erro_msg),
        "Erro sintatico na posicao %d: esperado %s, encontrado '%s'",
        tok->posicao,
        esperado,
        tok->lexema
    );
}

static void verifica_prox_token(TipoToken esperado, const char *desc) {
    if (erro_sintatico) return;

    Token *tok = avanca();

    if (tok->tipo != esperado) {
        reporta_erro_sintatico(tok, desc);
    }
}

static Exp *analisa_exp(void);

static Exp *analisa_primario(void) {
    if (erro_sintatico) return NULL;

    Token *tok = avanca();

    if (tok->tipo == TK_NUMERO) {
        return novo_const(atol(tok->lexema));
    }

    if (tok->tipo == TK_IDENT) {
        return novo_var(tok->lexema);
    }

    if (tok->tipo == TK_PAREN_ESQ) {
        Exp *e = analisa_exp();

        verifica_prox_token(TK_PAREN_DIR, "')'");

        if (erro_sintatico) {
            libera_exp(e);
            return NULL;
        }

        return e;
    }

    reporta_erro_sintatico(tok, "um numero, identificador ou '('");
    return NULL;
}

static Exp *analisa_exp_m(void) {
    Exp *esq = analisa_primario();

    while (!erro_sintatico &&
           (token_atual()->tipo == TK_MULT ||
            token_atual()->tipo == TK_DIV)) {
        char op = avanca()->tipo == TK_MULT ? '*' : '/';
        Exp *dir = analisa_primario();
        esq = novo_opbin(op, esq, dir);
    }

    if (erro_sintatico) {
        libera_exp(esq);
        return NULL;
    }

    return esq;
}

static Exp *analisa_exp_a(void) {
    Exp *esq = analisa_exp_m();

    while (!erro_sintatico &&
           (token_atual()->tipo == TK_SOMA ||
            token_atual()->tipo == TK_SUB)) {
        char op = avanca()->tipo == TK_SOMA ? '+' : '-';
        Exp *dir = analisa_exp_m();
        esq = novo_opbin(op, esq, dir);
    }

    if (erro_sintatico) {
        libera_exp(esq);
        return NULL;
    }

    return esq;
}

// nivel das comparacoes: precedencia mais baixa que os aritmeticos
static Exp *analisa_exp(void) {
    Exp *esq = analisa_exp_a();

    while (!erro_sintatico &&
           (token_atual()->tipo == TK_MENOR ||
            token_atual()->tipo == TK_MAIOR ||
            token_atual()->tipo == TK_IGUALDADE)) {
        TipoToken t = avanca()->tipo;
        char op = t == TK_MENOR ? '<' : (t == TK_MAIOR ? '>' : 'e');
        Exp *dir = analisa_exp_a();
        esq = novo_opbin(op, esq, dir);
    }

    if (erro_sintatico) {
        libera_exp(esq);
        return NULL;
    }

    return esq;
}

static Cmd *analisa_cmd(void);

// le uma sequencia de comandos entre chaves: '{' cmd* '}'
static Cmd *analisa_bloco(void) {
    Cmd *inicio = NULL;
    Cmd *fim = NULL;

    verifica_prox_token(TK_CHAVE_ESQ, "'{'");

    while (!erro_sintatico &&
           token_atual()->tipo != TK_CHAVE_DIR &&
           token_atual()->tipo != TK_EOF) {
        Cmd *c = analisa_cmd();

        if (!c) break;

        if (fim) fim->prox = c;
        else inicio = c;
        fim = c;
    }

    verifica_prox_token(TK_CHAVE_DIR, "'}'");

    if (erro_sintatico) {
        libera_cmds(inicio);
        return NULL;
    }

    return inicio;
}

static Cmd *analisa_cmd(void) {
    Token *tok = token_atual();
    Cmd *c = aloca(sizeof(Cmd));

    if (tok->tipo == TK_IF) {
        avanca();
        c->tipo = CMD_IF;
        c->exp = analisa_exp();
        c->corpo = analisa_bloco();
        verifica_prox_token(TK_ELSE, "'else'");
        c->senao = analisa_bloco();
    }
    else if (tok->tipo == TK_WHILE) {
        avanca();
        c->tipo = CMD_WHILE;
        c->exp = analisa_exp();
        c->corpo = analisa_bloco();
    }
    else if (tok->tipo == TK_IDENT) {
        avanca();
        c->tipo = CMD_ATRIB;
        c->nome = copia_str(tok->lexema);
        verifica_prox_token(TK_IGUAL, "'='");
        if (!erro_sintatico) c->exp = analisa_exp();
        verifica_prox_token(TK_PONTO_VIRGULA, "';'");
    }
    else {
        reporta_erro_sintatico(tok, "um comando (if, while, atribuicao) ou 'return'");
    }

    if (erro_sintatico) {
        libera_cmds(c);
        return NULL;
    }

    return c;
}

static Programa *analisa_programa(void) {
    Programa *p = aloca(sizeof(Programa));
    Declaracao *ult_decl = NULL;
    Cmd *ult_cmd = NULL;

    // declaracoes: terminam no '{'
    while (!erro_sintatico && token_atual()->tipo == TK_IDENT) {
        Token *ident = avanca();

        verifica_prox_token(TK_IGUAL, "'='");
        Exp *e = erro_sintatico ? NULL : analisa_exp();
        verifica_prox_token(TK_PONTO_VIRGULA, "';'");

        if (erro_sintatico) {
            libera_exp(e);
            break;
        }

        Declaracao *d = aloca(sizeof(Declaracao));
        d->nome = copia_str(ident->lexema);
        d->expressao = e;

        if (ult_decl) ult_decl->prox = d;
        else p->decls = d;
        ult_decl = d;
    }

    verifica_prox_token(TK_CHAVE_ESQ, "'{' iniciando o corpo do programa");

    // comandos: terminam no 'return'
    while (!erro_sintatico &&
           token_atual()->tipo != TK_RETURN &&
           token_atual()->tipo != TK_EOF) {
        Cmd *c = analisa_cmd();

        if (!c) break;

        if (ult_cmd) ult_cmd->prox = c;
        else p->cmds = c;
        ult_cmd = c;
    }

    verifica_prox_token(TK_RETURN, "'return'");
    if (!erro_sintatico) p->resultado = analisa_exp();
    verifica_prox_token(TK_PONTO_VIRGULA, "';'");
    verifica_prox_token(TK_CHAVE_DIR, "'}' fechando o corpo do programa");
    verifica_prox_token(TK_EOF, "o final da entrada");

    if (erro_sintatico) {
        libera_programa(p);
        return NULL;
    }

    return p;
}

// Impressao da arvore

static void imprime_exp(Exp *e) {
    if (e->tipo == ND_CONST) {
        printf("%ld", e->valor);
    }
    else if (e->tipo == ND_VAR) {
        printf("%s", e->nome);
    }
    else {
        printf("(");
        imprime_exp(e->esq);
        if (e->op == 'e') printf(" == ");
        else printf(" %c ", e->op);
        imprime_exp(e->dir);
        printf(")");
    }
}

static void imprime_cmds(Cmd *c, int nivel) {
    for (; c; c = c->prox) {
        printf("%*s", nivel * 2, "");

        if (c->tipo == CMD_ATRIB) {
            printf("%s = ", c->nome);
            imprime_exp(c->exp);
            printf(";\n");
        }
        else if (c->tipo == CMD_IF) {
            printf("if ");
            imprime_exp(c->exp);
            printf(" {\n");
            imprime_cmds(c->corpo, nivel + 1);
            printf("%*s} else {\n", nivel * 2, "");
            imprime_cmds(c->senao, nivel + 1);
            printf("%*s}\n", nivel * 2, "");
        }
        else {
            printf("while ");
            imprime_exp(c->exp);
            printf(" {\n");
            imprime_cmds(c->corpo, nivel + 1);
            printf("%*s}\n", nivel * 2, "");
        }
    }
}

static void imprime_programa(Programa *p) {
    for (Declaracao *d = p->decls; d; d = d->prox) {
        printf("%s = ", d->nome);
        imprime_exp(d->expressao);
        printf(";\n");
    }

    printf("{\n");
    imprime_cmds(p->cmds, 1);
    printf("  return ");
    imprime_exp(p->resultado);
    printf(";\n}\n");
}

// Analise semantica: tabela de simbolos

typedef struct {
    char **nomes;
    int quantidade;
    int capacidade;
} TabelaSimbolos;

static int busca_simbolo(TabelaSimbolos *t, const char *nome) {
    for (int i = 0; i < t->quantidade; i++) {
        if (strcmp(t->nomes[i], nome) == 0) {
            return 1;
        }
    }

    return 0;
}

static void adiciona_simbolo(TabelaSimbolos *t, const char *nome) {
    if (t->quantidade >= t->capacidade) {
        int nova = t->capacidade == 0 ? 8 : t->capacidade * 2;
        char **novo = realloc(t->nomes, nova * sizeof(char *));

        if (!novo) {
            fprintf(stderr, "Erro de memoria.\n");
            exit(1);
        }

        t->nomes = novo;
        t->capacidade = nova;
    }

    t->nomes[t->quantidade++] = copia_str(nome);
}

static void libera_tabela(TabelaSimbolos *t) {
    for (int i = 0; i < t->quantidade; i++) {
        free(t->nomes[i]);
    }

    free(t->nomes);
}

static int verifica_variaveis(Exp *e, TabelaSimbolos *t) {
    if (!e || e->tipo == ND_CONST) return 1;

    if (e->tipo == ND_VAR) {
        if (!busca_simbolo(t, e->nome)) {
            fprintf(stderr,
                "Erro semantico: variavel '%s' utilizada sem ter sido declarada.\n",
                e->nome);
            return 0;
        }

        return 1;
    }

    return verifica_variaveis(e->esq, t) &&
           verifica_variaveis(e->dir, t);
}

// atribuicao: lado direito e lado esquerdo precisam estar declarados;
// nada e inserido na tabela (atribuicao nao cria variavel)
static int verifica_cmds(Cmd *c, TabelaSimbolos *t) {
    for (; c; c = c->prox) {
        if (!verifica_variaveis(c->exp, t)) return 0;

        if (c->tipo == CMD_ATRIB && !busca_simbolo(t, c->nome)) {
            fprintf(stderr,
                "Erro semantico: atribuicao a variavel '%s' que nao foi declarada.\n",
                c->nome);
            return 0;
        }

        if (!verifica_cmds(c->corpo, t)) return 0;
        if (!verifica_cmds(c->senao, t)) return 0;
    }

    return 1;
}

static int analisa_semantica(Programa *p, TabelaSimbolos *t) {
    for (Declaracao *d = p->decls; d; d = d->prox) {
        if (busca_simbolo(t, d->nome)) {
            fprintf(stderr,
                "Erro semantico: variavel '%s' declarada mais de uma vez.\n",
                d->nome);
            return 0;
        }

        if (!verifica_variaveis(d->expressao, t)) return 0;

        adiciona_simbolo(t, d->nome);
    }

    return verifica_cmds(p->cmds, t) &&
           verifica_variaveis(p->resultado, t);
}

// Geracao de codigo ARM64 (macOS)
//
// Expressoes deixam o resultado em X0. Operacoes binarias:
//   <codigo esq>; empilha X0; <codigo dir>; desempilha esq em X1; X1 op X0
// Variaveis ficam na secao BSS com o prefixo "var_" para nao colidirem
// com rotulos do runtime (ex: loop, buffer, sair).

static int contador_rotulos = 0;

static void gera_constante(FILE *f, long valor) {
    if (valor >= 0 && valor <= 0xFFFF) {
        fprintf(f, "    mov x0, #%ld\n", valor);
    } else {
        fprintf(f, "    ldr x0, =%ld\n", valor);
    }
}

static void gera_endereco(FILE *f, const char *nome) {
    fprintf(f, "    adrp x2, var_%s@PAGE\n", nome);
    fprintf(f, "    add x2, x2, var_%s@PAGEOFF\n", nome);
}

static void gera_exp(FILE *f, Exp *e) {
    if (e->tipo == ND_CONST) {
        gera_constante(f, e->valor);
        return;
    }

    if (e->tipo == ND_VAR) {
        gera_endereco(f, e->nome);
        fputs("    ldr x0, [x2]\n", f);
        return;
    }

    gera_exp(f, e->esq);
    fputs("    str x0, [sp, #-16]!\n", f);
    gera_exp(f, e->dir);
    fputs("    ldr x1, [sp], #16\n", f);

    switch (e->op) {
        case '+': fputs("    add x0, x1, x0\n", f); break;
        case '-': fputs("    sub x0, x1, x0\n", f); break;
        case '*': fputs("    mul x0, x1, x0\n", f); break;
        case '/': fputs("    sdiv x0, x1, x0\n", f); break;
        case '<': fputs("    cmp x1, x0\n    cset x0, lt\n", f); break;
        case '>': fputs("    cmp x1, x0\n    cset x0, gt\n", f); break;
        case 'e': fputs("    cmp x1, x0\n    cset x0, eq\n", f); break;
    }
}

static void gera_atribuicao(FILE *f, const char *nome, Exp *e) {
    gera_exp(f, e);
    gera_endereco(f, nome);
    fputs("    str x0, [x2]\n", f);
}

static void gera_cmds(FILE *f, Cmd *c) {
    for (; c; c = c->prox) {
        if (c->tipo == CMD_ATRIB) {
            gera_atribuicao(f, c->nome, c->exp);
        }
        else if (c->tipo == CMD_IF) {
            int r = contador_rotulos++;

            gera_exp(f, c->exp);
            fprintf(f, "    cmp x0, #0\n");
            fprintf(f, "    beq Lfalso%d\n", r);
            gera_cmds(f, c->corpo);
            fprintf(f, "    b Lfim%d\n", r);
            fprintf(f, "Lfalso%d:\n", r);
            gera_cmds(f, c->senao);
            fprintf(f, "Lfim%d:\n", r);
        }
        else {
            int r = contador_rotulos++;

            fprintf(f, "Linicio%d:\n", r);
            gera_exp(f, c->exp);
            fprintf(f, "    cmp x0, #0\n");
            fprintf(f, "    beq Lfim%d\n", r);
            gera_cmds(f, c->corpo);
            fprintf(f, "    b Linicio%d\n", r);
            fprintf(f, "Lfim%d:\n", r);
        }
    }
}

static int gera_assembly(const char *caminho, Programa *p, TabelaSimbolos *t) {
    FILE *f = fopen(caminho, "w");

    if (!f) {
        fprintf(stderr, "Erro ao criar arquivo assembly.\n");
        return 0;
    }

    fputs(
        "//\n"
        "// saida gerada pelo compilador Cmd\n"
        "// versao arm64 + macOS\n"
        "//\n"
        ".global _main\n"
        "\n"
        ".text\n"
        ".align 2\n"
        "\n"
        "_main:\n",
        f
    );

    for (Declaracao *d = p->decls; d; d = d->prox) {
        gera_atribuicao(f, d->nome, d->expressao);
    }

    gera_cmds(f, p->cmds);
    gera_exp(f, p->resultado);

    fputs(
        "\n"
        "    bl imprime_num\n"
        "    b sair\n"
        "\n"
        ".include \"runtime.s\"\n"
        "\n"
        ".bss\n",
        f
    );

    for (int i = 0; i < t->quantidade; i++) {
        fprintf(f, "    .lcomm var_%s, 8, 3\n", t->nomes[i]);
    }

    return fclose(f) == 0;
}

// Leitura do arquivo de entrada

static char *le_arquivo(const char *caminho) {
    FILE *f = fopen(caminho, "r");

    if (!f) {
        fprintf(stderr, "Erro: nao foi possivel abrir o arquivo '%s'\n", caminho);
        exit(1);
    }

    fseek(f, 0, SEEK_END);
    long tamanho = ftell(f);
    fseek(f, 0, SEEK_SET);

    if (tamanho < 0) {
        fclose(f);
        fprintf(stderr, "Erro ao ler arquivo.\n");
        exit(1);
    }

    char *buffer = aloca((size_t)tamanho + 1);
    size_t lidos = fread(buffer, 1, (size_t)tamanho, f);

    fclose(f);
    buffer[lidos] = '\0';

    return buffer;
}

static void libera_tokens(Token *toks, int n) {
    for (int i = 0; i < n; i++) {
        free(toks[i].lexema);
    }

    free(toks);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Uso: %s <arquivo.cmd>\n", argv[0]);
        return 1;
    }

    char *fonte = le_arquivo(argv[1]);
    int n;
    Token *toks = analisa_lexico(fonte, &n);

    free(fonte);

    printf("== Tokens ==\n");

    for (int i = 0; i < n; i++) {
        printf("<%s, \"%s\", %d>\n",
            nome_tipo(toks[i].tipo), toks[i].lexema, toks[i].posicao);
    }

    if (toks[n - 1].tipo == TK_ERRO) {
        fprintf(stderr, "\nErro lexico na posicao %d: lexema invalido '%s'\n",
            toks[n - 1].posicao, toks[n - 1].lexema);
        libera_tokens(toks, n);
        return 1;
    }

    toks_global = toks;
    idx_global = 0;
    erro_sintatico = 0;

    Programa *programa = analisa_programa();

    printf("\n== Arvore sintatica ==\n");

    if (!programa) {
        fprintf(stderr, "%s\n", erro_msg);
        libera_tokens(toks, n);
        return 1;
    }

    imprime_programa(programa);

    printf("\n== Analise semantica ==\n");

    TabelaSimbolos tabela = {0};

    if (!analisa_semantica(programa, &tabela)) {
        libera_tabela(&tabela);
        libera_programa(programa);
        libera_tokens(toks, n);
        return 1;
    }

    printf("Analise semantica concluida com sucesso.\n");

    // saida: troca a extensao .cmd por .s
    size_t tamanho = strlen(argv[1]);
    size_t base = tamanho;

    if (tamanho >= 4 && strcmp(argv[1] + tamanho - 4, ".cmd") == 0) {
        base = tamanho - 4;
    }

    char *saida = aloca(base + 3);
    memcpy(saida, argv[1], base);
    memcpy(saida + base, ".s", 3);

    printf("\n== Geracao de codigo ==\n");

    int sucesso = gera_assembly(saida, programa, &tabela);

    if (sucesso) {
        printf("Assembly ARM64/macOS gerado: %s\n", saida);
    } else {
        fprintf(stderr, "Erro ao gerar assembly.\n");
    }

    free(saida);
    libera_tabela(&tabela);
    libera_programa(programa);
    libera_tokens(toks, n);

    return sucesso ? 0 : 1;
}
