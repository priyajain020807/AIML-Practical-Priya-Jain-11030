% Objective function
objective(X, Value) :-
    Value is -((X - 5) * (X - 5)) + 25.

% Generate neighbouring solutions
neighbor(X, X1) :-
    X1 is X + 1.
neighbor(X, X1) :-
    X1 is X - 1.

% Hill Climbing Algorithm
hill_climb(X, BestX, BestValue) :-
    objective(X, CurrentValue),
    findall(
        [V, N],
        (neighbor(X, N),
         N >= 0,
         N =< 10,
         objective(N, V),
         V > CurrentValue),
        Neighbors
    ),
    (Neighbors = [] ->
        BestX = X,
        BestValue = CurrentValue
    ;
        sort(Neighbors, Sorted),
        last(Sorted, [_, NextX]),
        hill_climb(NextX, BestX, BestValue)
    ).

% Query:
% ?- hill_climb(0, X, Value).