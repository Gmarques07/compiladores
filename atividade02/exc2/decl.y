%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);
extern FILE *yyin;

char* nomes_declarados[MAX_VARS];
int num_vars = 0;
char* tipo_atual = NULL;

void add_var(char* nome) {
    for (int i = 0; i < num_vars; i++) {
        if (strcmp(nomes_declarados[i], nome) == 0) {
            printf("erro: %s já foi declarada\n", nome);
            free(nome);
            return;
        }
    }
    nomes_declarados[num_vars++] = nome;
    printf("%s %s\n", tipo_atual, nome);
}
%}

%union {
    char* str;
}

%token <str> TYPE VAR

%%
programa:
    declaracoes { printf("+++++ %d variáveis declaradas\n", num_vars); }
  ;

declaracoes:

  | declaracoes declaracao
  ;

declaracao:
    TYPE { tipo_atual = $1; } lista_vars ';' { free($1); tipo_atual = NULL; }
  ;

lista_vars:
    VAR { add_var($1); }
  | lista_vars ',' VAR { add_var($3); }
  ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "%s\n", s);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("Erro ao abrir o arquivo");
            return 1;
        }
        yyin = file;
    }
    return yyparse();
}
