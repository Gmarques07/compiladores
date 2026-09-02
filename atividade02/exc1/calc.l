%{
#include "calc.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%option noyywrap

%%
[ \t]+                  { /* Ignora espaços em branco e tabulações */ }
"printar_variaveis"     { return PRINT_VARS; }
">>>"                   { return ASSIGN; }
"**"                    { return POW; }
[0-9]+(\.[0-9]+)?       { yylval.val = atof(yytext); return NUM; }
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return VAR; }
\n                      { return '\n'; }
.                       { return yytext[0]; }
%%