domains
    number = integer

predicates
    add(integer, integer, integer)
    subtract_num(integer, integer, integer)
    multiply(integer, integer, integer)
    divide(integer, integer, real)
    factorial(integer, integer)
    fibonacci(integer, integer, integer)

clauses
    % Arithmetic Operations
    add(A, B, R) :-
        R = A + B.

    subtract_num(A, B, R) :-
        R = A - B.

    multiply(A, B, R) :-
        R = A * B.

    divide(A, B, R) :-
        B <> 0,
        R = A / B.

    % Factorial
    factorial(0, 1).
    factorial(N, R) :-
        N > 0,
        N1 = N - 1,
        factorial(N1, R1),
        R = N * R1.

    % Fibonacci
    fibonacci(0, 0, 0).
    fibonacci(1, 0, 1).
    fibonacci(N, A, B) :-
        N > 1,
        N1 = N - 1,
        fibonacci(N1, A1, B1),
        A = B1,
        B = A1 + B1.

goal
    factorial(5, Result).