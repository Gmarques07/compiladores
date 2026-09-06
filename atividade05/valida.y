%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
extern FILE *yyin;
int erro_encontrado = 0;
%}

%token TRUE_TOK FALSE_TOK NULL_TOK NUMBER STRING ERRO_LEXICO

%%
arquivo:
    valor
  ;

valor:
    STRING
  | NUMBER
  | TRUE_TOK
  | FALSE_TOK
  | NULL_TOK
  | objeto
  | array
  ;

objeto:
    '{' '}'
  | '{' pares '}'
  ;

pares:
    par
  | pares ',' par
  ;

par:
    STRING ':' valor
  ;

array:
    '[' ']'
  | '[' valores ']'
  ;

valores:
    valor
  | valores ',' valor
  ;

%%

void yyerror(const char *s) {
    erro_encontrado = 1;
}

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (file) {
            yyin = file;
        }
    }
    
    if (yyparse() != 0 || erro_encontrado) {
        printf("JSON COM ERRO\n");
    } else {
        printf("JSON OK\n");
    }
    
    return 0;
}