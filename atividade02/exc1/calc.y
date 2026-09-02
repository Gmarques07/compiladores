%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

int yylex(void);
void yyerror(const char *s);
extern FILE *yyin;

#define MAX_VARS 100
struct {
    char *nome;
    double valor;
} vars[MAX_VARS];
int var_count = 0;

double get_var(char *nome) {
    for (int i = 0; i < var_count; i++) {
        if (strcmp(vars[i].nome, nome) == 0) return vars[i].valor;
    }
    return 0.0;
}

void set_var(char *nome, double valor) {
    for (int i = 0; i < var_count; i++) {
        if (strcmp(vars[i].nome, nome) == 0) {
            vars[i].valor = valor;
            free(nome);
            return;
        }
    }
    vars[var_count].nome = nome;
    vars[var_count].valor = valor;
    var_count++;
}

void print_vars() {
    for (int i = 0; i < var_count; i++) {
        printf("%s >>> %g\n", vars[i].nome, vars[i].valor);
    }
}
%}

%union {
    double val;
    char* str;
}

%token <val> NUM
%token <str> VAR
%token PRINT_VARS ASSIGN POW

%type <val> expr

%left '+' '-'
%left '*' '/'
%right POW               /* Potência associativa à direita */
%precedence UMINUS       /* Menos unário */

%%

entrada:
    /* vazio */
  | entrada linha
  ;

linha:
    '\n'
  | expr '\n'               { printf("=%g\n", $1); }
  | VAR ASSIGN expr '\n'    { set_var($1, $3); }
  | PRINT_VARS '\n'         { print_vars(); }
  ;

expr:
    NUM                     { $$ = $1; }
  | VAR                     { $$ = get_var($1); free($1); }
  | expr '+' expr           { $$ = $1 + $3; }
  | expr '-' expr           { $$ = $1 - $3; }
  | expr '*' expr           { $$ = $1 * $3; }
  | expr '/' expr           { $$ = $1 / $3; }
  | expr POW expr           { $$ = pow($1, $3); }
  | '-' expr %prec UMINUS   { $$ = -$2; }
  | '(' expr ')'            { $$ = $2; }
  ;

%%

void yyerror(const char *s)
{
    fprintf(stderr, "%s\n", s);
}

int main(int argc, char **argv)
{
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