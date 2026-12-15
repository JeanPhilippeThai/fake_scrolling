# F-060 Régler la durée du cycle – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-060-1 : La durée est toujours l'une de celles de 1 à 30 min, et le temps passé dans un cycle reste sous sa durée : un cycle qu'une nouvelle durée a déjà dépassé finit aussitôt. Vérifiée par `BR_060_1` dans `docs/system-design/SM_E_14.tla`. Source : D-286.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-14.
- Flows : FL-23.
- Décisions qui la citent : D-074, D-076, D-077, D-104, D-108, D-111, D-112, D-113, D-140, D-230.
