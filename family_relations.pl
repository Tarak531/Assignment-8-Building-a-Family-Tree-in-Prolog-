% family_relations.pl
% Derived family relationships: grandparent, sibling, cousin.

:- consult('family_facts.pl').

grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    X \= Y.

% Sample queries:
% ?- grandparent(albert, charles).
% ?- setof(S, sibling(charles, S), Siblings).
% ?- cousin(charles, frank).
% ?- setof(C, cousin(emily, C), Cousins).
