<!-- Source: https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg, tab "Tab 1", rev 481, exported 2026-12-07 -->
# Conception système – Fake scrolling

Nov 24, 2026 · @Jp

À refaire pour le jeu hors ligne (D-220). La conception d'avant décrivait un réseau social en ligne, avec un serveur : ses flows, son modèle de données, ses flux de données, ses exigences, ses modèles TLA+ et ses contrats de pages sont retirés par D-220. Sa dernière version est la révision 474 de ce document, du 2 décembre 2026.

## FL-18 Premier lancement

Le Nouveau joueur (R-01) ouvre l'appli sans profil sur le téléphone, crée son profil sur P-27 (F-070) et arrive sur le fil (P-03) en Joueur (R-02). Tout se passe sur le téléphone, sans réseau (D-220, D-225). Mobile seulement. Décisions : D-063, D-075, D-114, D-135, D-145, D-161, D-200, D-221, D-223, D-224, D-225, D-226, D-227, D-230, D-233, D-235, D-236, D-239, D-243, D-248, D-249, D-250, D-251, D-252.

### Entrées

- Ouverture de l'appli sans profil (E-01) sur le téléphone → P-27 : premier lancement, ou réinstallation sans la sauvegarde du téléphone (D-227).
- « Effacer mes données » (F-063) sur P-21 → P-27, pour une nouvelle partie (D-226).
- Avec un profil sur le téléphone, y compris rendu par sa sauvegarde sur un nouveau téléphone (D-227), l'appli s'ouvre sur P-03 sans passer par ce flow.
- L'appli prend la langue du téléphone, sans écran pour la choisir (D-233).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture : profil présent ? | — | — | E-01 | — |
| 2. Choix du pseudo et de l'identifiant | P-27 | F-070 | — | — |
| 3. « Commencer » | P-27 | F-070 | — | E-01 (pseudo en charabia, D-249 ; identifiant, D-236 ; nombres de posts, d'amis et de likes à 0), E-14 (arrêté, aucun cycle écoulé, D-114, D-243), E-07 (« Favoris », seule collection, D-161) |
| 4. Arrivée sur le fil | P-03.a → P-03 | F-009 | E-03, E-04 et E-01 des comptes fictifs (D-248) | — |

Suite simple : ouverture sans profil → P-27 → F-070 → P-03.a → P-03. Le joueur passe de R-01 à R-02 au toucher de « Commencer ». Il n'a aucun ami ; le fil montre déjà des posts de comptes fictifs (D-248). P-27 n'est pas grisée (elle n'est pas dans les pages de F-024). À partir de P-03, le grisage (F-024) s'applique, et le minuteur (E-14) compte le temps passé appli ouverte et au premier plan (D-075, D-230). Les entités suivent les `operations` des features : F-070 lit et écrit ; F-009 lit.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| Ouverture | Un profil (E-01) est sur le téléphone | P-03, hors de ce flow |
| Ouverture | Aucun profil | P-27, sans flèche retour (D-225) |
| P-27 | Pseudo vide, ou identifiant de moins de 3 caractères | « Commencer » reste gris ; on reste sur P-27 (D-235) |
| P-27 | Caractère interdit dans l'identifiant | Il ne s'écrit pas ; une majuscule devient minuscule (D-145, D-236) |
| P-27 | Identifiant déjà porté par un compte fictif | Impossible : l'appli n'invente jamais de compte fictif avec l'identifiant du joueur ; pas de message « déjà pris » (D-236) |
| P-27 | Geste ou bouton retour d'Android | L'appli se ferme sans créer de profil ; P-27 revient à la prochaine ouverture (D-250) |
| P-27 | Appli quittée avant « Commencer » | En arrière-plan, les saisies restent ; appli fermée, rien n'est gardé et P-27 revient vide (D-135, D-252) |
| « Commencer » | Création du profil | Tout de suite sur le téléphone, sans attente ni échec : P-27 n'a ni état d'envoi ni état d'erreur (D-235, D-239) |
| P-03.a | Le fil ne charge pas : dessiner l'art peut échouer (D-224, D-239) | P-03.b : « Réessayer » (F-009) |

Fin du flow : P-03, en R-02, avec un profil sur le téléphone, aucun ami, la collection « Favoris » vide et le minuteur à zéro.

### Manques du registre

- Aucune feature n'écrit les comptes fictifs et les posts que le fil montre dès l'arrivée (D-248) : F-009 ne fait que lire. Leur invention par le téléphone est à décrire avec le flow « La vie des bots ».

Restent ouverts, dans les `questions_ouvertes` des features :

- F-009 : quels posts le fil montre après le premier lancement, et dans quel ordre (D-223), pour le flow « La vie des bots ».
