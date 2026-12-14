# F-083 Débloquer le jeu complet – spec

Commencée à l'étape 7 : elle ne tient encore que les règles (BR) qu'un modèle TLA+ de `docs/system-design/` vérifie déjà. Les autres règles et les critères d'acceptation (AC), avec leurs preuves, s'écrivent à l'étape 10, dans la boucle de cette feature.

## Règles

- BR-083-1 : Appli ouverte sur une page du jeu, P-36 la couvre, sans croix, si et seulement si l'état est Essai fini ; P-27 n'est jamais couverte, et P-36 n'est jamais ouverte une fois le jeu débloqué. Une fenêtre du système ouverte quand le temps gratuit finit reste ouverte, et P-36 couvre la page à sa fermeture. Vérifiée par `BR_083_1` dans `docs/system-design/SM_E_19.tla`. Source : D-259, D-261, D-279, D-299.
- BR-083-2 : Le temps gratuit compte minute par minute, seulement appli au premier plan avec un profil, P-36 et fenêtres du système comprises : jamais sur P-27, en arrière-plan, appli fermée ou jeu débloqué ; jamais plus de 30 min. Vérifiée par `BR_083_2` dans `docs/system-design/SM_E_19.tla`. Source : D-075, D-253, D-261, D-279, D-287.
- BR-083-3 : Le temps gratuit passé ne revient jamais en arrière, sauf à 0 par une réinstallation sur Android. Vérifiée par `BR_083_3` dans `docs/system-design/SM_E_19.tla`. Source : D-253.
- BR-083-4 : Le jeu n'est débloqué que si le store a l'achat : un paiement en attente ne le débloque jamais. Il ne se reverrouille que si le store dit l'achat parti, par un remboursement, ou à une réinstallation, jusqu'à la réponse du store. Concerne aussi F-084. Vérifiée par `BR_083_4` dans `docs/system-design/SM_E_19.tla`. Source : D-280, D-353.

## Liens

D'après le registre et la Conception système ; la spec de l'étape 10 dira ce que chacun change pour la feature.

- Entités : E-19.
- Flows : FL-18, FL-19, FL-20, FL-21, FL-24, FL-25, FL-26, FL-27, FL-28, FL-29, FL-30.
- Décisions qui la citent : D-260, D-278, D-333, D-334, D-339, D-361.
