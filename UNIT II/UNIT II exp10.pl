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

% Simulated Annealing Algorithm
simulated_annealing(X, Temperature, BestX, BestValue) :-
    objective(X, CurrentValue),
    ( Temperature < 0.1 ->
        BestX = X,
        BestValue = CurrentValue
    ;
        random_between(-1, 1, Step),
        NextX is X + Step,
        ( NextX >= 0, NextX =< 10 ->
            objective(NextX, NextValue),
            Delta is NextValue - CurrentValue,
            ( Delta > 0 ->
                NewX = NextX
            ;
                Probability is exp(Delta / Temperature),
                random(R),
                ( R < Probability -> NewX = NextX
                ; NewX = X
                )
            )
        ;
            NewX = X
        ),
        NewTemperature is Temperature * 0.9,
        simulated_annealing(
            NewX, NewTemperature, BestX, BestValue
        )
    ).

% Queries:
% ?- hill_climb(0, X, Value).
% ?- simulated_annealing(0, 10, X, Value).