
:- use_module('../src/main').

% Exemple de interogari pentru algoritmii de liste:

% ?- elimina(2, [1,2,3,2,4], R).
% R = [1,3,4].

% ?- liniarizare([1,[2,[3,4]],5], R).
% R = [1,2,3,4,5].

% ?- inversare([1,2,3,4], R).
% R = [4,3,2,1].

% ?- palindrom([1,2,3,2,1]).
% true.

% ?- elimina_duplicate([1,2,2,3,1], R).
% R = [1,2,3].

% ?- rotire([1,2,3,4,5], 2, R).
% R = [3,4,5,1,2].


% Exemple de interogari pentru algoritmii numerici:

% ?- descompunere(60, R).
% R = [2,2,3,5].

% ?- este_prim(17).
% true.

% ?- cmmdc(24, 18, R).
% R = 6.

% ?- cmmmc(4, 6, R).
% R = 12.

% ?- factorial(5, R).
% R = 120.

% ?- fibonacci(10, R).
% R = 55.

% ?- divizori(12, R).
% R = [1,2,3,4,6,12].

% ?- numar_perfect(28).
% true.
