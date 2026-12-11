#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

/*
   Compilador para a linguagem Fun (Atividades 09 e 10)
   Gera assembly ARM64 para macOS (versao portada da Atividade 10 x86-64).

   programa ::= decl* 'main' '{' cmd* 'return' exp ';' '}'
   decl     ::= vardecl | fundecl
   fundecl  ::= 'fun' id '(' arglist? ')' '{' vardecl* cmd* 'return' exp ';' '}'
   arglist  ::= id (',' id)*
   vardecl  ::= 'var' id ('=' exp)? ';'
   cmd      ::= if | while | for | atrib
   if       ::= 'if' exp '{' cmd* '}' ('else' '{' cmd* '}')?
   while    ::= 'while' exp '{' cmd* '}'
   for      ::= 'for' '(' clausula ';' exp ';' clausula ')' '{' cmd* '}'
   atrib    ::= clausula ';'
   clausula ::= id ('=' | '+=' | '-=' | '*=' | '/=') exp | id ('++' | '--')
   exp      ::= exp_e ('||' exp_e)*
   exp_e    ::= exp_c ('&&' exp_c)*
   exp_c    ::= exp_a (('<' | '>' | '<=' | '>=' | '==') exp_a)*
   exp_a    ::= exp_m (('+' | '-') exp_m)*
   exp_m    ::= prim (('*' | '/') prim)*
   prim     ::= num | id | '(' exp ')' | chamada | '-' prim | '!' prim
   chamada  ::= id '(' (exp (',' exp)*)? ')'

   Acucar sintatico (Atividade 10): as extensoes abaixo sao transformadas
   em construcoes basicas ja durante a analise sintatica, de modo que a
   analise semantica e o gerador de codigo nao precisam conhece-las.

     x op= E        ->  x = x op E
     x++ / x--      ->  x = x + 1 / x = x - 1
     A <= B         ->  (A < B) + (A == B)
     A >= B         ->  (A > B) + (A == B)
     -A             ->  0 - A
     !A             ->  1 - A
     A && B         ->  (A + B) == 2       (sem curto-circuito)
     A || B         ->  (A + B) > 0        (sem curto-circuito)
     if E { C }     ->  if E { C } else { }
     var x;         ->  var x = 0;
     for (I;E;P){C} ->  I; while E { C; P; }
*/

static void *aloca(size_t n) {
    void *p = calloc(1, n);

    if (!p) {
        fprintf(stderr, "Erro de memoria.\n");
        exit(1);
    }

    return p;
}

static void *realoca(void *p, size_t n) {
    void *novo = realloc(p, n);

    if (!novo) {
        fprintf(stderr, "Erro de memoria.\n");
        exit(1);
    }

    return novo;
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
    TK_FOR,
    TK_RETURN,
    TK_FUN,
    TK_VAR,
    TK_MAIN,
    TK_SOMA,
    TK_SUB,
    TK_MULT,
    TK_DIV,
    TK_MENOR,
    TK_MAIOR,
    TK_IGUALDADE,
    TK_IGUAL,
    TK_MENOR_IGUAL,
    TK_MAIOR_IGUAL,
    TK_E_LOGICO,
    TK_OU_LOGICO,
    TK_NAO_LOGICO,
    TK_INCREMENTO,
    TK_DECREMENTO,
    TK_MAIS_IGUAL,
    TK_MENOS_IGUAL,
    TK_MULT_IGUAL,
    TK_DIV_IGUAL,
    TK_PONTO_VIRGULA,
    TK_VIRGULA,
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
        case TK_FOR:            return "For";
        case TK_RETURN:         return "Return";
        case TK_FUN:            return "Fun";
        case TK_VAR:            return "Var";
        case TK_MAIN:           return "Main";
        case TK_SOMA:           return "Soma";
        case TK_SUB:            return "Sub";
        case TK_MULT:           return "Mult";
        case TK_DIV:            return "Div";
        case TK_MENOR:          return "Menor";
        case TK_MAIOR:          return "Maior";
        case TK_IGUALDADE:      return "Igualdade";
        case TK_IGUAL:          return "Igual";
        case TK_MENOR_IGUAL:    return "MenorIgual";
        case TK_MAIOR_IGUAL:    return "MaiorIgual";
        case TK_E_LOGICO:       return "ELogico";
        case TK_OU_LOGICO:      return "OuLogico";
        case TK_NAO_LOGICO:     return "NaoLogico";
        case TK_INCREMENTO:     return "Incremento";
        case TK_DECREMENTO:     return "Decremento";
        case TK_MAIS_IGUAL:     return "MaisIgual";
        case TK_MENOS_IGUAL:    return "MenosIgual";
        case TK_MULT_IGUAL:     return "MultIgual";
        case TK_DIV_IGUAL:      return "DivIgual";
        case TK_PONTO_VIRGULA:  return "PontoVirgula";
        case TK_VIRGULA:        return "Virgula";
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
    if (strcmp(lexema, "for") == 0)    return TK_FOR;
    if (strcmp(lexema, "return") == 0) return TK_RETURN;
    if (strcmp(lexema, "fun") == 0)    return TK_FUN;
    if (strcmp(lexema, "var") == 0)    return TK_VAR;
    if (strcmp(lexema, "main") == 0)   return TK_MAIN;
    return TK_IDENT;
}

// operadores de dois caracteres (maximal munch)
typedef struct {
    char a;
    char b;
    TipoToken tipo;
} OpDuplo;

static const OpDuplo ops_duplos[] = {
    { '<', '=', TK_MENOR_IGUAL },
    { '>', '=', TK_MAIOR_IGUAL },
    { '=', '=', TK_IGUALDADE },
    { '&', '&', TK_E_LOGICO },
    { '|', '|', TK_OU_LOGICO },
    { '+', '+', TK_INCREMENTO },
    { '-', '-', TK_DECREMENTO },
    { '+', '=', TK_MAIS_IGUAL },
    { '-', '=', TK_MENOS_IGUAL },
    { '*', '=', TK_MULT_IGUAL },
    { '/', '=', TK_DIV_IGUAL }
};

static Token *analisa_lexico(const char *src, int *out_n) {
    int cap = 16;
    int n = 0;
    Token *toks = realoca(NULL, cap * sizeof(Token));
    int i = 0;

    for (;;) {
        while (isspace((unsigned char)src[i])) {
            i++;
        }

        if (n >= cap) {
            cap *= 2;
            toks = realoca(toks, cap * sizeof(Token));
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

        int achou = 0;

        for (size_t k = 0; k < sizeof(ops_duplos) / sizeof(ops_duplos[0]); k++) {
            if (c == ops_duplos[k].a && src[i + 1] == ops_duplos[k].b) {
                t->tipo = ops_duplos[k].tipo;
                t->lexema = copia_lexema(src, i, i + 2);
                i += 2;
                achou = 1;
                break;
            }
        }

        if (achou) continue;

        switch (c) {
            case '+': t->tipo = TK_SOMA; break;
            case '-': t->tipo = TK_SUB; break;
            case '*': t->tipo = TK_MULT; break;
            case '/': t->tipo = TK_DIV; break;
            case '<': t->tipo = TK_MENOR; break;
            case '>': t->tipo = TK_MAIOR; break;
            case '=': t->tipo = TK_IGUAL; break;
            case '!': t->tipo = TK_NAO_LOGICO; break;
            case ';': t->tipo = TK_PONTO_VIRGULA; break;
            case ',': t->tipo = TK_VIRGULA; break;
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
    ND_OPBIN,
    ND_CHAMADA
} TipoExp;

/*
   op: '+', '-', '*', '/', '<', '>' ou 'e' (igualdade ==)
   local/desloc: preenchidos pela analise semantica para ND_VAR;
   se local == 1, a variavel esta em [x29, #desloc]
*/
typedef struct Exp {
    TipoExp tipo;
    long valor;
    char op;
    char *nome;
    struct Exp *esq;
    struct Exp *dir;
    struct Exp **args;
    int nargs;
    int local;
    int desloc;
} Exp;

typedef enum {
    CMD_ATRIB,
    CMD_IF,
    CMD_WHILE
} TipoCmd;

typedef struct Cmd {
    TipoCmd tipo;
    char *nome;
    Exp *exp;
    struct Cmd *corpo;
    struct Cmd *senao;
    struct Cmd *prox;
    int local;
    int desloc;
} Cmd;

// declaracao de variavel (global ou local): var nome = exp;
typedef struct VarDecl {
    char *nome;
    Exp *expressao;
    struct VarDecl *prox;
} VarDecl;

typedef struct Funcao {
    char *nome;
    char **params;
    int nparams;
    VarDecl *locais;
    int nlocais;
    Cmd *cmds;
    Exp *resultado;
} Funcao;

// as declaracoes globais ficam numa lista unica, na ordem do programa
typedef struct Decl {
    VarDecl *var;
    Funcao *fun;
    struct Decl *prox;
} Decl;

typedef struct {
    Decl *decls;
    Cmd *cmds;
    Exp *resultado;
} Programa;

static Exp *novo_exp(TipoExp tipo) {
    Exp *e = aloca(sizeof(Exp));
    e->tipo = tipo;
    return e;
}

static Exp *novo_const(long valor) {
    Exp *e = novo_exp(ND_CONST);
    e->valor = valor;
    return e;
}

static Exp *novo_var(const char *nome) {
    Exp *e = novo_exp(ND_VAR);
    e->nome = copia_str(nome);
    return e;
}

static Exp *novo_opbin(char op, Exp *esq, Exp *dir) {
    Exp *e = novo_exp(ND_OPBIN);
    e->op = op;
    e->esq = esq;
    e->dir = dir;
    return e;
}

static Exp *clona_exp(const Exp *e) {
    if (!e) return NULL;

    Exp *n = novo_exp(e->tipo);

    n->valor = e->valor;
    n->op = e->op;
    n->nome = e->nome ? copia_str(e->nome) : NULL;
    n->esq = clona_exp(e->esq);
    n->dir = clona_exp(e->dir);
    n->nargs = e->nargs;

    if (n->nargs) {
        n->args = aloca((size_t)n->nargs * sizeof(Exp *));

        for (int i = 0; i < n->nargs; i++) {
            n->args[i] = clona_exp(e->args[i]);
        }
    }

    return n;
}

static void libera_exp(Exp *e) {
    if (!e) return;

    libera_exp(e->esq);
    libera_exp(e->dir);

    for (int i = 0; i < e->nargs; i++) {
        libera_exp(e->args[i]);
    }

    free(e->args);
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

static void libera_vars(VarDecl *v) {
    while (v) {
        VarDecl *prox = v->prox;
        free(v->nome);
        libera_exp(v->expressao);
        free(v);
        v = prox;
    }
}

static void libera_funcao(Funcao *f) {
    if (!f) return;

    for (int i = 0; i < f->nparams; i++) {
        free(f->params[i]);
    }

    free(f->params);
    free(f->nome);
    libera_vars(f->locais);
    libera_cmds(f->cmds);
    libera_exp(f->resultado);
    free(f);
}

static void libera_programa(Programa *p) {
    if (!p) return;

    Decl *d = p->decls;

    while (d) {
        Decl *prox = d->prox;
        libera_vars(d->var);
        libera_funcao(d->fun);
        free(d);
        d = prox;
    }

    libera_cmds(p->cmds);
    libera_exp(p->resultado);
    free(p);
}

// Analise sintatica (descendente recursiva) com acucar sintatico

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

// parametros reais de uma chamada: o '(' ja foi consumido
static void analisa_argumentos(Exp *chamada) {
    if (token_atual()->tipo == TK_PAREN_DIR) {
        avanca();
        return;
    }

    for (;;) {
        Exp *arg = analisa_exp();

        if (erro_sintatico) {
            libera_exp(arg);
            return;
        }

        chamada->args = realoca(chamada->args, (chamada->nargs + 1) * sizeof(Exp *));
        chamada->args[chamada->nargs++] = arg;

        if (token_atual()->tipo != TK_VIRGULA) break;
        avanca();
    }

    verifica_prox_token(TK_PAREN_DIR, "')' ou ','");
}

static Exp *analisa_primario(void) {
    if (erro_sintatico) return NULL;

    // negacao aritmetica: -A vira 0 - A
    if (token_atual()->tipo == TK_SUB) {
        avanca();
        Exp *a = analisa_primario();
        return novo_opbin('-', novo_const(0), a);
    }

    // negacao logica: !A vira 1 - A
    if (token_atual()->tipo == TK_NAO_LOGICO) {
        avanca();
        Exp *a = analisa_primario();
        return novo_opbin('-', novo_const(1), a);
    }

    Token *tok = avanca();

    if (tok->tipo == TK_NUMERO) {
        return novo_const(atol(tok->lexema));
    }

    // identificador seguido de '(' e chamada de funcao; senao e variavel
    if (tok->tipo == TK_IDENT) {
        if (token_atual()->tipo == TK_PAREN_ESQ) {
            avanca();
            Exp *e = novo_exp(ND_CHAMADA);
            e->nome = copia_str(tok->lexema);
            analisa_argumentos(e);
            return e;
        }

        return novo_var(tok->lexema);
    }

    if (tok->tipo == TK_PAREN_ESQ) {
        Exp *e = analisa_exp();
        verifica_prox_token(TK_PAREN_DIR, "')'");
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

static int eh_comparacao(TipoToken t) {
    return t == TK_MENOR || t == TK_MAIOR || t == TK_IGUALDADE ||
           t == TK_MENOR_IGUAL || t == TK_MAIOR_IGUAL;
}

// nivel das comparacoes: precedencia mais baixa que os aritmeticos
static Exp *analisa_exp_cmp(void) {
    Exp *esq = analisa_exp_a();

    while (!erro_sintatico && eh_comparacao(token_atual()->tipo)) {
        TipoToken t = avanca()->tipo;
        Exp *dir = analisa_exp_a();

        if (t == TK_MENOR_IGUAL || t == TK_MAIOR_IGUAL) {
            // A <= B vira (A < B) + (A == B); A >= B vira (A > B) + (A == B)
            Exp *c1 = novo_opbin(t == TK_MENOR_IGUAL ? '<' : '>',
                                 clona_exp(esq), clona_exp(dir));
            Exp *c2 = novo_opbin('e', esq, dir);
            esq = novo_opbin('+', c1, c2);
        } else {
            char op = t == TK_MENOR ? '<' : t == TK_MAIOR ? '>' : 'e';
            esq = novo_opbin(op, esq, dir);
        }
    }

    if (erro_sintatico) {
        libera_exp(esq);
        return NULL;
    }

    return esq;
}

// A && B vira (A + B) == 2
static Exp *analisa_exp_e(void) {
    Exp *e = analisa_exp_cmp();

    while (!erro_sintatico && token_atual()->tipo == TK_E_LOGICO) {
        avanca();
        Exp *d = analisa_exp_cmp();
        e = novo_opbin('e', novo_opbin('+', e, d), novo_const(2));
    }

    if (erro_sintatico) {
        libera_exp(e);
        return NULL;
    }

    return e;
}

// A || B vira (A + B) > 0
static Exp *analisa_exp(void) {
    Exp *e = analisa_exp_e();

    while (!erro_sintatico && token_atual()->tipo == TK_OU_LOGICO) {
        avanca();
        Exp *d = analisa_exp_e();
        e = novo_opbin('>', novo_opbin('+', e, d), novo_const(0));
    }

    if (erro_sintatico) {
        libera_exp(e);
        return NULL;
    }

    return e;
}

static Cmd *analisa_cmd(void);

// le comandos ate encontrar o token 'fim' (sem consumi-lo)
static Cmd *analisa_lista_cmds(TipoToken fim) {
    Cmd *inicio = NULL;
    Cmd *ult = NULL;

    while (!erro_sintatico &&
           token_atual()->tipo != fim &&
           token_atual()->tipo != TK_EOF) {
        Cmd *c = analisa_cmd();

        if (!c) break;

        if (ult) ult->prox = c;
        else inicio = c;
        ult = c;

        // um comando pode expandir para uma sequencia (ex: for)
        while (ult->prox) ult = ult->prox;
    }

    return inicio;
}

// bloco de comandos entre chaves: '{' cmd* '}'
static Cmd *analisa_bloco(void) {
    verifica_prox_token(TK_CHAVE_ESQ, "'{'");
    Cmd *cmds = analisa_lista_cmds(TK_CHAVE_DIR);
    verifica_prox_token(TK_CHAVE_DIR, "'}'");
    return cmds;
}

/*
   Analisa uma clausula de atribuicao (usada em comandos e no for).
   Aceita atribuicao simples, atribuicao composta e incremento/decremento:
     x = E | x op= E | x++ | x--
   O ponto-e-virgula e o parenteses de fechamento sao consumidos pelo chamador.
*/
static Cmd *analisa_clausula_for(const char *contexto) {
    Token *id = token_atual();

    if (id->tipo != TK_IDENT) {
        reporta_erro_sintatico(id, contexto);
        return NULL;
    }

    avanca();

    Cmd *c = aloca(sizeof(Cmd));
    c->tipo = CMD_ATRIB;
    c->nome = copia_str(id->lexema);

    TipoToken op = token_atual()->tipo;

    if (op == TK_INCREMENTO || op == TK_DECREMENTO) {
        avanca();

        // x++ vira x = x + 1; x-- vira x = x - 1
        c->exp = novo_opbin(
            op == TK_INCREMENTO ? '+' : '-',
            novo_var(id->lexema),
            novo_const(1)
        );

    } else if (
        op == TK_IGUAL ||
        op == TK_MAIS_IGUAL ||
        op == TK_MENOS_IGUAL ||
        op == TK_MULT_IGUAL ||
        op == TK_DIV_IGUAL
    ) {
        avanca();

        Exp *rhs = analisa_exp();

        if (op == TK_IGUAL) {
            c->exp = rhs;
        } else {
            // x op= E vira x = x op E (a arvore preserva a precedencia de E)
            char bop =
                op == TK_MAIS_IGUAL  ? '+' :
                op == TK_MENOS_IGUAL ? '-' :
                op == TK_MULT_IGUAL  ? '*' : '/';

            c->exp = novo_opbin(bop, novo_var(id->lexema), rhs);
        }

    } else {
        reporta_erro_sintatico(
            token_atual(),
            "'=', atribuicao composta, '++' ou '--'"
        );

        libera_cmds(c);
        return NULL;
    }

    return c;
}

/*
   for '(' I ';' E ';' P ')' '{' C '}'   vira   I; while E { C; P; }
   Retorna a lista I -> while.
*/
static Cmd *analisa_for(void) {
    avanca(); // 'for'

    Cmd *ini = NULL, *passo = NULL, *corpo = NULL;
    Exp *cond = NULL;

    verifica_prox_token(TK_PAREN_ESQ, "'(' apos 'for'");

    if (!erro_sintatico) ini = analisa_clausula_for("a variavel de inicializacao do for");
    verifica_prox_token(TK_PONTO_VIRGULA, "';' apos a inicializacao do for");

    if (!erro_sintatico) cond = analisa_exp();
    verifica_prox_token(TK_PONTO_VIRGULA, "';' apos a condicao do for");

    if (!erro_sintatico) passo = analisa_clausula_for("a variavel de atualizacao do for");
    verifica_prox_token(TK_PAREN_DIR, "')' fechando o for");

    if (!erro_sintatico) corpo = analisa_bloco();

    if (erro_sintatico) {
        libera_cmds(ini);
        libera_exp(cond);
        libera_cmds(passo);
        libera_cmds(corpo);
        return NULL;
    }

    // anexa o passo ao final do corpo
    if (!corpo) {
        corpo = passo;
    } else {
        Cmd *ult = corpo;
        while (ult->prox) ult = ult->prox;
        ult->prox = passo;
    }

    Cmd *w = aloca(sizeof(Cmd));
    w->tipo = CMD_WHILE;
    w->exp = cond;
    w->corpo = corpo;

    ini->prox = w;
    return ini;
}

static Cmd *analisa_cmd(void) {
    Token *tok = token_atual();
    Cmd *c = NULL;

    if (tok->tipo == TK_FOR) {
        return analisa_for();
    }

    if (tok->tipo == TK_IF) {
        avanca();
        c = aloca(sizeof(Cmd));
        c->tipo = CMD_IF;
        c->exp = analisa_exp();
        c->corpo = analisa_bloco();

        // if sem else: o ramo senao fica vazio
        if (!erro_sintatico && token_atual()->tipo == TK_ELSE) {
            avanca();
            c->senao = analisa_bloco();
        }
    }
    else if (tok->tipo == TK_WHILE) {
        avanca();
        c = aloca(sizeof(Cmd));
        c->tipo = CMD_WHILE;
        c->exp = analisa_exp();
        c->corpo = analisa_bloco();
    }
    else if (tok->tipo == TK_IDENT) {
        c = analisa_clausula_for("um comando");
        verifica_prox_token(TK_PONTO_VIRGULA, "';'");
    }
    else {
        reporta_erro_sintatico(tok, "um comando (if, while, for, atribuicao) ou 'return'");
        return NULL;
    }

    if (erro_sintatico) {
        libera_cmds(c);
        return NULL;
    }

    return c;
}

// vardecl ::= 'var' id ('=' exp)? ';'   (o 'var' ja foi consumido)
static VarDecl *analisa_vardecl(void) {
    Token *ident = avanca();

    if (ident->tipo != TK_IDENT) {
        reporta_erro_sintatico(ident, "um identificador apos 'var'");
        return NULL;
    }

    Exp *e = NULL;

    if (token_atual()->tipo == TK_IGUAL) {
        avanca();
        e = analisa_exp();
    } else {
        // var x; vira var x = 0;
        e = novo_const(0);
    }

    verifica_prox_token(TK_PONTO_VIRGULA, "';'");

    if (erro_sintatico) {
        libera_exp(e);
        return NULL;
    }

    VarDecl *v = aloca(sizeof(VarDecl));
    v->nome = copia_str(ident->lexema);
    v->expressao = e;
    return v;
}

// parametros formais: o '(' ja foi consumido
static void analisa_parametros(Funcao *f) {
    if (token_atual()->tipo == TK_PAREN_DIR) {
        avanca();
        return;
    }

    for (;;) {
        Token *tok = avanca();

        if (tok->tipo != TK_IDENT) {
            reporta_erro_sintatico(tok, "um nome de parametro");
            return;
        }

        f->params = realoca(f->params, (f->nparams + 1) * sizeof(char *));
        f->params[f->nparams++] = copia_str(tok->lexema);

        if (token_atual()->tipo != TK_VIRGULA) break;
        avanca();
    }

    verifica_prox_token(TK_PAREN_DIR, "')' ou ','");
}

// fundecl (o 'fun' ja foi consumido)
static Funcao *analisa_fundecl(void) {
    Funcao *f = aloca(sizeof(Funcao));
    Token *ident = avanca();
    VarDecl *ult = NULL;

    if (ident->tipo != TK_IDENT) {
        reporta_erro_sintatico(ident, "o nome da funcao apos 'fun'");
        libera_funcao(f);
        return NULL;
    }

    f->nome = copia_str(ident->lexema);

    verifica_prox_token(TK_PAREN_ESQ, "'('");
    if (!erro_sintatico) analisa_parametros(f);
    verifica_prox_token(TK_CHAVE_ESQ, "'{'");

    while (!erro_sintatico && token_atual()->tipo == TK_VAR) {
        avanca();
        VarDecl *v = analisa_vardecl();

        if (!v) break;

        if (ult) ult->prox = v;
        else f->locais = v;
        ult = v;
        f->nlocais++;
    }

    if (!erro_sintatico) f->cmds = analisa_lista_cmds(TK_RETURN);
    verifica_prox_token(TK_RETURN, "'return'");
    if (!erro_sintatico) f->resultado = analisa_exp();
    verifica_prox_token(TK_PONTO_VIRGULA, "';'");
    verifica_prox_token(TK_CHAVE_DIR, "'}' fechando a funcao");

    if (erro_sintatico) {
        libera_funcao(f);
        return NULL;
    }

    return f;
}

static Programa *analisa_programa(void) {
    Programa *p = aloca(sizeof(Programa));
    Decl *ult = NULL;

    // declaracoes globais (var ou fun) ate o 'main'
    while (!erro_sintatico &&
           (token_atual()->tipo == TK_VAR || token_atual()->tipo == TK_FUN)) {
        Decl *d = aloca(sizeof(Decl));

        if (avanca()->tipo == TK_VAR) d->var = analisa_vardecl();
        else d->fun = analisa_fundecl();

        if (erro_sintatico) {
            free(d);
            break;
        }

        if (ult) ult->prox = d;
        else p->decls = d;
        ult = d;
    }

    verifica_prox_token(TK_MAIN, "'var', 'fun' ou 'main'");
    verifica_prox_token(TK_CHAVE_ESQ, "'{' apos 'main'");
    if (!erro_sintatico) p->cmds = analisa_lista_cmds(TK_RETURN);
    verifica_prox_token(TK_RETURN, "'return'");
    if (!erro_sintatico) p->resultado = analisa_exp();
    verifica_prox_token(TK_PONTO_VIRGULA, "';'");
    verifica_prox_token(TK_CHAVE_DIR, "'}' fechando o main");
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
    else if (e->tipo == ND_CHAMADA) {
        printf("%s(", e->nome);
        for (int i = 0; i < e->nargs; i++) {
            if (i > 0) printf(", ");
            imprime_exp(e->args[i]);
        }
        printf(")");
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

static void imprime_vars(VarDecl *v, int nivel) {
    for (; v; v = v->prox) {
        printf("%*svar %s = ", nivel * 2, "", v->nome);
        imprime_exp(v->expressao);
        printf(";\n");
    }
}

static void imprime_programa(Programa *p) {
    for (Decl *d = p->decls; d; d = d->prox) {
        if (d->var) {
            imprime_vars(d->var, 0);
            continue;
        }

        Funcao *f = d->fun;
        printf("fun %s(", f->nome);
        for (int i = 0; i < f->nparams; i++) {
            printf("%s%s", i > 0 ? ", " : "", f->params[i]);
        }
        printf(") {\n");
        imprime_vars(f->locais, 1);
        imprime_cmds(f->cmds, 1);
        printf("  return ");
        imprime_exp(f->resultado);
        printf(";\n}\n");
    }

    printf("main {\n");
    imprime_cmds(p->cmds, 1);
    printf("  return ");
    imprime_exp(p->resultado);
    printf(";\n}\n");
}

// Analise semantica: tabelas de simbolos
//
// A tabela global guarda variaveis globais e funcoes (com o numero de
// parametros). Durante a analise do corpo de uma funcao existe tambem uma
// tabela local com parametros e variaveis locais e seus deslocamentos no
// registro de ativacao. A busca de variaveis olha a tabela local primeiro.

typedef enum {
    SIM_GLOBAL,
    SIM_FUNCAO,
    SIM_LOCAL
} TipoSimbolo;

typedef struct {
    char *nome;
    TipoSimbolo tipo;
    int nparams;
    int desloc;
} Simbolo;

typedef struct {
    Simbolo *v;
    int n;
    int cap;
} Tabela;

static Simbolo *busca(Tabela *t, const char *nome) {
    if (!t) return NULL;

    for (int i = 0; i < t->n; i++) {
        if (strcmp(t->v[i].nome, nome) == 0) {
            return &t->v[i];
        }
    }

    return NULL;
}

static void adiciona(Tabela *t, const char *nome, TipoSimbolo tipo, int nparams, int desloc) {
    if (t->n >= t->cap) {
        t->cap = t->cap == 0 ? 8 : t->cap * 2;
        t->v = realoca(t->v, t->cap * sizeof(Simbolo));
    }

    t->v[t->n].nome = copia_str(nome);
    t->v[t->n].tipo = tipo;
    t->v[t->n].nparams = nparams;
    t->v[t->n].desloc = desloc;
    t->n++;
}

static void libera_tabela(Tabela *t) {
    for (int i = 0; i < t->n; i++) {
        free(t->v[i].nome);
    }

    free(t->v);
    t->v = NULL;
    t->n = t->cap = 0;
}

static Tabela tab_global;
static Tabela *tab_local;   // NULL fora de funcoes (bloco main)

// resolve uma variavel: local primeiro, depois global
static int resolve_variavel(const char *nome, int *local, int *desloc) {
    Simbolo *s = busca(tab_local, nome);

    if (s) {
        *local = 1;
        *desloc = s->desloc;
        return 1;
    }

    s = busca(&tab_global, nome);

    if (!s) {
        fprintf(stderr, "Erro semantico: variavel '%s' nao foi declarada.\n", nome);
        return 0;
    }

    if (s->tipo == SIM_FUNCAO) {
        fprintf(stderr, "Erro semantico: '%s' e uma funcao e nao pode ser usada como variavel.\n", nome);
        return 0;
    }

    *local = 0;
    return 1;
}

static int verifica_exp(Exp *e) {
    if (!e || e->tipo == ND_CONST) return 1;

    if (e->tipo == ND_VAR) {
        return resolve_variavel(e->nome, &e->local, &e->desloc);
    }

    if (e->tipo == ND_CHAMADA) {
        Simbolo *s = busca(&tab_global, e->nome);

        if (!s) {
            fprintf(stderr, "Erro semantico: funcao '%s' nao foi declarada.\n", e->nome);
            return 0;
        }

        if (s->tipo != SIM_FUNCAO) {
            fprintf(stderr, "Erro semantico: '%s' nao e uma funcao.\n", e->nome);
            return 0;
        }

        if (s->nparams != e->nargs) {
            fprintf(stderr,
                "Erro semantico: funcao '%s' espera %d parametro(s), mas recebeu %d.\n",
                e->nome, s->nparams, e->nargs);
            return 0;
        }

        for (int i = 0; i < e->nargs; i++) {
            if (!verifica_exp(e->args[i])) return 0;
        }

        return 1;
    }

    return verifica_exp(e->esq) && verifica_exp(e->dir);
}

static int verifica_cmds(Cmd *c) {
    for (; c; c = c->prox) {
        if (!verifica_exp(c->exp)) return 0;

        if (c->tipo == CMD_ATRIB &&
            !resolve_variavel(c->nome, &c->local, &c->desloc)) {
            return 0;
        }

        if (!verifica_cmds(c->corpo)) return 0;
        if (!verifica_cmds(c->senao)) return 0;
    }

    return 1;
}

/*
   Registro de ativacao de uma funcao com L locais e P parametros
   (relativo a X29; cada posicao ocupa 16 bytes para manter o SP alinhado):
     local i      -> 16 * i
     X29/X30      -> 16 * L
     parametro j  -> 16 * L + 16 + 16 * j
*/
static int analisa_funcao(Funcao *f) {
    Tabela local = {0};
    int ok = 1;

    if (busca(&tab_global, f->nome)) {
        fprintf(stderr, "Erro semantico: nome '%s' declarado mais de uma vez.\n", f->nome);
        return 0;
    }

    // a funcao entra na tabela antes do corpo para permitir recursao direta
    adiciona(&tab_global, f->nome, SIM_FUNCAO, f->nparams, 0);

    for (int j = 0; j < f->nparams && ok; j++) {
        if (busca(&local, f->params[j])) {
            fprintf(stderr, "Erro semantico: parametro '%s' repetido na funcao '%s'.\n",
                f->params[j], f->nome);
            ok = 0;
        } else {
            adiciona(&local, f->params[j], SIM_LOCAL, 0, 16 * f->nlocais + 16 + 16 * j);
        }
    }

    tab_local = &local;

    int i = 0;
    for (VarDecl *v = f->locais; v && ok; v = v->prox, i++) {
        if (busca(&local, v->nome)) {
            fprintf(stderr, "Erro semantico: variavel local '%s' declarada mais de uma vez na funcao '%s'.\n",
                v->nome, f->nome);
            ok = 0;
            break;
        }

        // a expressao e verificada antes de o nome entrar na tabela
        ok = verifica_exp(v->expressao);
        adiciona(&local, v->nome, SIM_LOCAL, 0, 16 * i);
    }

    ok = ok && verifica_cmds(f->cmds) && verifica_exp(f->resultado);

    tab_local = NULL;
    libera_tabela(&local);

    return ok;
}

static int analisa_semantica(Programa *p) {
    for (Decl *d = p->decls; d; d = d->prox) {
        if (d->fun) {
            if (!analisa_funcao(d->fun)) return 0;
            continue;
        }

        if (busca(&tab_global, d->var->nome)) {
            fprintf(stderr, "Erro semantico: nome '%s' declarado mais de uma vez.\n", d->var->nome);
            return 0;
        }

        if (!verifica_exp(d->var->expressao)) return 0;

        adiciona(&tab_global, d->var->nome, SIM_GLOBAL, 0, 0);
    }

    return verifica_cmds(p->cmds) && verifica_exp(p->resultado);
}

// Geracao de codigo ARM64 (macOS)
//
// Expressoes deixam o resultado em X0. Operacoes binarias:
//   <codigo esq>; empilha X0; <codigo dir>; desempilha esq em X1; X1 op X0
// Globais ficam na secao BSS com prefixo "var_" e funcoes usam o rotulo
// "fun_<nome>", para nao colidirem com rotulos do runtime (loop, sair...).

static int contador_rotulos = 0;

static void gera_constante(FILE *f, long valor) {
    if (valor >= 0 && valor <= 0xFFFF) {
        fprintf(f, "    mov x0, #%ld\n", valor);
    } else {
        fprintf(f, "    ldr x0, =%ld\n", valor);
    }
}

static void gera_carrega_var(FILE *f, const char *nome, int local, int desloc) {
    if (local) {
        fprintf(f, "    ldr x0, [x29, #%d]\n", desloc);
    } else {
        fprintf(f, "    adrp x2, var_%s@PAGE\n", nome);
        fprintf(f, "    add x2, x2, var_%s@PAGEOFF\n", nome);
        fputs("    ldr x0, [x2]\n", f);
    }
}

static void gera_guarda_var(FILE *f, const char *nome, int local, int desloc) {
    if (local) {
        fprintf(f, "    str x0, [x29, #%d]\n", desloc);
    } else {
        fprintf(f, "    adrp x2, var_%s@PAGE\n", nome);
        fprintf(f, "    add x2, x2, var_%s@PAGEOFF\n", nome);
        fputs("    str x0, [x2]\n", f);
    }
}

static void gera_exp(FILE *f, Exp *e) {
    if (e->tipo == ND_CONST) {
        gera_constante(f, e->valor);
        return;
    }

    if (e->tipo == ND_VAR) {
        gera_carrega_var(f, e->nome, e->local, e->desloc);
        return;
    }

    // chamada: empilha os parametros do ultimo para o primeiro,
    // chama a funcao e depois remove os parametros da pilha
    if (e->tipo == ND_CHAMADA) {
        for (int i = e->nargs - 1; i >= 0; i--) {
            gera_exp(f, e->args[i]);
            fputs("    str x0, [sp, #-16]!\n", f);
        }

        fprintf(f, "    bl fun_%s\n", e->nome);

        if (e->nargs > 0) {
            fprintf(f, "    add sp, sp, #%d\n", 16 * e->nargs);
        }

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

static void gera_cmds(FILE *f, Cmd *c) {
    for (; c; c = c->prox) {
        if (c->tipo == CMD_ATRIB) {
            gera_exp(f, c->exp);
            gera_guarda_var(f, c->nome, c->local, c->desloc);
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

static void gera_funcao(FILE *f, Funcao *fn) {
    int tam = 16 * fn->nlocais;

    fprintf(f, "\n// funcao %s\n", fn->nome);
    fprintf(f, "fun_%s:\n", fn->nome);

    // prologo
    fputs("    stp x29, x30, [sp, #-16]!\n", f);
    if (tam > 0) fprintf(f, "    sub sp, sp, #%d\n", tam);
    fputs("    mov x29, sp\n", f);

    // variaveis locais
    int i = 0;
    for (VarDecl *v = fn->locais; v; v = v->prox, i++) {
        gera_exp(f, v->expressao);
        fprintf(f, "    str x0, [x29, #%d]\n", 16 * i);
    }

    gera_cmds(f, fn->cmds);
    gera_exp(f, fn->resultado);

    // epilogo
    if (tam > 0) fprintf(f, "    add sp, sp, #%d\n", tam);
    fputs("    ldp x29, x30, [sp], #16\n", f);
    fputs("    ret\n", f);
}

static int gera_assembly(const char *caminho, Programa *p) {
    FILE *f = fopen(caminho, "w");

    if (!f) {
        fprintf(stderr, "Erro ao criar arquivo assembly.\n");
        return 0;
    }

    fputs(
        "//\n"
        "// saida gerada pelo compilador Fun\n"
        "// versao arm64 + macOS\n"
        "//\n"
        "\n"
        ".bss\n",
        f
    );

    for (int i = 0; i < tab_global.n; i++) {
        if (tab_global.v[i].tipo == SIM_GLOBAL) {
            fprintf(f, "    .lcomm var_%s, 8, 3\n", tab_global.v[i].nome);
        }
    }

    fputs(
        "\n"
        ".global _main\n"
        "\n"
        ".text\n"
        ".align 2\n"
        "\n"
        "_main:\n",
        f
    );

    // variaveis globais sao inicializadas no inicio do main, em ordem
    for (Decl *d = p->decls; d; d = d->prox) {
        if (d->var) {
            gera_exp(f, d->var->expressao);
            gera_guarda_var(f, d->var->nome, 0, 0);
        }
    }

    gera_cmds(f, p->cmds);
    gera_exp(f, p->resultado);

    fputs(
        "\n"
        "    bl imprime_num\n"
        "    b sair\n",
        f
    );

    for (Decl *d = p->decls; d; d = d->prox) {
        if (d->fun) gera_funcao(f, d->fun);
    }

    fputs("\n.include \"runtime.s\"\n", f);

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
        fprintf(stderr, "Uso: %s <arquivo.fun>\n", argv[0]);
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

    if (!analisa_semantica(programa)) {
        libera_tabela(&tab_global);
        libera_programa(programa);
        libera_tokens(toks, n);
        return 1;
    }

    printf("Analise semantica concluida com sucesso.\n");

    // saida: troca a extensao .fun por .s
    size_t tamanho = strlen(argv[1]);
    size_t base = tamanho;

    if (tamanho >= 4 && strcmp(argv[1] + tamanho - 4, ".fun") == 0) {
        base = tamanho - 4;
    }

    char *saida = aloca(base + 3);
    memcpy(saida, argv[1], base);
    memcpy(saida + base, ".s", 3);

    printf("\n== Geracao de codigo ==\n");

    int sucesso = gera_assembly(saida, programa);

    if (sucesso) {
        printf("Assembly ARM64/macOS gerado: %s\n", saida);
    } else {
        fprintf(stderr, "Erro ao gerar assembly.\n");
    }

    free(saida);
    libera_tabela(&tab_global);
    libera_programa(programa);
    libera_tokens(toks, n);

    return sucesso ? 0 : 1;
}