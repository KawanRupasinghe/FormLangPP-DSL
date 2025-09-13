%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "types.h"



AttrList *attr_list = NULL;

FILE *html;
void yyerror(const char *s);
int yylex(void);

void add_attr(const char *attr) {
    AttrList *node = malloc(sizeof(AttrList));
    strncpy(node->attr, attr, 255);
    node->attr[255] = '\0';
    node->next = attr_list;
    attr_list = node;
}

void clear_attrs() {
    while(attr_list) {
        AttrList *temp = attr_list;
        if (temp->valList) {
            StrList *curr = temp->valList;
            while (curr) {
                StrList *next = curr->next;
                free(curr->val);
                free(curr);
                curr = next;
            }
        }
        free(temp);
        attr_list = attr_list->next;
    }
}

void print_attrs() {
    AttrList *curr = attr_list;
    while(curr) {
        fprintf(html, " %s", curr->attr);
        curr = curr->next;
    }
}
%}

%union {
    char *str;
    int num;
    struct StrList *strlist;
    struct AttrList *attrlist;
    struct expr_s *expr;
}

%token OPTIONS
%token <str> IDENTIFIER STRING BOOLEAN
%token <num> NUMBER
%token FORM META SECTION FIELD VALIDATE IF ERROR
%token TEXT TEXTAREA NUMBER_T EMAIL DATE CHECKBOX DROPDOWN RADIO PASSWORD FILE_T
%token REQUIRED DEFAULT
%token EQUAL COLON SEMICOLON COMMA
%token LBRACE RBRACE LBRACKET RBRACKET
%token LT GT LE GE EQ NEQ

%type <str> EMAIL field_type value validation_rule
%type <expr> expression
%type <num> comparator
%type <strlist> value_list
%type <str> meta_entries meta_section_opt

%%

program:
    FORM IDENTIFIER LBRACE {
        printf("Starting form: %s\n", $2);
        fprintf(html, "<!DOCTYPE html>\n<html>\n<head><title>FormLangPP</title>\n");
        fprintf(html, "<link rel=\"stylesheet\" href=\"formstyles.css\">\n");
        fprintf(html, "</head>\n<body>\n");
        fprintf(html, "<div class=\"form-container\">\n");
        fprintf(html, "<form name=\"%s\" method=\"post\" action=\"#\">\n", $2);
        fprintf(html, "<h1>FormLangPP</h1>\n");
        fflush(html);
    } meta_section_opt sections validation_opt RBRACE {
        printf("Ending form\n");
        fprintf(html, "<input type=\"submit\" value=\"Submit\">\n");

        fprintf(html,
            "<script>\n"
            "document.querySelector('form').addEventListener('submit', function(e) {\n"
            "  e.preventDefault();  // prevent actual submission\n"
            "  alert('Form submitted successfully!');\n"
            "});\n"
            "</script>\n");

        fprintf(html, "</form>\n");
        fprintf(html, "</div>\n");
        fprintf(html, "</body>\n</html>\n");
        fflush(html);
    }
;

meta_section_opt:
    META meta_entries {
        $$ = strdup("FormLangPP");  // Just propagate title or metadata if needed
    }
  | /* empty */ {
        $$ = strdup("FormLangPP");
    }
;

meta_entries:
    meta_entries IDENTIFIER EQUAL STRING SEMICOLON {
        if (strcmp($2, "title") == 0) {
            $$ = $4; // return title string
        } else {
            $$ = $1; // keep previous title if not title entry
        }
    }
  | IDENTIFIER EQUAL STRING SEMICOLON {
        if (strcmp($1, "title") == 0) {
            $$ = $3; // title string
        } else {
            $$ = strdup("Default Title"); // fallback title
        }
    }
;

sections:
    sections section
    |
    section
;

section:
    SECTION IDENTIFIER LBRACE fields RBRACE {
        printf("Parsing section: %s\n", $2);
    }
;

fields:
    fields field
    |
    field
;

field:
    FIELD IDENTIFIER COLON field_type attributes_opt SEMICOLON {
        printf("Parsing field: %s of type %s\n", $2, $4);
        //fprintf(stderr, "Parsing field: %s\n", $2);

        fprintf(html, "<div class=\"form-group\">\n");
        fprintf(html, "<label for=\"%s\">%s:</label>\n", $2, $2);

        if (strcmp($4, "textarea") == 0) {
            fprintf(html, "<textarea name=\"%s\" id=\"%s\" class=\"form-control\"", $2, $2);
            print_attrs();
            fprintf(html, "></textarea>\n");
        } else if (strcmp($4, "checkbox") == 0) {
            fprintf(html, "<input type=\"checkbox\" name=\"%s\" id=\"%s\" class=\"form-control\"", $2, $2);
            print_attrs();
            fprintf(html, ">\n");
        } else if (strcmp($4, "dropdown") == 0) {
            fprintf(html, "<select name=\"%s\" id=\"%s\" class=\"form-control\"", $2, $2);
            print_attrs();
            fprintf(html, ">\n");
            AttrList *optAttr = attr_list;
            while (optAttr) {
                if (strcmp(optAttr->attr, "options") == 0 && optAttr->valList) {
                    StrList *opt = optAttr->valList;
                    while (opt) {
                        fprintf(html, "<option value=\"%s\">%s</option>\n", opt->val, opt->val);
                        opt = opt->next;
                    }
                }
                optAttr = optAttr->next;
            }
            fprintf(html, "</select>\n");
        } else if (strcmp($4, "radio") == 0) {
            // For radio buttons, usually label is for the group, so no for attribute here.
            fprintf(html, "<div id=\"%s\" class=\"form-control\">\n", $2); 
            AttrList *optAttr = attr_list;
            while (optAttr) {
                if (strcmp(optAttr->attr, "options") == 0 && optAttr->valList) {
                    StrList *opt = optAttr->valList;
                    while (opt) {
                        fprintf(html,
                            "<div class=\"radio-option\">\n"
                                "<input type=\"radio\" name=\"%s\" value=\"%s\" id=\"%s_%s\">"
                                "<label for=\"%s_%s\" class=\"option-label\">%s</label>\n"
                            "</div>\n",
                            $2, opt->val, $2, opt->val,
                            $2, opt->val, opt->val);
                        opt = opt->next;
                    }
                }
                optAttr = optAttr->next;
            }
            fprintf(html, "</div>\n");
        } else {
            // Default input types like text, number, email, password, date, file
            fprintf(html, "<input type=\"%s\" name=\"%s\" id=\"%s\" class=\"form-control\"", $4, $2, $2);
            print_attrs();
            fprintf(html, ">\n");
        }

        fprintf(html, "</div>\n");
        fflush(html);
        clear_attrs();
    }
;


field_type:
      TEXT       { $$ = "text"; }
    | TEXTAREA   { $$ = "textarea"; }
    | NUMBER_T   { $$ = "number"; }
    | EMAIL      { $$ = "email"; }
    | DATE       { $$ = "date"; }
    | CHECKBOX   { $$ = "checkbox"; }
    | DROPDOWN   { $$ = "dropdown"; }
    | RADIO      { $$ = "radio"; }
    | PASSWORD   { $$ = "password"; }
    | FILE_T     { $$ = "file"; }
;

attributes_opt:
    attributes
    |
    /* empty */
;

attributes:
    attributes attribute
    |
    attribute
;

attribute:
    REQUIRED {
        add_attr("required");
    }
  | DEFAULT EQUAL value {
        char buf[128];
        snprintf(buf, sizeof(buf), "value=\"%s\"", $3);
        add_attr(buf);
    }
  | OPTIONS EQUAL LBRACKET value_list RBRACKET {
        AttrList *node = malloc(sizeof(AttrList));
        strcpy(node->attr, "options");
        node->val = NULL;
        node->valList = $4;
        node->next = attr_list;
        attr_list = node;
    }
  | IDENTIFIER EQUAL value {
        char buf[256];
        snprintf(buf, sizeof(buf), "%s=\"%s\"", $1, $3);
        add_attr(buf);
    }

value:
    STRING         { $$ = $1; }
  | NUMBER         { static char buf[20]; snprintf(buf, sizeof(buf), "%d", $1); $$ = strdup(buf); }
  | BOOLEAN        { $$ = $1; }
  | LBRACKET value_list RBRACKET {
        // Convert value list to comma-separated string
        char *buf = malloc(1024); buf[0] = '\0';
        StrList *curr = $2;
        while (curr) {
            strcat(buf, curr->val);
            if (curr->next) strcat(buf, ",");
            curr = curr->next;
        }
        $$ = buf;
    }
;

value_list:
    value_list COMMA STRING {
        // $1 = existing list, $3 = new string
        StrList *curr = $1;
        // Walk to end of list
        while (curr->next != NULL) {
            curr = curr->next;
        }
        // Create new node and append
        StrList *node = malloc(sizeof(StrList));
        node->val = $3;
        node->next = NULL;
        curr->next = node;
        $$ = $1;
    }
  | STRING {
        StrList *node = malloc(sizeof(StrList));
        node->val = $1;
        node->next = NULL;
        $$ = node;
    }
;

validation_opt:
    VALIDATE LBRACE validations RBRACE
  | /* empty */
;

validations:
    validations validation_rule
    |
    validation_rule
;

validation_rule:
    IF expression LBRACE ERROR STRING SEMICOLON RBRACE {
        printf("Validation: if %s %s %s then error: %s\n",
            $2->ident, $2->comp, $2->val, $5);
        fprintf(html, "<!-- Validation: if %s %s %s then error: %s -->\n",
            $2->ident, $2->comp, $2->val, $5);
        fflush(html);
        free($2);
    }
;

expression:
    IDENTIFIER comparator value {
        struct expr_s *exp = malloc(sizeof(*exp));
        exp->ident = $1;
        switch($2) {
            case LT: exp->comp = "<"; break;
            case GT: exp->comp = ">"; break;
            case LE: exp->comp = "<="; break;
            case GE: exp->comp = ">="; break;
            case EQ: exp->comp = "=="; break;
            case NEQ: exp->comp = "!="; break;
            default: exp->comp = "?"; break;
        }
        exp->val = $3;
        $$ = exp;
    }
;

comparator:
    LT  { $$ = LT; }
    | GT  { $$ = GT; }
    | LE  { $$ = LE; }
    | GE  { $$ = GE; }
    | EQ  { $$ = EQ; }
    | NEQ { $$ = NEQ; }
;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    html = fopen("output.html", "w");
    if (!html) {
        perror("Cannot open output.html");
        return 1;
    }

    int ret = yyparse();
    if (ret == 0) {
        printf("Parsing completed successfully.\n");
    } else {
        printf("Parsing failed with code %d\n", ret);
    }

    fclose(html);
    return 0;
}
