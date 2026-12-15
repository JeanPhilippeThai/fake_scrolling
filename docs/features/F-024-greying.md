# F-024 Voir l'app se griser – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-024-1 : Le gris ne monte jamais de plus d'un cran à la fois, et ne redescend qu'à 0 % : « Réinitialiser », 4 h sans jouer ou un nouveau profil. Vérifiée par `BR_024_1` dans `docs/system-design/SM_E_14.tla`. Source : D-076, D-286, D-288.
- BR-024-2 : 10 cycles au plus ; en noir et blanc, le minuteur ne compte plus. Concerne aussi F-059. Vérifiée par `BR_024_2` dans `docs/system-design/SM_E_14.tla`.
- BR-024-3 : Le minuteur ne compte qu'appli au premier plan sur une page de F-024, fenêtres du système comprises : jamais en arrière-plan, appli fermée, sur P-27 ou P-36 ouverte. Vérifiée par `BR_024_3` dans `docs/system-design/SM_E_14.tla`. Source : D-075, D-261, D-278, D-287.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-14.
- Flows : FL-18, FL-23, FL-24, FL-25, FL-26, FL-27, FL-28, FL-29, FL-30.
- Décisions qui la citent : D-009, D-019, D-074, D-096, D-105, D-117, D-130, D-140, D-147, D-150, D-163, D-230, D-243, D-259, D-353, D-367.
