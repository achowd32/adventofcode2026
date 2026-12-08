:- dynamic point/2.
    
% input
inputString("
#####
#####
#####
#####
#####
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

isSquare(X, Y) :-
    point(X, Y),
    point(XPlus, Y),
    point(X, YPlus),
    point(XPlus, YPlus),
    XPlus > X,
    YPlus > Y,
    XPlus - X =:= YPlus - Y.

allSquaresFromPoint(X, Y, N) :-
    aggregate_all(count, isSquare(X, Y), N).
