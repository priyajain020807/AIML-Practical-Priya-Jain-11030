domains
    node = symbol
    path = node*

predicates
    edge(node, node)
    connected(node, node)
    bfs(path, node, path, path)
    shortest_path(node, node, path)

clauses
    % Graph Connections
    edge(a, b).
    edge(a, c).
    edge(b, d).
    edge(b, e).
    edge(c, f).
    edge(d, g).
    edge(e, g).
    edge(f, g).

    % Undirected Graph
    connected(X, Y) :- edge(X, Y).
    connected(X, Y) :- edge(Y, X).

    % Shortest Path
    shortest_path(Start, Goal, Path) :-
        bfs([[Start]], Goal, [Start], ReversePath),
        reverse(ReversePath, Path).

    % BFS Algorithm
    bfs([[Goal|Rest]|_], Goal, _, [Goal|Rest]).

    bfs([[Current|Rest]|OtherPaths], Goal, Visited, Path) :-
        findall([Next,Current|Rest],
            (connected(Current, Next),
             not(member(Next, Visited))),
            NewPaths),
        append(OtherPaths, NewPaths, Queue),
        findall(Node,
            member([Node|_], NewPaths),
            NewNodes),
        append(Visited, NewNodes, UpdatedVisited),
        bfs(Queue, Goal, UpdatedVisited, Path).

goal
    shortest_path(a, g, Path).