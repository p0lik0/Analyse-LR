# Instructions

Pour pouvoir compiler le projet sur votre ordinateur, il vous faut installer les librairies flex et bison.

- Sur linux (ubuntu) cela se fait par la commande :
  
  sudo apt-get install flex bison
  
  (ou équivalent sur d'autres distributions)

- Sur mac, ces librairies sont installées en standard. Si ce n'est pas le cas pour vous, cela peut s'installer via homebrew (cf https://brew.sh/index_fr)

  brew install flex bison

- sur windows, je ne sais pas, à vous de chercher.

# Compte rendu

Je vous demande de rédiger votre compte rendu dans ce fichier que vous rendrez avec vos programmes sur caseine. Je vous suggère les éléments suivants:

## Grammaires utilisée pour les différentes étapes

Donnez ici les grammaires que vous avez utilisées pour résoudre votre problème.

### Partie 1 :

Grammaire :
S → A ; S | ε
A → x = A | E
E → E + T | E - T | T
T → T ∗ P | T / P | P
P → U ^ P | U
U → + U | - U | F
F → x | a | (A)

La grammaire est non-ambigue: la hiérarchie en couches F → U → P → T → E force un unique arbre.
Les priorités sont bien respectées, ainsi que les associativités (+,-,*,/ sont associatives à gauche; ^,+unair,-unair,= sont associatives à droite)

### Partie 2 :

Grammaire :
S → A ; S | ε
A → x = A | E
E → E + E | E - E | E * E | E / E | E ^ E | F
F → +F | -F | x | a | (A)


## Difficultés rencontrées

Si vous en avez eu...

## Remarques éventuelles

### Explication de l'état d'avancement de ce projet
Partie 1:
1. J'ai construit la grammaire demandée.
2. J'ai traduit les règles de grammaires dans le fichier .y, et j'ai supprimé dans .lex les terminaux non utilisés.

Partie 2:
1. J'ai simplifié la grammaire, en reduisant le nmbr de non-terminaux
2. Grace aux mots clés %left et %right, j'ai reussi de bien gérer les priorités et les associativités. Cependant, vu qu'on a les mêmes non-terminaux pour plus/moins binaires et plus/moins unaires, c'est impossible de gérer une priorité entre ces deux operations que avec les mots clés. Donc, j'étais quand même obligée de garder un non-terminal de plus : F.
