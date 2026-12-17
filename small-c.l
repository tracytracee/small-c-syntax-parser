%option noyywrap

%{
#include "small-c.tab.h"
#include <string.h> 
%}


%option yylineno

%%
	
	/* Keywords */
break           { return BREAK; }
const           { return CONST; }
continue        { return CONTINUE; }
do              { return DO; }
else            { return ELSE; }
float           { return FLOAT; }
for             { return FOR; }
if              { return IF; }
int             { return INT; }
readint         { return READINT; }
return          { return RETURN; }
while           { return WHILE; }
writeint        { return WRITEINT; }
writestring     { return WRITESTRING; }


	/* Operators */
"&&"            { return AND_AND; }
"&"             { return AND; }
"||"            { return OR_OR; }
"|"             { return OR; }
"=="            { return EQUALS_EQUALS; }
"="             { return EQUALS; }
"!="            { return NE; }
"!"             { return BANG; }
">="            { return GE; }
">"             { return GREATER; }
"<="            { return LE; }
"<"             { return LESS; }
"--"            { return MINUS_MINUS; }
"-"             { return MINUS; }
"++"            { return PLUS_PLUS; }
"+"             { return PLUS; }
"*"             { return TIMES; }
"/"             { return DIVIDE; }
"%"             { return MOD; }

	/* Punctuation */

"("             { return LPAREN; }
")"             { return RPAREN; }
"{"             { return LBRACE; }
"}"             { return RBRACE; }
":"             { return COLON; }
","             { return COMMA; }
";"             { return SEMICOLON; }
"?"             { return QUESTION; }


	/* Constants: Integer, real and string */


[0-9]+\.[0-9]+         { return REAL_CONST; }
\"([^\\\n"]|\\.)*\"    { return STRING_CONST; }
[0-9]+                 { return INT_CONST; }



	/* Identifiers */

	[a-zA-Z_][a-zA-Z0-9_]*    { yylval = strdup(yytext); return IDENTIFIER; }
	/* Track new lines, we are now ignorning them */
	\n              ;

	/* Ignore preprocessor directives */
	^#.*            ;

	/* Ignore comments */
	"//".*          ;
	"/*"([^*]|\*+[^*/])*\*+"/"    ;

	/* Ignore spaces, tabs, and carriage returns */
	[ \t\r]+        ;


	/* Anything not matches in a lexical error. */
.		{ printf("%d: Lexical Error: '%c'\n", yylineno, yytext[0]); }

%%


