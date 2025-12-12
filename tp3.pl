% base de connaissances
cours(algorithmes, lundi , 9, 11, salle1 ).
cours(prolog , lundi , 10, 12, salle2 ).
cours(mathematiques, mardi, 8, 10, salle3 ).
cours(physique, mardi, 8, 10, salle4 ).
cours(anglais , mardi, 14, 16, salle5 ).
cours(histoire , mercredi, 9, 11, salle1 ).
cours(economie, mercredi, 11, 13, salle2 ).
cours(programmation, mercredi, 14, 17, salle6 ).
cours(reseaux, jeudi , 8, 10, salle3 ).
cours(base_de_donnees, jeudi, 10, 12, salle4 ).
cours(intelligence_artificielle , jeudi , 14, 16, salle7 ).
cours(statistiques , vendredi, 9, 11, salle1 ).
cours(securite , vendredi, 11, 13, salle8 ).

duree(Cours, Duree) :-
    cours(Cours, _, Debut, Fin, _),
    Duree is Fin - Debut.
meme_jour(Cours1, Cours2) :-
    cours(Cours1, Jour, _, _, _),
    cours(Cours2, Jour, _, _, _).

meme_jour(Cours1, Cours2) :-
    cours(Cours1, Jour, _, _, _),
    cours(Cours2, Jour, _, _, _).

conflit_horaire(Cours1, Cours2) :-
    cours(Cours1, Jour, Debut1, Fin1, _),
    cours(Cours2, Jour, Debut2, Fin2, _),
    Cours1 =\= Cours2,
    Debut1 < Fin2, Debut2 < Fin1.

% conflit_horaire(Cours1,Cours2).
% horaire_libre(lundi, H).

horaire_libre(Jour, Horaire) :-
    between(0, 23, Horaire) ,
\+ (cours(_, Jour, Debut, Fin, _), Horaire >= Debut, Horaire < Fin).

