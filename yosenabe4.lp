candidate(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.
candidate(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

1 { target(X,Y,XX,YY) : candidate(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.

region(A) :- area(_,_,A).
occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- region(A), not occupied(A).
% Cells on a horizontal path, including both endpoints.
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), X <= C, C <= XX.
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), XX <= C, C <= X.

% Cells on a vertical path, including both endpoints.
path(X,Y,X,R) :- target(X,Y,X,YY), cell(X,R), Y <= R, R <= YY.
path(X,Y,X,R) :- target(X,Y,X,YY), cell(X,R), YY <= R, R <= Y.

% Reject a solution if two different starting cells use the same cell.
:- cell(C,R), 2 { path(X,Y,C,R) : number(X,Y,_) }.
:- goal(A,G), G != #sum {
    N,X,Y : number(X,Y,N), target(X,Y,XX,YY), area(XX,YY,A)
}.