% Available colors
color(red).
color(green).
color(blue).

% Map regions and their neighbouring regions
neighbor(a, b).
neighbor(a, c).
neighbor(b, c).
neighbor(b, d).
neighbor(c, d).

% A region must be assigned a valid color
valid_color(Color) :-
    color(Color).

% Check that neighbouring regions have different colors
different_colors(C1, C2) :-
    C1 \= C2.

% Assign colors using backtracking
map_coloring(A, B, C, D) :-
    valid_color(A),
    valid_color(B),
    valid_color(C),
    valid_color(D),

    different_colors(A, B),
    different_colors(A, C),
    different_colors(B, C),
    different_colors(B, D),
    different_colors(C, D).

% Query:
% ?- map_coloring(A, B, C, D).