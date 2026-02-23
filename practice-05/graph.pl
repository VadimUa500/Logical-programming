% =========================
% ГРАФ МІСТ
% =========================

edge(kyiv, lviv).
edge(lviv, uzhhorod).
edge(kyiv, odessa).
edge(odessa, lviv).
edge(lviv, ternopil).
edge(ternopil, chernivtsi).


% -------------------------
% 1. Предикат path
% -------------------------

% базовий випадок
path(A, B) :-
    edge(A, B).

% рекурсивний випадок
path(A, B) :-
    edge(A, X),
    path(X, B).


% -------------------------
% 2. Довжина шляху
% -------------------------

path_length(A, B, 1) :-
    edge(A, B).

path_length(A, B, L) :-
    edge(A, X),
    path_length(X, B, L1),
    L is L1 + 1.
