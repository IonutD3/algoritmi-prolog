
:- module(algoritmi_liste, [
    elimina/3,
    sublista/2,
    liniarizare/2,
    inversare/2,
    palindrom/1,
    elimina_duplicate/2,
    suma_lista/2,
    maxim_lista/2,
    minim_lista/2,
    imparte_alternant/3,
    rotire/3,
    interclasare/3
]).

% Elimina toate aparitiile unui element din lista.
elimina(_, [], []).
elimina(X, [X|T], R) :-
    elimina(X, T, R).
elimina(X, [H|T], [H|R]) :-
    dif(X, H),
    elimina(X, T, R).


% Verifica daca prima lista este o sublista
% (subsecventa) a celei de-a doua.
sublista([], _).
sublista([H|T], [H|R]) :-
    sublista(T, R).
sublista(L, [_|T]) :-
    L = [_|_],
    sublista(L, T).


% Transforma o lista imbricata intr-o lista simpla.
liniarizare([], []).
liniarizare(X, [X]) :-
    atomic(X),
    X \== [].
liniarizare([H|T], R) :-
    liniarizare(H, R1),
    liniarizare(T, R2),
    append(R1, R2, R).


% Inverseaza o lista folosind un acumulator.
inversare(L, R) :-
    inversare_aux(L, [], R).

inversare_aux([], Acumulator, Acumulator).
inversare_aux([H|T], Acumulator, R) :-
    inversare_aux(T, [H|Acumulator], R).


% Verifica daca o lista este palindrom.
palindrom(L) :-
    inversare(L, L).


% Elimina elementele duplicate,
% pastrand prima aparitie.
elimina_duplicate([], []).
elimina_duplicate([H|T], [H|R]) :-
    elimina(H, T, T1),
    elimina_duplicate(T1, R).


% Calculeaza suma elementelor unei liste.
suma_lista([], 0).
suma_lista([H|T], S) :-
    suma_lista(T, S1),
    S is H + S1.


% Determina elementul maxim.
maxim_lista([H|T], Max) :-
    maxim_aux(T, H, Max).

maxim_aux([], Max, Max).
maxim_aux([H|T], Curent, Max) :-
    Nou is max(H, Curent),
    maxim_aux(T, Nou, Max).


% Determina elementul minim.
minim_lista([H|T], Min) :-
    minim_aux(T, H, Min).

minim_aux([], Min, Min).
minim_aux([H|T], Curent, Min) :-
    Nou is min(H, Curent),
    minim_aux(T, Nou, Min).


% Imparte lista in doua liste alternative.
imparte_alternant([], [], []).
imparte_alternant([H|T], [H|L1], L2) :-
    imparte_alternant(T, L2, L1).


% Roteste lista spre stanga cu N pozitii.
rotire([], _, []).
rotire(L, N, R) :-
    L = [_|_],
    integer(N),
    length(L, Lungime),
    K is ((N mod Lungime) + Lungime) mod Lungime,
    length(Prefix, K),
    append(Prefix, Sufix, L),
    append(Sufix, Prefix, R).


% Interclaseaza doua liste sortate.
interclasare([], L, L).
interclasare(L, [], L).

interclasare([H1|T1], [H2|T2], [H1|R]) :-
    H1 =< H2,
    interclasare(T1, [H2|T2], R).

interclasare([H1|T1], [H2|T2], [H2|R]) :-
    H1 > H2,
    interclasare([H1|T1], T2, R).
