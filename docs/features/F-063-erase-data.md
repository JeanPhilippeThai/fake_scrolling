# F-063 Effacer ses données – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-063-1 : « Effacer mes données » ne change rien à E-19 : le temps gratuit passé et le déblocage restent. Vérifiée par `BR_063_1` dans `docs/system-design/SM_E_19.tla`. Source : D-226, D-253.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-14, E-17, E-20.
- Flows : FL-18, FL-19, FL-20, FL-21, FL-22, FL-23, FL-28, FL-31.
- Décisions qui la citent : D-020, D-025, D-026, D-027, D-053, D-069, D-097, D-101, D-102, D-103, D-109, D-116, D-124, D-128, D-134, D-150, D-176, D-197, D-237, D-241, D-243, D-261, D-287, D-299, D-338, D-351, D-352, D-359, D-371, D-376, D-380, D-382.
