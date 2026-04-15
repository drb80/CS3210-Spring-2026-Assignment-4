% Some rules.
child(Child, Parent) :- parent(Parent, Child).

son(Son, Parent) :- parent(Parent, Son), \+ female(Son).

daughter(Daughter, Parent) :- parent(Parent, Daughter), female(Daughter).

father(Father, Child) :- parent(Father, Child), \+ female(Father).

mother(Mother, Child) :- parent(Mother, Child), female(Mother).

sibling(Person1, Person2) :- 
    parent(Parent, Person1), 
    parent(Parent, Person2), 
    Person1 \= Person2.

brother(Person1, Person2) :- 
    sibling(Person1, Person2), 
    \+ female(Person1),
    \+ female(Person2),
    Person1 \= Person2.

% Some facts.
% parent(Parent, Child).
% female(Person).

parent(lynn, steve).
parent(dave, steve).
parent(lynn, mike).
parent(dave, mike).
parent(lynn, brenda).
parent(dave, brenda).

female(lynn).
female(brenda).

% Note: queries can be used with variables and without. With, they ask for
% all, without they ask for true/false.
% parent(lynn, steve).
% true.
% parent(lynn, X).
% X = steve
% X = mike
% X = brenda

% mother(X, steve).
% X = lynn.
% child(steve,X).
% X = lynn;
% X = dave;
% brother(steve, mike).
% true .
% brother(X, steve).
% X = mike .

% [debug] 25 ?- trace.
% true.
% [trace] 25 ?- mother(X, steve).
%   Call: (12) mother(_122702, steve) ? creep
%   Call: (13) parent(_122702, steve) ? creep
%   Exit: (13) parent(lynn, steve) ? creep
%   Call: (13) female(lynn) ? creep
%   Exit: (13) female(lynn) ? creep
%   Exit: (12) mother(lynn, steve) ? creep
% X = lynn .
% [trace] 26 ?- notrace.
% true.
