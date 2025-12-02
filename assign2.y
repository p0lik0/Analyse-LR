%{
#include <stdio.h>
#include "table_symboles.h"
int yyparse();
int yylex();
int yyerror(char *s);
%}

%union {
  long nval;
  char *sval;
}

// Cette ligne doit être modifiée pour donner à bison la bonne priorité/associativité des opérateurs.
%token <nval> ENTIER
%token <sval> VAR
%token PLUS MINUS MULT DIV EXPON SEMICOLON LB RB ASSIGN

%right ASSIGN 
%left PLUS MINUS
%left MULT DIV
%right EXPON 

%type<nval> Source0 Assign Expr Factor

%%

Source: Source0 { print_symbols(); }

Source0: /* epsilom */ {}
  | Assign SEMICOLON  Source0 {}

// Règles A → x = A | E
Assign: VAR ASSIGN Assign {
          set_value($1, $3);
          $$ = $3;
       }
    | Expr { $$ = $1; }

// Règles E → E + E | E - E | E * E | E / E | E ^ E | +E | -E | x | a | (A)
Expr: Expr PLUS Expr { $$ = $1 + $3 ; }
    | Expr MINUS Expr { $$ = $1 - $3 ; }
    | Expr MULT Expr { $$ = $1 * $3 ; }
    | Expr DIV Expr { $$ = $1 / $3 ; }
    | Expr EXPON Expr {
          if ($3 < 0) {
              $$ = 0;
          } else {
              int result = 1;
              for (int i = 0; i < $3; i++) result *= $1;
              $$ = result;
          }
       }
    | Factor

Factor: PLUS Factor { $$ = $2; }
    | MINUS Factor { $$ = -$2; }
    | ENTIER { $$ = $1; }
    | VAR {
          long val = get_value($1);
          $$ = val;
       }
    | LB Assign RB { $$ = $2; }

%%

int yyerror(char *s) {
    fprintf(stderr, "Erreur: %s\n", s);
    fprintf(stdout, "!!! ERREUR !!!\n");
    return 0;
}

int main(void) {
    yyparse();
    return 0;
}