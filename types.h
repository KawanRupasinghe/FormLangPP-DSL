#ifndef TYPES_H
#define TYPES_H

typedef struct StrList
{
    char *val;
    struct StrList *next;
} StrList;

typedef struct AttrList
{
    char attr[256];
    char *val;
    StrList *valList;
    struct AttrList *next;
} AttrList;

typedef struct
{
    char *ident;
    char *comp;
    char *val;
} Expr;

struct expr_s
{
    char *ident;
    char *comp;
    char *val;
};

#endif