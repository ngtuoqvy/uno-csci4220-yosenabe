candidate(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.
candidate(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

1 { target(X,Y,XX,YY) : candidate(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.

region(A) :- area(_,_,A).
occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- region(A), not occupied(A).