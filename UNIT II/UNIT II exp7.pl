% Define graph connections
edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(d, g).
edge(e, g).
edge(f, g).

% Heuristic values (estimated distance to goal)
heuristic(a, 6).
heuristic(b, 4).
heuristic(c, 2).
heuristic(d, 3).
heuristic(e, 2).
heuristic(f, 1).
heuristic(g, 0).

% Greedy Best-First Search
greedy_best_first(Start, Goal, Path) :-
    search([[Start]], Goal, RevPath),
    reverse(RevPath, Path).

search([[Goal|Rest]|_], Goal, [Goal|Rest]).

search([ [Current|Rest] | OtherPaths], Goal, Path) :-
    findall(
        [Next, Current|Rest],
        (edge(Current, Next),
         \+ member(Next, [Current|Rest])),
        NewPaths
    ),
    sort_paths(NewPaths, SortedPaths),
    append(SortedPaths, OtherPaths, UpdatedPaths),
    search(UpdatedPaths, Goal, Path).

% Sort paths using heuristic value
sort_paths(Paths, SortedPaths) :-
    map_list_to_pairs(path_heuristic, Paths, Pairs),
    keysort(Pairs, SortedPairs),
    pairs_values(SortedPairs, SortedPaths).

path_heuristic([Node|_], H) :-
    heuristic(Node, H).

% Run the search
% Query:
% ?- greedy_best_first(a, g, Path).