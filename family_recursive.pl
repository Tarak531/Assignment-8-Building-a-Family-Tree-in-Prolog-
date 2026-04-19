% family_recursive.pl
% Recursive ancestor and descendant relationships.

:- consult('family_facts.pl').

ancestor(Ancestor, Person) :-
    parent(Ancestor, Person).

ancestor(Ancestor, Person) :-
    parent(Ancestor, Intermediate),
    ancestor(Intermediate, Person).

descendant(Descendant, Ancestor) :-
    ancestor(Ancestor, Descendant).

% Sample queries:
% ?- ancestor(albert, sophia).
% ?- setof(D, descendant(D, albert), Descendants).
% ?- setof(D, descendant(D, diana), Descendants).
