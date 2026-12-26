% Generate a list of possible column positions
range(N, List) :-
    numlist(1, N, List).

% Check whether two queens attack each other
safe(_, []).
safe(Col, [OtherCol|Rest]) :-
    Col =\= OtherCol,
    abs(Col - OtherCol) =\= 1,
    safe(Col, Rest).

% Solve the N-Queens problem
n_queens(N, Solution) :-
    range(N, Columns),
    place_queens(N, Columns, [], Solution).

place_queens(0, _, Solution, Solution).

place_queens(N, Columns, Placed, Solution) :-
    N > 0,
    member(Col, Columns),
    safe(Col, Placed),
    check_diagonals(Col, Placed, 1),
    N1 is N - 1,
    place_queens(N1, Columns, [Col|Placed], Solution).

% Check diagonal positions
check_diagonals(_, [], _).

check_diagonals(Col, [OtherCol|Rest], Distance) :-
    abs(Col - OtherCol) =\= Distance,
    D1 is Distance + 1,
    check_diagonals(Col, Rest, D1).

% Query:
% ?- n_queens(4, Solution).