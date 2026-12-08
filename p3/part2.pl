:- dynamic point/2.
    
% input
inputString("
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
 ").

addPoint(X, Y) :-
    assertz(point(X, Y)).

processInputHelper(X, Y) :-
    inputString(S),
    split_string(S, "\n", "", Rows),
    maplist(string_chars, Rows, Grid),
    nth0(Y, Grid, E),
    nth0(X, E, '#').

processInput :-
    forall(processInputHelper(X, Y), addPoint(X, Y)).

isSquare(X1, Y1) :-
    point(X1, Y1),
    point(X2, Y2),
    X2 > X1,
    Y2 >= Y1,
    XGap is X2 - X1,
    YGap is Y2 - Y1,
    X3 is X2 - YGap,
	Y3 is Y2 + XGap,
    X4 is X1 - YGap,
	Y4 is Y1 + XGap,
    point(X3, Y3),
    point(X4, Y4).

allSquaresFromPoint(X, Y, N) :-
    aggregate_all(count, isSquare(X, Y), N).
