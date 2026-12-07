# Design and docs: newest vs current

Compared on 2026-12-07. Le jeu devient gratuit au téléchargement, avec 30 min de jeu gratuit puis un seul achat à 2,99 € pour tout débloquer (D-253). Le design ne change pas encore : P-36 et la ligne de P-20 sont à dessiner.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 913 -> 918)
- **D-253** « Gratuit au téléchargement, un achat pour tout débloquer » : remplace D-229 (appli payante) ; 30 min de jeu gratuit, comptées appli ouverte et au premier plan (D-075) ; ensuite P-36 couvre l'appli, rien n'est perdu ; achat unique à 2,99 € sur l'App Store et Google Play ; aucun temps restant affiché ; « Effacer mes données » ne rend pas de temps gratuit ; l'achat et sa restauration sont la seule exception à « pas de réseau » (D-220). Règle Q-03.
- **P-36** « Débloquer le jeu », avec ses états **P-36.a** Achat en cours, **P-36.b** Achat échoué, **P-36.c** Paiement en attente, **P-36.d** Aucun achat à restaurer.
- **F-083** « Débloquer le jeu complet » et **F-084** « Restaurer l'achat », tous deux `design_a_mettre_a_jour: true`. F-083 a trois questions ouvertes : les textes de P-36, son grisage (recommandation : non), le partage familial de l'App Store (recommandation : oui).
- **E-19** « Déblocage du jeu » : temps gratuit passé et déblocage, gardés à part des données du jeu.
- **P-20** Panneau Options gagne F-083 (ligne « Débloquer le jeu complet »).

## Unchanged

Design `fake-scrolling-app` (44 files), Conception système, inventaire des écrans.
