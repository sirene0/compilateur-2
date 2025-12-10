#include "TS.h"

TM* tid = NULL;
TM* tsep = NULL;
TS* tete = NULL;

int rech (char entite[], char type[]){
    TM* P=tid;
        
        while(P!=NULL){
            if(strcmp(P->name, entite)==0){
                
                return 1;
                break;
            }
            P=P->next;
        }
    return 0;
}

void add(char entite[], char type[], char code[]){
    if(rech(entite,type)==0){
        TM* N=(TM*)malloc(sizeof(TM));
        strcpy(N->name, entite);
        strcpy(N->type, type);
        strcpy(N->code, code);
        N->next=tid;
        tid=N;
    }
}
int rechi(char entite[], char type[]){
    TS* P=tete;
        while (P!=NULL){
            if(strcmp(P->nom,entite)==0){
                return 1;
                break;
            }
            P=P->suiv;
        }
    return 0;
}
void addi(char entite[], char type[], char valeur[], char code[]){
    if(rechi(entite,type)==0){
        TS* N=(TS*)malloc(sizeof(TS));
        strcpy(N->nom, entite);
        strcpy(N->type, type);
        strcpy(N->valeur, valeur);
        strcpy(N->code, code);
        N->suiv=tete;
        tete=N;
    }
}
int rechS (char entite[], char type[]){
    TM* P=tsep;
        
        while(P!=NULL){
            if(strcmp(P->name, entite)==0){
                
                return 1;
                break;
            }
            P=P->next;
        }
    return 0;
}

void addS(char entite[], char type[], char code[]){
    if(rechS(entite,type)==0){
        TM* N=(TM*)malloc(sizeof(TM));
        strcpy(N->name, entite);
        strcpy(N->type, type);
        strcpy(N->code, code);
        N->next=tsep;
        tsep=N;
    }
}

// Met à jour la valeur d'une entité déjà présente dans la table principale (TS).
// Retourne 1 si mis à jour, 0 si l'identifiant n'existe pas encore.
int set_val(char entite[], char val[]){
    TS* P = tete;
    while(P != NULL){
        if(strcmp(P->nom, entite) == 0){
            strcpy(P->valeur, val);
            return 1;
        }
        P = P->suiv;
    }
    return 0;
}

double get_val(const char * entite, double fallback){
    TS* P = tete;
    while(P != NULL){
        if(strcmp(P->nom, entite) == 0){
            if(P->valeur[0] == '\0') return fallback;
            return atof(P->valeur);
        }
        P = P->suiv;
    }
    return fallback;
}

void rechercher(char entite[], char code[], char type[], char val[], int y){
    switch (y)
    {
    case 1:
        addi(entite, type, val, code);
        break;
    case 2:
        add(entite, type, code);
        break;
    case 3:
        addS(entite, type, code);
        break;
    default:
        break;
    }
}

void aff(){
    TS* R=tete;
    while(R!=NULL){
        printf("Nom: %s Type: %s Valeur: %s Code: %s\n",R->nom,R->type, R->valeur, R->code);
        R=R->suiv;
    }
    TM* P=tid;
    while(P!=NULL){
        printf("Name: %s Type: %s Code: %s\n",P->name,P->type, P->code);
        P=P->next;
    }
    TM* Q=tsep;
    while(Q!=NULL){
        printf("Name: %s Type: %s Code: %s\n",Q->name,Q->type, Q->code);
        Q=Q->next;
    }
}
