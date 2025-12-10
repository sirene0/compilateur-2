%{
    #include<stdio.h>
    #include<string.h>
    #include<stdlib.h>
    #include "TS.h"

    extern int numc;
    extern int numl;
%}
    %union {
        char * str ;
        int ent;
        float fl;
    }

    %start S
    %token PROGRAM  LET PRINT IF ELSE REPEAT FROM TO RETURN FUNCT 
    %token KEYWORDS SUP INF SUPEG INFEG EQ AFF SEMICOLON ACCOP ACCEN 
    %token PAROP PAREN MUL ADD SUB <str>st <fl>number <ent>cst <str>idf VER

    %type <fl> EXP exp r

    %left ADD SUB
    %left MUL
%%
    S:
    PROGRAM ACCOP CODEINS ACCEN
    {
        printf("Programme syntaxiquement correct ! \n");
        YYACCEPT;
    };
    CODEINS:
    CODEINS CODE
    | /* empty */
    ;
    CODE:
    DEC
    |INST_IF
    |INST_REPEAT
    |FCT
    |AFFICHAGE
    ;

    DEC:
    LET idf AFF KEYWORDS EQ EXP SEMICOLON
    {
        char buf[32];
        snprintf(buf, sizeof(buf), "%g", $6);
        set_val($2, buf);
    }

    
    EXP:
    exp               { $$ = $1; }
    |EXP ADD exp      { $$ = $1 + $3; }
    |EXP SUB exp      { $$ = $1 - $3; }
    ;
    exp:
    r                 { $$ = $1; }
    |exp MUL r        { $$ = $1 * $3; }
    |r VER r          { $$ = $1; }
    ;
    r:
    idf               { $$ = get_val($1, 0.0); }
    |cst               { $$ = $1; }
    |number            { $$ = $1; }
    |idf PAROP EXP PAREN { $$ = $3; }
    |PAROP EXP PAREN     { $$ = $2; }
    ;
    INST_IF:
            IF PAROP COND PAREN ACCOP CODE ACCEN 
            |IF PAROP COND PAREN ACCOP CODE ACCEN ELSE ACCOP CODE ACCEN
    ;
    INST_REPEAT:
        REPEAT idf FROM cst TO cst ACCOP CODE ACCEN 
    ;
    FCT:
        FUNCT idf PAROP params PAREN AFF KEYWORDS ACCOP CODEINS RETURN EXP SEMICOLON ACCEN
    ;
    params:
        in
        | params VER in
    ;
    in: 
        idf AFF KEYWORDS 
    ;

    AFFICHAGE:
        PRINT st SEMICOLON
        | PRINT idf SEMICOLON
        | PRINT number SEMICOLON

    ;
    COND:
    EXP op exp
    ;
    op:
    SUP | INF | SUPEG | INFEG | EQ
    ;
    
%%
int yerror(char * msg){
    printf(" Erreur syntaxique a la ligne %d a la colonne %d\n",numl,numc);
    return 1;
}
int main (){
    yyparse();
    aff();
    return 0;
}
