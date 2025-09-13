%{
#include "types.h"
#include "parser.tab.h"
#include <string.h>

void yyerror(const char *s);
%}

%%

"form"                  { return FORM; }
"meta"                  { return META; }
"section"               { return SECTION; }
"field"                 { return FIELD; }
"validate"              { return VALIDATE; }
"if"                    { return IF; }
"error"                 { return ERROR; }

"text"                  { return TEXT; }
"textarea"              { return TEXTAREA; }
"number"                { return NUMBER_T; }
"email"                 { return EMAIL; }
"date"                  { return DATE; }
"checkbox"              { return CHECKBOX; }
"dropdown"              { return DROPDOWN; }
"radio"                 { return RADIO; }
"password"              { return PASSWORD; }
"file"                  { return FILE_T; }

"required"              { return REQUIRED; }
"default"               { return DEFAULT; }
"options"               { return OPTIONS; }


"true"|"false"          { yylval.str = strdup(yytext); return BOOLEAN; }

\"([^\\\"]|\\.)*\"      { 
    yylval.str = strdup(yytext);
    // Remove surrounding quotes
    int len = strlen(yylval.str);
    if(len > 1) {
        memmove(yylval.str, yylval.str + 1, len - 2);
        yylval.str[len-2] = '\0';
    }
    return STRING; 
}

[0-9]+                  { yylval.num = atoi(yytext); return NUMBER; }
[ \t\r\n]+              { /* ignore whitespace */ }
"="                     { return EQUAL; }
"<="                    { return LE; }
">="                    { return GE; }
"=="                    { return EQ; }
"!="                    { return NEQ; }
"<"                     { return LT; }
">"                     { return GT; }
":"                     { return COLON; }
";"                     { return SEMICOLON; }
","                     { return COMMA; }
"{"                     { return LBRACE; }
"}"                     { return RBRACE; }
"["                     { return LBRACKET; }
"]"                     { return RBRACKET; }

[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return IDENTIFIER; }

.                       { printf("Unexpected character: %s\n", yytext); return ERROR; }

%%

int yywrap(void) {
    return 1;
}
