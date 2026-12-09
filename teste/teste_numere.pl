
:- begin_tests(algoritmi_numere).

:- use_module('../src/algoritmi_numere').

test(descompunere) :-
    descompunere(60, [2,2,3,5]).

test(descompunere_numar_prim) :-
    descompunere(13, [13]).

test(descompunere_unitate) :-
    descompunere(1, []).

test(numar_prim) :-
    este_prim(17).

test(numar_neprim, [fail]) :-
    este_prim(15).

test(cmmdc) :-
    cmmdc(24, 18, 6).

test(cmmmc) :-
    cmmmc(4, 6, 12).

test(cmmmc_zero) :-
    cmmmc(0, 5, 0).

test(factorial) :-
    factorial(5, 120).

test(fibonacci) :-
    fibonacci(10, 55).

test(divizori) :-
    divizori(12, [1,2,3,4,6,12]).

test(numar_perfect) :-
    numar_perfect(28).

test(numar_neperfect, [fail]) :-
    numar_perfect(10).

:- end_tests(algoritmi_numere).
