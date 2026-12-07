<!-- Source: https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg, tab "Tab 1", rev 489, exported 2026-12-07 -->
# Conception système – Fake scrolling

Nov 24, 2026 · @Jp

À refaire pour le jeu hors ligne (D-220). La conception d'avant décrivait un réseau social en ligne, avec un serveur : ses flows, son modèle de données, ses flux de données, ses exigences, ses modèles TLA+ et ses contrats de pages sont retirés par D-220. Sa dernière version est la révision 474 de ce document, du 2 décembre 2026.

## FL-18 Premier lancement

Le Nouveau joueur (R-01) ouvre l'appli sans profil sur le téléphone, crée son profil sur P-27 (F-070) et arrive sur le fil (P-03) en Joueur (R-02). Tout se passe sur le téléphone, sans réseau (D-220, D-225). Mobile seulement. Décisions : D-063, D-075, D-114, D-135, D-145, D-161, D-200, D-221, D-223, D-224, D-225, D-226, D-227, D-230, D-233, D-235, D-236, D-239, D-243, D-248, D-249, D-250, D-251, D-252, D-253, D-259, D-261.

### Entrées

- Ouverture de l'appli sans profil (E-01) sur le téléphone → P-27 : premier lancement, ou réinstallation sans la sauvegarde du téléphone (D-227).
- « Effacer mes données » (F-063) sur P-21 → P-27, pour une nouvelle partie (D-226) ; le temps gratuit déjà passé et le déblocage restent (E-19, D-253).
- Avec un profil sur le téléphone, y compris rendu par sa sauvegarde sur un nouveau téléphone (D-227), l'appli s'ouvre sur P-03 sans passer par ce flow.
- L'appli prend la langue du téléphone, sans écran pour la choisir (D-233).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture : profil présent ? | — | — | E-01 | — |
| 2. Choix du pseudo et de l'identifiant | P-27 | F-070 | — | — |
| 3. « Commencer » | P-27 | F-070 | — | E-01 (pseudo en charabia, D-249 ; identifiant, D-236 ; nombres de posts, d'amis et de likes à 0), E-14 (arrêté, aucun cycle écoulé, D-114, D-243), E-07 (« Favoris », seule collection, D-161) |
| 4. Arrivée sur le fil | P-03.a → P-03 | F-009, F-010, F-020 | E-03 (F-009) ; E-03 et E-04, l'image (F-010) ; E-03, E-01 et E-04, l'auteur (F-020) : ceux des comptes fictifs (D-248) | — |

Suite simple : ouverture sans profil → P-27 → F-070 → P-03.a → P-03. Le joueur passe de R-01 à R-02 au toucher de « Commencer ». Il n'a aucun ami ; le fil montre déjà des posts de comptes fictifs (D-248). P-27 n'est pas grisée (elle n'est pas dans les pages de F-024). À partir de P-03, le grisage (F-024) s'applique, et le minuteur (E-14) compte le temps passé appli ouverte et au premier plan (D-075, D-230). Le temps gratuit (E-19) se compte de même à partir de P-03, jamais sur P-27, que P-36 ne couvre jamais (D-253, D-261). Les entités suivent les `operations` des features : F-070 lit et écrit ; F-009, F-010 et F-020 lisent.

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
| P-27 | Le temps gratuit (E-19) est déjà passé en partie ou en entier : après « Effacer mes données », ou une réinstallation sur iPhone (D-253) | P-27 n'est jamais couverte par P-36, et le temps passé sur elle ne compte pas : le joueur crée son profil comme les autres (D-261) |
| « Commencer » | Les 30 min gratuites sont déjà passées et le jeu n'est pas débloqué (E-19) | P-36 couvre P-03 aussitôt, sans flèche retour ni croix, avec « Tes 30 minutes gratuites sont passées. » (F-083, D-259, D-261) ; la suite est celle du flow « Fin du temps gratuit ». S'il reste du temps gratuit, il reprend à P-03 |

Fin du flow : P-03, en R-02, avec un profil sur le téléphone, aucun ami, la collection « Favoris » vide et le minuteur à zéro.

### Manques du registre

- Aucune feature n'écrit les comptes fictifs et les posts que le fil montre dès l'arrivée (D-248) : F-009 ne fait que lire. Leur invention par le téléphone est à décrire avec le flow « La vie des bots ».

Restent ouverts, dans les `questions_ouvertes` des features :

- F-009 : quels posts le fil montre après le premier lancement, et dans quel ordre (D-223), pour le flow « La vie des bots ».

## FL-19 Un bot accepte une invitation

Le Joueur (R-02) cherche un compte fictif sur P-11 et lui envoie une demande d'ami (F-034). Le bot l'accepte après un délai tiré au hasard, même appli fermée, et devient son ami : une notification sur P-04 (F-022) et une conversation vide en haut de P-08 (F-037). Tout se passe sur le téléphone, sans réseau (D-220). Mobile seulement. Décisions : D-035, D-071, D-073, D-106, D-190, D-191, D-221, D-224, D-226, D-233, D-236, D-238, D-253, D-255, D-256, D-257, D-258, D-259, D-263, D-264, D-265, D-266.

### Entrées

- Le bouton + de P-08 (F-034), ou « Ajouter un ami » de l'état vide P-08.a (D-035) → P-11.
- Une fois la demande envoyée, la suite ne demande pas d'être sur P-11 : le délai court sur toute page, appli en arrière-plan ou fermée (D-255).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture de « Ajouter un ami » | P-08 ou P-08.a → P-11 | F-034 | — | — |
| 2. Saisie du début d'un @ | P-11 → P-11.a → P-11 | F-043 | E-09 (statut de chaque compte trouvé) ; E-01 et E-04 (pseudo et photo en art généré des comptes fictifs, les mêmes pour les mêmes lettres, D-221, D-258) | — |
| 3. « Ajouter » | P-11 | F-034 | E-09 | E-09 (statut « demandé », avec le moment de la demande et le délai tiré entre 5 s et 5 min, D-264) ; le bouton devient « Demandé » |
| 4. Délai écoulé : le bot accepte | Aucune : la page en cours, ou appli en arrière-plan ou fermée | F-034 | E-09 | E-09 (statut « ami ») ; E-10 (conversation vide, datée de l'acceptation, D-071, D-255) ; E-08 (notification « invitation acceptée », non vue, datée de l'acceptation, D-238) |
| 5. Le joueur le voit | P-03 (pastille de la cloche), P-04, P-08, P-11 | F-022, F-037, F-043 | E-08 (F-022) ; E-10 (F-037) ; E-09 (F-043) | E-08 (vue, à l'ouverture de P-04, D-106) |

Suite simple : P-08 → F-034 → P-11 → F-043 → « Ajouter » (F-034) → « Demandé » → délai (D-264) → le bot accepte → pastille de la cloche (P-03), ligne « … a accepté ton invitation » (P-04, F-022), « Nouvel ami » en haut de P-08 (F-037, D-263), « Ami » sur P-11 (F-043). Un tap sur la conversation l'ouvre en P-09.b « Aucun message » (D-071). Les entités suivent les `operations` des features : F-034 lit, écrit et supprime ; F-043 lit ; F-022 et F-037 lisent et écrivent.

Le travail de fond de ce flow est l'acceptation par le bot. Pour chaque demande en attente, le téléphone garde le moment où le bot accepte : celui de la demande plus le délai. Appli ouverte, il accepte à ce moment-là, et tout change aussitôt (D-265). Appli en arrière-plan ou fermée, rien ne tourne : au retour au premier plan ou à la prochaine ouverture, le téléphone accepte d'un coup toutes les demandes dont le moment est passé, chacune datée de son propre moment (D-255). Aucune notification du système (D-255).

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-11 | Champ vide | Aucun résultat (F-043) |
| P-11 | La saisie ne peut pas être un identifiant : un caractère qu'un @ n'a jamais, ou plus de 20 caractères (D-236) | « Aucun compte trouvé. » (D-266) ; on reste sur P-11 |
| P-11 | La saisie est le début du @ du joueur | Son compte n'est jamais dans les résultats ; les autres comptes s'affichent (D-236, D-266) |
| P-11.a | Dessiner l'art des comptes trouvés prend du temps (D-224) | Anneau, puis les résultats (F-043) |
| P-11.b | Dessiner l'art échoue (D-224) | « La recherche n’a pas abouti. » avec « Réessayer » (F-043) |
| P-11 | Compte « Demandé » : un tap sur le bouton | La demande est oubliée : le bot ne l'accepte jamais, le bouton redevient « Ajouter » (F-034.a, D-191, D-256) ; un nouvel « Ajouter » revient à l'étape 3, avec un nouveau délai (D-264) |
| P-11 | Compte « Ami » | Bouton gris et désactivé : rien à faire (F-043, D-258) |
| P-11 | Compte « Bloqué » | Bouton gris et désactivé, sans « ⋯ » : pas de demande possible (F-043, D-190) |
| P-11 | Le compte a déjà envoyé une invitation au joueur (E-09 « en attente ») | « Ajouter » l'accepte tout de suite, sans délai : « Ami », conversation vide créée, notification « invitation » supprimée, et pas de notification « invitation acceptée » (D-073) |
| P-11, « ⋯ » puis P-31 | Le joueur bloque un compte « Demandé » (F-078) | La demande est effacée (D-190) : le bot ne l'accepte jamais |
| Délai écoulé | Appli ouverte | Tout change aussitôt : « Ami » sur P-11, pastille de la cloche, ligne en haut de « Activité » si P-04 est ouvert, conversation en haut de P-08 (D-265) |
| Délai écoulé | Appli en arrière-plan ou fermée | Au retour, la notification et la conversation sont là, datées de l'acceptation (D-255) |
| Délai écoulé | Plusieurs bots acceptent pendant que l'appli est fermée | Une notification et une conversation par bot, chacune à son heure ; la plus récente en haut de P-08 (D-257) |
| Délai écoulé | P-36 couvre l'appli, le temps gratuit fini (F-083) | Le délai court quand même (D-255) ; rien n'est perdu, et l'ami est là au déblocage (D-253, D-259) |
| P-21 | « Effacer mes données » (F-063) avec des demandes en attente | Elles sont effacées avec le reste : aucun bot ne les accepte (D-226) |
| P-08 | La conversation du nouvel ami n'a encore aucun message | Ligne « Nouvel ami · 14:32 », l'heure de l'acceptation, sans gras ni point bleu (D-257, D-263) ; un tap ouvre P-09.b (D-071) |
| P-04 | Tap sur la ligne « … a accepté ton invitation » | Rien (D-238) |

Fin du flow : le bot est l'ami du joueur (E-09 « ami ») : « Ami » sur P-11, une notification sur P-04, une conversation vide en haut de P-08. Ce que le bot fait ensuite (premier message, réponses, stories que voient ses amis) est le flow « La vie des bots ».

### Manques du registre

- Aucune feature ne porte l'acceptation par le bot (étape 4) : F-034 la décrit. C'est un travail de fond, sans page, dont la forme (rattrapage au retour au premier plan) revient à la conception système.
- E-09 n'a pas de champ pour le moment où le bot accepte (la demande plus son délai, D-264) : à ajouter avec le diagramme d'états de E-09 (étape 6).
- Le nombre d'amis du profil (E-01) grandit d'un à l'acceptation, mais F-034 ne liste pas E-01 : compté à partir de E-09 ou gardé dans E-01, à voir avec le diagramme d'états de E-09 (étape 6).
- La ligne « Nouvel ami » de P-08 n'est pas dessinée (D-263) : F-037 porte `design_a_mettre_a_jour`.
