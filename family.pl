% =========================
% ФАКТИ ПРО СТАТЬ
% =========================

male(petro).
male(ivan).
male(andrii).
male(oleksii).
male(danylo).

female(olena).
female(maria).
female(nataliia).
female(marta).

% =========================
% ФАКТИ ПРО ШЛЮБ
% =========================

married(petro, olena).
married(ivan, nataliia).
married(maria, oleksii).

% =========================
% ФАКТИ ПРО БАТЬКІВСТВО
% parent(Батько/Мати, Дитина)
% =========================

parent(petro, ivan).
parent(olena, ivan).

parent(petro, maria).
parent(olena, maria).

parent(ivan, andrii).
parent(nataliia, andrii).

parent(ivan, marta).
parent(nataliia, marta).

parent(maria, danylo).
parent(oleksii, danylo).

% =========================
% ПРАВИЛА
% =========================

% Дідусь / бабуся
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% Брати / сестри
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.
