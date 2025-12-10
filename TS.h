#ifndef TS_H
#define TS_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct m{
    char name[20];
    char type[20];
    char code[20];
    struct m* next;
}TM;
typedef struct ts {
    char nom[20];
    char type[20];
    char valeur[20];
    char code[20];
    struct ts* suiv;
}TS;
extern TS* tete;
extern TM* tid;
extern TM* tsep;
void addi(char entite[], char type[], char valeur[], char code[]);
int rechi(char entite[], char type[]);
int rech (char entite[], char type[]);
void add(char entite[], char type[], char code[]);
int rechS (char entite[], char type[]);
void addS(char entite[], char type[], char code[]);
void rechercher(char entite[], char code[], char type[], char val[], int y);
int set_val(char entite[], char val[]);
double get_val(const char * entite, double fallback);
void aff();

#endif
