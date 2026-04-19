% family_facts.pl
% Basic family facts and direct relationships.

parent(albert, brian).
parent(alice,  brian).
parent(albert, diana).
parent(alice,  diana).

parent(brian,  charles).
parent(bella,  charles).
parent(brian,  emily).
parent(bella,  emily).

parent(diana,  frank).
parent(david,  frank).
parent(diana,  grace).
parent(david,  grace).

parent(charles, henry).
parent(clara,   henry).
parent(emily,   sophia).
parent(eric,    sophia).
parent(frank,   jack).
parent(fiona,   jack).

male(albert).
male(brian).
male(charles).
male(david).
male(eric).
male(frank).
male(henry).
male(jack).

female(alice).
female(bella).
female(clara).
female(diana).
female(emily).
female(fiona).
female(grace).
female(sophia).

child(Child, Parent) :-
    parent(Parent, Child).

father(Father, Child) :-
    parent(Father, Child),
    male(Father).

mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

% Sample queries:
% ?- setof(C, child(C, albert), Children).
% ?- father(albert, brian).
% ?- mother(alice, diana).
