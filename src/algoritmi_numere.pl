
:- module(algoritmi_numere, [
    descompunere/2,
    este_prim/1,
    cmmdc/3,
    cmmmc/3,
    factorial/2,
    fibonacci/2,
    divizori/2,
    numar_perfect/1
]).

:- use_module(algoritmi_liste, [elimina/3, suma_lista/2]).


% Descompune un numar in factori primi.
% Exemplu: 60 = 2 * 2 * 3 * 5.
descompunere(N, Factori) :-
    integer(N),
    N >= 1,
    factori(N, 2, Factori).

factori(1, _, []).

factori(N, D, [D|R]) :-
    N > 1,
    0 is N mod D,
    N1 is N // D,
    factori(N1, D, R).

factori(N, D, [N]) :-
    N > 1,
    D * D > N.

factori(N, D, R) :-
    N > 1,
    N mod D =\= 0,
    D * D =< N,
    D1 is D + 1,
    factori(N, D1, R).


% Verifica daca un numar este prim.
este_prim(N) :-
    integer(N),
    N > 1,
    \+ are_divizor(N, 2).

are_divizor(N, D) :-
    D * D =< N,
    (
        0 is N mod D
        ;
        D1 is D + 1,
        are_divizor(N, D1)
    ).


% Calculeaza cel mai mare divizor comun.
cmmdc(A, B, G) :-
    integer(A),
    integer(B),
    A >= 0,
    B >= 0,
    cmmdc_aux(A, B, G).

cmmdc_aux(A, 0, A).
cmmdc_aux(A, B, G) :-
    B > 0,
    R is A mod B,
    cmmdc_aux(B, R, G).


% Calculeaza cel mai mic multiplu comun.
cmmmc(A, B, L) :-
    integer(A),
    integer(B),
    A >= 0,
    B >= 0,
    (
        A =:= 0
        ;
        B =:= 0
    ),
    L = 0.

cmmmc(A, B, L) :-
    integer(A),
    integer(B),
    A > 0,
    B > 0,
    cmmdc(A, B, G),
    L is (A // G) * B.


% Calculeaza factorialul unui numar.
factorial(0, 1).
factorial(N, R) :-
    integer(N),
    N > 0,
    N1 is N - 1,
    factorial(N1, R1),
    R is N * R1.


% Calculeaza al N-lea termen Fibonacci.
% Varianta iterativa prin acumulatori.
fibonacci(N, R) :-
    integer(N),
    N >= 0,
    fibonacci_aux(N, 0, 1, R).

fibonacci_aux(0, A, _, A).
fibonacci_aux(N, A, B, R) :-
    N > 0,
    N1 is N - 1,
    Suma is A + B,
    fibonacci_aux(N1, B, Suma, R).


% Determina toti divizorii unui numar.
divizori(N, R) :-
    integer(N),
    N > 0,
    divizori_aux(N, 1, R).

divizori_aux(N, D, []) :-
    D > N.

divizori_aux(N, D, [D|R]) :-
    D =< N,
    0 is N mod D,
    D1 is D + 1,
    divizori_aux(N, D1, R).

divizori_aux(N, D, R) :-
    D =< N,
    N mod D =\= 0,
    D1 is D + 1,
    divizori_aux(N, D1, R).


% Verifica daca un numar este perfect.
% Un numar perfect este egal cu suma
% divizorilor sai proprii.
numar_perfect(N) :-
    integer(N),
    N > 1,
    divizori(N, D),
    elimina(N, D, DivizoriProprii),
    suma_lista(DivizoriProprii, N).
