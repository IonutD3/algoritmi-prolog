
:- begin_tests(algoritmi_liste).

:- use_module('../src/algoritmi_liste').

test(eliminare_elemente) :-
    elimina(2, [1,2,3,2,4], [1,3,4]).

test(lista_goala) :-
    elimina(5, [], []).

test(sublista_valida) :-
    sublista([1,3], [1,2,3,4]).

test(sublista_invalida, [fail]) :-
    sublista([1,5], [1,2,3,4]).

test(liniarizare) :-
    liniarizare([1,[2,[3]],4], [1,2,3,4]).

test(inversare) :-
    inversare([1,2,3,4], [4,3,2,1]).

test(palindrom_valid) :-
    palindrom([1,2,3,2,1]).

test(palindrom_invalid, [fail]) :-
    palindrom([1,2,3]).

test(duplicate) :-
    elimina_duplicate([1,2,2,3,1], [1,2,3]).

test(suma) :-
    suma_lista([1,2,3,4], 10).

test(maxim) :-
    maxim_lista([3,8,2,5], 8).

test(minim) :-
    minim_lista([3,8,2,5], 2).

test(impartire_alternanta) :-
    imparte_alternant([1,2,3,4], [1,3], [2,4]).

test(rotire) :-
    rotire([1,2,3,4], 2, [3,4,1,2]).

test(interclasare) :-
    interclasare([1,3,5], [2,4,6], [1,2,3,4,5,6]).

:- end_tests(algoritmi_liste).
