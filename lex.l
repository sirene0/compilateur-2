%{
    #include<stdio.h>
    #include<string.h>
    #include"syn.tab.h"
    extern YYSTYPE yylval;
    #include "TS.h"

    int numl=1;
    int numc=1;

%}
lettre [a-zA-Z]
chiffre[0-9]

IDF     {lettre}({lettre}|{chiffre})*
cst     {chiffre}+
NUMBER   {chiffre}+\.{chiffre}+
STRING    \"[^\"]*\"
comment  "//".*


%%
"program"   {printf("program \n");rechercher(yytext,"Mot cle","programme","",2);return PROGRAM;numc+=yyleng;}
"let"       {printf("let \n");rechercher(yytext,"Mot cle","declaration","",2);return LET;numc+=yyleng;}
"print"     {printf("print \n");rechercher(yytext,"Mot cle","affichage","",2);return PRINT;numc+=yyleng;}
"if"        {printf("if \n");rechercher(yytext,"Mot cle","condition","",2);return IF;numc+=yyleng;}
"else"      {printf("else \n");rechercher(yytext,"Mot cle","condition","",2);return ELSE;numc+=yyleng;}
"repeat"    {printf("repeat \n");rechercher(yytext,"Mot cle","boucle","",2);return REPEAT;numc+=yyleng;}
"from"      {printf("from \n");rechercher(yytext,"Mot cle","boucle","",2);return FROM;numc+=yyleng;}
"to"        {printf("to \n");rechercher(yytext,"Mot cle","boucle","",2);return TO;numc+=yyleng;}
"return"    {printf("return \n");rechercher(yytext,"Mot cle","fonction","",2);return RETURN;numc+=yyleng;}
"func"      {printf("function \n");rechercher(yytext,"Mot cle","fonction","",2);return FUNCT;numc+=yyleng;}
"number"    {printf("KEYWORDS \n");rechercher(yytext,"Mot cle","KEYWORDS","",2);return KEYWORDS;numc+=yyleng;}

">"         {printf("sup \n"); rechercher(yytext,"Separateur","","",3);return SUP;numc+=yyleng;}
"<"         {printf("inf \n"); rechercher(yytext,"Separateur","","",3);return INF;numc+=yyleng;}
">="        {printf("SUPEG \n"); rechercher(yytext,"Separateur","","",3);return SUPEG;numc+=yyleng;}
"<="        {printf("INFEG \n"); rechercher(yytext,"Separateur","","",3);return INFEG;numc+=yyleng;}
"="         {printf("eq \n");  rechercher(yytext,"Separateur","","",3);return EQ;numc+=yyleng;}
":"         {printf("aff \n");  rechercher(yytext,"Separateur","","",3);return AFF;numc+=yyleng;}
";"         {printf("SEMICOLON \n");  rechercher(yytext,"Separateur","","",3);return SEMICOLON;numc+=yyleng;}
"{"         {printf("accop \n");  rechercher(yytext,"Separateur","","",3);return ACCOP;numc+=yyleng;}
"}"         {printf("accen \n");  rechercher(yytext,"Separateur","","",3);return ACCEN;numc+=yyleng;}
"("         {printf("parop \n");  rechercher(yytext,"Separateur","","",3);return PAROP;numc+=yyleng;}
")"         {printf("paren \n");  rechercher(yytext,"Separateur","","",3);return PAREN;numc+=yyleng;}
"*"         {printf("MUL \n");  rechercher(yytext,"Separateur","","",3);return MUL;numc+=yyleng;}
"+"         {printf("add \n");  rechercher(yytext,"Separateur","","",3);return ADD;numc+=yyleng;}
"-"         {printf("sub \n");  rechercher(yytext,"Separateur","","",3);return SUB;numc+=yyleng;}
","         {printf("vergule \n"); rechercher(yytext,"Separateur","","",3); return VER; numc+=yyleng;}

{STRING}    { printf("'%s'",yytext);numc += yyleng; rechercher(yytext,"str","str",yytext,1); yylval.str=strdup(yytext);return st;}
{NUMBER}    {numc+=yyleng;  rechercher(yytext,"number","number",yytext,1); yylval.fl=atof(yytext);return number;}
{cst}       {numc+=yyleng;  rechercher(yytext,"cst","cst",yytext,1);yylval.ent=atoi(yytext);return cst;}
{IDF}       {numc+=yyleng;  rechercher(yytext,"idf","idf","",1);yylval.str=strdup(yytext); return idf;}
{comment}   {numc+=yyleng;}

[ \t]       {numc+=yyleng;}
\n          {numl++;numc+=yyleng;}
.   {printf("ERROR : lexicale in %d line and %d column carctere inavalid '%s' \n",numl,numl,yytext) ;numc+=yyleng;}
%%

