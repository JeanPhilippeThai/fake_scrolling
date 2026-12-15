# F-034 Ajouter un ami – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-034-1 : Un compte est « Demandé » si et seulement s'il a un et un seul geste « accepter » prévu : une demande annulée ou un compte bloqué n'est jamais accepté, et une demande l'est une fois. Vérifiée par `BR_034_1` dans `docs/system-design/SM_E_09.tla`. Source : D-256, D-264, D-352.
- BR-034-2 : Appli ouverte, aucun geste dont le moment est passé n'attend : P-11 montre la relation du moment, et un tap sur « Demandé » ne vise jamais une demande déjà acceptée. Vérifiée par `BR_034_2` dans `docs/system-design/SM_E_09.tla`. Source : D-255, D-265.
- BR-034-3 : Jamais plus de 3 invitations en attente. Concerne aussi F-028. Vérifiée par `BR_034_3` dans `docs/system-design/SM_E_09.tla`. Source : D-273.
- BR-034-4 : Un geste « inviter » ne vise qu'un compte inconnu. Vérifiée par `BR_034_4` dans `docs/system-design/SM_E_09.tla`. Source : D-273, D-355.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-08, E-09, E-10, E-20.
- Flows : FL-19, FL-20.
- Décisions qui la citent : D-006, D-035, D-040, D-041, D-042, D-070, D-071, D-073, D-185, D-186, D-190, D-191, D-192, D-221, D-239, D-275, D-340, D-353.
