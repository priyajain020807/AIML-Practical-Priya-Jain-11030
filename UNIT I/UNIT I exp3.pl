domains
    integer_list = integer*

predicates
    append_lists(integer_list, integer_list, integer_list)
    reverse_list(integer_list, integer_list)
    reverse_helper(integer_list, integer_list, integer_list)
    search_element(integer, integer_list)

clauses
    % Append two lists
    append_lists([], L, L).

    append_lists([H|T], L, [H|R]) :-
        append_lists(T, L, R).

    % Reverse a list
    reverse_list(L, R) :-
        reverse_helper(L, [], R).

    reverse_helper([], Acc, Acc).

    reverse_helper([H|T], Acc, R) :-
        reverse_helper(T, [H|Acc], R).

    % Search an element
    search_element(X, [X|_]).

    search_element(X, [_|T]) :-
        search_element(X, T).

goal
    append_lists([1,2,3], [4,5,6], Result).