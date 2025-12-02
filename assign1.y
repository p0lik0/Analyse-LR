%{
#include <stdio.h>
#include "table_symboles.h"
int yyparse();
int yylex();
int yyerror(char *s);
%}

%union {
  int nval;
  char *sval;
}

%token <nval> ENTIER
%token <sval> VAR
%token PLUS MINUS MULT DIV EXPON SEMICOLON LB RB ASSIGN

%type<nval> Source0 Expr Assign Term Puiss Unair Factor 

%%
 
Source: Source0 { print_symbols(); }

// Règles  S → A ; S | ε
Source0: /* epsilom */ {}
  | Assign SEMICOLON  Source0 {}

// Règles A → x = A | E
Assign: VAR ASSIGN Assign {
          set_value($1, $3);
          $$ = $3;
       }
    | Expr { $$ = $1; }

// Règles E -> E + T | E - T | T
Expr: Expr PLUS Term { $$ = $1 + $3 ; }
    | Expr MINUS Term { $$ = $1 - $3 ; }
    | Term { $$ = $1; }


// Règles T → T ∗ P | T / P | P
Term: Term MULT Puiss { $$ = $1 * $3 ; }
    | Term DIV Puiss { $$ = $1 / $3 ; }
    | Puiss { $$ = $1; }

// Règles P → U ^ P | U
Puiss: Unair EXPON Puiss {
          if ($3 < 0) {
              $$ = 0;
          } else {
              int result = 1;
              for (int i = 0; i < $3; i++) result *= $1;
              $$ = result;
          }
       }
    | Unair { $$ = $1; }

// Règles U → + U | - U | F
Unair: PLUS Unair  { $$ = $2; }
     | MINUS Unair { $$ = -$2; }
     | Factor      { $$ = $1; }

// Règles F → x | a | (A)
Factor: VAR {
          long val = get_value($1);
          $$ = val;
       }
     | ENTIER { $$ = $1; }
     | LB Assign RB { $$ = $2; }

%%

int yyerror(char *s) {
    fprintf(stderr, "Erreur: %s\n", s);
    fprintf(stdout, "!!! ERREUR !!!\n");
    return 0;
}

int main(void) {
    yyparse();
    print_symbols();
    return 0;
}