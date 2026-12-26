% Define graph edges with costs
edge(a, b, 2).
edge(a, c, 4).
edge(b, d, 3).
edge(b, e, 2).
edge(c, f, 3).
edge(d, g, 4).
edge(e, g, 3).
edge(f, g, 2).

% Heuristic values
heuristic(a, 7).
heuristic(b, 6).
heuristic(c, 4).
heuristic(d, 4).
heuristic(e, 2).
heuristic(f, 2).
heuristic(g, 0).

% A* Search
astar(Start, Goal, Path, Cost) :-
    search([[0, Start, [Start]]], Goal, RevPath, Cost),
    reverse(RevPath, Path).

search([[Cost, Goal, Path]|_], Goal, Path, Cost).

search([[G, Current, Path]|Rest], Goal, FinalPath, Cost) :-
    findall(
        [NewF, Next, [Next|Path]],
        (
            edge(Current, Next, StepCost),
            \+ member(Next, Path),
            NewG is G + StepCost,
            heuristic(Next, H),
            NewF is NewG + H
        ),
        NewPaths
    ),
    append(Rest, NewPaths, AllPaths),
    sort(AllPaths, SortedPaths),
    search(SortedPaths, Goal, FinalPath, Cost).

% Query:
% ?- astar(a, g, Path, Cost).