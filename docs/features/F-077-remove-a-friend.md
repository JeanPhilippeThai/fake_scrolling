# F-077 Retirer un ami – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-077-1 : Une conversation existe avec un ami, et seulement avec lui ; seul un ami a des gestes d'ami prévus. Vérifiée par `BR_077_1` dans `docs/system-design/SM_E_09.tla`. Source : D-071, D-186, D-352.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-01, E-04, E-09, E-10, E-11, E-12, E-20.
- Flows : FL-20, FL-22, FL-30.
- Décisions qui la citent : D-190, D-192, D-239, D-284, D-297, D-329.
