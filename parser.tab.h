/* A Bison parser, made by GNU Bison 2.3.  */

/* Skeleton interface for Bison's Yacc-like parsers in C

   Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 51 Franklin Street, Fifth Floor,
   Boston, MA 02110-1301, USA.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     OPTIONS = 258,
     IDENTIFIER = 259,
     STRING = 260,
     BOOLEAN = 261,
     NUMBER = 262,
     FORM = 263,
     META = 264,
     SECTION = 265,
     FIELD = 266,
     VALIDATE = 267,
     IF = 268,
     ERROR = 269,
     TEXT = 270,
     TEXTAREA = 271,
     NUMBER_T = 272,
     EMAIL = 273,
     DATE = 274,
     CHECKBOX = 275,
     DROPDOWN = 276,
     RADIO = 277,
     PASSWORD = 278,
     FILE_T = 279,
     REQUIRED = 280,
     DEFAULT = 281,
     EQUAL = 282,
     COLON = 283,
     SEMICOLON = 284,
     COMMA = 285,
     LBRACE = 286,
     RBRACE = 287,
     LBRACKET = 288,
     RBRACKET = 289,
     LT = 290,
     GT = 291,
     LE = 292,
     GE = 293,
     EQ = 294,
     NEQ = 295
   };
#endif
/* Tokens.  */
#define OPTIONS 258
#define IDENTIFIER 259
#define STRING 260
#define BOOLEAN 261
#define NUMBER 262
#define FORM 263
#define META 264
#define SECTION 265
#define FIELD 266
#define VALIDATE 267
#define IF 268
#define ERROR 269
#define TEXT 270
#define TEXTAREA 271
#define NUMBER_T 272
#define EMAIL 273
#define DATE 274
#define CHECKBOX 275
#define DROPDOWN 276
#define RADIO 277
#define PASSWORD 278
#define FILE_T 279
#define REQUIRED 280
#define DEFAULT 281
#define EQUAL 282
#define COLON 283
#define SEMICOLON 284
#define COMMA 285
#define LBRACE 286
#define RBRACE 287
#define LBRACKET 288
#define RBRACKET 289
#define LT 290
#define GT 291
#define LE 292
#define GE 293
#define EQ 294
#define NEQ 295




#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
#line 49 "parser.y"
{
    char *str;
    int num;
    struct StrList *strlist;
    struct AttrList *attrlist;
    struct expr_s *expr;
}
/* Line 1529 of yacc.c.  */
#line 137 "parser.tab.h"
	YYSTYPE;
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
# define YYSTYPE_IS_TRIVIAL 1
#endif

extern YYSTYPE yylval;

