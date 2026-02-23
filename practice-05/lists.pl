% =========================
% РЕКУРСІЯ ДЛЯ СПИСКІВ
% =========================

% -------------------------
% 1. Довжина списку
% -------------------------

my_length([], 0).   % базовий випадок

my_length([_|Tail], N) :-
    my_length(Tail, N1),
    N is N1 + 1.


% -------------------------
% 2. Сума елементів
% -------------------------

sum_list([], 0).    % базовий випадок

sum_list([Head|Tail], Sum) :-
    sum_list(Tail, Sum1),
    Sum is Sum1 + Head.


% -------------------------
% 3. Максимальний елемент
% Працює тільки для непорожніх списків
% -------------------------

max_list([X], X).   % базовий випадок (один елемент)

max_list([Head|Tail], Max) :-
    max_list(Tail, MaxTail),
    Head > MaxTail,
    Max is Head.

max_list([Head|Tail], Max) :-
    max_list(Tail, MaxTail),
    Head =< MaxTail,
    Max is MaxTail.


% -------------------------
% 4. map_square — квадрат кожного елемента
% -------------------------

map_square([], []).

map_square([Head|Tail], [Square|Rest]) :-
    Square is Head * Head,
    map_square(Tail, Rest).
