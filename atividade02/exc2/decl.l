%{
#include "decl.tab.h"
#include <string.h>
%}

%option noyywrap

%%
[ \t\r\n]+              { /* O \n não separa declarações, é apenas ignorado */ }
"int"                   { yylval.str = strdup("int"); return TYPE; }
"double"                { yylval.str = strdup("double"); return TYPE; }
"char"                  { yylval.str = strdup("char"); return TYPE; }
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return VAR; }
","                     { return ','; }
";"                     { return ';'; }
.                       { return yytext[0]; }
%%