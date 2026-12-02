candidate(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.
candidate(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

1 { target(X,Y,XX,YY) : candidate(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.