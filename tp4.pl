% Faits
% specifier que les fait peuvent etre modifies plus tard
:- dynamic vivant/1.
:- dynamic crime_successoral/1.

% etats civils
vivant(jean) .
vivant(marie).
vivant( pierre) .
vivant(anne).
vivant(luc).
mineur(luc).

% Relations familiales
conjoint(jean , marie). % pas une equivalence
conjoint(marie, jean).
enfant( pierre , jean).
enfant(anne, jean).
enfant(luc , pierre ). % petit-enfant

% Au moins un fait, même vide pour eviter erreur
%decede(_) :- fail.
decede(X) :- not(vivant(X)). % ici sous forme de regle (opposition à vivant)
divorce(_,_) :- fail .
crime_successoral(_) :- fail .

% Héritier direct
heritier_direct(X, Defunt) :-
    enfant(X, Defunt),
    vivant(X),
    \+ exclu_succession(X).


% Conjoint survivant
heritier_conjoint(Conjoint, Defunt) :-
conjoint(Conjoint, Defunt),
    vivant(Conjoint),
    \+ divorce(Conjoint, Defunt).

% Exclusion pour indignité
exclu_succession(Personne) :-
    crime_successoral(Personne).

% Représentation successorale
heritier_represente(X, Defunt) :-
    enfant(Parent, Defunt),
    decede(Parent),
    enfant(X, Parent),
    vivant(X).

% Ordre legal
ordre_successoral(Defunt, Heritiers ) :-
    findall(H, heritier_direct(H, Defunt), Directs) ,
    findall(H, heritier_conjoint(H, Defunt), Conjoints) ,
    findall(H, heritier_represente(H, Defunt), Representes),
    % pour debugger
    % writeln( directs : Directs) ,
    % writeln( conjoints :Conjoints) ,
    % writeln( representes :Representes),
    append(Conjoints, Directs, CD),
    append(CD, Representes, Heritiers).

part_successorale( Heritier , Defunt, Part) :-
ordre_successoral(Defunt, Heritiers ) ,
length( Heritiers , N),
member(Heritier, Heritiers ) ,
Part is 1 / N.

%[tp4].
%ordre_successoral(jean,H).H = [marie, pierre, anne].
% part_successorale(H, jean, Part), write(H), write(' : '),
% writeln(Part), fail.marie : 0.333333%3333333333
%pierre : 0.3333333333333333
%anne : 0.3333333333333333
%false.
% assert(crime_successoral(pierre)).
%true.
%ordre_successoral(jean,H).H = [marie, anne].
%part_successorale(H, jean, Part), write(H), write(' : '), writeln(Part), fail.
%marie : 0.5
%anne : 0.5
%false.
% retract(crime_successoral(pierre)).
% retract(vivant(pierre)).
%ordre_successoral(jean,H).H = [marie, anne].
%part_successorale(H, jean, Part), write(H), write(' : '), writeln(Part), fail.
%marie : 0.5
%anne : 0.5
%false.
