# Algoritmi Prolog

---

## 🇷🇴 Română

### Despre proiect

Acest proiect conține o colecție de algoritmi implementați folosind limbajul de programare Prolog.

Scopul proiectului este de a explora programarea logică și de a aplica concepte precum recursivitatea, unificarea, potrivirea de modele (pattern matching) și backtracking-ul în rezolvarea problemelor algoritmice.

Implementările sunt organizate în module separate pentru a facilita reutilizarea codului, testarea și extinderea funcționalităților.

### Funcționalități

**1. Prelucrarea listelor**
- Eliminarea tuturor aparițiilor unui element dintr-o listă.
- Verificarea relației de sublistă.
- Liniarizarea listelor imbricate.
- Inversarea unei liste folosind recursivitatea.
- Verificarea palindroamelor.
- Eliminarea elementelor duplicate.
- Calcularea sumei elementelor.
- Determinarea valorilor minime și maxime.
- Împărțirea unei liste în două liste alternative.
- Rotirea elementelor unei liste.
- Interclasarea a două liste sortate.

**2. Algoritmi numerici**
- Descompunerea numerelor în factori primi.
- Verificarea numerelor prime.
- Calcularea celui mai mare divizor comun (CMMDС).
- Calcularea celui mai mic multiplu comun (CMMMC).
- Calcularea factorialului.
- Generarea termenilor șirului Fibonacci.
- Determinarea divizorilor unui număr.
- Verificarea numerelor perfecte.

### Tehnologii utilizate

- Prolog
- SWI-Prolog
- Programare logică
- Algoritmi recursivi
- PlUnit – testare automată

### Structura proiectului

```text
algoritmi-prolog/
│
├── src/
│   ├── algoritmi_liste.pl
│   ├── algoritmi_numere.pl
│   └── main.pl
│
├── teste/
│   ├── teste_liste.pl
│   └── teste_numere.pl
│
├── exemple/
│   └── exemple.pl
│
└── README.md
```

### Cerințe

- SWI-Prolog instalat pe calculator.
- Un terminal sau un mediu de dezvoltare compatibil cu Prolog.

### Instalare și utilizare

Clonează repository-ul:

```bash
git clone https://github.com/IonutD3/algoritmi-prolog.git
```

Accesează directorul proiectului:

```bash
cd algoritmi-prolog
```

Pornește SWI-Prolog:

```bash
swipl
```

Încarcă proiectul:

```prolog
?- consult('src/main.pl').
```

### Exemple de utilizare

Descompunerea unui număr în factori primi:

```prolog
?- descompunere(60, R).
R = [2, 2, 3, 5].
```

Verificarea unui număr prim:

```prolog
?- este_prim(17).
true.
```

Inversarea unei liste:

```prolog
?- inversare([1,2,3,4], R).
R = [4, 3, 2, 1].
```

Verificarea unui palindrom:

```prolog
?- palindrom([1,2,3,2,1]).
true.
```

Calcularea celui mai mare divizor comun:

```prolog
?- cmmdc(24, 18, R).
R = 6.
```

Calcularea unui termen Fibonacci:

```prolog
?- fibonacci(10, R).
R = 55.
```

### Testare

Proiectul utilizează framework-ul PlUnit inclus în SWI-Prolog.

Pentru executarea testelor din terminal:

```bash
swipl -q -g "load_files(['teste/teste_liste.pl','teste/teste_numere.pl']), run_tests, halt"
```

Testele verifică funcționalitatea algoritmilor, inclusiv cazurile speciale și valorile-limită.

### Obiective de învățare

- Înțelegerea programării logice.
- Aplicarea recursivității în rezolvarea problemelor.
- Utilizarea unificării și a potrivirii de modele.
- Prelucrarea listelor și a structurilor de date imbricate.
- Implementarea algoritmilor numerici.
- Organizarea codului în module reutilizabile.
- Scrierea și executarea testelor automate.

---

## 🇬🇧 English

### About the project

This project contains a collection of algorithms implemented using the Prolog programming language.

Its main purpose is to explore logic programming concepts and apply recursion, unification, pattern matching and backtracking to solve algorithmic problems.

The implementations are organized into separate modules to improve code reusability, testing and maintainability.

### Features

**1. List Processing**
- Removing all occurrences of an element from a list.
- Checking subsequence relationships.
- Flattening nested lists.
- Reversing lists using recursion.
- Checking palindrome sequences.
- Removing duplicate elements.
- Calculating the sum of list elements.
- Finding minimum and maximum values.
- Splitting lists into alternating sublists.
- Rotating list elements.
- Merging two sorted lists.

**2. Numerical Algorithms**
- Prime factorization.
- Prime number verification.
- Greatest Common Divisor (GCD).
- Least Common Multiple (LCM).
- Factorial calculation.
- Fibonacci sequence generation.
- Divisor generation.
- Perfect number verification.

### Technologies

- Prolog
- SWI-Prolog
- Logic Programming
- Recursive Algorithms
- PlUnit – Automated Testing

### Project Structure

```text
algoritmi-prolog/
│
├── src/
│   ├── algoritmi_liste.pl
│   ├── algoritmi_numere.pl
│   └── main.pl
│
├── teste/
│   ├── teste_liste.pl
│   └── teste_numere.pl
│
├── exemple/
│   └── exemple.pl
│
└── README.md
```

### Requirements

- SWI-Prolog installed.
- A terminal or development environment compatible with Prolog.

### Installation and Usage

Clone the repository:

```bash
git clone https://github.com/IonutD3/algoritmi-prolog.git
```

Navigate to the project directory:

```bash
cd algoritmi-prolog
```

Start SWI-Prolog:

```bash
swipl
```

Load the project:

```prolog
?- consult('src/main.pl').
```

### Usage Examples

Prime factorization:

```prolog
?- descompunere(60, R).
R = [2, 2, 3, 5].
```

Prime number verification:

```prolog
?- este_prim(17).
true.
```

List reversal:

```prolog
?- inversare([1,2,3,4], R).
R = [4, 3, 2, 1].
```

Palindrome verification:

```prolog
?- palindrom([1,2,3,2,1]).
true.
```

Greatest Common Divisor:

```prolog
?- cmmdc(24, 18, R).
R = 6.
```

Fibonacci calculation:

```prolog
?- fibonacci(10, R).
R = 55.
```

### Testing

The project uses PlUnit, the unit testing framework included with SWI-Prolog.

Run all tests from the terminal:

```bash
swipl -q -g "load_files(['teste/teste_liste.pl','teste/teste_numere.pl']), run_tests, halt"
```

The tests cover algorithm functionality, including edge cases and boundary conditions.

### Learning Objectives

- Understanding logic programming.
- Applying recursion to algorithmic problem solving.
- Working with unification and pattern matching.
- Processing lists and nested data structures.
- Implementing numerical algorithms.
- Organizing code into reusable modules.
- Writing and executing automated tests.

---

## 👤 Autor / Author

**IonutD**
