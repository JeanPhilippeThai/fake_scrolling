<!-- Source: https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg, tab "Tab 1", rev 785, exported 2026-12-15 -->
# Conception système – Fake scrolling

Nov 24, 2026 · @Jp

À refaire pour le jeu hors ligne (D-220). La conception d'avant décrivait un réseau social en ligne, avec un serveur : ses flows, son modèle de données, ses flux de données, ses exigences, ses modèles TLA+ et ses contrats de pages sont retirés par D-220. Sa dernière version est la révision 474 de ce document, du 2 décembre 2026. Les exigences non fonctionnelles (NFR-X) et les règles (BR-X) de toute l'appli sont dans la page transverse du dépôt, docs/cross-cutting.md (étape 7).

## FL-18 Premier lancement

Le Nouveau joueur (R-01) ouvre l'appli sans profil sur le téléphone, crée son profil sur P-27 (F-070) et arrive sur le fil (P-03) en Joueur (R-02). Tout se passe sur le téléphone, sans réseau (D-220, D-225). Mobile seulement. Décisions : D-063, D-075, D-114, D-135, D-145, D-161, D-200, D-221, D-223, D-224, D-225, D-226, D-227, D-230, D-233, D-235, D-236, D-239, D-243, D-248, D-249, D-250, D-251, D-252, D-253, D-259, D-261, D-269, D-276, D-351, D-353, D-367.

### Entrées

- Ouverture de l'appli sans profil (E-01) sur le téléphone → P-27 : premier lancement, ou réinstallation sans la sauvegarde du téléphone (D-227).
- « Effacer mes données » (F-063) sur P-21 → P-27, pour une nouvelle partie (D-226) ; le temps gratuit déjà passé et le déblocage restent (E-19, D-253).
- Avec un profil sur le téléphone, y compris rendu par sa sauvegarde sur un nouveau téléphone (D-227), l'appli s'ouvre sur P-03 sans passer par ce flow.
- L'appli prend la langue du téléphone, sans écran pour la choisir (D-233).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture : profil présent ? | — | F-083, pour E-19 | E-01, E-19 | E-19, s'il n'est pas sur le téléphone : Essai, aucun temps gratuit passé (première ouverture, ou réinstallation sur Android, D-253, SM-E-19) |
| 2. Choix du pseudo et de l'identifiant | P-27 | F-070 | — | — |
| 3. « Commencer » | P-27 | F-070 | — | E-01 (pseudo en charabia, D-249 ; identifiant, D-236 ; photo de profil en art généré, D-314 ; ses nombres de posts, d'amis et de likes ne sont pas gardés : ils se comptent, 0 au départ, D-353), E-04 (graine tirée au hasard et algorithme de cette photo, D-314 ; rattachée au profil, SM-E-04), E-14 (aucun cycle écoulé, D-114, D-243 ; à l'arrêt, un état de SM-E-14 et non un champ, D-353), E-07 (« Favoris », seule collection, D-161) |
| 4. Arrivée sur le fil | P-03.a → P-03 | F-009, F-010, F-020 | E-03 et E-09, aucun compte encore bloqué (F-009, D-276, D-367) ; E-03 et E-04, l'image (F-010) ; E-03, le @ de l'auteur, puis E-01 et E-04, son pseudo et sa photo du moment (F-020, D-353) : ceux des comptes fictifs (D-248), dont les posts sont inventés et pas gardés (D-269, D-351, SM-E-03) | — |

Suite simple : ouverture sans profil → P-27 → F-070 → P-03.a → P-03. Le joueur passe de R-01 à R-02 au toucher de « Commencer ». Il n'a aucun ami ; le fil montre déjà des posts de comptes fictifs (D-248). P-27 n'est pas grisée (elle n'est pas dans les pages de F-024). À partir de P-03, le grisage (F-024) s'applique, et le minuteur (E-14) compte le temps passé appli ouverte et au premier plan (D-075, D-230). Le temps gratuit (E-19) se compte de même à partir de P-03, jamais sur P-27, que P-36 ne couvre jamais (D-253, D-261). Les entités suivent les `operations` des features : F-070 et F-083 lisent et écrivent ; F-009, F-010 et F-020 lisent.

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
| « Commencer » | Les 30 min gratuites sont déjà passées et le jeu n'est pas débloqué (E-19) | P-36 couvre P-03 aussitôt, sans flèche retour ni croix, avec « Tes 30 minutes gratuites sont passées. » (F-083, D-259, D-261) ; la suite est le flow FL-21 « Fin du temps gratuit ». S'il reste du temps gratuit, il reprend à P-03 |

Fin du flow : P-03, en R-02, avec un profil sur le téléphone, aucun ami, la collection « Favoris » vide et le minuteur à zéro.

### Manques du registre

- Aucune feature n'écrivait les posts de comptes fictifs que le fil montre dès l'arrivée (D-248) : réglé par D-275, avec FL-20 « La vie des bots ».
- Réglé à l'étape 6 : le profil (E-01) ne garde pas ses nombres de posts, d'amis et de likes, qui se comptent à partir de E-03, E-09 et E-06 ; « arrêté » est un état du minuteur, pas un champ de E-14 ; un post renvoie au @ de son auteur, sans copier son pseudo ni sa photo (D-353, SM-E-14). Les posts que le fil montre à l'arrivée sont inventés, et gardés seulement si le joueur y touche (D-351, SM-E-03). Le temps gratuit (E-19) naît à la première ouverture, à l'état Essai (SM-E-19).

Restent ouverts, dans les `questions_ouvertes` des features :

- Réglé : quels posts le fil montre, et dans quel ordre (F-009, D-269, FL-20).

## FL-19 Un bot accepte une invitation

Le Joueur (R-02) cherche un compte fictif sur P-11 et lui envoie une demande d'ami (F-034). Le bot l'accepte après un délai tiré au hasard, même appli fermée, et devient son ami : une notification sur P-04 (F-022) et une conversation vide en haut de P-08 (F-037). Tout se passe sur le téléphone, sans réseau (D-220). Mobile seulement. Décisions : D-035, D-071, D-073, D-106, D-190, D-191, D-221, D-224, D-226, D-233, D-236, D-238, D-253, D-255, D-256, D-257, D-258, D-259, D-263, D-264, D-265, D-266, D-321, D-328, D-330, D-337, D-340, D-352.

### Entrées

- Le bouton + de P-08 (F-034), ou « Ajouter un ami » de l'état vide P-08.a (D-035) → P-11.
- Une fois la demande envoyée, la suite ne demande pas d'être sur P-11 : le délai court sur toute page, appli en arrière-plan ou fermée (D-255).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture de « Ajouter un ami » | P-08 ou P-08.a → P-11 | F-034 | — | — |
| 2. Saisie du début d'un @ | P-11 → P-11.a → P-11 | F-043 | E-09 (statut de chaque compte trouvé) ; E-01 et E-04 (pseudo et photo en art généré des comptes fictifs, les mêmes pour les mêmes lettres, D-221, D-258) | — |
| 3. « Ajouter » | P-11 | F-034 | E-09 | E-09 (statut « demandé ») ; E-20 (geste « accepter » du bot, à son moment : celui de la demande plus un délai tiré entre 5 s et 5 min, D-264, D-352) ; le geste « inviter » prévu de ce compte, s'il y en a un, annulé (D-355) ; le bouton devient « Demandé » |
| 4. Délai écoulé : le bot accepte | Aucune : la page en cours, ou appli en arrière-plan ou fermée | F-034 | E-20 (le geste « accepter » dont le moment est passé) ; E-09 | E-09 (statut « ami ») ; E-10 (conversation vide, datée de l'acceptation, D-071, D-255) ; E-08 (notification « invitation acceptée », non vue, datée de l'acceptation, D-238) ; E-20 (le geste « accepter » joué est effacé ; un geste « écrire le premier », environ 1 fois sur 2 dans les 10 min, D-273, D-352) |
| 5. Le joueur le voit | P-03 (pastille de la cloche), P-04, P-08, P-11, P-07 (rangée « Envoyer à ») | F-022, F-037, F-043, F-019.a | E-08 (F-022) ; E-10 (F-037) ; E-09 (F-043) ; E-09 et E-10 (F-019.a : le nouvel ami en tête, sa conversation étant la plus récente, D-321) | E-08 (vue, à l'ouverture de P-04, D-106) |

Suite simple : P-08 → F-034 → P-11 → F-043 → « Ajouter » (F-034) → « Demandé » → délai (D-264) → le bot accepte → pastille de la cloche (P-03), ligne « … a accepté ton invitation » (P-04, F-022), « Nouvel ami » en haut de P-08 (F-037, D-263), « Ami » sur P-11 (F-043). Un tap sur la conversation l'ouvre en P-09.b « Aucun message » (D-071). Le nouvel ami entre aussi dans la rangée « Envoyer à » du panneau Partager (P-07, F-019.a), en tête, car sa conversation est la plus récente (D-321) ; si c'est le premier ami, la rangée apparaît : le panneau n'est plus P-07.b. Les entités suivent les `operations` des features : F-034 lit, écrit et supprime ; F-043 lit ; F-022 et F-037 lisent et écrivent.

Le travail de fond de ce flow est l'acceptation par le bot. Pour chaque demande en attente, le téléphone garde un geste « accepter » du bot dans E-20, à son moment : celui de la demande plus le délai (D-264, D-352). Appli ouverte, il accepte à ce moment-là, et tout change aussitôt (D-265). Appli en arrière-plan ou fermée, rien ne tourne : au retour au premier plan ou à la prochaine ouverture, le téléphone joue d'un coup tous les gestes « accepter » dont le moment est passé, chacun daté de son propre moment (D-255). Un geste joué est effacé de E-20 (D-352). Aucune notification du système (D-255).

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-11 | Champ vide | Aucun résultat (F-043) |
| P-11 | La saisie ne peut pas être un identifiant : un caractère qu'un @ n'a jamais, ou plus de 20 caractères (D-236) | « Aucun compte trouvé. » (D-266) ; on reste sur P-11 |
| P-11 | La saisie est le début du @ du joueur | Son compte n'est jamais dans les résultats ; les autres comptes s'affichent (D-236, D-266) |
| P-11.a | Dessiner l'art des comptes trouvés prend du temps (D-224) | Anneau, puis les résultats (F-043) |
| P-11.b | Dessiner l'art échoue (D-224) | « La recherche n’a pas abouti. » avec « Réessayer » (F-043) |
| P-11 | Compte « Demandé » : un tap sur le bouton | La demande est oubliée, et son geste « accepter » effacé de E-20 : le bot ne l'accepte jamais, le bouton redevient « Ajouter » (F-034.a, D-191, D-256, D-352) ; un nouvel « Ajouter » revient à l'étape 3, avec un nouveau délai (D-264) |
| P-11 | Compte « Ami » | Bouton gris et désactivé : rien à faire (F-043, D-258) |
| P-11 | Compte « Bloqué » | Bouton gris et désactivé, sans « ⋯ » : pas de demande possible (F-043, D-190). Débloqué sur P-32 (F-079), il retrouve « Ajouter », comme tout compte inconnu (D-340, FL-28) |
| P-11 | Le compte a déjà envoyé une invitation au joueur (E-09 « en attente ») | « Ajouter » l'accepte tout de suite, sans délai ni geste « accepter » dans E-20 : « Ami », conversation vide créée, notification « invitation » supprimée, et pas de notification « invitation acceptée » (D-073) |
| P-11, « ⋯ » puis P-31 | Le joueur bloque un compte « Demandé » (F-078) | La demande et son geste « accepter » sont effacés (D-190, D-352) : le bot ne l'accepte jamais |
| Délai écoulé | Appli ouverte | Tout change aussitôt : « Ami » sur P-11, pastille de la cloche, ligne en haut de « Activité » si P-04 est ouvert, conversation en haut de P-08 (D-265) |
| Délai écoulé | Appli en arrière-plan ou fermée | Au retour, la notification et la conversation sont là, datées de l'acceptation (D-255) |
| Délai écoulé | Plusieurs bots acceptent pendant que l'appli est fermée | Une notification et une conversation par bot, chacune à son heure ; la plus récente en haut de P-08 (D-257) |
| Délai écoulé | Le panneau Partager (P-07, P-07.b ou P-07.c) est ouvert | La rangée « Envoyer à » ne change pas : le nouvel ami y entre, en tête, à la prochaine ouverture du panneau ; si c'est le premier ami, P-07.b reste sans rangée jusque-là (D-321, D-328) |
| Délai écoulé | P-36 couvre l'appli, le temps gratuit fini (F-083) | Le délai court quand même (D-255) ; rien n'est perdu, et l'ami est là au déblocage (D-253, D-259) |
| P-21 | « Effacer mes données » (F-063) avec des demandes en attente | Elles sont effacées avec le reste, et leurs gestes « accepter » (E-20) aussi : aucun bot ne les accepte (D-226, D-352) |
| P-08 | La conversation du nouvel ami n'a encore aucun message | Ligne « Nouvel ami · 1 min », le temps écoulé depuis l'acceptation (D-267), sans gras ni point bleu (D-257, D-263) ; un tap ouvre P-09.b (D-071) |
| P-04 | Tap sur la ligne « … a accepté ton invitation » | Rien (D-238) |

Fin du flow : le bot est l'ami du joueur (E-09 « ami ») : « Ami » sur P-11, une notification sur P-04, une conversation vide en haut de P-08, et le nouvel ami en tête de la rangée « Envoyer à » de P-07 à la prochaine ouverture du panneau (D-321, D-328). Ce que le bot fait ensuite (premier message, réponses, stories que voient ses amis) est le flow FL-20 « La vie des bots ».

### Manques du registre

- Aucune feature ne porte l'acceptation par le bot (étape 4) : F-034 la décrit. C'est un travail de fond, sans page, dont la forme (rattrapage au retour au premier plan) revient à la conception système.
- Réglé à l'étape 6 : le moment où le bot accepte est un geste attendu de E-20 (D-352, SM-E-09, SM-E-20), que l'étape 3 écrit et que l'étape 4 joue puis efface.
- Réglé à l'étape 6 : le nombre d'amis du profil (E-01) se compte à partir des relations « ami » de E-09 (D-159, D-353) ; F-034 n'écrit pas E-01.
- La ligne « Nouvel ami » de P-08 est dessinée (D-263, D-268).

## FL-20 La vie des bots

Les comptes fictifs font vivre le réseau du Joueur (R-02) sans qu'il demande rien : le fil se remplit, les amis répondent, likent, commentent, invitent, écrivent et publient des posts et des stories. Tout se passe sur le téléphone, sans réseau (D-220), à l'heure réelle, même appli fermée (D-272). Mobile seulement. Décisions : D-061, D-071, D-073, D-078, D-079, D-080, D-085, D-088, D-106, D-146, D-186, D-190, D-221, D-222, D-223, D-224, D-226, D-234, D-238, D-247, D-248, D-253, D-255, D-258, D-265, D-269, D-270, D-271, D-272, D-273, D-274, D-275, D-276, D-277, D-291, D-292, D-293, D-316, D-321, D-325, D-328, D-329, D-330, D-337, D-340, D-346, D-352, D-367.

### Entrées

- L'arrivée sur le fil après « Commencer » (FL-18) : le fil montre déjà des posts de comptes fictifs (D-248).
- Un geste du joueur qui appelle une réaction : un message, une photo ou un post envoyé à un ami (F-041, F-042, F-019.a), un post ou une story publié (F-051), qui existe dès le toucher de « Partager », même avant que son art soit prêt (D-291), un commentaire sur le post d'un compte fictif (F-030).
- Le temps qui passe, appli ouverte, en arrière-plan ou fermée (D-272) : invitations, premiers messages, posts, stories et identifications des bots (D-273).
- Un bot qui accepte une invitation du joueur devient un ami comme les autres : FL-19.

### Séquence

Chaque geste d'un bot passe par la feature du joueur qui fait le même geste, jouée par le téléphone (D-275).

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Le fil se remplit | P-03, P-03.a | F-009 ; F-051 (au nom des comptes fictifs) | E-03 et E-09, les comptes bloqués cachés (F-009, D-276, D-367) | E-03, E-04 (F-051 : les 8 posts suivants, plus anciens, de comptes fictifs, D-269) |
| 1 bis. Le téléphone note les gestes à venir | Aucune : la page en cours, ou appli en arrière-plan ou fermée | F-041, F-042, F-019.a, F-030, F-051 (un geste du joueur qui appelle une réaction) ; F-028, F-034 (une nouvelle amitié) ; le temps (D-273) | E-03, E-12 (l'audience du post ou de la story, qui dit quels amis peuvent réagir, D-080, D-088 ; F-051) | E-20 : chaque geste attendu, avec sa cible et son moment tiré au hasard : réponse (D-270), réactions (D-271), premier message, invitation, post, story, identification (D-273) ; D-352 |
| 2. Un ami répond | P-09, ou aucune | F-041 (le bot), F-038 | E-20 (la réponse prévue, F-041 ; « en train d'écrire » avant elle, F-038, D-270, D-367) ; E-11, E-10 (F-038) | E-11 (réponse en charabia, environ 3 fois sur 4, de 5 s à 2 min après, D-222, D-270) ; E-10 (dernier message, heure, non lu si P-09 n'est pas ouverte, D-085) ; E-20 (le geste joué, effacé, D-352) |
| 3. Réactions à un post du joueur | Aucune ; P-03 (pastille), P-04 | F-016 et F-030 (les bots), F-022 | E-20 (les gestes venus, F-016, F-030) ; E-03 (son audience, D-088 ; F-016) | E-06, E-05, E-03 (compteurs), E-08 (« like », « commentaire », non vue) : de 5 à 20 likes et de 0 à 3 commentaires, surtout la première heure (D-271) ; E-20 (chaque geste joué, effacé, D-352) |
| 4. Réactions à une story du joueur | Aucune ; P-08, P-09 | F-036, F-041 (le bot) | E-20 (les gestes venus, F-036, F-041) ; E-12, E-09 (F-036, D-080) | E-12 (« vue par ») ; E-11 et E-10 (un court message, environ 1 ami sur 5, D-271) ; E-20 (chaque geste joué, effacé, D-352) |
| 5. Like d'un commentaire du joueur | P-05 | F-016 (le bot) | E-20 (le geste venu, F-016) ; E-05 (F-016) | E-06, E-05 (nombre de likes), environ 1 fois sur 3, sans notification (D-271) ; E-20 (le geste joué, effacé, D-352) |
| 6. Invitation d'un compte fictif | P-03 (pastille), P-04 | F-034 (le bot), F-022 | E-20 (le geste « inviter » venu, F-034) ; E-09 (F-034 : au plus 3 en attente) | E-09 (« en attente »), E-08 (« invitation », non vue), une ou deux fois par jour (D-273) ; E-20 (le geste joué, effacé ; annulé si 3 invitations attendent déjà, D-352, ou si le compte n'est plus inconnu, D-355) |
| 7. Un ami écrit le premier | P-08, P-09 | F-041 (le bot), F-037, F-038 | E-20 (le geste « écrire le premier » venu, F-041, F-019 ; « en train d'écrire » avant lui si P-09 est ouverte, F-038, D-270, D-367) ; E-10 (F-037) ; E-11 (F-038) | E-11, E-10 (non lu) : un nouvel ami 1 fois sur 2 dans les 10 min, puis un ami environ une fois par jour (D-273) ; environ 1 fois sur 4, un post au lieu d'un message (F-019.a, D-346) ; E-20 (le geste joué, effacé, D-352) |
| 8. Un ami publie un post ou une story | P-03, P-08, P-09 | F-051 (le bot), F-009, F-036 | E-20 (le geste « publier » venu, F-051) ; E-03 et E-09 (F-009, D-276) ; E-12, E-09 (F-036) | E-03, E-04, E-12 (F-051 : environ un post et une story par jour et par ami, D-273) ; E-20 (le geste joué, effacé, D-352) |
| 9. Un ami identifie le joueur | P-03 (pastille), P-04 | F-048 et F-051 (le bot), F-022 | E-20 (le geste « publier » venu, F-051) ; E-09 (F-048) | E-03 (personnes identifiées, F-048) ; E-08 (« identification », F-051, D-061 : seulement quand un bot identifie le joueur, D-293) : environ une fois par semaine (D-273) ; E-20 (le geste joué, effacé, D-352) |
| 10. Le joueur voit tout cela | P-03, P-04, P-05, P-07, P-08, P-09, P-10, P-39 | F-009, F-009.b, F-019.a, F-022, F-036, F-037, F-038 | E-03 et E-09 (F-009, les comptes bloqués cachés, D-276) ; E-03 et E-01 (F-009.b : ses posts, ceux de son @, avec les likes et les commentaires des bots, D-316, D-367) ; E-08 (F-022) ; E-12 (F-036) ; E-10 (F-037) ; E-11 et E-20 (F-038 ; E-20 pour « en train d'écrire », D-270) ; E-09 et E-10 (F-019.a : les amis rangés par derniers échanges, D-321) | E-08 (vues à l'ouverture de P-04, F-022, D-106) ; E-10 (lu à l'ouverture, F-037, D-085) ; E-12 (« vue par », F-036, D-078) |

Suite simple : « Commencer » (FL-18) → P-03 : F-009 montre des posts de comptes fictifs, et le téléphone invente les suivants (F-051) → P-11 : le joueur ajoute des amis (FL-19), ou accepte leurs invitations sur P-04 (F-028) → ses amis lui répondent (F-038), réagissent à ses posts et à ses stories (F-022), lui écrivent (F-037) et publient (F-009, F-036). Les entités suivent les `operations` des features : F-051, F-034, F-048 et F-036 lisent et écrivent ; F-016 lit, écrit et supprime ; F-030 et F-041 écrivent ; F-009 lit ; F-022, F-037 et F-038 lisent et écrivent.

Le travail de fond de ce flow est la vie des bots. Pour chaque geste attendu d'un bot, le téléphone note dans E-20 sa cible et le moment où il arrive, tiré au hasard (D-270, D-271, D-273, D-352). Appli ouverte, le geste arrive à ce moment et se voit aussitôt (D-265, D-272). Appli en arrière-plan ou fermée, rien ne tourne : au retour au premier plan ou à la prochaine ouverture, le téléphone joue d'un coup tous les gestes dont le moment est passé, chacun daté de son propre moment, comme l'acceptation de FL-19 (D-255). Un geste joué est effacé de E-20 ; un geste dont la cause n'est plus est annulé, jamais joué (D-352). Aucune notification du système (D-272). Les comptes fictifs ne sont écrits nulle part : ils se déduisent de leur @, les mêmes pour les mêmes lettres (D-258).

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-03 | Le joueur arrive près de la fin du fil | P-03.a « Chargement des posts suivants… », puis 8 posts de plus, plus anciens : le fil ne finit jamais (F-009, D-269) |
| P-03.b | Dessiner l'art des posts suivants échoue (D-224) | « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (F-009) |
| P-03 | Le joueur n'a encore aucun ami | Le fil montre des posts de comptes fictifs inconnus et les siens ; il n'est jamais vide (D-248) |
| P-09 | Le bot ne répond pas (environ 1 fois sur 4) | Rien ne s'affiche, ni « en train d'écrire » ni message (D-247, D-270) |
| P-09 | P-09 est ouverte quand le bot écrit | « En train d'écrire » quelques secondes, puis la bulle grise ; la conversation reste lue (D-085, D-270) |
| Hors de P-09 | Un message du bot arrive | La conversation passe en haut de P-08, en gras avec le point bleu (F-037, D-085) ; aucune notification dans P-04 |
| P-07, P-07.c | Un ami écrit au joueur pendant que le panneau Partager est ouvert | La rangée « Envoyer à » ne bouge pas ; l'ami y remonte en tête, comme sa conversation sur P-08, à la prochaine ouverture du panneau (D-321, D-328) |
| P-09 | Le joueur envoie plusieurs messages de suite | Le bot attend le dernier envoi et répond une seule fois, ou pas du tout : la réponse prévue pour un envoi est annulée et remplacée par celle du suivant (D-270, D-277, D-352) |
| Post du joueur | Audience « Amis » ou « Amis proches » sans ami qui puisse le voir | Aucune réaction (D-088, D-271). « Amis proches » ne se choisit pas avec une liste d'amis proches vide (D-292), mais la liste peut se vider après la publication : le post suit la liste du moment (D-146) |
| Post du joueur | Des amis y sont identifiés (F-048) | Ils réagissent comme les autres amis qui peuvent le voir, ni plus ni moins ; aucune notification n'est écrite pour eux : seul le joueur en a (D-271, D-293) |
| Post du joueur | Son art n'est pas encore prêt, ou son dessin a échoué (D-224) | Les réactions partent quand même du toucher de « Partager » : le post existe déjà (D-291). Le fil le dessine avec ses propres états (P-03.a, P-03.b) |
| P-39 | Des bots likent ou commentent le post du joueur ouvert depuis son Profil | Les compteurs et les commentaires changent aussitôt, comme dans le fil (D-272, D-316) |
| P-04 | Déjà 3 invitations en attente | Aucune nouvelle invitation tant que le joueur n'en a pas accepté ou refusé une : un geste « inviter » venu à ce moment est annulé (F-028, D-273, D-352) |
| P-04 | Le joueur accepte l'invitation d'un bot | « Ami » et conversation vide (F-028, D-071) ; le nouvel ami écrit le premier environ 1 fois sur 2 (D-273) |
| P-04 | Le joueur refuse l'invitation d'un bot | La ligne disparaît (F-028.a) |
| P-04 | Une invitation déjà acceptée ou refusée, ou une demande envoyée par le joueur | Pas de « Accepter » ni de « Refuser » : ces boutons ne sont que sur les invitations reçues qui attendent (F-028, D-330) |
| P-11 | Le joueur ajoute un compte qui l'a déjà invité | Ami tout de suite (D-073, FL-19) |
| P-04 | Tap sur une ligne ou sur la miniature d'un post | Rien (D-238, D-274) |
| P-31 | Le joueur retire un ami (F-077) | Plus de messages ni de stories de ce bot, et ses gestes d'ami attendus sont annulés (D-352) ; il ne voit plus que les posts « Tout le monde » du joueur et peut encore y réagir (D-186). Les posts de ce bot que le joueur a enregistrés restent dans leur collection : seul le blocage les cache (D-325). Rien n'est à prévoir du côté du bot (D-329) |
| P-31 | Le joueur bloque un compte (F-078) | Ce compte ne réagit plus, n'invite plus et n'écrit plus ; ses likes, commentaires, identifications et invitations sont effacés, ses gestes attendus annulés (D-190, D-352). Ses posts et ses stories n'apparaissent plus chez le joueur : ni dans le fil, ni dans la recherche de posts, ni dans la rangée de stories (D-276). Ceux qu'il avait enregistrés sont cachés de leur collection, de sa carte et de son nombre de posts, et reviennent s'il le débloque (D-325) |
| P-32 | Le joueur débloque un compte (F-079) | Il redevient un compte fictif inconnu : ses posts reviennent dans le fil et dans la recherche de posts, ceux que le joueur avait enregistrés dans leur collection (D-325), et il peut de nouveau l'inviter, comme tout compte inconnu (D-273). Ce que le blocage a effacé ne revient pas : l'amitié, la conversation, les likes, les commentaires, les identifications et les invitations (D-190, D-340, FL-28) |
| Appli en arrière-plan ou fermée | Des gestes de bots devaient arriver | Au retour, ils sont tous là, chacun daté de son moment ; la pastille de la cloche et les points bleus comptent ce qui est nouveau (D-272) |
| P-36 | Le temps gratuit est fini sans achat (F-083) | Les bots continuent ; tout est là au déblocage (D-253, D-272) |
| P-08, P-10 | Une story d'un ami a 24 h | Elle disparaît aussitôt (D-079, D-234, D-281) : flow FL-22 « Fin d'une story » |
| P-21 | « Effacer mes données » (F-063) | Tout ce que les bots ont fait est effacé avec le reste, et leurs gestes attendus (E-20) aussi ; une nouvelle partie reprend à FL-18 (D-226, D-352) |

Fin du flow : aucune. La vie des bots dure tant qu'un profil est sur le téléphone, et s'arrête à « Effacer mes données » (F-063).

### Manques du registre

- Aucune feature n'est propre aux bots : chaque geste d'un bot passe par la feature du joueur qui fait le même geste (D-275). Leur `acces` ne liste que R-02 : les bots ne sont pas un rôle (D-225), c'est le téléphone qui agit pour eux.
- Réglé à l'étape 6 : chaque geste attendu d'un bot est gardé avec son moment dans E-20 (D-352, SM-E-20).
- Réglé à l'étape 6 : le nombre de likes reçus du profil (E-01) se compte à partir de E-06 (D-159, D-353) ; F-016 n'écrit pas E-01.
- Réglé : « Vue par » d'une story du joueur (E-12) est écrit par les bots qui la regardent (D-271), et le joueur le voit en revoyant sa story (D-282, FL-22).

## FL-21 Fin du temps gratuit

Le Joueur (R-02) a joué 30 min sans payer : P-36 couvre la page en cours, et le jeu reprend là où il en était dès qu'il l'achète (F-083) ou restaure un achat déjà payé (F-084). L'achat passe par le store du téléphone, seule partie de l'appli qui utilise le réseau (D-253). Mobile seulement. Décisions : D-075, D-135, D-210, D-220, D-226, D-253, D-255, D-259, D-261, D-272, D-278, D-279, D-280, D-287, D-299, D-339, D-368, D-369.

### Entrées

- Le temps de jeu gratuit (E-19) atteint 30 min, appli ouverte et au premier plan, sur n'importe quelle page sauf P-27, et le jeu n'est pas débloqué (D-253, D-261).
- « Commencer » sur P-27 alors que le temps gratuit est déjà passé, après « Effacer mes données » (F-063) ou une réinstallation sur iPhone : la suite de FL-18 (D-261).
- Une ouverture de l'appli avec le temps gratuit passé et le jeu pas débloqué, par exemple après le geste retour d'Android sur P-36 : P-36 couvre P-03 (D-259).
- Un achat remboursé, que l'appli apprend du store à l'ouverture (D-280).
- Avant la fin du temps gratuit, la ligne « Débloquer le jeu complet » de P-20 ouvre P-36 avec sa croix (F-083) : hors de ce flow, sauf si le temps gratuit finit pendant qu'elle est ouverte (D-279).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Le temps gratuit se compte | Toute page sauf P-27 | F-083 | E-19 | E-19 (temps de jeu gratuit passé, appli ouverte et au premier plan, fenêtres du système comprises, D-075, D-253, D-261, D-287) |
| 2. 30 min atteintes, jeu pas débloqué | P-36 par-dessus la page en cours | F-083, F-002 | E-19 ; E-17 (le thème de l'icône de l'appli, en haut de P-36, F-002, D-339) | — |
| 3. « Débloquer pour 2,99 € » | P-36 → P-36.a | F-083 | E-19 | — |
| 4. Le store confirme l'achat | P-36.a → la page en cours | F-083 | — | E-19 (débloqué : oui) |
| 3 bis. « Restaurer l'achat » | P-36 → P-36.a | F-084 | E-19 | — |
| 4 bis. Le store trouve l'achat | P-36.a → la page en cours | F-084 | — | E-19 (débloqué : oui) |
| 5. À chaque ouverture, la question au store | Aucune | F-083 | E-19 | E-19 (débloqué, selon la réponse du store ; sans réponse, rien ne change, D-280) |

Suite simple : 30 min de jeu gratuit (E-19) → P-36 couvre la page en cours, avec « Tes 30 minutes gratuites sont passées. », sans flèche retour ni croix (D-259), et l'icône de l'appli au thème choisi sur P-23 (F-002, D-339) → « Débloquer pour 2,99 € » (F-083) → P-36.a, la fenêtre du store → achat confirmé → P-36 se ferme, la page en cours revient telle qu'elle était, et la ligne de P-20 disparaît. Ou « Restaurer l'achat » (F-084) → P-36.a → achat trouvé → la même fin. Les entités suivent les `operations` des features : F-083 et F-084 lisent et écrivent E-19 ; F-002 lit E-17.

Le travail de fond de ce flow est le compte du temps gratuit. Appli ouverte et au premier plan, sur toute page sauf P-27, fenêtres du système comprises (D-287), le téléphone ajoute le temps passé à E-19 ; appli en arrière-plan ou fermée, rien ne compte (D-075, D-253, D-261). Quand le compte atteint 30 min sans déblocage, P-36 couvre aussitôt la page en cours. Le second travail est la question au store, sans rien afficher, à chaque ouverture (D-280). Tant que P-36 est ouverte, même depuis P-20, le minuteur de couleur s'arrête (D-278), mais les bots continuent et le délai d'une invitation court (D-255, D-272). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-36 | Geste ou bouton retour d'Android | L'appli se ferme ; à la prochaine ouverture, P-36 couvre P-03 (D-259) |
| P-36.a | Achat annulé dans la fenêtre du store | P-36 reste telle quelle, aucun message (F-083) |
| P-36.b | Le store ne répond pas à l'achat, par exemple sans réseau | « Le store n’a pas répondu. Vérifie ta connexion, puis réessaie. » ; le bouton devient « Réessayer » (F-083) |
| P-36.c | Le store n'a pas encore confirmé le paiement | « Paiement en attente. » à la place du bouton ; le jeu se débloque dès que le store le confirme, appli ouverte, ou à la prochaine ouverture (F-083, D-280) |
| P-36.d | « Restaurer l'achat » : aucun achat avec le compte du store de ce téléphone | « Aucun achat à restaurer avec le compte du store de ce téléphone. » ; P-36 reste ouverte (F-084) |
| P-36.b | La restauration n'aboutit pas | Le même message que pour l'achat ; « Réessayer » relance la restauration (F-084) |
| P-36 ouverte depuis P-20 | Le temps gratuit finit pendant qu'elle est ouverte | Elle ne se ferme pas : la croix disparaît et « Tes 30 minutes gratuites sont passées. » s'affiche ; sur Android, le geste retour quitte l'appli (D-279) |
| P-27 | Le temps gratuit est déjà passé | P-27 n'est jamais couverte ; P-36 couvre P-03 dès « Commencer » (D-261, FL-18) |
| Page en cours | Le joueur écrivait un post, un message ou un commentaire | P-36 la couvre sans rien effacer, et elle revient telle quelle au déblocage. Si l'appli est fermée entre-temps, ce qui n'était gardé qu'en mémoire, comme le brouillon d'un post, se perd (D-135) |
| Fenêtre du système : appareil photo, fenêtre photo du téléphone (F-042, F-058), demande d'accès aux photos ou à l'appareil photo (D-368), partage, déverrouillage | Les 30 min gratuites finissent pendant qu'elle est ouverte | Elle reste ouverte jusqu'à ce que le joueur la finisse, et ce qu'il y fait reste : la photo prise devient celle du post (D-296), la photo choisie part dans la conversation (D-369) ou devient la photo de profil (D-210). À son retour, P-36 couvre déjà la page en cours ; après l'achat, elle revient avec ce qu'il a fait (D-299) |
| Appli en arrière-plan ou fermée | Le temps passe | Le temps gratuit ne compte pas (D-075, D-253) |
| P-36 couvre l'appli | Le minuteur de couleur | Arrêté, comme sur P-36 ouverte depuis P-20 : après l'achat, l'appli est aussi grise qu'à l'ouverture de P-36 (D-278) |
| P-36 couvre l'appli | Les bots, et les invitations du joueur | Ils continuent ; tout est là au déblocage (D-255, D-272) |
| Ouverture | Le store trouve un achat : nouveau téléphone, réinstallation, partage familial | Le jeu se débloque sans P-36 ni geste du joueur (D-259, D-280) |
| Ouverture | Le store dit l'achat remboursé | Le jeu se reverrouille : si le temps gratuit est passé, P-36 couvre P-03 ; rien du jeu n'est perdu, et un nouvel achat le débloque (D-280) |
| Ouverture | Le store ne répond pas, par exemple sans réseau | Le dernier état connu reste : un jeu débloqué reste jouable hors ligne (D-220, D-280) |
| P-21 | « Effacer mes données » (F-063) | Le temps gratuit passé et le déblocage restent ; la nouvelle partie part de FL-18 (D-226, D-253) |
| Réinstallation | Le temps gratuit et le déblocage | Sur iPhone, le temps passé reste ; sur Android, les 30 min reviennent (D-253). Le déblocage revient par le store à l'ouverture (D-280) |

Fin du flow : le jeu est débloqué (E-19 « débloqué : oui ») : P-36 est fermée, la page en cours revient telle qu'elle était, la ligne de P-20 a disparu, et P-36 ne s'ouvre plus d'elle-même. Sans achat, le flow ne finit pas : P-36 revient à chaque ouverture.

### Manques du registre

- Aucune feature ne porte le compte du temps gratuit (étape 1) ni la question au store à chaque ouverture (étape 5) : F-083 les décrit. Ce sont des travaux de fond, sans page, dont la forme revient à la conception système.
- Réglé à l'étape 6 : un paiement en attente (P-36.c) n'est pas gardé dans E-19 ; le store le redit à chaque ouverture (D-280, D-353, SM-E-19).
- Réglé à l'étape 6 : « arrêté » est un état de SM-E-14, déduit du premier plan et de P-36, sans champ dans E-14 (D-278, D-353).
- Réglé : F-083, E-19 et F-070 disent maintenant que le temps passé sur P-27 ne compte pas, et que P-36 peut couvrir l'Accueil dès « Commencer » (D-261).

## FL-22 Fin d'une story

Une story, du joueur ou d'un ami, disparaît 24 h après sa publication : son rond ou son cercle quitte P-08 et P-09 aussitôt, et rien d'elle ne reste sur le téléphone (D-079, D-234, D-281). Le Joueur (R-02) revoit ses propres stories et qui les a vues jusqu'à leur fin (D-282). Tout se passe sur le téléphone, sans réseau (D-220), à l'heure réelle, même appli fermée (D-272). Mobile seulement. Décisions : D-078, D-079, D-080, D-081, D-146, D-148, D-186, D-224, D-226, D-234, D-243, D-253, D-271, D-272, D-273, D-275, D-276, D-281, D-282, D-283, D-284, D-291, D-292, D-293, D-294, D-297, D-349, D-352.

### Entrées

- Le joueur publie une story : « Partager en story » sur P-13 (F-051) → P-13.c → P-08.b, avec le toast « Story publiée. ».
- Un ami publie une story, environ une par jour (F-051 joué par le téléphone, D-273, D-275) : l'étape 8 de FL-20.
- Le temps qui passe : la fin arrive 24 h après la publication, que l'appli soit ouverte, en arrière-plan, fermée ou couverte par P-36 (D-079, D-272).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Publication | P-13 → P-13.c → P-08.b (le joueur) ; aucune (un ami) | F-051 | E-04 (l'art de chaque image, s'il est prêt : la publication ne l'attend pas, D-291) | E-12 (images, texte en charabia, audience, personnes identifiées, lieu ; fin, 24 h après la publication, D-079). La publication est le toucher de « Partager en story », même avant que l'art soit prêt (D-291) ; le texte fait 500 caractères au plus avant le charabia (D-294) ; « Amis proches » ne se choisit pas tant que la liste d'amis proches est vide (D-292). E-20 : pour la story du joueur, les gestes « regarder » et « répondre » des amis qui peuvent la voir, chacun à son moment (D-080, D-271, D-352) ; pour celle d'un ami, son geste « publier une story » joué, effacé (D-273, D-352) |
| 2. Story d'un ami en cours | P-08 (rangée, cercles), P-09 (cercle) → P-10 | F-036 | E-12 ; E-09 (qui peut la voir, D-080) ; E-01 et E-04 (pseudo et photo de l'auteur) | E-12 (« vue par » : le joueur, à la fermeture de P-10, D-078) |
| 3. Sa propre story, et qui l'a vue | P-08 (« Ta story ») → P-10 | F-036 | E-12 (« vue par », écrit par les bots qui la regardent, D-271) ; E-01 et E-04 (les amis qui l'ont vue) | E-12 (revue par le joueur, à la fermeture de P-10, D-284 ; il ne compte pas dans « vue par », D-282) |
| 4. Fin atteinte | Aucune : la page en cours, ou appli en arrière-plan ou fermée | F-036 | E-12 (fin) | E-12 (effacée : images, texte et « vue par », D-234) ; E-08 (les notifications qui mènent à elle, effacées, D-148) ; E-20 (les gestes qui la visent, « regarder » ou « répondre », annulés, D-352) |
| 5. Le joueur le voit | P-08, P-09 | F-036 | E-12, E-09 | — |

Suite simple, pour un ami : sa story publiée (FL-20) → son rond vert dans la rangée de P-08 et le cercle autour de sa photo (P-08, P-09) → P-10 → gris une fois vue (D-078) → 24 h après la publication, rond et cercle s'en vont aussitôt (D-281). Pour le joueur : « Partager en story » (F-051) → P-08.b → « Ta story » porte un cercle ; un tap la relit sur P-10 avec « Vue par » (D-282) → 24 h après, le cercle s'en va et le rond rouvre la création (F-026.a). Les entités suivent les `operations` des features : F-051 lit et écrit, F-036 lit, écrit et supprime.

Le travail de fond de ce flow est la fin des stories. Le téléphone garde pour chaque story le moment de sa fin (E-12, 24 h après la publication, D-079). Appli ouverte, la story disparaît à ce moment-là, sous les yeux du joueur (D-281). Appli en arrière-plan ou fermée, rien ne tourne : au retour au premier plan ou à la prochaine ouverture, le téléphone efface d'un coup toutes les stories finies, avant de montrer la rangée (D-272). Effacer une story efface ses images, son texte, sa liste « vue par » (D-234) et les notifications qui mènent à elle (D-148) ; les gestes attendus qui la visent sont annulés (D-352). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-08, P-09 | La dernière story en cours d'un ami atteint sa fin, page ouverte | Son rond quitte la rangée et le cercle autour de sa photo disparaît aussitôt, sans geste du joueur (D-281) |
| P-08 | Un ami a plusieurs stories en cours, et l'une atteint sa fin | Son rond reste : vert tant qu'une des stories qui restent n'est pas vue, gris sinon (D-081, D-281) |
| P-10 | La fin arrive pendant la lecture | La story est lue jusqu'au bout, puis n'est plus proposée ; les stories suivantes du même ami s'enchaînent (D-081, D-234) |
| P-10.a | Dessiner l'art d'une story prend du temps (D-224) | Anneau blanc centré, puis la story (F-036) |
| P-10.b | Dessiner l'art d'une story échoue (D-224) | « La story n’a pas pu être chargée. » avec « Réessayer » ; elle reste non vue (D-078). Une story finie ne mène jamais là : son rond est déjà parti (D-281). La story du joueur dont l'art a échoué à la publication passe aussi par là : pas de fondu sur P-13.c, mais « Ta story » porte déjà son cercle (D-291) |
| P-08 | Le joueur n'a aucune story en cours | « Ta story » sans cercle : le rond ouvre la création avec Story présélectionnée (F-026.a, D-282) |
| P-08 | Le joueur a une story en cours | « Ta story » porte un cercle ; un tap relit ses stories sur P-10 avec « Vue par » ; le + ouvre la création (D-282) |
| P-10 | Le joueur revoit sa story | Il ne compte pas dans « Vue par » ; le nombre grandit à mesure que ses amis la regardent, aussitôt si l'appli est ouverte (D-271, D-272, D-282) ; « Pas encore vue » tant qu'aucun ami ne l'a vue, et chaque story a son propre « Vue par » (D-284) |
| P-10 | La story du joueur a plusieurs photos ou vidéos | Toutes passent, de 1 à 10, dans l'ordre du choix, une barre chacune ; une photo 5 s, une vidéo jusqu'à sa fin, 1 min au plus, une seule fois et sans son, puis la suivante. La story d'un ami a 2 ou 3 images de 5 s (D-349) |
| P-28 | Le joueur change sa liste d'amis proches pendant qu'une de ses stories « Amis proches » est en cours (F-072) | La story suit la liste du moment : un ami décoché ne la voit plus, un ami coché la voit (D-146). Liste vidée : plus personne ne la voit, et « Amis proches » se grise pour la prochaine création (D-292). Un ami décoché qui l'avait déjà vue reste dans « Vue par », et le nombre ne baisse pas (D-297) |
| P-08 | La story du joueur atteint sa fin | Le cercle de « Ta story » s'en va, avec la liste de ceux qui l'ont vue (D-234, D-282) |
| P-08 | Le joueur arrive sur Messages | Les ronds se rangent : les amis avec une story pas encore vue d'abord, puis les autres ; dans chaque groupe, la publication la plus récente d'abord (D-283) |
| P-08 ouverte | Un rond passe au gris, ou un ami qui a déjà un rond publie une nouvelle story | Rien ne bouge ; le rond repasse au vert à sa place. Un ami sans rond qui publie prend la première place (D-283) |
| Appli en arrière-plan, fermée ou couverte par P-36 | Des stories atteignent leur fin | Au retour, elles sont déjà parties, sans trace (D-253, D-272) |
| P-09 | Un ami a réagi à la story du joueur par un message (D-271) | Le message reste dans la conversation après la fin de la story : c'est un message comme un autre, sans lien vers elle |
| P-04 | Une notification mène à la story finie | Elle est effacée avec elle (D-148). Aujourd'hui, aucune n'existe : les bots n'identifient le joueur que dans leurs posts (D-273), et un ami identifié dans une story du joueur n'en reçoit pas (D-293) |
| P-31 | Le joueur retire un ami (F-077) ou bloque un compte (F-078) | Les stories en cours de ce compte disparaissent tout de suite de chez lui, sans attendre leur fin (D-186, D-276) |
| P-21 | « Effacer mes données » (F-063) | Toutes les stories sont effacées avec le reste, et les gestes attendus qui les visent (D-226, D-352) |

Fin du flow : la story n'existe plus sur le téléphone : ni rond, ni cercle, ni images, ni « vue par », ni notification. Personne, le joueur compris, ne peut plus la revoir.

### Manques du registre

- Aucune feature ne porte la fin d'une story (étape 4) : F-036 la décrit. C'est un travail de fond, sans page, dont la forme revient à la conception système.
- Le cercle de « Ta story », la lecture de sa propre story avec « Vue par » et la liste des amis qui l'ont vue (P-37) sont dessinés (D-284, D-285).
- Réglé à l'étape 6 : les états de E-12 sont dans SM-E-12, et E-12 garde si le joueur a revu sa story (D-284, D-353).
- Réglé : voir sa propre story et qui l'a vue (D-282), et l'ordre des ronds de la rangée (D-283), les deux questions de F-036 ; sa troisième, ce que passe une story du joueur et combien de temps dure une vidéo (D-349).

## FL-23 Les cycles du minuteur de couleur

Le Joueur (R-02) joue : appli ouverte et au premier plan, le minuteur de couleur (E-14) compte le temps passé, et à la fin de chaque cycle toute l'appli perd 10 % de couleur (F-024), jusqu'au noir et blanc après 10 cycles. Sur P-17, il suit le minuteur (F-059), règle la durée du cycle (F-060) et retrouve les couleurs avec « Réinitialiser » (F-061) ; après 4 h sans jouer, elles reviennent d'elles-mêmes (D-288). Tout se passe sur le téléphone, sans réseau (D-220, D-230). Mobile seulement. Décisions : D-009, D-075, D-076, D-077, D-114, D-130, D-226, D-227, D-230, D-243, D-253, D-259, D-261, D-278, D-286, D-287, D-288, D-296, D-368.

### Entrées

- « Commencer » sur P-27 (F-070) : le minuteur est créé, arrêté, sans cycle écoulé, avec un cycle de 2 min (D-114, D-243) ; il compte dès P-03 (FL-18).
- Chaque ouverture de l'appli, et chaque retour au premier plan, avec un profil sur le téléphone.
- Le joueur ouvre P-17 pour suivre le minuteur (F-059), changer la durée du cycle (F-060) ou réinitialiser (F-061).
- Le temps passé loin de l'appli : 4 h d'affilée sans jouer rendent les couleurs (D-288).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Le minuteur compte | Toute page de F-024 | F-024 | E-14 | E-14 (temps passé appli ouverte dans le cycle en cours, fenêtres du système comprises, D-075, D-287) |
| 2. Fin d'un cycle | La page en cours | F-024 | E-14 (durée du cycle) | E-14 (un cycle écoulé de plus, 10 % de gris de plus, temps du cycle à zéro) |
| 3. Suivre le minuteur | P-17 | F-059 | E-14 (cycles écoulés, pourcentage de gris, temps restant) | — |
| 4. Changer la durée | P-17 | F-060 | — | E-14 (durée du cycle, appliquée tout de suite, D-076, D-077, D-286) |
| 5. « Réinitialiser » | P-17 | F-061 | — | E-14 (aucun cycle écoulé, 0 % de gris, temps du cycle à zéro) |
| 6. Départ en arrière-plan ou fermeture | Aucune | F-024 | — | E-14 (temps du cycle en cours ; moment où l'appli a quitté le premier plan, D-288) |
| 7. Retour après 4 h sans jouer | La première page montrée | F-024 | E-14 (moment du départ) | E-14 (aucun cycle écoulé, 0 % de gris, temps du cycle à zéro ; la durée reste, D-288) |

Suite simple : P-03 → le temps passe → fin du cycle 1 : toute l'appli perd 10 % de couleur, sans message → … → après 10 cycles, noir et blanc, et P-17 dit « Noir et blanc. Réinitialise pour retrouver les couleurs. » → « Réinitialiser » (F-061), ou 4 h sans jouer (D-288) → les couleurs reviennent partout, au cycle 1. Les entités suivent les `operations` des features : F-024 lit et écrit, F-059 lit, F-060 et F-061 écrivent.

Le travail de fond de ce flow est le compte du minuteur. Appli ouverte et au premier plan, sur toute page de F-024, fenêtres du système comprises (D-287), le téléphone ajoute le temps passé au cycle en cours (E-14) ; à la fin du cycle, l'appli perd un cran de couleur. Appli en arrière-plan ou fermée, sur P-27, ou tant que P-36 est ouverte, rien ne compte (D-075, D-261, D-278). Le second travail se fait à chaque ouverture et à chaque retour au premier plan : si 4 h ou plus ont passé depuis le départ, le minuteur repart du cycle 1 avant que la première page se montre (D-288). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| Page en cours | Un cycle se termine pendant que le joueur écrit, regarde une story ou fait défiler | Toute l'appli perd 10 % de couleur, sans message ni pause ; rien de ce qu'il fait n'est interrompu (F-024) |
| Page en cours | 10 cycles sont écoulés | Noir et blanc ; le minuteur ne compte plus, et l'appli reste ainsi jusqu'à « Réinitialiser » ou 4 h sans jouer (F-059, D-288) |
| P-17 | Le joueur change la durée en cours de cycle | Les cycles écoulés restent (D-076) ; le temps déjà passé dans le cycle compte : il reste la nouvelle durée moins ce temps (D-286) |
| P-17 | La nouvelle durée est plus courte que le temps déjà passé dans le cycle | Le cycle se termine aussitôt : un cran de gris, jamais plus ; le suivant prend la nouvelle durée (D-286) |
| P-17 | Flèche haut à 30 min, flèche bas à 1 min | Elle est grisée, rien ne change (F-060) |
| P-17 | Le joueur change la durée en noir et blanc | La durée change ; le gris reste jusqu'à « Réinitialiser » ou 4 h sans jouer (D-288) |
| P-17 | « Réinitialiser » | Tout de suite, sans confirmation ni message : cycle 1, 0 % de gris, couleurs partout ; la durée reste (F-061, D-077) |
| Fenêtre du système : partage, fenêtre photo du téléphone (F-042, F-058), appareil photo, demande d'accès aux photos ou à l'appareil photo (D-368), déverrouillage | Le temps passe | Il compte, comme sur les pages de l'appli (D-287, D-296) |
| Appli en arrière-plan ou fermée, écran verrouillé | Le temps passe | Rien ne compte ; au retour, le cycle reprend où il en était (D-075) |
| Ouverture ou retour au premier plan | 4 h ou plus sans jouer | Couleurs partout, cycle 1, avant que la première page se montre, sans message ; la durée reste (D-288) |
| Ouverture ou retour au premier plan | Moins de 4 h sans jouer | Le gris et le cycle sont ceux du départ (D-075) |
| P-27 | Avant « Commencer » | Pas encore de minuteur ; P-27 n'est jamais grisée (FL-18, D-261) |
| P-36 ouverte | Le temps passe | Le minuteur s'arrête ; P-36 n'est jamais grisée (D-259, D-278) |
| P-36 couvre l'appli | L'appli est quittée 4 h ou plus, puis rouverte | Les couleurs sont revenues : après l'achat, l'appli est en couleur (D-278, D-288) |
| Heure du téléphone changée | Le joueur avance ou recule l'heure | Les cycles n'en dépendent pas : seul le temps passé appli ouverte compte (D-075). Avancer l'heure peut faire croire à 4 h sans jouer : les couleurs reviennent, comme avec « Réinitialiser » (D-288) |
| P-21 | « Effacer mes données » (F-063) | Le minuteur est effacé avec le reste ; le nouveau profil en crée un neuf, au cycle 1, avec un cycle de 2 min (D-114, D-226) |
| Nouveau téléphone ou réinstallation | La sauvegarde du téléphone rend les données (D-227) | Le minuteur revient tel qu'il était ; si 4 h ou plus ont passé depuis le départ, les couleurs reviennent (D-288). Sans sauvegarde, c'est une nouvelle partie (FL-18) |
| Toute page de F-024 | Le téléphone grossit le texte ou réduit les animations | Le gris reste tel quel ; les textes gardent leur contraste à chaque niveau de gris (D-130) |

Fin du flow : il ne finit pas, il tourne tant que le joueur joue. Un tour finit en noir et blanc, puis repart du cycle 1 avec « Réinitialiser » ou après 4 h sans jouer.

### Manques du registre

- Aucune feature ne porte le compte du minuteur ni le retour des couleurs après 4 h (étapes 1, 2, 6 et 7) : F-024 les décrit. Ce sont des travaux de fond, sans page, dont la forme revient à la conception système.
- E-14 n'avait pas de champ pour le moment où l'appli quitte le premier plan : ajouté (D-288).
- Réglé à l'étape 6 : « arrêté » est un état de SM-E-14, sans champ dans E-14 (D-114, D-278, D-353).
- La ligne « Les couleurs reviennent après 4 h sans jouer. » sous le minuteur de P-17 est dessinée (D-288, D-289). F-059 ne porte plus `design_a_mettre_a_jour`.

## FL-24 Publier un post

Le Joueur (R-02) choisit des photos ou des vidéos sur P-12, ou en prend une, écrit sa légende et règle ses options sur P-13, puis publie dans le fil ou en story (F-051). Le post arrive aussitôt en haut de l'Accueil (P-03.d) et dans ses posts du Profil (F-062), ou la story dans Messages (P-08.b). Tout se passe sur le téléphone, sans réseau (D-220) ; la vraie photo et la vraie légende ne quittent jamais le brouillon (D-118, D-224). Mobile seulement. Décisions : D-031, D-034, D-035, D-043, D-045, D-059, D-060, D-062, D-067, D-068, D-075, D-079, D-080, D-081, D-088, D-090, D-118, D-120, D-135, D-146, D-157, D-165, D-167, D-169, D-197, D-199, D-200, D-224, D-232, D-239, D-253, D-254, D-269, D-271, D-282, D-287, D-288, D-291, D-292, D-293, D-294, D-295, D-296, D-300, D-341, D-344, D-345, D-348, D-349, D-367, D-368.

### Entrées

- Le + noir du menu du bas (F-026) sur P-03, P-08, P-14 à P-17, ou « Créer un post » de l'état vide P-17.a (D-035) → P-12, avec « Fil d'actualité » choisi (F-068).
- Le petit + du rond « Ta story » de P-08, ou le rond entier sans story en cours (F-026.a, D-282) → P-12, avec « Story » présélectionnée (F-068).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture de la création | P-03, P-08, P-14 à P-17 → P-12 | F-026, F-026.a | E-12 et E-01 (F-026.a : le joueur a-t-il une story en cours ? D-282, D-367) | — |
| 2. Accès à la galerie | P-12 ; P-12.a, P-12.b ou P-12.c | F-044 | La galerie du téléphone, ou seulement les photos que le joueur partage avec l'appli si l'accès est limité (D-254, D-368) | — |
| 3. Choix d'un album | P-12 → P-38 → P-12 | F-045 | Les albums du téléphone, ou seulement les photos que le joueur partage avec l'appli si l'accès est limité (D-295, D-368) | — |
| 4. Choix des photos et des vidéos | P-12 | F-044 | — | E-04 (graine, algorithme, durée d'une vidéo, rang ; l'art se prépare en arrière-plan, D-224, D-232) ; une photo retirée de la sélection efface son média |
| 4 bis. Prise d'une photo | P-12 ou P-12.a → appareil photo du téléphone → P-12 | F-046, F-046.a | — | E-04 (la photo prise, D-296) |
| 5. « Suivant » | P-12 → P-13 | F-044 | — | — |
| 6. Légende, 500 caractères au plus | P-13 | F-047 | — | Le brouillon, en mémoire (D-135, D-294) |
| 7. Où publier | P-13 | F-068 | — | Le brouillon |
| 8. Identifier des personnes | P-13 → P-24 → P-13 | F-048 | E-09 (les amis, D-293) ; E-01 et E-04 (pseudo, @ et photo de chacun) | Le brouillon |
| 9. Lieu | P-13 → P-25 → P-13 | F-049 | — | Le brouillon (60 caractères au plus, D-157) |
| 10. Audience | P-13 → P-26 → P-13 | F-050 | E-09 (y a-t-il un ami proche ? D-292) | Le brouillon (« Tout le monde » au départ, comme le dessine P-26) |
| 10 bis. Liste d'amis proches | P-26 → P-28 → P-26 | F-072 | E-09, E-01, E-04 | E-09 (« ami proche », gardé dès la case cochée, D-060) |
| 11. « Partager dans le fil » ou « Partager en story » | P-13 → P-13.c | F-051 | E-04 (l'art de chaque média) | E-03 (post : médias, légende en charabia, audience, personnes identifiées, lieu) ou E-12 (story : images, texte en charabia, audience, personnes identifiées, lieu, fin 24 h après, D-079) |
| 12. Arrivée | P-03.d ou P-08.b | F-051, F-009, F-036 | E-03 et E-09 (F-009, D-276) ; E-12 et E-09 (F-036) | — |

Suite simple : + (F-026) → P-12 → une photo (F-044) → « Suivant » → P-13 → légende (F-047) → « Partager dans le fil » (F-051) → P-13.c : la vraie photo et la vraie légende s'effacent en fondu pour l'art généré et le charabia → P-03.d : le post en haut du fil, avec « Post publié. » (D-031). Pour une story : « Ta story » (F-026.a) → … → « Partager en story » → P-08.b, « Story publiée. », et « Ta story » porte un cercle (D-282). Les entités suivent les `operations` des features : F-044 et F-049 lisent, écrivent et suppriment ; F-046, F-047 et F-068 écrivent ; F-045 lit ; F-048, F-050, F-051 et F-072 lisent et écrivent.

Le travail de fond de ce flow est la préparation de l'art. Dès qu'une photo ou une vidéo est choisie ou prise, le téléphone en tire la graine, choisit l'algorithme et dessine l'art en arrière-plan, pendant que le joueur écrit (D-224, D-232). La publication n'attend rien et ne peut pas échouer (D-239, D-291). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-12 | Première ouverture | Le téléphone demande l'accès aux photos par sa propre fenêtre (D-197) ; accepté, la grille montre la galerie ; accepté pour certaines photos seulement (l'accès limité de l'iPhone et d'Android 14 et plus), la grille et les albums ne montrent que celles-là, sans bandeau ni bouton de plus, et le joueur en change dans les réglages du téléphone (D-254, D-368) |
| P-12.b, P-12.c | Accès aux photos refusé | Message avec un bouton qui ouvre les réglages du téléphone ; « paramètres » sur Android (D-034, D-199) |
| P-12.a | Galerie vide | « Ouvrir l'appareil photo » (F-046.a) : seule une photo prise mène à P-13 |
| P-12.d, P-12.e | Accès à l'appareil photo refusé | « Accès à l'appareil photo refusé » avec un bouton vers les réglages du téléphone, dans un bandeau entre les boutons et la grille ; « paramètres » sur Android ; les photos restent choisissables (D-296, D-298) |
| Appareil photo du téléphone | Le joueur annule | Retour à P-12, rien ne change (D-296) |
| P-12 | Vidéo de plus d'1 min | Pas choisie ; « Vidéo trop longue (1 min max). » pendant 2,5 s (D-169) |
| P-12 | Sélection multiple : 10 déjà choisies | Une onzième ne se choisit pas ; photos et vidéos se mêlent (F-044, D-167) |
| P-12 | Album choisi | La grille ne montre que ses photos et ses vidéos ; la sélection reste (D-295) |
| P-38 | Un album du téléphone n'a ni photo ni vidéo | Il n'est pas dans la liste ; la liste s'affiche aussitôt, sans chargement ni erreur (D-300) |
| P-12 | Croix « Fermer », ou geste retour d'Android | Brouillon abandonné, sans confirmation, et ses médias effacés (F-005.a, D-045, D-200) ; retour à la page d'où la création a été ouverte (D-062), ou à P-14 depuis la Recherche (D-090) |
| P-13 | Flèche retour, ou geste retour d'Android | P-12, avec la sélection, la légende et les options gardées (F-005, D-200) |
| P-13 | La légende atteint 500 caractères | La saisie s'arrête, sans message (D-294) |
| P-24 | Le joueur n'a aucun ami, ou la recherche ne trouve rien | « Aucun ami trouvé. » (D-293) |
| P-24, P-28 | Dessiner les photos des amis prend du temps ou échoue (D-224) | Anneau centré, puis message sur place avec « Réessayer » (D-043, D-067) |
| P-25 | Le lieu atteint 60 caractères | La saisie s'arrête ; « Retirer le lieu » l'enlève (D-157) |
| P-26.a | La liste d'amis proches est vide | « Amis proches » est grisé ; « Modifier la liste » ouvre P-28 (D-292) |
| P-28 | Le joueur décoche tous ses amis proches alors que « Amis proches » est choisi | À la fermeture de P-28, l'audience repasse à « Amis » (D-292) |
| P-13 | Story avec l'audience « Tout le monde » ou « Amis » | Tous les amis du joueur la voient ; « Amis proches », seulement ceux de la liste (D-080) |
| « Partager » | L'art n'est pas encore prêt | Le post est déjà enregistré ; P-13.c fait le fondu dès que l'art est prêt (D-291) |
| « Partager » | Le dessin de l'art échoue | Pas de fondu : l'Accueil ou Messages s'ouvre avec son toast ; le fil dessine le post avec ses propres états (P-03.a, P-03.b), P-10 la story (P-10.a, P-10.b) (D-291) |
| Création en cours | Appli en arrière-plan, puis de retour | Le brouillon est là (D-135) |
| Création en cours | Appli fermée | Le brouillon est perdu ; la prochaine création repart de zéro (D-045, D-135) |
| Création en cours | Le temps gratuit finit (F-083) | P-36 couvre la page ; le brouillon revient tel quel au déblocage, sauf si l'appli est fermée entre-temps (D-135, FL-21) |
| P-12, P-13, P-24 à P-26, P-28 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23). La fenêtre où le téléphone demande l'accès aux photos (D-368) et l'appareil photo (D-296) comptent comme le jeu (D-287) ; les réglages du téléphone mettent l'appli en arrière-plan, et rien ne compte (D-075) ; après 4 h sans jouer, les couleurs reviennent (D-288) |
| Post publié | Audience « Amis » ou « Amis proches » sans ami qui puisse le voir | Seul le joueur le voit ; aucune réaction (D-088, D-146, D-271) |
| Post publié | Des amis sont identifiés | Leur @ est sur le post ; aucune notification pour eux ; ils réagissent comme les autres amis (D-271, D-293) |
| Story publiée | Le joueur a déjà une story en cours | Elle s'ajoute ; P-10 les lit de la plus ancienne à la plus récente (D-081, D-282) |
| Story publiée | Elle a plusieurs photos ou vidéos | P-10 les passe toutes, dans l'ordre du choix : une photo 5 s, une vidéo jusqu'à sa fin, 1 min au plus, sans son (D-349, FL-22) |
| P-03.d, P-17, P-39 | Le post publié est une vidéo, ou a plusieurs photos ou vidéos | Il se regarde comme tout post : la vidéo tourne en boucle, sans son, même si la vraie vidéo en avait un (D-341) ; plusieurs médias font un carrousel de tous ceux qu'il a choisis, de 2 à 10, dans l'ordre du choix (F-012, D-167, D-348), sur P-39 comme dans le fil (D-345) ; sa tuile de « Tes posts » montre sa première image, immobile (D-344). Voir FL-29 |

Fin du flow : le post est en haut du fil (P-03.d) et dans ses posts du Profil (F-062), ou la story est en cours sur P-08.b. Les réactions des bots sont le flow FL-20 « La vie des bots » ; la fin de la story, FL-22 « Fin d'une story ».

### Manques du registre

- Réglé à l'étape 6 : le brouillon est l'état Brouillon de E-03 et E-12, en mémoire seulement (D-135) ; F-047, F-048, F-049, F-050 et F-068 l'écrivent, F-051 le publie (SM-E-03, SM-E-12, D-353).
- Réglé à l'étape 6 : le nombre de posts du profil (E-01) se compte à partir de E-03 (D-159, D-353) ; F-051 n'écrit pas E-01.
- Réglé à l'étape 6 : E-03 garde le moment de sa publication (D-353).
- Dessinés (D-298) : la liste des albums (P-38, D-295), l'accès à l'appareil photo refusé (P-12.d, P-12.e, D-296) et « Amis proches » grisé (P-26.a, D-292) ; F-045, F-046, F-050 et F-072 ne portent plus `design_a_mettre_a_jour`.
- Réglé : les questions de F-045 (D-295), F-046 (D-296), F-047 (D-294), F-048 (D-293), F-072 (D-292), F-012 (D-348) et F-036 (D-349) ; Q-16, l'accès aux photos de la grille et des albums (D-368).

## FL-25 Rechercher des posts

Le Joueur (R-02) ouvre la Recherche (P-14), tape un mot ou touche une suggestion ou une tendance, voit 18 posts sur P-15, puis les fait défiler en plein écran sur P-16, où il like, commente et enregistre comme dans le fil. Le mot devient une graine, un point sur une ligne : les 18 posts les plus proches de ce point sortent (D-307). Tout se passe sur le téléphone, sans réseau (D-220, D-224) ; le texte saisi ne quitte jamais le téléphone (D-087, D-243). Mobile seulement. Décisions : D-010, D-027, D-028, D-043, D-046, D-049, D-050, D-057, D-075, D-086, D-087, D-088, D-089, D-090, D-097, D-118, D-139, D-158, D-200, D-220, D-221, D-223, D-224, D-239, D-243, D-253, D-271, D-276, D-287, D-288, D-293, D-304, D-307, D-308, D-309, D-340, D-351, D-367.

### Entrées

- La loupe du menu du bas (F-025) sur P-03, P-08, P-16 ou P-17 → P-14, champ vide (D-309).
- La croix d'une création ouverte depuis P-14, P-15 ou P-16 → P-14, la recherche repartie de zéro (D-090, FL-24).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture de la Recherche | P-03, P-08, P-16, P-17 → P-14 | F-025 | — | — |
| 2. Suggestions et tendances | P-14 ; P-14.a, P-14.b | F-053, F-053.a | E-03 et E-04 (les posts que garde le téléphone, D-158, D-243) | E-13, en mémoire : 8 suggestions tirées au hasard (D-089), 6 tendances du jour avec leur nombre de posts inventé (D-308) |
| 3. Saisie d'un mot | P-14 → P-15 | F-052 | — | E-13, en mémoire : le texte, sa forme simple et sa graine, le point sur la ligne (D-307, D-309) |
| 3 bis. Une suggestion ou une tendance touchée | P-14 → P-15 | F-053, F-053.a | E-13 | E-13 : le champ prend le mot |
| 4. Résultats | P-15 ; P-15.a, P-15.c | F-052 | E-13 (la graine) ; E-03 et E-04 (la graine des médias de chaque post) ; E-09 (qui peut voir quoi, D-088 ; les comptes bloqués, D-276) ; E-06 (les likes des tuiles) | Les posts inventés pour ce mot, quand ceux du jeu ne suffisent pas (D-307) : voir les manques |
| 5. Le mot change | P-15 | F-052 | Comme l'étape 4 | E-13 ; les résultats suivent chaque frappe |
| 6. Ouverture d'un résultat | P-15 → P-16 | F-054, F-010.a | E-03 | — |
| 7. Défilement des 18 résultats | P-16 | F-009.a, F-010, F-020, F-021 | E-03, E-04, E-01 | — |
| 8. Like | P-16 | F-016, F-016.a | E-06, E-03, E-01 (l'@ du joueur, D-367) | E-06 ; le compteur de E-03 ; E-03 et E-04 : un post inventé liké est gardé, avec ses médias (D-351, D-367) |
| 9. Commentaires | P-16 → P-05 → P-16 | F-017, F-030 | E-05, E-03, E-01, E-04 | E-05 (en charabia, D-118) |
| 10. Enregistrement | P-16 → P-06 → P-16 | F-018 | E-07, E-03 | E-07 (D-057) ; le détail est dans FL-27 |
| 11. Retour | P-16 → P-15 → P-14 | F-005, F-052 | — | — |

Suite simple : loupe (F-025) → P-14, 8 suggestions et 6 tendances → « vralo » tapé (F-052) → P-15, 18 tuiles → une tuile touchée (F-054) → P-16 sur ce post → glisser vers le haut pour le suivant (F-009.a) → double tap (F-016.a) → flèche retour → P-15 → champ vidé → P-14, les mêmes suggestions (D-309). Le partage d'un résultat (F-019, P-07) est dans le flow FL-27 « Enregistrer et partager un post ». Les entités suivent les `operations` des features : F-052, F-053, F-054, F-009, F-010, F-017, F-020 et F-021 lisent ; F-016 et F-018 lisent, écrivent et suppriment ; F-030 écrit.

Le travail de fond de ce flow est le dessin de l'art des 18 tuiles et des posts inventés pour un mot (D-224). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-14 | Première ouverture du jour | 6 nouvelles tendances, les mêmes jusqu'à minuit, heure du téléphone (D-308) |
| P-14.a | Composer les suggestions et les tendances prend du temps | Anneau centré à la place des suggestions (D-028) |
| P-14.b | La lecture des posts du téléphone échoue | « Les suggestions n’ont pas pu être chargées. » avec « Réessayer » ; le champ reste utilisable (F-053) |
| P-14 | Le champ ne contient que des espaces | Rien à chercher : P-14 reste (D-307) |
| P-15 | « Vralo », « vralo » et « vralo » suivi d'un espace | Les mêmes résultats : majuscules, accents et espaces aux deux bouts ne comptent pas (D-307) |
| P-15 | Le même mot, plus tard | Les mêmes 18 posts (D-307) |
| P-15 | Moins de 18 posts du jeu de couleur très proche de celle du mot (D-310) | Des posts de comptes fictifs inconnus, inventés pour ce mot, complètent jusqu'à 18 ; « Aucun résultat » n'arrive jamais (D-307) |
| P-15 | Un post qu'il ne peut pas voir, ou d'un compte bloqué | Jamais dans les résultats (D-088, D-276) ; ceux d'un compte débloqué y reviennent (D-340) |
| P-15.a | Dessiner l'art des tuiles prend du temps (D-224) | Grille vide avec un anneau (D-028) |
| P-15.c | Le dessin de l'art échoue | « La recherche n’a pas abouti. » avec « Réessayer » ; le mot reste dans le champ (D-027, D-243) |
| P-15 | Le joueur tape pendant le chargement | Les résultats suivent toujours le dernier texte |
| P-15 | Le joueur vide le champ | P-14, avec les mêmes 8 suggestions ; de nouvelles à la prochaine ouverture de la Recherche (D-309) |
| P-14, P-15 | Geste retour d'Android | P-03, comme sur toute page principale sans flèche retour (D-200) |
| P-16 | Premier ou dernier des 18 résultats | Résistance, sans posts suivants à charger (F-009.a, D-049) |
| P-16 | Flèche retour, touche Échap ou geste retour d'Android | P-15, la grille telle quelle (F-005, D-200) |
| P-16 | Le joueur like le post d'un compte fictif | Le compteur monte ; aucune notification, car seul le joueur en a (D-293) ; le like reste à la même recherche (D-307) |
| P-05 | Le joueur commente le post d'un compte fictif | Son auteur like le commentaire environ 1 fois sur 3, sans notification (D-271) |
| P-05, P-06 | Dessiner les photos des comptes ou la liste prend du temps ou échoue (D-224) | Anneau centré, puis message sur place avec « Réessayer » (D-043, F-017) |
| Menu du bas | Le joueur quitte la Recherche, puis y revient | P-14, champ vide : rien de la dernière recherche n'est gardé (D-309) |
| P-14 à P-16 | Le + noir du menu (F-026) | La création d'un post (FL-24) ; sa croix ramène à P-14, la recherche repartie de zéro (D-090) |
| Recherche en cours | Appli en arrière-plan, puis de retour | La page est telle quelle ; appli fermée, la Recherche rouvre sur P-14, champ vide (D-309) |
| Recherche en cours | Le temps gratuit finit (F-083) | P-36 couvre la page (FL-21) |
| P-14 à P-16, P-05, P-06 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23) ; après 4 h sans jouer, les couleurs reviennent (D-288) |

Fin du flow : le joueur quitte la Recherche par le menu du bas, et la prochaine ouverture repart de P-14, champ vide (D-309). L'enregistrement et le partage d'un résultat sont dans le flow FL-27 « Enregistrer et partager un post ».

### Manques du registre

- Réglé à l'étape 6 : un post inventé pour un mot se recompose à l'identique à partir du mot, et il est gardé dès que le joueur y touche (D-351, SM-E-03).
- Réglé à l'étape 6 : les tendances du jour sont gardées dans E-13 avec leur date ; le texte saisi et les suggestions restent en mémoire (D-309) ; F-052 et F-053 écrivent E-13 (D-353).
- Réglé : les questions de F-052 (D-307 ; la couleur du mot range les posts, surtout des comptes inconnus, D-310) et de F-053 (D-308). L'état « Aucun résultat » de P-15 est retiré du design (D-312). Pas de réserve de vidéos en ligne dans la première version (Q-07, D-311).

## FL-26 Modifier son profil

Le Joueur (R-02) ouvre son Profil (P-17), touche « Modifier » pour changer son pseudo et sa description sur P-19 (F-056), ou touche sa photo ronde pour en choisir une autre sur P-18 (F-058), puis revient sur P-17 (F-057, F-062). Le pseudo et la description deviennent du charabia, émojis gardés ; la photo devient de l'art généré (D-098, D-118, D-224). Tout se passe sur le téléphone, sans réseau (D-220) ; le vrai texte et la vraie photo ne sont gardés nulle part (D-098, D-232). Mobile seulement. Décisions : D-024, D-028, D-035, D-049, D-063, D-075, D-086, D-091, D-097, D-098, D-099, D-118, D-155, D-159, D-200, D-210, D-220, D-224, D-232, D-239, D-249, D-259, D-287, D-288, D-291, D-299, D-313, D-314, D-315, D-316, D-317, D-318, D-331, D-341, D-342, D-344, D-345, D-367.

### Entrées

- La silhouette du menu du bas (F-025) sur P-03, P-08, P-14, P-15, P-16 ou P-39 → P-17.

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture du Profil | P-03, P-08, P-14 à P-16 → P-17 | F-025 | — | — |
| 2. Le profil | P-17 ; P-17.a, P-17.b, P-17.c | F-057, F-062 | E-01 (pseudo et description en charabia, @ en clair, photo, D-098) ; E-03, E-06, E-09 (les compteurs, D-159) ; E-03 et E-04 (la grille, du plus récent au plus ancien, D-155) | — |
| 3. « Modifier » | P-17 → P-19 | F-056 | E-01 (pseudo et description préremplis en charabia, D-098) | — |
| 4. Saisie du pseudo (16 caractères au plus) et de la description (80 au plus) | P-19 | F-056 | — | La saisie, en mémoire |
| 5. « Enregistrer » | P-19 → P-17 | F-056 | E-01 | E-01 : le pseudo ou la description modifiés, en charabia (D-098) ; un champ non modifié garde son charabia (D-313) |
| 5 bis. « Annuler » | P-19 → P-17 | F-005.b | — | — (la saisie est abandonnée) |
| 6. Le texte tapé, puis le charabia | P-17 | F-056, F-057 | E-01 | — |
| 7. Photo ronde | P-17 → P-18 | F-058 | — | — |
| 8. « Choisir dans ta galerie » | P-18 → fenêtre photo du téléphone → P-17 | F-058 | La photo choisie (D-210) | E-04 (graine et algorithme, D-224, D-232) ; E-01 (photo de profil) |
| 8 bis. Croix ou fond assombri | P-18 → P-17 | F-027 | — | — |
| 9. La vraie photo, puis son art | P-17 | F-058 | E-04 | — |
| 10. Un de ses posts touché | P-17 → P-39, le post en plein écran (D-316, D-318) | F-062, F-010.b | E-01 (son @, D-367) ; E-03, E-04 | — |
| 11. Défilement de ses posts | P-39 ; les posts suivants comme dans le fil (D-317) | F-009.b, F-010, F-011, F-012, F-020, F-021 | E-03, E-04, E-01 | — |
| 12. Like | P-39 | F-016, F-016.a | E-06, E-03, E-01 (l'@ du joueur, D-367) | E-06 ; le compteur de E-03 |
| 13. Commentaires | P-39 → P-05 → P-39 | F-017, F-030 | E-05, E-03, E-01, E-04 | E-05 (en charabia, D-118) |
| 14. Enregistrement et partage | P-39 → P-06 ou P-07 → P-39 | F-018, F-019 | E-07, E-03 ; pour le partage, comme FL-27, étape 6 | E-07 (D-057) ; pour le partage, comme FL-27, étapes 7 et 8 ; le détail est dans FL-27 |
| 15. Retour | P-39 → P-17, la grille telle quelle (D-316) | F-005 | — | — |

Suite simple : silhouette (F-025) → P-17 → « Modifier » (F-056) → P-19, pseudo « Vralo mizé » et description préremplis en charabia → description « J'aime les chats 🐱 » tapée → « Enregistrer » → P-17 : « J'aime les chats 🐱 » moins d'1 s, puis son charabia, « Kazu poli rené 🐱 » ; le pseudo reste « Vralo mizé » (D-313). Puis la photo ronde (F-058) → P-18 → « Choisir dans ta galerie » → fenêtre photo du téléphone → une photo → P-17 : la photo nette environ 1 s, puis son art (D-091, D-315). Les entités suivent les `operations` des features : F-056 lit et écrit ; F-058 écrit ; F-057, F-062, F-009, F-010, F-011, F-012, F-017, F-020 et F-021 lisent ; F-016 et F-018 lisent, écrivent et suppriment ; F-019 lit et écrit ; F-030 écrit ; F-005 lit et supprime.

Le travail de fond de ce flow est le dessin de l'art de la nouvelle photo (D-224, D-232). Aucune notification du système, et les bots ne réagissent pas à un changement du profil : il n'est pas dans les entrées de FL-20.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-17.a | Le joueur n'a aucun post | « Aucun post pour l’instant » · « Tes posts s’affichent ici. », avec « Créer un post » (F-026, D-035, D-097) : la création d'un post (FL-24) |
| P-17.b | Dessiner l'art de la grille de « Tes posts » prend du temps (D-224) ; l'onglet « Enregistrés » n'a pas cet état (D-331, FL-27) | Anneau centré (D-028) |
| P-17.c | Le dessin de la grille de « Tes posts » échoue | « Tes posts n’ont pas pu être chargés. » avec « Réessayer » (F-062) |
| P-17 | Le joueur descend dans la grille | Les posts suivants se chargent par lots (D-155) |
| P-17 | La tuile d'un post vidéo ou carrousel | Sa première image, immobile, sans signe, comme une photo ; le post s'ouvre en entier sur P-39 (D-344) |
| P-17 | Le joueur touche un de ses posts | Le post s'ouvre en plein écran, comme un résultat de recherche ; glisser passe à ses autres posts ; la flèche retour ramène à P-17, la grille telle quelle (D-316) : c'est P-39 (D-318). Au-delà de ses posts déjà chargés, les suivants se chargent comme dans le fil : « Chargement des posts suivants… », ou « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (F-009.b, D-317) |
| P-39 | Un de ses posts est une vidéo ou un carrousel | La vidéo tourne en boucle, sans son ; le carrousel se fait défiler ; revu, il est à l'image laissée, et la vidéo repart du début (FL-29, D-341, D-342, D-345) |
| P-17 | Geste retour d'Android | P-03, comme sur toute page principale sans flèche retour (D-200) |
| P-19 | Pseudo vidé, ou fait seulement d'espaces | L'ancien pseudo est gardé, sans message (D-099) |
| P-19 | Description vidée | La description est vide sur P-17 (D-099) |
| P-19 | Le pseudo atteint 16 caractères, la description 80 | La saisie s'arrête, sans message (F-056) |
| P-19 | Un champ laissé tel qu'il était prérempli | Il garde son charabia ; seul un champ modifié devient un nouveau charabia, en entier (D-313) |
| P-19 | Des émojis dans la saisie | Gardés tels quels dans le charabia (D-098) |
| P-19 | « Annuler », ou geste retour d'Android | P-17, sans confirmation ; rien ne change (F-005.b, D-200) |
| P-17 | Après « Enregistrer » | Le texte tapé reste visible moins d'1 s, puis le charabia ; personne, le joueur compris, ne peut le relire ensuite (D-098) |
| Partout | Le pseudo ou la photo ont changé | Le nouveau pseudo et la nouvelle photo se voient partout où le joueur paraît (D-249) : voir les manques |
| Fenêtre photo du téléphone | Elle ne demande pas l'accès aux photos | Aucun refus possible ; P-18 n'a pas d'état « accès refusé » (D-210) |
| Fenêtre photo du téléphone | Le joueur annule | Retour à P-18, rien ne change |
| P-18.a | La photo choisie ne peut pas être utilisée | « Cette image n’a pas pu être utilisée. Choisis-en une autre. » ; l'ancienne photo reste (F-058) |
| P-17 | L'art de la nouvelle photo n'est pas prêt après environ 1 s | La vraie photo reste nette jusqu'à ce que l'art soit prêt (D-315) |
| P-17 | Le dessin de l'art échoue | L'ancienne photo revient et P-18 se rouvre sur P-18.a ; rien n'est gardé de la photo choisie (D-315) |
| P-17 | Le joueur n'a encore jamais choisi de photo | Il a déjà une photo en art généré, tirée au hasard à la création du profil (D-314, FL-18) |
| Modification en cours | Appli en arrière-plan, puis de retour | La page est telle quelle ; appli fermée, la saisie non enregistrée de P-19 est perdue |
| Modification en cours | Le temps gratuit finit (F-083) | P-36 couvre la page ; après l'achat, elle revient telle quelle (D-259, FL-21) |
| Fenêtre photo du téléphone | Le temps gratuit finit pendant qu'elle est ouverte | Le joueur la finit ; à son retour, P-36 couvre la page, et après l'achat la photo choisie est appliquée (D-299) |
| P-17 à P-19 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23). La fenêtre photo du téléphone compte comme le jeu (D-287) ; après 4 h sans jouer, les couleurs reviennent (D-288) |

Fin du flow : P-17, avec le nouveau pseudo et la nouvelle description en charabia, et la nouvelle photo en art généré. Le minuteur de P-17 est le flow FL-23 « Les cycles du minuteur de couleur » ; les options (P-20), le flow FL-28 « Régler l'appli ».

### Manques du registre

- Réglé à l'étape 6 : un post, une story, une relation et une conversation renvoient au @ de leur compte, sans copier son pseudo ni sa photo, comme un commentaire et un message (D-249, D-353).
- Réglé à l'étape 6 : le téléphone ne garde qu'une photo de profil ; l'ancienne graine est effacée quand l'art de la nouvelle est prêt (D-315, D-353, SM-E-04).
- Réglé à l'étape 6 : F-058 lit et écrit E-01 et E-04 (D-353).
- D-063 et la description de F-070 disent que la photo de profil se règle sur P-19 ; elle se règle sur P-18 (F-058) : une précision à porter dans le registre.
- Réglé : la question de F-062 (D-316) ; la page du post ouvert depuis le Profil, dessinée : P-39, avec F-009.b et F-010.b (D-317, D-318) ; la photo de départ (D-314) ; le charabia d'un champ non modifié (D-313) ; l'art lent ou raté de la photo (D-315).

## FL-27 Enregistrer et partager un post

Le Joueur (R-02) touche le signet d'un post pour le ranger dans une collection sur P-06 (F-018, F-031), ou sa flèche pour l'envoyer à un ami ou à une autre appli sur P-07 (F-019), puis revient au post. Tout se passe sur le téléphone, sans réseau ni échec d'envoi (D-220, D-239) ; seule l'image envoyée par « Partager ailleurs » quitte le jeu, en art généré (D-224, D-242). Mobile seulement. Décisions : D-043, D-044, D-050, D-057, D-058, D-098, D-118, D-153, D-160, D-161, D-162, D-163, D-200, D-220, D-224, D-239, D-242, D-245, D-246, D-259, D-269, D-270, D-276, D-287, D-299, D-307, D-319, D-320, D-321, D-322, D-323, D-324, D-325, D-326, D-327, D-328, D-331, D-336, D-337, D-341, D-342, D-343, D-344, D-345, D-346, D-347, D-367.

### Entrées

- Le signet (F-018) ou la flèche (F-019) d'un post du fil (P-03), d'un résultat de recherche (P-16, D-050), d'un post envoyé dans une conversation, par un ami ou par le joueur (P-30, D-163, D-346, D-347) ou d'un de ses posts ouvert depuis le Profil (P-39, D-318), ou d'un post enregistré ouvert depuis une collection (P-42, D-327) ; l'onglet « Enregistrés » du Profil (P-17, F-085, D-324) pour revoir ses collections.

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Signet touché | P-03, P-16, P-30, P-39, P-42 → P-06 | F-018 | E-07 (les collections, chacune avec sa pastille de couleur, D-160 ; celle du post encadrée « enregistré », D-057) ; E-03 | — |
| 2. Une collection touchée | P-06 → la page du post | F-018 | E-07 | E-07 : le post y est rangé, une collection au plus (D-057) ; E-03 (nombre d'enregistrements) ; E-03 et E-04 : un post inventé est gardé, avec ses médias (D-351, D-367) |
| 2 bis. La collection déjà choisie touchée | P-06 → la page du post | F-018 | E-07 | E-07 : le post en est retiré ; E-03 (nombre d'enregistrements) |
| 3. « Nouvelle collection » | P-06 | F-031 | — | La saisie du nom, en mémoire (D-320) |
| 4. Le bouton pour créer | P-06 → la page du post | F-031, F-018 | E-07 | E-07 : la collection, nom en charabia (D-320), couleur choisie par l'appli (D-160), le post rangé ou déplacé (D-057) ; E-03 (nombre d'enregistrements) ; E-03 et E-04 : un post inventé est gardé, avec ses médias (D-351, D-367) |
| 5. Croix ou fond assombri | P-06 → la page du post | F-027 | — | — |
| 6. Flèche touchée | P-03, P-16, P-30, P-39, P-42 → P-07 | F-019 | E-09 (les amis, D-246) ; E-10 (l'ordre des derniers échanges, D-321) ; E-01 et E-04 (pseudo et photo de chaque ami) | — |
| 7. Un ami touché | P-07 → la page du post | F-019.a | E-03, E-10 | E-11 (un message avec le post partagé, D-044, D-162) ; E-10 (dernier message et heure) ; E-03 (nombre de partages, D-058) |
| 8. « Partager ailleurs » | P-07 → feuille de partage du téléphone → la page du post | F-019.c | E-03 ; E-04 (l'image à l'écran, D-323) | E-03 (nombre de partages, seulement si une appli est choisie, D-322) |
| 9. Croix ou fond assombri | P-07 → la page du post | F-027 | — | — |
| 10. L'ami répond | P-09, ou aucune | F-041 (le bot) | E-11, E-10 | Comme FL-20, étape 2 (D-270) |
| 11. Onglet « Enregistrés » | P-17 | F-085 | E-07 (les collections et leurs couleurs, D-160) ; E-03 et E-04 (les 4 derniers posts de chaque collection) ; E-09 (les comptes bloqués, D-325) | — |
| 12. Une carte touchée | P-17 → P-40 | F-085 | E-07 ; E-03 et E-04, par lots (D-327) | — |
| 13. Une tuile touchée | P-40 → P-42 | F-085, F-009.c, F-010.c | E-07 (les posts de la collection) ; E-09 (ceux d'un compte bloqué restent cachés, D-325, D-367) ; E-03, E-04 | Comme les étapes 1 à 9 depuis le post |
| 14. « ⋯ » puis « Renommer » | P-40 → P-41 → P-40 | F-086 | E-07 | E-07 : le nom en charabia, émojis gardés, 24 caractères au plus (D-320, D-326) |
| 15. « ⋯ » puis « Supprimer la collection » et « Supprimer » | P-40 → P-41 → P-17 | F-086 | E-07 | E-07 : la collection et l'enregistrement de ses posts ; E-03 (nombre d'enregistrements) |

Suite simple : signet d'un post du fil (F-018) → P-06, « Favoris » seule (D-161) → « Favoris » touchée → P-03, signet plein, « Enregistré dans « Favoris » » 2 s → signet plein touché → P-06, « Favoris » encadrée → « Nouvelle collection » (F-031) → « Chats 🐱 » tapé → le bouton pour créer → P-03, « Enregistré dans « Kazu 🐱 » » : le post a quitté « Favoris » (D-057, D-320). Puis la flèche (F-019) → P-07, « Envoyer à » avec ses amis, le dernier à qui il a parlé d'abord (D-321) → un ami touché (F-019.a) → P-03, « Envoyé à … » 2 s ; la conversation passe en haut de P-08 avec la carte du post (D-162) ; l'ami répond environ 3 fois sur 4 (D-270). Enfin le Profil → onglet « Enregistrés » (F-085) → la carte de « Kazu 🐱 », 1 post → P-40 → sa tuile → P-42, le post en plein écran (D-324, D-327). Les entités suivent les `operations` des features : F-018 lit, écrit et supprime ; F-031 écrit ; F-019 lit et écrit ; F-027 lit ; F-085 lit ; F-086 lit, écrit et supprime.

Le travail de fond de ce flow est le dessin des photos des amis de la rangée et de l'image envoyée par « Partager ailleurs » (D-224). Aucune notification du système ; les bots ne réagissent pas à un enregistrement.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-06 | Premier enregistrement | Seule « Favoris », créée avec le profil (D-161, FL-18) |
| P-06 | Le post est déjà dans une collection | Signet plein ; P-06 s'ouvre sur la collection encadrée « enregistré » ; un tap dessus le retire, « Retiré de … » ; un tap sur une autre l'y déplace, « Enregistré dans … » (D-057) |
| P-06 | « Nouvelle collection » alors que le post est déjà rangé | La collection est créée et le post y est déplacé (D-057, D-320) |
| P-06 | Nom vide, ou fait seulement d'espaces | Le bouton pour créer reste gris : rien ne se crée (D-320) |
| P-06 | Des émojis dans le nom | Gardés tels quels dans le charabia (D-098, D-320) |
| P-06 | Le joueur ferme le panneau pendant la saisie du nom | Rien n'est créé ; le post reste comme il était |
| P-06 | Enregistrer, retirer, créer | Tout de suite, sans anneau ni échec (D-239) ; P-06 n'a ni chargement ni erreur, ses pastilles sont des couleurs, pas de l'art (D-160) |
| P-06 | Un post inventé pour un mot de recherche (D-307) ou par le fil (D-269) | Enregistré comme les autres ; il doit alors être gardé : voir les manques |
| P-06, P-07 | Un carrousel de pause ou un post Inspire / Expire de @fakescrolling | Enregistré ou envoyé comme les autres (D-343). Il s'ouvre sur P-42 ou P-30 avec ses phrases ou son cercle animé, même si l'interrupteur de P-23 est désactivé ; il doit alors être gardé : voir les manques |
| Profil | Revoir ce qu'il a enregistré | L'onglet « Enregistrés » de P-17, une carte par collection → P-40, ses posts en grille → P-42, un post en plein écran (F-085, D-324, D-327) |
| P-06 | Un nom de plus de 24 caractères | On ne peut pas taper plus ; compteur « n/24 » sous le champ (D-326) |
| P-17 | Une collection sans post | Sa carte est à sa couleur avec un signet, « Aucun post » ; ouverte, P-40.a « Aucun post ici » (F-085) |
| P-17 | Dessiner l'art des tuiles d'une carte prend du temps, ou échoue (D-224) | Les cartes s'affichent tout de suite, avec leur couleur, leur nom et leur nombre de posts ; chaque tuile reste à la couleur de la collection tant que son art n'est pas prêt, et la garde si son dessin échoue. L'onglet « Enregistrés » n'a ni anneau ni message d'erreur : P-17.b et P-17.c sont ceux de « Tes posts » (D-331) |
| P-40 | Les posts tardent à se charger, ou le chargement échoue | Anneau centré (P-40.b), puis « Les posts n’ont pas pu être chargés. » avec « Réessayer » (P-40.c), comme « Tes posts » (D-327) |
| P-17, P-40 | Un post enregistré d'un compte ensuite bloqué (D-276) | Caché de sa collection, de sa carte et de son nombre de posts tant que le compte est bloqué ; il revient au déblocage (D-325) |
| P-42 | Le signet d'un post enregistré | P-06, comme ailleurs ; retiré, le post reste affiché jusqu'au retour sur P-40, où il n'est plus (D-324, D-327) |
| P-42 | Un post vidéo ou carrousel | Il se regarde comme dans le fil : la vidéo tourne en boucle, sans son ; le carrousel se fait défiler (FL-29, D-341, D-342, D-345) |
| P-17, P-40 | La tuile d'un post vidéo, carrousel, de pause ou Inspire / Expire | Sa première image, immobile, sans signe : la première phrase sur son fond pastel pour un carrousel de pause, le cercle immobile pour un post Inspire / Expire ; le post s'ouvre en entier sur P-42 (D-344) |
| P-41 | Renommer | Champ prérempli avec le nom, 24 caractères au plus (D-326) ; le nouveau nom devient du charabia, émojis gardés ; la couleur ne change pas (D-320, D-324) |
| P-41 | Supprimer « Favoris » | Impossible : à la place, « « Favoris » ne peut pas être supprimée. » ; P-06 a toujours une collection (D-161, D-324) |
| P-41 | Supprimer une autre collection | Une confirmation ; ses posts ne sont plus enregistrés ; P-17 revient sur « Enregistrés » avec « Collection supprimée. » 2 s (D-324) |
| P-07 | Le joueur n'a aucun ami | La rangée « Envoyer à » est cachée ; seul « Partager ailleurs » reste (D-321) |
| P-07 | Un compte à qui il a seulement demandé d'être ami | Pas dans la rangée (D-246) |
| P-07 | Un post « Amis proches » | Se partage comme les autres (D-245) |
| P-07 | Dessiner les photos des amis prend du temps, ou échoue (D-224) | Anneau centré dans la rangée, puis message sur place avec « Réessayer » (D-043, F-019) |
| P-07 | Un ami touché | P-07 se ferme ; « Envoyé à … » en bas du post 2 s ; envoyé tout de suite, sans échec (D-239) |
| P-07, P-07.b | Un ami écrit au joueur (FL-20), ou un bot accepte son invitation (FL-19), pendant que le panneau est ouvert | La rangée « Envoyer à » ne bouge pas : un tap envoie toujours à l'ami visé. Le nouvel ordre et le nouvel ami se voient à la prochaine ouverture du panneau ; sur P-07.b, la rangée reste cachée jusque-là (D-321, D-328) |
| P-09 | L'ami reçoit le post | Une carte : la photo ronde, le pseudo et le @ de l'auteur, puis l'image du post, sa première image immobile pour une vidéo ou un carrousel (D-344) ; un tap l'ouvre sur P-30 (D-162, D-163) |
| P-30 | Signet ou flèche d'un post ouvert depuis une conversation | P-06 ou P-07 par-dessus le post, comme sur P-16 ; à leur fermeture, P-30 telle quelle, avec « Enregistré dans … », « Envoyé à … » ou « Partagé. » en bas du post 2 s (D-163, D-347) |
| P-09 | Le bot répond, ou non | Environ 3 fois sur 4, de 5 s à 2 min plus tard, après « en train d'écrire » (D-270, FL-20) |
| P-09 | Le joueur bloque ensuite l'auteur du post envoyé (D-276) | La carte devient la case grise « Ce post n’est plus disponible. » (D-153) |
| Feuille de partage | Une appli choisie | « Partagé. » en bas du post 2 s ; un partage de plus (D-058, D-322) |
| Feuille de partage | Fermée sans choisir d'appli | Rien : ni message, ni partage compté (D-322) |
| Feuille de partage | Un carrousel ou une vidéo | Une seule image fixe : celle à l'écran, l'image en cours ou l'instant de la vidéo (D-323) |
| P-07, P-07.b | L'art de l'image à l'écran n'est pas prêt, ou son dessin a échoué (D-224) | « Partager ailleurs » est grisé et ne fait rien au toucher ; il s'active dès que l'art est prêt, panneau ouvert. Si le dessin échoue, il reste grisé jusqu'à la fermeture du panneau, sans message ; une nouvelle ouverture le redessine. « Envoyer à » reste actif (D-336, dessiné sur P-07.c) |
| Feuille de partage | Elle est ouverte par-dessus le jeu | Le minuteur de couleur et le temps gratuit continuent (D-287) ; si le temps gratuit finit, le joueur la finit, puis P-36 couvre la page (D-299) |
| P-06, P-07 | Geste retour d'Android | Le panneau se ferme, comme sa croix (D-200) |
| P-06, P-07 | Le temps gratuit finit (F-083) | P-36 couvre la page ; après l'achat, elle revient telle quelle (D-259, FL-21) |
| P-06, P-07 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23) |
| Panneau ouvert | Appli en arrière-plan, puis de retour | Le panneau est tel quel ; appli fermée, le nom en cours de saisie est perdu |

Fin du flow : la page du post, le signet plein ou vide et les compteurs à jour ; un post envoyé est dans la conversation de l'ami, dont la réponse est le flow FL-20 « La vie des bots ».

### Manques du registre

- Réglé à l'étape 6 : un post enregistré d'un compte bloqué se cache par l'état de sa relation (SM-E-09), sans rien changer à E-07 ; supprimer une collection retire l'enregistrement de ses posts et baisse leur nombre d'enregistrements (D-325, D-353).
- Réglé à l'étape 6 : F-031 lit et écrit E-07, et écrit le nombre d'enregistrements de E-03 (D-353).
- Réglé à l'étape 6 : les nombres d'enregistrements et de partages sont gardés dans E-03, « Partager ailleurs » compris (D-322, D-353).
- Réglé à l'étape 6 : un post inventé, ou de @fakescrolling, est gardé en entier dès qu'il est enregistré ou envoyé (D-351, SM-E-03).
- Réglé : la question de F-031 (D-320) ; la partie « Enregistrés » du Profil (D-319) ; la rangée « Envoyer à » (D-321) ; le partage annulé (D-322) ; l'image partagée (D-323) ; la revue, le renommage et la suppression des collections (D-324, D-327) ; un post enregistré d'un compte bloqué (D-325) ; la longueur du nom d'une collection (D-326) ; la rangée « Envoyer à » figée tant que le panneau est ouvert (D-328) ; les cartes de l'onglet « Enregistrés » sans attendre l'art de leurs tuiles (D-331) ; « Partager ailleurs » grisé tant que l'art du post n'est pas prêt (D-336), dessiné sur P-07.c (D-337).

## FL-28 Régler l'appli

Le Joueur (R-02) touche l'engrenage de son Profil (P-17) pour ouvrir le panneau Options (P-20, F-055). De là, il choisit le thème de l'icône et les carrousels de pause sur P-23 (F-066, F-067), débloque un compte sur P-32 (F-079) depuis Mon compte (P-21), ou efface ses données pour une nouvelle partie (F-063). Tout se passe sur le téléphone, sans réseau (D-220) ; les réglages appartiennent au téléphone (D-103, D-243). Mobile seulement. Décisions : D-004, D-021, D-023, D-027, D-103, D-153, D-176, D-190, D-197, D-200, D-224, D-226, D-227, D-237, D-239, D-243, D-253, D-259, D-260, D-261, D-273, D-276, D-278, D-279, D-287, D-299, D-325, D-338, D-339, D-340, D-352.

### Entrées

- L'engrenage (F-055) de P-17, ouvert par la silhouette du menu du bas (F-025), comme dans FL-26 → P-20.

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Engrenage | P-17 → P-20 | F-055, F-083 | E-19 (la ligne « Débloquer le jeu complet », tant que le jeu n'est pas débloqué, F-083) | — |
| 1 bis. Tap sur la partie assombrie | P-20 → P-17 | F-027.b | — | — |
| 2. « Interface de l'appli » | P-20 → P-23 | F-055, F-002.b | E-17 (le thème et l'interrupteur, D-103) | — |
| 3. Un thème touché | P-23 | F-066, F-002, F-002.b | E-17 | E-17 (thème) ; l'icône de l'écran d'accueil du téléphone change (D-338) |
| 4. Interrupteur « Carrousels de pause » | P-23 | F-067 | E-17 | E-17 (carrousels de pause oui/non) |
| 5. Flèche retour | P-23 → P-20 | F-005 | — | — |
| 6. « Gérer mon compte » | P-20 → P-21 | F-055, F-057.a | E-01 (l'identifiant, D-237) ; E-09 (le nombre de comptes bloqués) | — |
| 7. « Comptes bloqués » | P-21 → P-32 ; P-32.a, P-32.b, P-32.c | F-079 | E-09 (les comptes bloqués) ; E-01 et E-04 (@, pseudo et photo de chacun) | — |
| 8. « Débloquer » | P-32 | F-079 | E-09 | E-09 : le blocage est retiré, sans amitié (D-190, D-340) |
| 9. Flèche retour | P-32 → P-21 | F-005 | — | — |
| 10. « Effacer mes données », puis « Tout effacer » | P-21 → fenêtre de déverrouillage du téléphone → P-27 | F-063 | — | E-01, E-03 à E-12, E-14, E-17 et E-20 (les gestes attendus des bots, D-352) effacés ; E-19 gardé (D-226, D-253) |
| 10 bis. « Annuler » | P-21 | F-063 | — | — |
| 11. Flèche retour | P-21 → P-20 | F-005 | — | — |
| 12. « Débloquer le jeu complet » | P-20 → P-36, avec sa croix | F-083 | E-19 | Comme FL-21 |

Suite simple : engrenage de P-17 (F-055) → P-20 glisse depuis la gauche → « Interface de l'appli » → P-23, Noir cerclé → « Orange » touché → l'aperçu et l'icône de l'écran d'accueil passent au dégradé orange ; sur iPhone, la fenêtre du téléphone dit que l'icône a changé (D-338) → interrupteur « Carrousels de pause » touché, gris → plus de carrousel de pause dans le fil (F-067) → flèche retour → P-20 (D-023) → « Gérer mon compte » → P-21, « Comptes bloqués » 1 → P-32, une ligne → « Débloquer » → la ligne disparaît, P-32.b « Aucun compte bloqué » (D-239) → flèche retour → P-21, « Comptes bloqués » 0. Les entités suivent les `operations` des features : F-066 et F-067 écrivent ; F-002, F-055 et F-057 lisent ; F-079 lit et supprime ; F-063 supprime ; F-083 lit et écrit ; F-005 lit et supprime.

Le travail de fond de ce flow est le changement de l'icône sur l'écran d'accueil (D-338), le dessin des photos des comptes bloqués (D-224) et l'effacement des données (F-063). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-20 | Le jeu est déjà débloqué (E-19) | La ligne « Débloquer le jeu complet » n'est pas là : P-20 n'a que deux lignes (F-083) |
| P-20 | Tap sur la partie assombrie, ou geste retour d'Android | Le panneau glisse vers la gauche, et P-17 revient tel quel (F-027.b, D-200) |
| P-20 | « Débloquer le jeu complet » | P-36 avec sa croix ; la croix, ou le geste retour d'Android, ramène au Profil (D-259). L'achat, et le temps gratuit qui finit pendant que P-36 est ouverte, sont le flow FL-21 (D-279) |
| P-21, P-23 | Flèche retour, ou geste retour d'Android | Le panneau Options se rouvre (D-023, D-200) |
| P-32 | Flèche retour, ou geste retour d'Android | P-21, avec le nouveau nombre de comptes bloqués (D-200) |
| P-23 | Un thème touché | L'aperçu, la case cerclée et l'icône de l'écran d'accueil changent tout de suite, sans « Enregistrer » ; sur iPhone, la fenêtre du téléphone qui le dit s'ouvre, non dessinée (D-197, D-338) |
| P-23 | Le thème déjà choisi touché | Rien ne change, et aucune fenêtre du téléphone (D-338) |
| P-36 | Le thème a changé | L'icône en haut de P-36 suit le thème choisi (F-002, D-339) |
| P-23 | Interrupteur désactivé | Les carrousels de pause disparaissent du fil, ceux déjà chargés compris (F-067, F-012.a) ; les posts Inspire / Expire restent (D-021). Réactivé, ils reviennent dans les posts suivants, tous les 5 à 8 posts |
| P-23 | Un nouveau téléphone, ou une réinstallation | Les réglages reviennent avec la sauvegarde du téléphone ; sans elle, thème Noir et carrousels de pause activés (D-103, D-227, D-243) |
| P-21 | Aucun compte bloqué | La ligne « Comptes bloqués » montre 0 et ouvre P-32.b (F-079) |
| P-32.a | Dessiner les photos des comptes bloqués prend du temps (D-224) | Anneau centré sous le titre (F-079) |
| P-32.c | Leur dessin échoue | « La liste n’a pas pu être chargée. » avec « Réessayer » (D-027, D-239) |
| P-32.b | Aucun compte bloqué | « Aucun compte bloqué » · « Tu peux bloquer un compte depuis une conversation ou depuis « Ajouter un ami ». » ; la phrase sur ce que fait un blocage n'est pas là (F-079) |
| P-32 | « Débloquer » | Tout de suite, sans confirmation ni échec : la ligne disparaît (D-190, D-239) ; après le dernier compte, P-32.b |
| Après « Débloquer » | Le compte débloqué | Il redevient un compte fictif inconnu : ses posts reviennent dans le fil et la recherche, ceux que le joueur avait enregistrés dans leur collection, et un de ses posts envoyé dans une conversation se montre de nouveau ; sur P-11, « Ajouter » ; il peut de nouveau inviter le joueur (FL-20). L'amitié, la conversation, les likes, les commentaires, les identifications et les invitations effacés au blocage ne reviennent pas (D-190, D-325, D-340) |
| P-21 | « Effacer mes données » | La confirmation « Tout effacer ? » ; « Annuler » la ferme, rien n'est effacé (D-237) |
| Fenêtre de déverrouillage | Annulée ou ratée | La confirmation reste ouverte, rien n'est effacé, aucun message (D-176) |
| Fenêtre de déverrouillage | Le téléphone n'a pas de verrouillage | L'effacement part sans cette étape (D-176) |
| P-21.a | L'effacement échoue | Dans la confirmation : « Tes données n’ont pas pu être effacées. Rien n’a été effacé. » avec « Réessayer » (D-237) |
| Après l'effacement | Une nouvelle partie | P-27 s'ouvre (FL-18) ; le temps gratuit passé et le déblocage restent (E-19, D-253) ; le minuteur de couleur repart avec le nouveau profil (FL-23) ; le thème revient à Noir, sur l'écran d'accueil aussi, et les carrousels de pause sont réactivés (D-243, D-338) |
| Fenêtre de déverrouillage | Le temps gratuit finit pendant qu'elle est ouverte | Le joueur la finit. Si l'effacement est parti, P-27 s'ouvre, que P-36 ne couvre jamais (D-261) ; sinon, P-36 couvre P-21 à son retour (D-299) |
| P-20, P-21, P-23, P-32 | Le temps gratuit finit (F-083) | P-36 couvre la page ; après l'achat, elle revient telle quelle (D-259, FL-21) |
| P-20, P-21, P-23, P-32 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23) ; la fenêtre de déverrouillage compte comme le jeu (D-287). Tant que P-36 est ouverte depuis P-20, il est arrêté (D-278) |
| Réglage en cours | Appli en arrière-plan, puis de retour | La page est telle quelle ; ce qui a déjà été touché est gardé |

Fin du flow : P-17, ou P-27 après « Effacer mes données ». Les réglages de P-23 valent tout de suite : l'icône de l'écran d'accueil et de P-36, et le fil (FL-20).

### Manques du registre

- Réglé à l'étape 6 : F-066 et F-067 lisent et écrivent E-17 (D-353).
- Les lignes « Gérer mon compte » et « Interface de l'appli » de P-20 ne sont décrites dans aucune feature : F-055 ne dit que l'engrenage et le panneau. Une précision à porter dans F-055.
- Réglé à l'étape 6 : débloquer efface la relation (E-09), et le compte redevient inconnu (D-340, D-353, SM-E-09).
- Le changement de l'icône de l'écran d'accueil (D-338) : comment chaque téléphone le permet (icônes de rechange sur iPhone, alias d'activité sur Android), et ce que le joueur voit pendant le changement sur Android, à voir à l'étape 8.
- Réglé : la question de F-066 (D-338) ; l'icône de P-36 (D-339) ; ce que devient un compte débloqué (D-340).

## FL-29 Regarder un post en entier

Le Joueur (R-02) regarde un post vidéo (F-011), fait défiler les images d'un carrousel (F-012), lit un carrousel de pause (F-012.a) ou suit un post Inspire / Expire (F-014), dans le fil (P-03) ou sur un post ouvert depuis la recherche (P-16), une conversation (P-30), le Profil (P-39) ou une collection (P-42). Tout se passe sur le téléphone, sans réseau (D-220) ; les images et les vidéos sont de l'art généré, dessiné par le téléphone (D-086, D-224). Mobile seulement. Décisions : D-002, D-021, D-022, D-043, D-049, D-086, D-126, D-130, D-132, D-162, D-163, D-167, D-170, D-200, D-220, D-224, D-259, D-269, D-307, D-318, D-327, D-341, D-342, D-343, D-344, D-345, D-348, D-350.

### Entrées

- Un post vidéo, carrousel, carrousel de pause ou Inspire / Expire qui arrive à l'écran : dans le fil (P-03, F-009), parmi les résultats d'une recherche (P-16, FL-25), reçu dans une conversation (P-30, D-163), parmi ses posts (P-39, FL-26) ou parmi ses posts enregistrés (P-42, FL-27).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Un post vidéo à l'écran | P-03, P-16, P-30, P-39, P-42 | F-011 | E-03 (type vidéo) ; E-04 (graine, algorithme, durée de la vidéo) | — |
| 2. La vidéo arrive à sa fin | La même page | F-011 | E-04 (durée de la vidéo) | — : elle repart du début, sa ligne de progression vide |
| 3. Glisser à gauche ou à droite sur un carrousel | P-03, P-16, P-30, P-39, P-42 | F-012 | E-03 (type carrousel) ; E-04 (rang dans le carrousel, graine, algorithme) | — : l'image affichée et ses points, en mémoire |
| 4. Une vidéo du carrousel affichée | La même page | F-012, F-011 | E-04 (durée de la vidéo) | — (D-167, D-170) |
| 5. Un carrousel de pause, tous les 5 à 8 posts du fil | P-03 | F-012.a | E-17 (carrousels de pause oui/non) ; E-03 (type pause) | — |
| 6. Un post Inspire / Expire, environ 1 post sur 8 | P-03 | F-014 | E-03 (type inspire-expire) | — |
| 7. Glisser vers le haut ou le bas | P-03, P-16, P-39, P-42 → le post suivant ou précédent | F-009 | E-03 | — : la vidéo quittée s'arrête (D-342) |
| 8. Retour sur un post déjà vu | La même page | F-011, F-012 | E-03, E-04 | — : la vidéo repart du début ; le carrousel est à l'image laissée (D-342) |

Suite simple : P-03 → un post vidéo : ses formes bougent en boucle, la fine ligne blanche se remplit au-dessus du menu, puis repart (F-011) → glisser vers le haut → un carrousel de 4 images, le premier point plein (F-012) → glisser à gauche → l'image 2, une vidéo, qui joue (D-167) → glisser à droite, puis de nouveau à gauche → la vidéo repart du début (D-170) → glisser vers le haut, quelques posts plus loin → un carrousel de pause de @fakescrolling : « Pose ton téléphone. », puis trois autres phrases, chacune sur son fond pastel (F-012.a) → un post Inspire / Expire : le cercle grandit avec « Inspire », rétrécit avec « Expire », en 8 s (F-014) → glisser vers le bas jusqu'au carrousel → il est à l'image laissée (D-342). Les entités suivent les `operations` des features : F-009, F-011, F-012 et F-014 lisent.

Le travail de fond de ce flow est le dessin de l'art des vidéos et des images, sur le téléphone, à 60 images par seconde (D-126, D-132, D-224). Aucune notification du système. Rien n'est écrit : regarder un post ne change ni ses compteurs ni le fil.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-03, P-16, P-30, P-39, P-42 | Un tap sur une vidéo | Rien ; deux taps likent le post (F-016.a). Ni pause, ni déplacement dans la vidéo, ni son (D-341) |
| P-03, P-16, P-30, P-39, P-42 | Toucher ou glisser la ligne de progression | Rien : elle ne se fait pas glisser (D-341) |
| P-03, P-16, P-39, P-42 | Le joueur passe au post suivant, puis revient | La vidéo s'est arrêtée ; elle repart du début, sa ligne vide (D-342) |
| P-03, P-16, P-39, P-42 | Un carrousel quitté puis revu | Il est à l'image où le joueur l'a laissé ; si c'est une vidéo, elle repart du début (D-170, D-342) |
| P-03, P-16, P-30, P-39, P-42 | Glisser au-delà de la première ou de la dernière image d'un carrousel | Rien : le carrousel ne boucle pas et reste sur son image, comme dans la maquette |
| P-03, P-16, P-30, P-39, P-42 | Un carrousel du joueur | Toutes les photos et vidéos qu'il a choisies, de 2 à 10, dans l'ordre du choix, un point chacune ; un carrousel inventé par le téléphone en a 3 à 5 (D-348) |
| P-03, P-16, P-30, P-39, P-42 | Le téléphone demande moins d'animations | La vidéo reste immobile, sa ligne aussi ; le cercle Inspire / Expire est figé, avec « Inspire » (D-130) |
| P-03 | L'art d'un post vidéo ou carrousel tarde, ou son dessin échoue (D-224) | Comme tout post du fil : il arrive avec son lot de 8 posts, après l'anneau de P-03.a, ou « Réessayer » sur P-03.b (F-009) ; voir les manques |
| P-16, P-30, P-39, P-42 | L'art du post tarde, ou son dessin échoue (D-224) | Les états de chaque page : P-16 et P-39 comme le fil (FL-25, FL-26), P-42 comme P-40 (FL-27), P-30 avec l'anneau puis « Réessayer » de F-075 (D-043) |
| P-03 | Interrupteur « Carrousels de pause » désactivé (F-067) | Plus de carrousel de pause dans le fil, ceux déjà chargés compris (FL-28) ; les posts Inspire / Expire restent (D-021) |
| P-03 | Le rythme des posts de @fakescrolling | Un carrousel de pause tous les 5 à 8 posts, un post Inspire / Expire environ 1 sur 8, posts inventés près de la fin du fil compris (D-269) |
| P-16, P-39, P-42 | Les posts qui suivent | Ni carrousel de pause ni Inspire / Expire glissés entre eux : ce sont les 18 résultats (F-009.a), ses posts (F-009.b) ou ceux de la collection (F-009.c) |
| P-15, P-16 | Une recherche | Ne montre jamais un carrousel de pause ni un post Inspire / Expire (D-307, D-343) |
| P-03 | Un carrousel de pause ou un post Inspire / Expire | Like, commentaires, enregistrement et partage comme tout post (D-343) ; l'enregistrement et le partage sont dans FL-27 |
| P-30, P-42 | Un carrousel de pause ou un post Inspire / Expire envoyé ou enregistré | Il s'ouvre avec ses phrases ou son cercle animé, même si l'interrupteur de P-23 est désactivé (D-343) |
| P-09, P-15, P-17, P-40 | La tuile ou la carte d'un post vidéo, carrousel, de pause ou Inspire / Expire | Sa première image, immobile, sans signe ; le post s'ouvre en entier au toucher (D-162, D-344) |
| P-03, P-16, P-30, P-39, P-42 | Le minuteur de couleur | Les vidéos, les carrousels et le cercle se grisent comme le reste (F-024, FL-23) |
| P-03, P-16, P-30, P-39, P-42 | Le temps gratuit finit (F-083) | P-36 couvre la page ; après l'achat, elle revient telle quelle, et la vidéo repart du début (D-259, D-342, FL-21) |
| P-03, P-16, P-30, P-39, P-42 | Appli en arrière-plan, puis de retour | La page est telle quelle ; la vidéo repart du début (D-342) |
| P-03 | Geste retour d'Android | Le joueur quitte l'appli (D-200) |
| P-16, P-30, P-39, P-42 | Flèche retour, ou geste retour d'Android | P-15, P-09, P-17 ou P-40, telle quelle (F-005, D-163, D-200, D-318, D-327) |

Fin du flow : le post suivant, ou la page d'où le post s'est ouvert ; rien n'a changé dans les données du joueur.

### Manques du registre

- Réglé à l'étape 6 : il est gardé avec ses phrases ou sa couleur dès qu'il est enregistré ou envoyé (D-351, SM-E-03).
- Dessiner toutes les images d'un carrousel et toute une vidéo avant de montrer le post, ou seulement l'image à l'écran : à voir à l'étape 8 avec D-126 (posts suivants en 0,5 s, défilement à 60 images par seconde).
- Ce que l'art généré fait d'une vidéo (ses briques, son mouvement) reste ouvert dans F-042.
- Réglé : la question de F-011 (D-341) ; la vidéo qui revient à l'écran (D-342) ; les posts de @fakescrolling, et F-012.a et F-014 sur P-30 et P-42 (D-343) ; les tuiles des vidéos et des carrousels (D-344) ; F-011 et F-012 sur P-16, P-30, P-39 et P-42 (D-345) ; la question de F-012, le carrousel du joueur (D-348) ; deux taps likent aussi sur P-30 (D-350).

## FL-30 Discuter dans une conversation

Le Joueur (R-02) retrouve une discussion sur P-08 avec la loupe (F-033), l'ouvre sur P-09, cite un message en le glissant vers la droite (F-040) avant d'écrire (F-041, F-042), et ouvre en plein écran sur P-30 un post envoyé dans la conversation (F-075), puis revient à P-09. Seuls ses amis, des bots, ont une conversation avec lui (D-082, D-222). Tout se passe sur le téléphone, sans réseau ni échec d'envoi (D-220, D-239). Mobile seulement. Décisions : D-014, D-035, D-043, D-071, D-082, D-083, D-085, D-153, D-162, D-163, D-186, D-190, D-200, D-220, D-222, D-224, D-239, D-259, D-269, D-270, D-272, D-273, D-276, D-277, D-287, D-299, D-325, D-343, D-345, D-346, D-347, D-350, D-367, D-369.

### Entrées

- L'icône Messages du menu du bas (F-025), sur toute page qui a ce menu → P-08.
- Une conversation qu'un autre flow amène : celle d'un nouvel ami (FL-19), un message d'un ami (FL-20), la story d'un ami (FL-22).
- La carte d'un post dans P-09 : un post que le joueur a envoyé (FL-27) ou qu'un ami lui a envoyé (D-346).

### Séquence

| Étape | Page | Feature | Entités lues | Entités écrites |
| --- | --- | --- | --- | --- |
| 1. Ouverture de Messages | Une page avec le menu du bas → P-08 | F-025, F-037 | E-10 (dernier message, heure, lu / non lu) ; E-01 et E-04 (pseudo et photo de chaque ami) | — |
| 2. Loupe touchée | P-08 | F-033 | — | — : le champ « Rechercher » s'ouvre sous le titre |
| 3. Saisie | P-08 | F-033 | E-10 (le contact) ; E-01 (pseudo, @) | — : la liste filtrée, en mémoire ; rien n'est gardé de la saisie |
| 4. Une discussion touchée | P-08 → P-09 | F-037, F-038 | E-10 ; E-11 (les messages en charabia, D-083) ; E-20 (« en train d'écrire » avant une réponse prévue, D-270, D-367) ; E-01 et E-04 (pseudo, photo, art des photos) ; E-03 et E-04 (les posts des cartes, D-162) | E-10 (lue, D-085) |
| 5. Glisser un message vers la droite | P-09 | F-040 | E-11 (le message à citer) | — : le bandeau « Réponse à … », en mémoire |
| 6. Croix du bandeau | P-09 | F-040 | — | — : la citation est annulée |
| 7. « Envoyer », ou l'icône image puis une photo choisie dans la fenêtre photo du téléphone (D-369) | P-09 | F-041, F-042, F-040 | E-11 | E-11 (le message en charabia ou la photo en graine, avec le message cité s'il y en a un) ; E-10 (dernier message, heure, non lu chez l'ami, D-085) |
| 8. L'ami répond, ou non | P-09 | F-041 (le bot), F-038 | E-20 (« en train d'écrire » avant la réponse prévue, D-270, D-367) ; E-11, E-10 | Comme FL-20, étape 2 (D-270, D-277) |
| 9. La carte d'un post touchée | P-09 → P-30 | F-075 | E-11 (le post partagé) ; E-03 ; E-04 ; E-01 (l'auteur) ; E-09 (son auteur bloqué : la case grise, rien ne s'ouvre, D-153, D-325, D-367) | — |
| 10. Cœur, ou deux taps | P-30 | F-016, F-016.a | E-06, E-03, E-01 (l'@ du joueur, D-367) | E-06 ; le nombre de likes de E-03 |
| 11. Bulle, signet ou flèche | P-30 → P-05, P-06 ou P-07 → P-30 | F-017, F-030, F-018, F-031, F-019 | Comme FL-25, étape 9, et FL-27 | Comme FL-25, étape 9, et FL-27 (D-347) |
| 12. Flèche « Retour à la conversation » | P-30 → P-09 | F-005 | — | — |
| 13. Flèche retour | P-09 → P-08 | F-005 | — | — : une citation en cours est annulée |

Suite simple : Messages (F-025) → P-08, ses discussions → loupe (F-033) → « lea » tapé → il ne reste que la discussion de @lea.k → un tap (F-037) → P-09, la conversation passe en lu → la dernière bulle grise de Léa glissée vers la droite (F-040) → bandeau « Réponse à Léa » avec le début de son message → « On se voit ce soir ? » tapé → « Envoyer » (F-041) → la bulle verte part, avec au-dessus la petite bulle « Léa : … » ; moins d'1 s plus tard, le texte devient du charabia (D-083) → « en train d'écrire », puis la réponse de Léa, environ 3 fois sur 4 (D-270) → un tap sur la carte du post qu'elle a envoyé la veille (D-346, F-075) → P-30, le post en plein écran → deux taps, le cœur devient rose (F-016.a) → flèche → P-09, telle quelle → flèche → P-08, toujours filtrée sur « lea ». Les entités suivent les `operations` des features : F-033 et F-075 lisent ; F-037 et F-038 lisent et écrivent ; F-040, F-041 et F-042 écrivent.

Le travail de fond de ce flow est le dessin de l'art des photos, des cartes et du post de P-30 (D-224), et la réponse des bots (FL-20). Aucune notification du système.

### Points de décision et erreurs

| Où | Cas | Suite |
| --- | --- | --- |
| P-08 | Ce que trouve la loupe | Les discussions dont le pseudo ou le @ contient la saisie, sans tenir compte des majuscules ni d'un @ tapé devant, comme dans la maquette. La rangée de stories ne change pas (F-033, D-014) |
| P-08 | Aucune discussion ne correspond | La liste est vide, sans message (F-033) |
| P-08 | La loupe touchée de nouveau | Le champ se ferme et se vide ; toutes les discussions reviennent |
| P-08 | Retour d'une conversation ouverte depuis une recherche | Le champ et la liste filtrée sont tels quels, comme dans la maquette ; quitter Messages par le menu du bas les ferme |
| P-08 | Un ami écrit pendant une recherche | Sa discussion remonte, en gras avec le point bleu, si elle correspond à la saisie (F-037, D-085, D-272) |
| P-08 | Le joueur n'a aucun ami | P-08.a « Aucune discussion » avec « Ajouter un ami » (D-035) → FL-19 |
| P-08, P-09 | Lire la liste ou la conversation tarde, ou échoue (D-239) | Anneau centré (P-08.c, P-09.a), puis le message avec « Réessayer » (P-08.d, P-09.d) |
| P-09 | Conversation d'un nouvel ami, sans message | P-09.b « Aucun message » (D-071) ; rien à citer |
| P-09 | Ce qu'on peut citer | Tout message, de l'ami ou du joueur : un texte, une photo (« Photo »), une carte de post (« Post »), la case grise comprise. Le bandeau dit « Réponse à » et le prénom de l'ami, ou « toi », avec le début du message, 40 caractères au plus, comme dans la maquette |
| P-09 | Glisser moins loin que le seuil, ou vers la gauche | La bulle revient à sa place ; rien n'est cité |
| P-09 | Un autre message glissé, bandeau ouvert | Il remplace le premier dans le bandeau |
| P-09 | Le message cité | En charabia, comme il s'affiche (D-083) ; un tap sur la petite bulle citée ne fait rien, comme dans la maquette |
| P-09 | Une photo envoyée, bandeau ouvert | Elle porte la citation, comme un texte (F-042) ; elle vient de la fenêtre photo du téléphone (D-369) |
| Fenêtre photo du téléphone | Elle ne demande pas l'accès aux photos | Aucun refus possible ; P-09 n'a pas d'état « accès refusé » (D-369) |
| Fenêtre photo du téléphone | Le joueur annule | Retour à P-09, rien n'est envoyé (D-369) |
| Fenêtre photo du téléphone | Le minuteur de couleur et le temps gratuit | Ils comptent, comme sur les pages de l'appli (D-287) |
| Fenêtre photo du téléphone | Le temps gratuit finit pendant qu'elle est ouverte | Le joueur la finit, et la photo choisie part dans la conversation ; à son retour, P-36 couvre P-09, et après l'achat P-09 revient avec la photo envoyée (D-299, D-369) |
| P-09 | Envoyer | Tout de suite, sans anneau ni échec (D-239) |
| P-09 | Le bot répond à un message qui en cite un autre | Comme à tout message (D-270, D-277) ; le bot ne cite jamais, comme dans la maquette |
| P-09 | Un ami écrit pendant que P-09 est ouverte | « En train d'écrire », puis sa bulle ; la conversation reste lue (D-085, FL-20) |
| P-09 | Un ami envoie un post (D-346) | Une carte à gauche, comme un message ; hors de P-09, sa discussion passe en gras avec le point bleu sur P-08 (D-085) |
| P-09 | La carte d'un post que le joueur a envoyé (FL-27) | À droite ; un tap l'ouvre aussi sur P-30 (D-162, D-163) |
| P-09 | La case grise « Ce post n’est plus disponible. » | Rien ne s'ouvre au toucher (D-153) ; elle remplace la carte quand le joueur bloque l'auteur du post (D-276) |
| P-09 | « ⋯ » puis « Retirer de mes amis » ou « Bloquer » (P-31) | La conversation est effacée ; retour à P-08 sans elle (F-077, F-078, D-186, D-190) |
| P-09 | La photo cerclée de l'ami | P-10, sa story (F-036, FL-22) |
| P-30 | L'art du post tarde, ou son dessin échoue (D-224) | Anneau centré, puis message sur place avec « Réessayer » (F-075, D-043), non dessinés |
| P-30 | Glisser vers le haut ou le bas | Rien : le post est seul (D-163). Une vidéo ou un carrousel s'y regarde comme dans le fil (FL-29, D-345) |
| P-30 | Bulle, signet ou flèche | P-05, P-06 ou P-07 par-dessus le post ; à leur fermeture, P-30 telle quelle, avec « Enregistré dans … », « Envoyé à … » ou « Partagé. » en bas 2 s (D-163, D-347, FL-27) |
| P-30 | Le post envoyé à l'ami de cette conversation | Sa carte s'ajoute à la conversation, vue au retour sur P-09 (FL-27) |
| P-30 | La photo ou le pseudo de l'auteur | Rien : ils ne s'ouvrent pas, comme dans la maquette |
| P-30 | Un carrousel de pause ou un post Inspire / Expire | Il s'ouvre avec ses phrases ou son cercle animé (D-343) |
| P-08, P-09, P-30 | Le minuteur de couleur | Ces pages se grisent comme les autres (F-024, FL-23) |
| P-08, P-09, P-30 | Le temps gratuit finit (F-083) | P-36 couvre la page ; après l'achat, elle revient telle quelle, texte tapé et citation compris (D-259, FL-21) |
| P-08, P-09, P-30 | Appli en arrière-plan, puis de retour | La page est telle quelle ; appli fermée, le texte tapé et la citation sont perdus |
| P-30, P-09 | Geste retour d'Android | P-09, puis P-08, comme la flèche (D-200) |
| P-08 | Geste retour d'Android | P-03, comme sur toute page principale (D-200) |

Fin du flow : P-08 ou P-09 ; les messages envoyés et la conversation lue sont gardés sur le téléphone ; les réponses des amis sont le flow FL-20 « La vie des bots ».

### Manques du registre

- Réglé à l'étape 6 : le message cité est un renvoi au message de la même conversation, et F-040 lit et écrit E-11 (D-353).
- Réglé à l'étape 6 : un post envoyé dans une conversation est gardé dès l'envoi (D-351, SM-E-03).
- Réglé : la question de F-075 (D-347) ; celle de F-042 sur le choix de la photo (D-369) ; les posts qu'un ami envoie de lui-même (D-346) ; le like par deux taps sur P-30 (D-350).
- D-299 nomme la fenêtre photo de la photo de profil (D-210), pas celle d'une conversation (D-369), que sa règle couvre aussi : une précision à porter dans le registre.

## Diagrammes d'états

Étape 6. Pour chaque entité qui passe par plusieurs états : ses états, les passages permis entre eux et ce qui déclenche chacun, tirés des flows FL-18 à FL-30. Un diagramme porte l'ID de son entité, comme le veut la méthode : SM-E-03 est celui de E-03. Ceux d'avant le jeu hors ligne, retirés par D-220, décrivaient l'appli en ligne et ne valent plus : chaque diagramme ci-dessous remplace celui de la même entité sous le même ID (D-354). Un seul téléphone joue (D-227, D-230) : il n'y a pas de modèle de synchronisation. Ce que gardent les entités est dans D-353 ; quand un post inventé est gardé, dans D-351 ; les gestes attendus des bots, dans D-352. « — » est l'absence : avant la création, ou après l'effacement.

| Entité | Diagramme | Modèle TLA+ | Pourquoi |
| --- | --- | --- | --- |
| E-03 Post | SM-E-03 | Non | Des passages simples, sans course entre un geste du joueur et le temps |
| E-04 Média | SM-E-04 | Non | L'art n'est pas un état : il se redessine à partir de la graine (D-224) |
| E-08 Notification | SM-E-08 | Non | Deux états |
| E-09 Relation d'amitié | SM-E-09 | Oui, avec les gestes de E-20 : SM\_E\_09.tla | L'acceptation par le bot arrive en fond pendant que le joueur annule, bloque, accepte une invitation ou efface ses données (D-256, D-265, D-073) |
| E-10 Conversation | SM-E-10 | Non | Trois états, un seul lecteur (D-329) |
| E-12 Story | SM-E-12 | Non | La fin pendant la lecture se règle à l'écran (D-234) |
| E-14 Minuteur de couleur | SM-E-14 | Oui : SM\_E\_14.tla | Le temps compte selon le premier plan et P-36, la durée change en cours de cycle, et 4 h sans jouer remettent tout à zéro (D-278, D-286, D-288) |
| E-19 Déblocage du jeu | SM-E-19 | Oui : `SM_E_19.tla` | Le store répond à tout moment : achat, paiement en attente, remboursement, pas de réponse (D-280) |
| E-20 Geste attendu | SM-E-20 | Dans le modèle de SM-E-09 | Un geste est joué une fois au plus, et jamais après son annulation |

Les modèles TLA+ sont dans `docs/system-design/`, un `.tla` et son `.cfg` chacun ; TLC les vérifie en CI (`.github/workflows/tla-models.yml`). Écrits : `SM_E_09.tla`, avec SM-E-20 ; `SM_E_14.tla` ; `SM_E_19.tla`. Chacun vérifie des règles nommées d'après une règle métier (BR) d'une spec de feature ou de la page transverse (L6-04) : chaque règle porte le nom de sa BR, écrite dans la spec de sa feature (docs/features/) ou dans la page transverse (docs/cross-cutting.md), et listée sous son diagramme.

### SM-E-03 Post

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Brouillon | Le post en cours de création, en mémoire seulement : médias, légende lisible, destination, personnes, lieu, audience (D-135, D-353) | P-12, P-13, P-24 à P-26, P-28 |
| Inventé | Un post que le téléphone invente et ne garde pas : compte fictif inconnu dans le fil (D-269) ou pour un mot (D-307), carrousel de pause ou Inspire / Expire de @fakescrolling (D-343). Sa graine le recompose à l'identique (D-351) | P-03, P-15, P-16 |
| Gardé | Sur le téléphone, avec tous ses champs | Partout où il paraît |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Brouillon | Premier choix sur la création ouverte (P-12) : médias (F-044, F-046), légende, destination, personnes, lieu ou audience (F-047, F-068, F-048, F-049, F-050) ; la création ouverte sans rien choisir ne garde rien (D-353) | FL-24 |
| Brouillon | — | Croix ou geste retour d'Android sur P-12 (F-005.a, D-045) ; appli fermée (D-135) | FL-24 |
| Brouillon | Gardé | « Partager dans le fil » (F-051), même avant que l'art soit prêt (D-291) | FL-24 |
| — | Gardé | Un ami publie un post : F-051 joué par le téléphone, un geste de E-20 (D-273, D-275) | FL-20 |
| — | Inventé | Le fil arrive près de sa fin (F-009, F-051 au nom des comptes fictifs, D-269) ; une recherche (F-052, D-307) ; le rythme de @fakescrolling (F-012.a, F-014) | FL-20, FL-25, FL-29 |
| Inventé | — | Il n'est plus montré : le fil se recharge, l'appli se ferme ; la même recherche le recompose (D-351) | FL-25 |
| Inventé | Gardé | Le joueur le like (F-016), le commente (F-030), l'enregistre (F-018) ou le partage (F-019) ; un ami le lui envoie (D-346) | FL-25, FL-27, FL-29, FL-30 |
| Gardé | Gardé | Ses nombres changent : likes (F-016), commentaires (F-030), enregistrements (F-018, F-031, F-086), partages (F-019, D-322) ; réactions des bots (E-20, D-271) | FL-20, FL-25, FL-27 |
| Gardé | — | « Effacer mes données » (F-063) | FL-28 |

```mermaid
stateDiagram-v2
  state "Brouillon" as B
  state "Inventé" as I
  state "Gardé" as G
  [*] --> B: premier choix, F-044, F-046 à F-050, F-068
  B --> [*]: F-005.a, appli fermée
  B --> G: F-051
  [*] --> G: F-051 joué pour un ami
  [*] --> I: F-009, F-052, F-012.a, F-014
  I --> [*]: plus montré
  I --> G: F-016, F-030, F-018, F-019, envoyé par un ami
  G --> [*]: F-063
```

Un post gardé le reste si le joueur retire son like ou son enregistrement (D-351). Le joueur ne peut pas supprimer un post. « Caché » n'est pas un état du post : un post d'un compte bloqué se cache tant que sa relation (SM-E-09) est Bloqué, et revient au déblocage (D-276, D-325, D-340) ; envoyé dans une conversation, il y devient « Ce post n'est plus disponible. » (D-153).

### SM-E-04 Média

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Brouillon | Une photo ou une vidéo choisie ou prise pour un post ou une story, ou une photo de profil choisie dont l'art n'est pas prêt : en mémoire (D-135, D-315) | P-12, P-13, P-17 |
| Rattaché | Gardé avec son post (E-03), sa story (E-12), son message (E-11) ou le profil (E-01) | Partout où il paraît |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Brouillon | Choisie (F-044) ou prise (F-046, F-046.a) ; photo de profil choisie (F-058) | FL-24, FL-26 |
| Brouillon | — | Retirée de la sélection (F-044) ; brouillon abandonné (F-005.a) ou appli fermée (D-135) ; art de la photo de profil raté, l'ancienne reste (D-315) | FL-24, FL-26 |
| Brouillon | Rattaché | Publication (F-051, D-291) ; art de la nouvelle photo de profil prêt (F-058, D-315) | FL-24, FL-26 |
| — | Rattaché | Photo choisie dans la fenêtre photo du téléphone et envoyée dans une conversation, sans brouillon ; la fenêtre annulée ne crée rien (F-042, D-369) ; photo de profil de départ (F-070, D-314) ; médias d'un post ou d'une story d'un ami, ou d'un post inventé qui devient gardé (F-051, D-351) | FL-18, FL-20, FL-30 |
| Rattaché | — | Fin de sa story (F-036, D-234) ; story d'un ami retiré ou bloqué, photo d'un message effacé avec sa conversation (F-077, F-078) ; ancienne photo de profil, quand l'art de la nouvelle est prêt (D-353) ; « Effacer mes données » (F-063) | FL-22, FL-26, FL-28 |

L'art (en préparation, prêt, raté) n'est pas un état du média : le téléphone le dessine à partir de la graine chaque fois qu'il le montre (D-224) ; ses attentes et ses échecs sont des états de pages (P-03.a, P-03.b, P-10.a, P-10.b…). Les médias d'un post inventé vivent et s'oublient avec lui.

Le média ne lit la photo ou la vidéo du téléphone qu'une fois, quand elle est choisie ou prise : le téléphone en tire alors sa graine et, pour une vidéo, sa durée (D-224, D-232, D-362). La grille et les albums de P-12 demandent l'accès aux photos, et ne montrent que celles que le joueur partage avec l'appli si l'accès est limité (F-044, F-045, D-368) ; la fenêtre photo d'une conversation ou de la photo de profil ne le demande pas (D-210, D-369). Un accès changé ensuite dans les réglages du téléphone ne change l'état d'aucun média : le brouillon est là au retour, comme après tout passage en arrière-plan (D-135), et ne se perd que si le téléphone ferme l'appli.

### SM-E-08 Notification

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Non vue | Comptée dans la pastille de la cloche (D-106) | P-03, P-04 |
| Vue | Plus comptée | P-04 |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Non vue | Un bot accepte une demande ou invite le joueur (F-034 joué), like ou commente un post du joueur (F-016, F-030 joués), l'identifie (F-051 joué, D-293) : un geste de E-20 | FL-19, FL-20 |
| Non vue | Vue | Ouverture de P-04 (F-022, D-106) | FL-19, FL-20 |
| Non vue, Vue | — | Invitation acceptée par « Ajouter » (F-034, D-073) ou refusée (F-028.a) ; compte bloqué (F-078, D-190) ; contenu effacé, comme une story finie (D-148) ; « Effacer mes données » (F-063) | FL-19, FL-20, FL-22, FL-28 |

### SM-E-09 Relation d'amitié

Sans relation, un compte fictif est inconnu : rien n'est gardé de lui (D-258).

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Demandé | Le joueur a demandé ; un geste « accepter » attend dans E-20 (D-264, D-352) | P-11 « Demandé » |
| En attente | Le bot a invité le joueur ; 3 au plus (D-273) | P-04 avec « Accepter » et « Refuser » (D-330) ; P-11 « Ajouter » |
| Ami | Avec « ami proche » oui ou non (D-060) | P-08, P-09, P-11 « Ami », P-07 rangée « Envoyer à », P-24, P-28 |
| Bloqué | Le joueur a bloqué le compte (D-190) | P-11 « Bloqué », P-32 |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Demandé | « Ajouter » (F-034) : un geste « accepter » de 5 s à 5 min plus tard (D-264) | FL-19 |
| Demandé | — | Tap sur « Demandé » (F-034.a) : le geste est annulé (D-256) | FL-19 |
| Demandé | Ami | Le moment du geste « accepter » arrive, appli ouverte ou au retour (F-034 joué, D-255, D-265) : conversation vide (E-10), notification (E-08) | FL-19 |
| — | En attente | Un bot invite le joueur, si moins de 3 attendent (F-034 joué, D-273) : notification | FL-20 |
| En attente | Ami | « Accepter » (F-028) ; « Ajouter » sur P-11 (F-034, D-073) : conversation vide | FL-19, FL-20 |
| En attente | — | « Refuser » (F-028.a) | FL-20 |
| Ami | Ami | Coché ou décoché dans les amis proches (F-072, D-060, D-146) | FL-24 |
| Ami | — | « Retirer de mes amis » (F-077) : conversation et messages effacés, gestes d'ami annulés (D-186, D-352) | FL-20, FL-30 |
| —, Demandé, En attente, Ami | Bloqué | « Bloquer » (F-078) : demande, invitation, amitié, conversation, likes, commentaires, identifications et gestes attendus de ce compte effacés (D-190, D-276, D-352) | FL-19, FL-20, FL-30 |
| Bloqué | — | « Débloquer » (F-079) : la relation est effacée, le compte redevient inconnu (D-340, D-353) | FL-28 |
| Tous | — | « Effacer mes données » (F-063) | FL-28 |

```mermaid
stateDiagram-v2
  state "Demandé" as D
  state "En attente" as A
  state "Ami" as M
  state "Bloqué" as X
  [*] --> D: F-034
  D --> [*]: F-034.a
  D --> M: geste « accepter » (E-20)
  [*] --> A: invitation d'un bot
  A --> M: F-028, F-034
  A --> [*]: F-028.a
  M --> [*]: F-077
  [*] --> X: F-078
  D --> X: F-078
  A --> X: F-078
  M --> X: F-078
  X --> [*]: F-079
```

Son modèle TLA+ est `docs/system-design/SM_E_09.tla`, avec `SM_E_09.cfg` : la relation de chaque compte, la conversation qui va avec, et les gestes attendus de E-20 (« accepter », « inviter », les gestes d'un ami, ceux de tout compte non bloqué), joués aussitôt appli ouverte, et sinon au retour ou au déblocage de P-36. TLC le vérifie avec 4 comptes et 3 gestes prévus à la fois. Chaque règle porte le nom de la règle métier (BR) qu'elle vérifie, écrite dans la spec de sa feature ou dans la page transverse (L6-04) :

| Règle du modèle | BR | Ce qu'elle vérifie | Décisions |
| --- | --- | --- | --- |
| `BR_034_1` | BR-034-1 (F-034) | Un compte est « Demandé » si et seulement s'il a un et un seul geste « accepter » prévu : une demande annulée ou un compte bloqué n'est jamais accepté, et une demande l'est une fois | D-256, D-264, D-352 |
| `BR_034_2` | BR-034-2 (F-034) | Appli ouverte, aucun geste dont le moment est passé n'attend : P-11 montre la relation du moment, et un tap sur « Demandé » ne vise jamais une demande déjà acceptée | D-255, D-265 |
| `BR_034_3` | BR-034-3 (F-034, F-028) | Jamais plus de 3 invitations en attente | D-273 |
| `BR_034_4` | BR-034-4 (F-034) | Un geste « inviter » ne vise qu'un compte inconnu | D-273, D-355 |
| `BR_077_1` | BR-077-1 (F-077) | Une conversation existe avec un ami, et seulement avec lui ; seul un ami a des gestes d'ami prévus | D-071, D-186, D-352 |
| `BR_078_1` | BR-078-1 (F-078) | Un compte bloqué n'a ni conversation ni geste attendu, ni demande ni invitation : une relation n'a qu'un statut | D-190, D-352 |
| `BR_X_1` | BR-X-1 (page transverse) | Un geste est joué une fois au plus, et jamais après son annulation (SM-E-20) | D-352 |

Le nombre d'amis du profil n'est pas une règle du modèle : il se compte à partir des relations Ami, sans compteur gardé (D-159, D-353), et le modèle le calcule de même (`FriendCount`). Il deviendra BR-057-1 (F-057), vérifiée par un test. Le modèle laisse de côté « ami proche » (D-060) et les notifications (E-08), qu'aucune de ces règles ne lit.

### SM-E-10 Conversation

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Vide | Un nouvel ami, aucun message (D-071) | P-08 « Nouvel ami », P-09.b |
| Lue | Le joueur a vu le dernier message | P-08 |
| Non lue | Un message de l'ami attend (D-085) | P-08 en gras avec le point bleu |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Vide | La relation passe à Ami (SM-E-09 : F-034, F-028, D-071) | FL-19, FL-20 |
| Vide, Lue | Non lue | Un message, une photo ou un post de l'ami arrive, P-09 fermée (F-041 et F-019.a joués, F-038, D-085, D-346) | FL-20 |
| Vide | Lue | Le joueur écrit le premier (F-041, F-042, F-019.a) ; l'ami écrit pendant que P-09 est ouverte (F-038, D-085) | FL-27, FL-30 |
| Non lue | Lue | Ouverture de la conversation (F-037, D-085) | FL-30 |
| Tous | — | Ami retiré (F-077) ou bloqué (F-078) ; « Effacer mes données » (F-063) | FL-20, FL-30 |

« Lu / non lu » du côté de l'ami (D-085) ne change rien pour le joueur (D-329).

### SM-E-12 Story

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Brouillon | La story en cours de création, en mémoire seulement (D-135, D-353) | P-12, P-13 |
| En cours, non vue | Publiée, avant sa fin (D-079) ; pas encore vue par le joueur, ou, pour la sienne, pas encore revue (D-284) | Rond ou cercle vert sur P-08 et P-09 |
| En cours, vue | Vue par le joueur, ou, pour la sienne, revue (D-078, D-284) | Rond ou cercle gris |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Brouillon | Premier choix sur la création en Story, choisie (F-068) ou présélectionnée depuis « Ta story » (D-282) : médias (F-044, F-046), légende, personnes, lieu ou audience (F-047, F-048, F-049, F-050) (D-353) | FL-24 |
| Brouillon | — | Croix ou geste retour d'Android sur P-12 (F-005.a) ; appli fermée (D-135) | FL-24 |
| Brouillon | En cours, non vue | « Partager en story » (F-051) : fin 24 h plus tard (D-079, D-291) | FL-22, FL-24 |
| — | En cours, non vue | Un ami publie une story : F-051 joué, un geste de E-20 (D-273) | FL-20, FL-22 |
| En cours, non vue | En cours, vue | Fermeture de P-10 après qu'une de ses images s'est montrée (F-036, D-078, D-081) ; le joueur qui revoit la sienne ne compte pas dans « Vue par » (D-282, D-284) | FL-22 |
| En cours | En cours | Un ami la regarde : « Vue par » grandit (F-036 joué, un geste de E-20, D-271) ; un ami retiré ou bloqué quitte la liste (D-284) ; un ami décoché des amis proches reste dans « Vue par » (D-297) | FL-20, FL-22 |
| En cours | — | Sa fin, 24 h après la publication, appli ouverte ou au retour (F-036, D-234, D-281) : images, texte, « vue par » et notifications effacés (D-148) ; story d'un ami retiré ou bloqué (F-077, F-078, D-186, D-276) ; « Effacer mes données » (F-063) | FL-22, FL-28 |

Une story dont la fin arrive pendant sa lecture est lue jusqu'au bout sur P-10, puis n'est plus proposée (D-234).

### SM-E-14 Minuteur de couleur

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Arrêté | Il ne compte pas : appli en arrière-plan ou fermée, ou P-36 ouverte (D-075, D-278). Pas un champ de E-14 (D-353) | — |
| En marche | Il compte le temps du cycle en cours, fenêtres du système comprises (D-075, D-287) ; gris = 10 % par cycle écoulé | Toutes les pages de F-024 ; P-17 (F-059) |
| Noir et blanc | 10 cycles écoulés : 100 % de gris ; il ne compte plus (F-059) | Toutes les pages de F-024 ; P-17 « Noir et blanc… » |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Arrêté | « Commencer » (F-070) : aucun cycle écoulé, cycle de 2 min (D-114, D-243) | FL-18 |
| Arrêté | En marche | Une page de F-024 au premier plan : ouverture, retour au premier plan, fermeture de P-36 (F-024, F-083). Avant, 4 h ou plus depuis le départ remettent le cycle 1 et 0 % de gris (D-288) | FL-21, FL-23 |
| En marche | Arrêté | L'appli quitte le premier plan : temps du cycle et moment du départ gardés (F-024, D-288) ; P-36 s'ouvre (F-083, D-278) | FL-21, FL-23 |
| En marche | En marche | Fin d'un cycle avant le 10e : 10 % de gris de plus (F-024) ; durée changée, le cycle finit aussitôt si elle est dépassée (F-060, D-286) ; « Réinitialiser » (F-061, D-077) | FL-23 |
| En marche | Noir et blanc | Fin du 10e cycle (F-024) | FL-23 |
| Noir et blanc | Noir et blanc | Durée changée (F-060, D-288) ; départ ou retour, moment du départ gardé | FL-23 |
| Noir et blanc | En marche | « Réinitialiser » (F-061, D-077) ; ouverture ou retour au premier plan après 4 h ou plus (D-288) | FL-23 |
| Tous | — | « Effacer mes données » (F-063) ; le nouveau profil en crée un neuf (D-114) | FL-28 |

```mermaid
stateDiagram-v2
  state "Arrêté" as S
  state "En marche" as R
  state "Noir et blanc" as N
  [*] --> S: F-070
  S --> R: premier plan, P-36 fermée
  R --> S: arrière-plan, P-36 ouverte
  R --> R: fin de cycle, F-060, F-061
  R --> N: fin du 10e cycle
  N --> R: F-061, 4 h sans jouer
  S --> [*]: F-063
  R --> [*]: F-063
  N --> [*]: F-063
```

Son modèle TLA+ est `docs/system-design/SM_E_14.tla`, avec `SM_E_14.cfg` : le minuteur minute par minute, avec les huit durées de F-060, le premier plan, P-36, l'arrière-plan, P-27, « Réinitialiser » et « Effacer mes données ». À chaque retour, 4 h ou plus ont passé ou non, et le modèle essaie les deux. « Arrêté » n'y est pas gardé : le minuteur compte quand l'appli est au premier plan sur une page de F-024 et que P-36 n'est pas ouverte (D-353). TLC le vérifie sur 2 606 états. Chaque règle porte le nom de la règle métier (BR) qu'elle vérifie, écrite dans la spec de sa feature (L6-04) :

| Règle du modèle | BR | Ce qu'elle vérifie | Décisions |
| --- | --- | --- | --- |
| `BR_024_1` | BR-024-1 (F-024) | Le gris ne monte jamais de plus d'un cran à la fois, et ne redescend qu'à 0 % : « Réinitialiser », 4 h sans jouer ou un nouveau profil | D-076, D-286, D-288 |
| `BR_024_2` | BR-024-2 (F-024, F-059) | 10 cycles au plus ; en noir et blanc, le minuteur ne compte plus | — |
| `BR_024_3` | BR-024-3 (F-024) | Le minuteur ne compte qu'appli au premier plan sur une page de F-024, fenêtres du système comprises : jamais en arrière-plan, appli fermée, sur P-27 ou P-36 ouverte | D-075, D-261, D-278, D-287 |
| `BR_060_1` | BR-060-1 (F-060) | La durée est toujours l'une de celles de 1 à 30 min, et le temps passé dans un cycle reste sous sa durée : un cycle qu'une nouvelle durée a déjà dépassé finit aussitôt | D-286 |
| `BR_061_1` | BR-061-1 (F-061) | Quand le minuteur repart du cycle 1, par « Réinitialiser » ou après 4 h sans jouer, la durée choisie reste | D-077, D-288 |

Le pourcentage de gris et le temps restant ne sont pas des règles du modèle : ils se calculent, cycles écoulés × 10 % et durée moins temps passé, et le modèle les calcule de même (`Grey`, `Left`). Le modèle laisse de côté le temps gratuit (E-19) : P-36 s'y ouvre et s'y ferme à tout moment, et SM-E-19 a son propre modèle, ci-dessous.

### SM-E-19 Déblocage du jeu

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Essai | Moins de 30 min de jeu gratuit, jeu pas débloqué (D-253) | P-20, ligne « Débloquer le jeu complet » |
| Essai fini | 30 min passées, jeu pas débloqué | P-36 couvre l'appli, sauf P-27 (D-259, D-261) |
| Débloqué | Acheté avec le compte du store du téléphone (D-253, D-280) | P-20 sans la ligne |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Essai | Première ouverture ; sur Android, une réinstallation (D-253) | FL-18 |
| Essai | Essai | Le temps gratuit compte, appli au premier plan, sauf sur P-27 (F-083, D-075, D-261, D-287) | FL-21 |
| Essai | Essai fini | 30 min atteintes : P-36 couvre la page en cours (F-083, D-259) | FL-21 |
| Essai, Essai fini | Débloqué | Le store confirme l'achat (F-083), y compris un paiement en attente confirmé plus tard (P-36.c) ; restauration (F-084) ; à l'ouverture, le store trouve un achat (D-280) | FL-21 |
| Débloqué | Essai, ou Essai fini si 30 min sont passées | À l'ouverture, le store dit l'achat remboursé (D-280) | FL-21 |
| Tous | Le même | Le store ne répond pas : le dernier état connu reste (D-280) ; « Effacer mes données » ne change rien (D-253) | FL-21, FL-28 |

Son modèle TLA+ est `docs/system-design/SM_E_19.tla`, avec `SM_E_19.cfg` : le temps gratuit minute par minute jusqu'à 30 min, le profil (P-27, « Commencer », « Effacer mes données »), le premier plan, l'arrière-plan, une fenêtre du système, P-36 avec ou sans sa croix, l'achat, la restauration et la question au store à chaque ouverture. Une réinstallation sans la sauvegarde du téléphone perd le profil et le déblocage, que le store rend à l'ouverture ; le temps passé reste sur iPhone et revient à 0 sur Android, et le modèle essaie les deux. Le store fait ce qu'il veut à tout moment : un achat fait ailleurs, un remboursement, un paiement en attente qui aboutit ou échoue ; l'appli ne l'apprend que quand il lui répond. Les trois états ne sont pas gardés : ils se déduisent des deux champs de E-19, le temps gratuit passé et « débloqué ». Un paiement en attente n'y est pas non plus : il est au store, que E-19 ne recopie jamais (D-280, D-353). TLC le vérifie sur 1 420 états. Chaque règle porte le nom de la règle métier (BR) qu'elle vérifie, écrite dans la spec de sa feature (L6-04) :

| Règle du modèle | BR | Ce qu'elle vérifie | Décisions |
| --- | --- | --- | --- |
| `BR_083_1` | BR-083-1 (F-083) | Appli ouverte sur une page du jeu, P-36 la couvre, sans croix, si et seulement si l'état est Essai fini ; P-27 n'est jamais couverte, et P-36 n'est jamais ouverte une fois le jeu débloqué. Une fenêtre du système ouverte quand le temps gratuit finit reste ouverte, et P-36 couvre la page à sa fermeture | D-259, D-261, D-279, D-299 |
| `BR_083_2` | BR-083-2 (F-083) | Le temps gratuit compte minute par minute, seulement appli au premier plan avec un profil, P-36 et fenêtres du système comprises : jamais sur P-27, en arrière-plan, appli fermée ou jeu débloqué ; jamais plus de 30 min | D-075, D-253, D-261, D-279, D-287 |
| `BR_083_3` | BR-083-3 (F-083) | Le temps gratuit passé ne revient jamais en arrière, sauf à 0 par une réinstallation sur Android | D-253 |
| `BR_083_4` | BR-083-4 (F-083, F-084) | Le jeu n'est débloqué que si le store a l'achat : un paiement en attente ne le débloque jamais. Il ne se reverrouille que si le store dit l'achat parti, par un remboursement, ou à une réinstallation, jusqu'à la réponse du store | D-280, D-353 |
| `BR_063_1` | BR-063-1 (F-063) | « Effacer mes données » ne change rien à E-19 : le temps gratuit passé et le déblocage restent | D-226, D-253 |

Le modèle laisse de côté ce qui ne change rien à E-19 : le store qui ne répond pas, un achat annulé, une restauration qui ne trouve rien (P-36.b, P-36.d). Il laisse aussi le minuteur de couleur, que `SM_E_14.tla` vérifie avec P-36.

### SM-E-20 Geste attendu

| État | Ce que c'est | Où il se voit |
| --- | --- | --- |
| Prévu | Un geste qu'un bot fera, avec sa cible et son moment (D-352) | Nulle part : il se voit une fois joué |

| De | Vers | Déclencheur | Flow |
| --- | --- | --- | --- |
| — | Prévu | Tiré par le téléphone quand le joueur l'appelle : « Ajouter » (F-034, D-264) ; un message, une photo ou un post envoyé (F-041, F-042, F-019.a, D-270) ; un post ou une story publié (F-051, D-271) ; un commentaire sur le post d'un compte fictif (F-030, D-271) ; une nouvelle amitié (F-028, F-034 : premier message, D-273). Ou par le temps : invitations, messages, posts, stories et identifications (D-273) | FL-19, FL-20, FL-22 |
| Prévu | — (joué) | Son moment arrive, appli ouverte ; ou au retour au premier plan ou à l'ouverture, daté de son moment (D-255, D-265, D-272) : le téléphone joue la feature du joueur qui fait le même geste (D-275) | FL-19, FL-20, FL-22 |
| Prévu | — (annulé) | Demande annulée (F-034.a, D-256) ; compte bloqué (F-078) ; ami retiré, pour ses gestes d'ami (F-077) ; un nouvel envoi du joueur remplace la réponse prévue (D-277) ; une invitation quand 3 attendent déjà (D-273) ; une invitation dont le compte n'est plus inconnu : le joueur lui a demandé d'être ami, ou une autre invitation de ce compte est arrivée (D-355) ; fin de la story qu'il vise (F-036, D-234) ; « Effacer mes données » (F-063) | FL-19, FL-20, FL-22, FL-28 |

### Entités sans diagramme

Elles existent, changent de valeurs, puis sont effacées, sans états entre les deux.

| Entité | Sa vie |
| --- | --- |
| E-01 Compte utilisateur | Créé par « Commencer » (F-070), effacé par F-063 : sans lui, le Nouveau joueur (R-01) ; avec lui, le Joueur (R-02) (D-225). Ses nombres se comptent à partir de E-03, E-09 et E-06 (D-159, D-353) |
| E-05 Commentaire | Écrit par le joueur ou un bot (F-030) ; effacé avec le compte bloqué qui l'a écrit (F-078, D-190) ou par F-063 |
| E-06 Like | Mis ou retiré (F-016) ; effacé avec le compte bloqué qui l'a mis (F-078) ou par F-063 |
| E-07 Collection | « Favoris » créée avec le profil (F-070, D-161), les autres par F-031 ; renommée ou supprimée (F-086), jamais « Favoris » ; F-063. Supprimer une collection retire l'enregistrement de ses posts ; un post enregistré d'un compte bloqué se cache par SM-E-09, sans rien changer à E-07 (D-325, D-353) |
| E-11 Message | Écrit par le joueur (F-041, F-042, F-019.a) ou un bot ; effacé avec sa conversation (F-077, F-078, F-063). Son message cité est un renvoi (D-353) |
| E-13 Recherche | Le texte et les suggestions restent en mémoire (D-309) ; les tendances sont gardées pour la journée (D-308, D-353) |
| E-17 Préférences d'interface | Deux réglages (F-066, F-067), remis au départ par F-063 (D-243) |

## Modèle de données

Étape 8, prompt 11 de la méthode. 20 tables, TB-40 à TB-59, dans les deux stockages de D-359 : la base SQLite du jeu (N-16), qui garde toutes les données du jeu, et le coffre du téléphone (N-17), qui ne garde que le déblocage (E-19). Les stockages sont des nœuds de la section « Flux de données ». Les règles du modèle sont dans D-364 ; les commentaires inventés, dans D-363. Les tables sont STRICT : les types sont ceux de SQLite (INTEGER, TEXT, BLOB), une heure est un nombre de millisecondes de l'horloge du téléphone, un oui/non vaut 0 ou 1. Un compte, du joueur ou fictif, est désigné par son @, sans clé étrangère : seul le joueur a une ligne (TB-40). Une clé étrangère efface avec elle ce qui en dépend (ON DELETE CASCADE).

### Tables

```yaml
tables:
  - id: TB-40
    nom: profil
    type: table
    stockage: N-16
    entite: E-01
    raison: "Le profil du joueur, une seule ligne, créée par « Commencer » (F-070) et effacée par « Effacer mes données » (F-063, D-226). Les comptes fictifs n'ont pas de ligne : ils se déduisent de leur @ (D-258, D-275), et les autres tables renvoient à un compte par son @, celui du joueur compris, qui ne change jamais (F-056). Sans colonne : « photo de profil (art généré, tirée au hasard à la création du profil, D-314) », le média de TB-43 dont profil vaut 1 ; « nombre de posts, compté à partir de E-03 (D-159, D-353) », « nombre d'amis, compté à partir de E-09 (D-159, D-353) » et « nombre de likes reçus, compté à partir de E-06 (D-159, D-353) », comptés à la demande dans TB-41, TB-49 et TB-45."
    colonnes:
      - {nom: id, type: "INTEGER CHECK (id = 1)", cle: primaire, reference: '', raison: "Une seule ligne : un seul joueur par téléphone (D-227, D-230)", obligatoire: true}
      - {nom: identifiant, type: TEXT, cle: unique, reference: '', obligatoire: true}
      - {nom: pseudo, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: description, type: TEXT, cle: '', reference: '', obligatoire: false}
    index: []

  - id: TB-41
    nom: posts
    type: table
    stockage: N-16
    entite: E-03
    raison: "Un post gardé (SM-E-03) : celui du joueur ou d'un ami dès sa publication (F-051), un post inventé dès que le joueur y touche ou qu'un ami le lui envoie (D-351). Le brouillon reste en mémoire (D-353) ; un post inventé qui n'est pas gardé n'a pas de ligne : sa graine le recompose. Photo, vidéo ou carrousel se déduit de ses médias (TB-43) : type ne distingue que les posts de @fakescrolling, carrousel de pause et Inspire / Expire (D-343). Les quatre nombres sont gardés et changent dans la transaction du geste qui les change (D-353, NFR-X-33). Les « personnes identifiées » sont dans TB-42. Jamais effacé, sauf par F-063 : un post d'un compte bloqué se cache par TB-49 (D-276, D-325)."
    colonnes:
      - {nom: id, type: TEXT, cle: primaire, reference: '', raison: "Un uuid tiré au hasard pour un post publié ; pour un post inventé, la clé tirée de sa graine, si bien que le fil ou la recherche qui le recompose retombe sur la ligne gardée, avec ce que le joueur y a fait (D-307, D-351)", obligatoire: true}
      - {nom: auteur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: type, type: "TEXT CHECK (type IN ('medias', 'pause', 'inspire_expire'))", cle: '', reference: '', obligatoire: true}
      - {nom: legende, type: TEXT, cle: '', reference: '', obligatoire: false}
      - {nom: nb_likes, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: nb_commentaires, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: nb_enregistrements, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: nb_partages, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: audience, type: "TEXT CHECK (audience IN ('tout_le_monde', 'amis', 'amis_proches'))", cle: '', reference: '', obligatoire: true}
      - {nom: lieu, type: "TEXT CHECK (length(lieu) <= 60)", cle: '', reference: '', obligatoire: false}
      - {nom: publie_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: pause_diapos, type: TEXT, cle: '', reference: '', obligatoire: false}
      - {nom: inspire_couleur, type: TEXT, cle: '', reference: '', obligatoire: false}
    index: [publie_le, '(auteur, publie_le)']

  - id: TB-42
    nom: post_identifications
    type: table
    stockage: N-16
    entite: E-03
    raison: "Les personnes identifiées d'un post (F-048), une ligne par @ : des amis du joueur sur ses posts (D-293), le joueur sur le post d'un ami (D-273). Effacées avec le post, ou par le blocage du compte qui a identifié le joueur (F-078, D-190)."
    colonnes:
      - {nom: post_id, type: TEXT, cle: primaire, reference: TB-41.id, obligatoire: true}
      - {nom: compte, type: TEXT, cle: primaire, reference: '', obligatoire: true}
    index: [compte]

  - id: TB-43
    nom: medias
    type: table
    stockage: N-16
    entite: E-04
    raison: "Un média rattaché (SM-E-04) à un post, une story, un message ou au profil ; un média en brouillon reste en mémoire (D-353). La graine et l'algorithme suffisent à redessiner l'art, jamais gardé en image (D-224, D-232, D-359). Rien de la galerie du téléphone n'y est gardé, ni identifiant ni vignette de la photo choisie : seules sa graine et la durée d'une vidéo (D-368, D-370). Effacé avec ce qui le porte ; l'ancienne photo de profil l'est quand l'art de la nouvelle est prêt (D-315, D-353)."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: graine, type: BLOB, cle: '', reference: '', obligatoire: true}
      - {nom: algorithme, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: duree_video_ms, type: "INTEGER CHECK (duree_video_ms <= 60000)", cle: '', reference: '', obligatoire: false}
      - {nom: rang, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: false}
      - {nom: story_id, type: TEXT, cle: '', reference: TB-52.id, obligatoire: false}
      - {nom: message_id, type: INTEGER, cle: '', reference: TB-51.id, obligatoire: false}
      - {nom: profil, type: "INTEGER CHECK (profil = 1)", cle: unique, reference: '', obligatoire: false}
    index: ['(post_id, rang)', '(story_id, rang)', message_id]

  - id: TB-44
    nom: commentaires
    type: table
    stockage: N-16
    entite: E-05
    raison: "Un commentaire gardé : celui du joueur (F-030), celui d'un bot sur un post du joueur (D-271), ou un commentaire inventé que le joueur a liké (D-363). Les autres commentaires inventés d'un post n'ont pas de ligne : la graine du post les recompose (D-363). L'ancienneté se calcule d'après publie_le. Effacé par le blocage de son auteur (F-078, D-190) ou F-063."
    colonnes:
      - {nom: id, type: TEXT, cle: primaire, reference: '', raison: "Un uuid tiré au hasard ; pour un commentaire inventé, la clé tirée de la graine du post et de son rang, si bien qu'il se retrouve quand la graine le recompose (D-363)", obligatoire: true}
      - {nom: post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: true}
      - {nom: auteur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: texte, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: publie_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: nb_likes, type: INTEGER, cle: '', reference: '', obligatoire: true}
    index: ['(post_id, publie_le)', auteur]

  - id: TB-45
    nom: likes
    type: table
    stockage: N-16
    entite: E-06
    raison: "Un like du joueur sur un post ou un commentaire (F-016), ou d'un bot sur un post ou un commentaire du joueur (D-271) : un par compte et par cible. Retiré par F-016, effacé avec sa cible ou par le blocage de son auteur (F-078, D-190). Les likes inventés d'un post ou d'un commentaire ne sont que dans son nombre (TB-41.nb_likes, TB-44.nb_likes)."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: false}
      - {nom: commentaire_id, type: TEXT, cle: '', reference: TB-44.id, obligatoire: false}
      - {nom: auteur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: like_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
    index: ['unique (post_id, auteur)', 'unique (commentaire_id, auteur)', auteur]

  - id: TB-46
    nom: collections
    type: table
    stockage: N-16
    entite: E-07
    raison: "Une collection du joueur (F-031), rangée par id, dans l'ordre de création. « Favoris » est créée avec le profil (F-070, D-161), ni renommée ni supprimée (F-086). Les posts enregistrés sont dans TB-47."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: nom, type: "TEXT CHECK (length(nom) <= 24)", cle: '', reference: '', obligatoire: false}
      - {nom: couleur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: favoris, type: "INTEGER CHECK (favoris IN (0, 1))", cle: '', reference: '', raison: "1 pour « Favoris », dont le nom est un texte de l'appli dans la langue du téléphone (D-233) : son nom reste vide ; une seule ligne vaut 1 (D-161)", obligatoire: true}
    index: []

  - id: TB-47
    nom: enregistrements
    type: table
    stockage: N-16
    entite: E-07
    raison: "Les posts enregistrés d'une collection (F-018) : un post dans une collection au plus (D-057). Supprimer la collection efface ses lignes et baisse le nombre d'enregistrements de leurs posts (F-086, D-353). Un post enregistré d'un compte bloqué se cache par TB-49, sans rien changer ici (D-325)."
    colonnes:
      - {nom: post_id, type: TEXT, cle: primaire, reference: TB-41.id, obligatoire: true}
      - {nom: collection_id, type: INTEGER, cle: '', reference: TB-46.id, obligatoire: true}
      - {nom: enregistre_le, type: INTEGER, cle: '', reference: '', raison: "L'ordre des posts dans leur collection (F-085) et sur sa carte (P-06)", obligatoire: true}
    index: ['(collection_id, enregistre_le)']

  - id: TB-48
    nom: notifications
    type: table
    stockage: N-16
    entite: E-08
    raison: "Une notification de P-04 (SM-E-08), toujours d'un bot pour le joueur (D-221, D-271, D-273, D-293). L'ancienneté se calcule d'après cree_le. Effacée avec son post (D-148) ou le commentaire qu'elle cite, par le blocage de son auteur (F-078), et, pour une invitation, quand elle est acceptée ou refusée (F-028, F-034)."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: type, type: "TEXT CHECK (type IN ('like', 'commentaire', 'invitation', 'invitation_acceptee', 'identification'))", cle: '', reference: '', obligatoire: true}
      - {nom: auteur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: cree_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: false}
      - {nom: commentaire_id, type: TEXT, cle: '', reference: TB-44.id, raison: "Pour une notification « commentaire », le commentaire qu'elle cite sur P-04 (D-367)", obligatoire: false}
      - {nom: vue, type: "INTEGER CHECK (vue IN (0, 1))", cle: '', reference: '', obligatoire: true}
    index: [cree_le, auteur, vue]

  - id: TB-49
    nom: relations
    type: table
    stockage: N-16
    entite: E-09
    raison: "La relation du joueur avec un compte fictif (SM-E-09) ; sans ligne, le compte est inconnu (D-258). La clé est le « compte (son @ ; pseudo et photo lus du compte, D-249, D-258, D-353) » : pseudo et photo se déduisent du @. Débloquer efface la ligne (F-079, D-340, D-353)."
    colonnes:
      - {nom: compte, type: TEXT, cle: primaire, reference: '', obligatoire: true}
      - {nom: statut, type: "TEXT CHECK (statut IN ('demande', 'en_attente', 'ami', 'bloque'))", cle: '', reference: '', obligatoire: true}
      - {nom: ami_proche, type: "INTEGER CHECK (ami_proche IN (0, 1))", cle: '', reference: '', obligatoire: true}
    index: [statut]

  - id: TB-50
    nom: conversations
    type: table
    stockage: N-16
    entite: E-10
    raison: "La conversation avec un ami (SM-E-10, D-082), née avec l'amitié (D-071) et effacée avec elle (F-077, F-078). Le dernier message et son heure se lisent dans TB-51 ; une conversation vide montre « Nouvel ami » et l'heure de cree_le (D-263). Seul le « lu » du joueur est gardé : celui de l'ami ne change rien pour le joueur (D-329, D-364)."
    colonnes:
      - {nom: contact, type: TEXT, cle: primaire, reference: TB-49.compte, obligatoire: true}
      - {nom: lue, type: "INTEGER CHECK (lue IN (0, 1))", cle: '', reference: '', obligatoire: true}
      - {nom: cree_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
    index: []

  - id: TB-51
    nom: messages
    type: table
    stockage: N-16
    entite: E-11
    raison: "Un message d'une conversation, du joueur ou de l'ami (F-041, F-042, F-019.a, D-270, D-346). Sa photo est le média de TB-43 dont message_id est le sien. Effacé avec sa conversation (F-077, F-078, F-063), message cité compris (D-353)."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: conversation, type: TEXT, cle: '', reference: TB-50.contact, obligatoire: true}
      - {nom: expediteur, type: "TEXT CHECK (expediteur IN ('joueur', 'ami'))", cle: '', reference: '', obligatoire: true}
      - {nom: texte, type: TEXT, cle: '', reference: '', obligatoire: false}
      - {nom: cite_id, type: INTEGER, cle: '', reference: TB-51.id, obligatoire: false}
      - {nom: post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: false}
      - {nom: envoye_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
    index: ['(conversation, envoye_le)']

  - id: TB-52
    nom: stories
    type: table
    stockage: N-16
    entite: E-12
    raison: "Une story en cours (SM-E-12), du joueur ou d'un ami (F-051) ; le brouillon reste en mémoire (D-353). Calculées d'après publiee_le : l'ancienneté, et la « fin, 24 h après la publication (D-079) » ; elle est alors effacée avec ses images et sa liste « vue par » (D-234) ; aucune notification ne vise une story (FL-22). Ses images sont les médias de TB-43 dont story_id est le sien."
    colonnes:
      - {nom: id, type: TEXT, cle: primaire, reference: '', obligatoire: true}
      - {nom: auteur, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: texte, type: TEXT, cle: '', reference: '', obligatoire: false}
      - {nom: publiee_le, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: vue, type: "INTEGER CHECK (vue IN (0, 1))", cle: '', reference: '', obligatoire: true}
      - {nom: audience, type: "TEXT CHECK (audience IN ('tout_le_monde', 'amis', 'amis_proches'))", cle: '', reference: '', obligatoire: true}
      - {nom: lieu, type: "TEXT CHECK (length(lieu) <= 60)", cle: '', reference: '', obligatoire: false}
    index: [publiee_le, auteur]

  - id: TB-53
    nom: story_vues
    type: table
    stockage: N-16
    entite: E-12
    raison: "« vue par (comptes qui l'ont vue, D-078 ; le joueur voit qui a vu les siennes, D-282) » : une ligne par ami qui a regardé une story du joueur (D-271, D-284). Un ami retiré ou bloqué en est effacé (D-284) ; un ami décoché des amis proches y reste (D-297)."
    colonnes:
      - {nom: story_id, type: TEXT, cle: primaire, reference: TB-52.id, obligatoire: true}
      - {nom: compte, type: TEXT, cle: primaire, reference: '', obligatoire: true}
      - {nom: vue_le, type: INTEGER, cle: '', reference: '', raison: "L'ordre de « Vue par » sur P-37, le dernier venu en haut (D-367)", obligatoire: true}
    index: [compte]

  - id: TB-54
    nom: story_identifications
    type: table
    stockage: N-16
    entite: E-12
    raison: "Les personnes identifiées d'une story (F-048, D-059), une ligne par @ ; effacées avec la story ou par le blocage du compte (F-078, D-190)."
    colonnes:
      - {nom: story_id, type: TEXT, cle: primaire, reference: TB-52.id, obligatoire: true}
      - {nom: compte, type: TEXT, cle: primaire, reference: '', obligatoire: true}
    index: [compte]

  - id: TB-55
    nom: tendances
    type: table
    stockage: N-16
    entite: E-13
    raison: "Les 6 tendances du jour de P-14 (D-308), remplacées au premier passage sur P-14 d'un autre jour (D-353). Leur nombre de posts et leurs 3 couleurs se calculent à partir du mot (D-308), la graine aussi (D-307). Sans colonne, en mémoire seulement (D-309) : « texte saisi (en mémoire seulement, jamais gardé, D-087, D-309) » et « suggestions (8, tirées au hasard à chaque ouverture de la Recherche, sans historique, D-089, D-309) »."
    colonnes:
      - {nom: rang, type: "INTEGER CHECK (rang BETWEEN 1 AND 6)", cle: primaire, reference: '', obligatoire: true}
      - {nom: mot, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: jour, type: TEXT, cle: '', reference: '', obligatoire: true}
    index: []

  - id: TB-56
    nom: minuteur
    type: table
    stockage: N-16
    entite: E-14
    raison: "Le minuteur de couleur (SM-E-14), une seule ligne, créée par F-070 (D-114). « téléphone, pas le compte (D-230) » : la table est sur le téléphone. Calculés : « pourcentage de gris », 10 % par cycle écoulé, et « temps restant », durée moins temps passé. Le temps compté est écrit toutes les 5 s et au passage en arrière-plan (D-359)."
    colonnes:
      - {nom: id, type: "INTEGER CHECK (id = 1)", cle: primaire, reference: '', obligatoire: true}
      - {nom: duree_cycle_min, type: "INTEGER CHECK (duree_cycle_min IN (1, 2, 3, 5, 10, 15, 20, 30))", cle: '', reference: '', obligatoire: true}
      - {nom: temps_cycle_ms, type: INTEGER, cle: '', reference: '', obligatoire: true}
      - {nom: cycles_ecoules, type: "INTEGER CHECK (cycles_ecoules BETWEEN 0 AND 10)", cle: '', reference: '', obligatoire: true}
      - {nom: quitte_le, type: INTEGER, cle: '', reference: '', obligatoire: false}
    index: []

  - id: TB-57
    nom: preferences
    type: table
    stockage: N-16
    entite: E-17
    raison: "Les préférences d'interface, une seule ligne, remises au départ par F-063 (D-243, D-338). « téléphone, pas le compte (D-103) » : la table est sur le téléphone."
    colonnes:
      - {nom: id, type: "INTEGER CHECK (id = 1)", cle: primaire, reference: '', raison: "Une seule ligne, créée avec les valeurs de départ en même temps que la base du jeu ; P-23 et le fil lisent ses deux réglages (D-243, D-367)", obligatoire: true}
      - {nom: theme_icone, type: "TEXT CHECK (theme_icone IN ('noir', 'orange', 'rouge'))", cle: '', reference: '', obligatoire: true}
      - {nom: carrousels_pause, type: "INTEGER CHECK (carrousels_pause IN (0, 1))", cle: '', reference: '', obligatoire: true}
    index: []

  - id: TB-58
    nom: gestes_attendus
    type: table
    stockage: N-16
    entite: E-20
    raison: "Un geste qu'un bot fera (SM-E-20, D-352) ; joué ou annulé, il est effacé. Sa cible est le post, le commentaire ou la story visé ; pour accepter une demande, répondre ou écrire le premier, c'est la relation ou la conversation du compte. Un geste dont la cible est effacée l'est avec elle ; les gestes d'un compte bloqué, et les gestes d'ami d'un ami retiré, le sont dans la même transaction (F-077, F-078). Un geste venu du temps (D-273) tire, joué ou annulé, le suivant de sa sorte : la ligne suivante existe toujours, si bien que le retour au premier plan rattrape tout (D-272)."
    colonnes:
      - {nom: id, type: INTEGER, cle: primaire, reference: '', obligatoire: true}
      - {nom: compte, type: TEXT, cle: '', reference: '', obligatoire: true}
      - {nom: geste, type: "TEXT CHECK (geste IN ('accepter', 'inviter', 'repondre', 'ecrire_premier', 'envoyer_post', 'liker', 'commenter', 'regarder_story', 'publier_post', 'publier_story', 'identifier'))", cle: '', reference: '', obligatoire: true}
      - {nom: cible_post_id, type: TEXT, cle: '', reference: TB-41.id, obligatoire: false}
      - {nom: cible_commentaire_id, type: TEXT, cle: '', reference: TB-44.id, obligatoire: false}
      - {nom: cible_story_id, type: TEXT, cle: '', reference: TB-52.id, obligatoire: false}
      - {nom: moment, type: INTEGER, cle: '', reference: '', obligatoire: true}
    index: [moment, compte]

  - id: TB-59
    nom: deblocage
    type: collection
    stockage: N-17
    entite: E-19
    raison: "Le déblocage du jeu (SM-E-19) : deux clés du coffre du téléphone, gardées hors de la base pour que « Effacer mes données » n'y touche pas (D-253, D-359). « téléphone, gardé à part des données du jeu (D-253) ». Le coffre ne garde que du texte : chaque valeur est écrite en texte. Le temps est écrit toutes les 5 s et au passage en arrière-plan (D-359). Les trois états se déduisent des deux clés ; un paiement en attente reste au store (D-280, D-353)."
    colonnes:
      - {nom: temps_gratuit_ms, type: "TEXT (un entier, en ms, de 0 à 1 800 000)", cle: '', reference: '', obligatoire: true}
      - {nom: debloque, type: "TEXT ('oui' | 'non')", cle: '', reference: '', obligatoire: true}
    index: []
```

### Champs d'entité sans colonne

| Entité | Champ | Où il est, ou comment il se calcule |
| --- | --- | --- |
| E-01 | photo de profil | Le média de TB-43 dont profil vaut 1 (D-353) |
| E-01 | nombres de posts, d'amis, de likes reçus | Comptés à la demande : posts du joueur dans TB-41, relations « ami » dans TB-49, likes de TB-45 sur ses posts (D-159) |
| E-03 | type | Photo, vidéo ou carrousel : d'après ses médias (un sans durée, un avec durée, plusieurs) ; pause et inspire-expire : TB-41.type |
| E-03 | personnes identifiées | TB-42 |
| E-03 | état | Gardé : une ligne de TB-41 ; Brouillon et Inventé : pas de ligne (SM-E-03) |
| E-04 | état | Rattaché : post\_id, story\_id, message\_id ou profil rempli ; Brouillon : en mémoire (SM-E-04) |
| E-05 | ancienneté | Calculée d'après TB-44.publie\_le |
| E-06 | cible | TB-45.post\_id ou commentaire\_id |
| E-07 | posts enregistrés | TB-47 |
| E-08 | ancienneté ; post concerné | Calculée d'après TB-48.cree\_le ; TB-48.post\_id |
| E-09 | compte | TB-49.compte, la clé ; pseudo et photo se déduisent du @ (D-258) |
| E-10 | dernier message, heure | Le dernier message de la conversation dans TB-51 ; sans message, « Nouvel ami » et TB-50.cree\_le (D-263) |
| E-11 | photo en graine | Le média de TB-43 dont message\_id est le sien |
| E-12 | images ; ancienneté ; fin | Les médias de TB-43 dont story\_id est le sien ; calculées d'après publiee\_le, la fin 24 h après (D-079) |
| E-12 | vue par ; personnes identifiées | TB-53 ; TB-54 |
| E-12 | revue par le joueur | TB-52.vue, pour une story du joueur (D-284) |
| E-13 | texte saisi ; suggestions | En mémoire seulement (D-309) |
| E-13 | graine obtenue | Calculée à partir du texte saisi (D-307) |
| E-13 | nombre de posts et couleurs d'une tendance | Calculés à partir du mot (D-308) |
| E-14 | téléphone, pas le compte | TB-56 est sur le téléphone, une seule ligne |
| E-14 | pourcentage de gris ; temps restant | Calculés : cycles\_ecoules × 10 % ; durée moins temps\_cycle\_ms |
| E-17 | téléphone, pas le compte | TB-57 est sur le téléphone, une seule ligne |
| E-19 | téléphone, gardé à part | TB-59 est dans le coffre (N-17), hors de la base vidée par F-063 (D-253) |
| E-20 | cible | TB-58.cible\_post\_id, cible\_commentaire\_id ou cible\_story\_id ; pour accepter une demande, répondre ou écrire le premier, la relation ou la conversation de TB-58.compte |
| E-20 | état | Prévu : une ligne de TB-58 |

### Colonnes sans champ d'entité

| Colonnes | Pourquoi |
| --- | --- |
| id de TB-40, TB-56, TB-57 | Une seule ligne, id = 1 |
| id de TB-41 et TB-44 | Clé tirée de la graine pour ce qui est inventé, si bien que le hasard qui le recompose retombe sur la ligne gardée (D-351, D-363) ; un uuid sinon |
| id de TB-43, TB-45, TB-46, TB-48, TB-51, TB-58 | Numéro de ligne de SQLite |
| TB-43.post\_id, story\_id, message\_id, profil | Ce à quoi le média est rattaché (SM-E-04) |
| TB-46.favoris | « Favoris », dont le nom est un texte de l'appli dans la langue du téléphone (D-161, D-233) |
| TB-47.enregistre\_le | L'ordre des posts dans leur collection (F-085) |
| TB-50.cree\_le | L'heure de « Nouvel ami » (D-263) |
| TB-48.commentaire\_id | Le commentaire que cite une notification « commentaire » sur P-04 (D-367) |
| TB-53.vue\_le | L'ordre de « Vue par » sur P-37, le dernier venu en haut (D-367) |
| TB-55.jour | Le jour des tendances, pour les remplacer le lendemain (D-308, D-353) |

### États dans les tables

| Diagramme | Où se lit chaque état |
| --- | --- |
| SM-E-03 | Gardé : une ligne de TB-41. Brouillon : en mémoire (D-353). Inventé : pas de ligne, la graine le recompose (D-351) |
| SM-E-04 | Rattaché : une ligne de TB-43. Brouillon : en mémoire (D-353) |
| SM-E-08 | Non vue, Vue : TB-48.vue, 0 ou 1 |
| SM-E-09 | Demandé, En attente, Ami, Bloqué : TB-49.statut, « demande », « en\_attente », « ami » ou « bloque » ; sans ligne, le compte est inconnu |
| SM-E-10 | Vide : aucune ligne de TB-51 pour la conversation. Lue, Non lue : TB-50.lue, 1 ou 0 |
| SM-E-12 | En cours, non vue ; En cours, vue : une ligne de TB-52, avec vue à 0 ou 1. Brouillon : en mémoire. Finie : effacée (D-234) |
| SM-E-14 | Arrêté, En marche : pas gardés (D-353) ; le minuteur compte quand l'appli est au premier plan sur une page de F-024 et que P-36 n'est pas ouverte. Noir et blanc : TB-56.cycles\_ecoules = 10 |
| SM-E-19 | Essai, Essai fini, Débloqué : déduits de TB-59.debloque et de TB-59.temps\_gratuit\_ms (30 min = 1 800 000 ms) ; un paiement en attente reste au store (D-280) |
| SM-E-20 | Prévu : une ligne de TB-58 ; joué ou annulé, elle est effacée |

Les contrats de pages ont ajouté TB-48.commentaire\_id et TB-53.vue\_le, et retiré TB-48.story\_id (D-367). Réglé par ce modèle : les commentaires d'un post inventé (D-363) ; le champ « lien » de E-03, retiré, et le « lu / non lu » de E-10, gardé pour le joueur seulement (D-364). Aucune question n'est laissée ouverte.

## Flux de données

Étape 8, prompt 12 de la méthode ; ses choix sont dans D-365. 13 nœuds (N-16 à N-28) et 30 flux (DF-89 à DF-118) : les deux rôles, une appli par téléphone (iOS, Android), les deux stockages du modèle de données, les deux stores, trois fenêtres du système et les deux sauvegardes du téléphone. Aucun serveur (D-220). Chaque flux va dans un seul sens et cite les entités qu'il porte, et les features qui le déclenchent ou, pour un travail de fond, son flow. N-01 à N-15 et DF-01 à DF-88 restent retirés (D-220).

### Le graphe

Tiré du YAML ci-dessous : un trait par flux. Les flux de la base du jeu (DF-97 à DF-100) portent aussi les travaux de fond de FL-19, FL-20, FL-22 et FL-23, qui tournent appli ouverte ou au retour au premier plan (D-272) ; ceux du coffre et des stores, celui de FL-21. Le déverrouillage du téléphone (D-176), la langue du téléphone (D-233) et la réponse de la feuille de partage, une appli choisie ou non (D-322), ne portent aucune donnée d'entité : ni nœud ni flux.

```mermaid
flowchart LR
    N16[("N-16 Base SQLite du jeu")]
    N17[("N-17 Coffre du téléphone")]
    N18(["N-18 Nouveau joueur"])
    N19(["N-19 Joueur"])
    N20["N-20 Appli iOS"]
    N21["N-21 Appli Android"]
    N22{{"N-22 App Store"}}
    N23{{"N-23 Google Play"}}
    N24{{"N-24 Galerie et appareil photo"}}
    N25{{"N-25 Feuille de partage"}}
    N26{{"N-26 Écran d'accueil"}}
    N27{{"N-27 Sauvegarde iCloud"}}
    N28{{"N-28 Sauvegarde Google"}}
    N18 -->|DF-89| N20
    N20 -->|DF-90| N18
    N18 -->|DF-91| N21
    N21 -->|DF-92| N18
    N19 -->|DF-93| N20
    N20 -->|DF-94| N19
    N19 -->|DF-95| N21
    N21 -->|DF-96| N19
    N20 -->|DF-97| N16
    N16 -->|DF-98| N20
    N21 -->|DF-99| N16
    N16 -->|DF-100| N21
    N20 -->|DF-101| N17
    N17 -->|DF-102| N20
    N21 -->|DF-103| N17
    N17 -->|DF-104| N21
    N20 -->|DF-105| N22
    N22 -->|DF-106| N20
    N21 -->|DF-107| N23
    N23 -->|DF-108| N21
    N24 -->|DF-109| N20
    N24 -->|DF-110| N21
    N20 -->|DF-111| N25
    N21 -->|DF-112| N25
    N20 -->|DF-113| N26
    N21 -->|DF-114| N26
    N16 -->|DF-115| N27
    N27 -->|DF-116| N16
    N16 -->|DF-117| N28
    N28 -->|DF-118| N16
```

### Nœuds et flux

Les flux sont rangés comme le graphe : acteurs, base du jeu, coffre, stores, fenêtres du système, sauvegardes.

```yaml
noeuds:
  - id: N-16
    type: stockage
    nom: "Base SQLite du jeu, dans le dossier privé de l'appli (expo-sqlite, D-359)"
    modele: SQL
  - id: N-17
    type: stockage
    nom: "Coffre du téléphone : Trousseau sur iPhone, Keystore sur Android (expo-secure-store, D-359), hors de la sauvegarde (D-366)"
    modele: NoSQL
  - id: N-18
    type: acteur
    nom: "Nouveau joueur"
    role: R-01
  - id: N-19
    type: acteur
    nom: "Joueur"
    role: R-02
  - id: N-20
    type: infra
    nom: "Appli iOS (Expo, D-362)"
  - id: N-21
    type: infra
    nom: "Appli Android (Expo, D-362)"
  - id: N-22
    type: tiers
    nom: "App Store : l'achat par StoreKit 2 (react-native-iap, D-361)"
  - id: N-23
    type: tiers
    nom: "Google Play : l'achat par Google Play Billing (react-native-iap, D-361)"
  - id: N-24
    type: tiers
    nom: "Galerie et appareil photo du téléphone, et la fenêtre photo du système (D-210, D-254, D-296, D-368, D-369, D-370)"
  - id: N-25
    type: tiers
    nom: "Feuille de partage du téléphone, puis l'appli que choisit le joueur (expo-sharing, F-019.c, D-242)"
  - id: N-26
    type: tiers
    nom: "Écran d'accueil du téléphone : l'icône de l'appli (expo-alternate-app-icons, D-338)"
  - id: N-27
    type: tiers
    nom: "Sauvegarde iCloud de l'iPhone (D-227)"
  - id: N-28
    type: tiers
    nom: "Sauvegarde Google d'Android (D-227)"

flux:
  # acteurs
  - {id: DF-89, de: N-18, vers: N-20, donnees: [E-01], features: [F-070], flows: [], protocole: "écran tactile", sensible: true}
  - {id: DF-90, de: N-20, vers: N-18, donnees: [E-01, E-04], features: [F-070], flows: [], protocole: "écran", sensible: true}
  - {id: DF-91, de: N-18, vers: N-21, donnees: [E-01], features: [F-070], flows: [], protocole: "écran tactile", sensible: true}
  - {id: DF-92, de: N-21, vers: N-18, donnees: [E-01, E-04], features: [F-070], flows: [], protocole: "écran", sensible: true}
  - {id: DF-93, de: N-19, vers: N-20, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-19], features: [F-005, F-016, F-018, F-019, F-022, F-024, F-028, F-030, F-031, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-044, F-046, F-047, F-048, F-049, F-050, F-051, F-052, F-053, F-056, F-058, F-060, F-061, F-063, F-066, F-067, F-068, F-072, F-077, F-078, F-079, F-083, F-084, F-086], flows: [], protocole: "écran tactile", sensible: true}
  - {id: DF-94, de: N-20, vers: N-19, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-19, E-20], features: [F-002, F-005, F-009, F-010, F-011, F-012, F-014, F-016, F-017, F-018, F-019, F-020, F-021, F-022, F-024, F-025, F-026, F-027, F-030, F-031, F-033, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-043, F-044, F-045, F-048, F-049, F-050, F-051, F-052, F-053, F-054, F-055, F-056, F-057, F-058, F-059, F-062, F-066, F-067, F-072, F-075, F-077, F-078, F-079, F-083, F-084, F-085, F-086], flows: [], protocole: "écran", sensible: true}
  - {id: DF-95, de: N-19, vers: N-21, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-19], features: [F-005, F-016, F-018, F-019, F-022, F-024, F-028, F-030, F-031, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-044, F-046, F-047, F-048, F-049, F-050, F-051, F-052, F-053, F-056, F-058, F-060, F-061, F-063, F-066, F-067, F-068, F-072, F-077, F-078, F-079, F-083, F-084, F-086], flows: [], protocole: "écran tactile", sensible: true}
  - {id: DF-96, de: N-21, vers: N-19, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-19, E-20], features: [F-002, F-005, F-009, F-010, F-011, F-012, F-014, F-016, F-017, F-018, F-019, F-020, F-021, F-022, F-024, F-025, F-026, F-027, F-030, F-031, F-033, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-043, F-044, F-045, F-048, F-049, F-050, F-051, F-052, F-053, F-054, F-055, F-056, F-057, F-058, F-059, F-062, F-066, F-067, F-072, F-075, F-077, F-078, F-079, F-083, F-084, F-085, F-086], flows: [], protocole: "écran", sensible: true}
  # base du jeu : écritures, puis lectures
  - {id: DF-97, de: N-20, vers: N-16, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [F-016, F-018, F-019, F-022, F-024, F-028, F-030, F-031, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-051, F-052, F-053, F-056, F-058, F-060, F-061, F-063, F-066, F-067, F-070, F-072, F-077, F-078, F-079, F-086], flows: [FL-19, FL-20, FL-22, FL-23], protocole: "expo-sqlite, appel local ; une transaction par geste validé (D-359, NFR-X-33)", sensible: true}
  - {id: DF-98, de: N-16, vers: N-20, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [F-002, F-009, F-010, F-011, F-012, F-014, F-016, F-017, F-018, F-019, F-020, F-021, F-022, F-024, F-026, F-030, F-031, F-033, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-043, F-048, F-050, F-051, F-052, F-053, F-054, F-056, F-057, F-058, F-059, F-062, F-066, F-067, F-070, F-072, F-075, F-077, F-078, F-079, F-085, F-086], flows: [FL-19, FL-20, FL-22, FL-23], protocole: "expo-sqlite, appel local", sensible: true}
  - {id: DF-99, de: N-21, vers: N-16, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [F-016, F-018, F-019, F-022, F-024, F-028, F-030, F-031, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-051, F-052, F-053, F-056, F-058, F-060, F-061, F-063, F-066, F-067, F-070, F-072, F-077, F-078, F-079, F-086], flows: [FL-19, FL-20, FL-22, FL-23], protocole: "expo-sqlite, appel local ; une transaction par geste validé (D-359, NFR-X-33)", sensible: true}
  - {id: DF-100, de: N-16, vers: N-21, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [F-002, F-009, F-010, F-011, F-012, F-014, F-016, F-017, F-018, F-019, F-020, F-021, F-022, F-024, F-026, F-030, F-031, F-033, F-034, F-036, F-037, F-038, F-040, F-041, F-042, F-043, F-048, F-050, F-051, F-052, F-053, F-054, F-056, F-057, F-058, F-059, F-062, F-066, F-067, F-070, F-072, F-075, F-077, F-078, F-079, F-085, F-086], flows: [FL-19, FL-20, FL-22, FL-23], protocole: "expo-sqlite, appel local", sensible: true}
  # coffre du téléphone
  - {id: DF-101, de: N-20, vers: N-17, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "expo-secure-store, appel local ; le temps gratuit toutes les 5 s et au passage en arrière-plan (D-359)", sensible: true}
  - {id: DF-102, de: N-17, vers: N-20, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "expo-secure-store, appel local", sensible: true}
  - {id: DF-103, de: N-21, vers: N-17, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "expo-secure-store, appel local ; le temps gratuit toutes les 5 s et au passage en arrière-plan (D-359)", sensible: true}
  - {id: DF-104, de: N-17, vers: N-21, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "expo-secure-store, appel local", sensible: true}
  # stores : l'achat, sa restauration et la question à chaque ouverture (D-280)
  - {id: DF-105, de: N-20, vers: N-22, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "StoreKit 2 par react-native-iap, le réseau du store (D-361)", sensible: true}
  - {id: DF-106, de: N-22, vers: N-20, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "StoreKit 2 par react-native-iap, réponse signée par Apple (D-361)", sensible: true}
  - {id: DF-107, de: N-21, vers: N-23, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "Google Play Billing par react-native-iap, le réseau du store (D-361)", sensible: true}
  - {id: DF-108, de: N-23, vers: N-21, donnees: [E-19], features: [F-083, F-084], flows: [FL-21], protocole: "Google Play Billing par react-native-iap (D-361)", sensible: true}
  # fenêtres du système
  - {id: DF-109, de: N-24, vers: N-20, donnees: [E-04], features: [F-042, F-044, F-045, F-046, F-058], flows: [], protocole: "galerie et albums du téléphone (expo-media-library, D-368), lus sans réseau et gardés en mémoire seulement, rien que les photos partagées avec l'appli si l'accès est limité (D-370) ; appareil photo et fenêtre photo du système (expo-image-picker), qui donnent un fichier temporaire, effacé dès que la graine est tirée (NFR-X-39)", sensible: true}
  - {id: DF-110, de: N-24, vers: N-21, donnees: [E-04], features: [F-042, F-044, F-045, F-046, F-058], flows: [], protocole: "galerie et albums du téléphone (expo-media-library, D-368), lus sans réseau et gardés en mémoire seulement, rien que les photos partagées avec l'appli si l'accès est limité (D-370) ; appareil photo et fenêtre photo du système (expo-image-picker), qui donnent un fichier temporaire, effacé dès que la graine est tirée (NFR-X-39)", sensible: true}
  - {id: DF-111, de: N-20, vers: N-25, donnees: [E-03, E-04], features: [F-019], flows: [], protocole: "expo-sharing ; une image fixe en art généré, dans un fichier temporaire effacé après le partage (D-323, NFR-X-37, NFR-X-39)", sensible: true}
  - {id: DF-112, de: N-21, vers: N-25, donnees: [E-03, E-04], features: [F-019], flows: [], protocole: "expo-sharing ; une image fixe en art généré, dans un fichier temporaire effacé après le partage (D-323, NFR-X-37, NFR-X-39)", sensible: true}
  - {id: DF-113, de: N-20, vers: N-26, donnees: [E-17], features: [F-063, F-066], flows: [], protocole: "expo-alternate-app-icons, appel local (D-338)", sensible: false}
  - {id: DF-114, de: N-21, vers: N-26, donnees: [E-17], features: [F-063, F-066], flows: [], protocole: "expo-alternate-app-icons, appel local (D-338)", sensible: false}
  # sauvegarde du téléphone : la base du jeu, jamais le coffre (D-366)
  - {id: DF-115, de: N-16, vers: N-27, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [], flows: [FL-18, FL-23, FL-28], protocole: "sauvegarde iCloud du téléphone, faite par le système quand le joueur l'a activée (D-227)", sensible: true}
  - {id: DF-116, de: N-27, vers: N-16, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [], flows: [FL-18, FL-23, FL-28], protocole: "restauration iCloud, sur un nouvel iPhone ou après une réinstallation (D-227)", sensible: true}
  - {id: DF-117, de: N-16, vers: N-28, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [], flows: [FL-18, FL-23, FL-28], protocole: "sauvegarde Google du téléphone, faite par le système quand le joueur l'a activée (D-227, D-360)", sensible: true}
  - {id: DF-118, de: N-28, vers: N-16, donnees: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-20], features: [], flows: [FL-18, FL-23, FL-28], protocole: "restauration Google, sur un nouveau téléphone Android ou après une réinstallation (D-227)", sensible: true}
```

### Features et stockages sans flux

Aucune feature qui lit ou écrit des données ne manque, et chaque stockage est atteint. F-025, F-026, F-027 et F-055 ne lisent aucune entité : elles ne sont que dans les flux de l'écran (DF-94, DF-96). F-005, F-044 à F-050 et F-068 ne passent que par l'écran et, pour les photos, par la galerie (DF-109, DF-110) : le brouillon reste en mémoire (D-353), et seule la publication (F-051) écrit dans la base. Les flux des sauvegardes ne citent aucune feature : le système les fait seul, et FL-18, FL-23 et FL-28 disent ce qu'elles rendent sur un nouveau téléphone.

### Flux sensibles

28 des 30 flux sont sensibles (D-365) ; seuls DF-113 et DF-114, le thème de l'icône (E-17), ne le sont pas. À reprendre dans le modèle de menaces :

| Ce qu'ils portent | Entre | Flux |
| --- | --- | --- |
| Tout ce que le joueur voit et fait, son profil compris | Le joueur ou le nouveau joueur et l'appli | DF-89 à DF-96 |
| Toutes les données du jeu : profil, posts avec leur lieu et leurs personnes identifiées, amis, messages, temps de jeu (E-14) | L'appli et la base du jeu | DF-97 à DF-100 |
| Le déblocage et le temps gratuit passé (E-19) | L'appli et le coffre | DF-101 à DF-104 |
| L'achat et sa restauration, avec le compte du store du téléphone (E-19), par le réseau | L'appli et l'App Store ou Google Play | DF-105 à DF-108 |
| Les vraies photos et vidéos du joueur, avant que le téléphone n'en tire la graine (E-04, NFR-X-39) ; pour la grille et les albums, leurs vignettes, noms et nombres, gardés en mémoire seulement (D-368, D-370) | La galerie et l'appareil photo, et l'appli | DF-109, DF-110 |
| Une image en art généré d'un post, qui quitte le jeu pour l'appli choisie (NFR-X-37) | L'appli et la feuille de partage | DF-111, DF-112 |
| Une copie de toute la base du jeu, hors du téléphone ; une sauvegarde faite avant « Effacer mes données » (F-063) la garde jusqu'à la suivante | La base du jeu et la sauvegarde iCloud ou Google | DF-115 à DF-118 |

### Propriétaire de chaque enregistrement

Un téléphone n'a qu'un joueur (D-227, D-230) et aucun compte en ligne (D-225) : tout ce que garde le jeu est au joueur du téléphone. Qui tient le téléphone déverrouillé est ce joueur (R-02) ; seul « Effacer mes données » redemande le déverrouillage (D-176). Le nouveau joueur (R-01) n'a que F-070 et n'écrit que le nouveau profil. Les comptes fictifs ne sont pas des rôles : ce qu'ils font, le téléphone l'écrit (D-221, D-352).

| Entité | Écrite par | Ce que le joueur en fait quand il n'en est pas l'auteur |
| --- | --- | --- |
| E-01 Compte | Le joueur, une seule ligne (TB-40) | — |
| E-03 Post | Le joueur, ou le téléphone pour un ami ou un compte fictif (F-051, D-351) | Le lire, le liker, le commenter, l'enregistrer, le partager, ce qui change ses nombres (D-353) ; le cacher en bloquant son auteur (D-325) |
| E-04 Média | Celui qui écrit le post, la story, le message ou le profil qui le porte | Le voir ; il est effacé avec ce qui le porte |
| E-05 Commentaire | Le joueur, ou le téléphone pour un bot (D-271, D-363) | Le lire, le liker ; ceux d'un compte bloqué sont effacés (F-078) |
| E-06 Like | Le joueur, ou le téléphone pour un ami (D-271) | Le voir compté ; ceux d'un compte bloqué sont effacés (F-078) |
| E-07 Collection | Le joueur | — |
| E-08 Notification | Le téléphone, pour un bot (D-221, D-271) | La marquer vue (F-022) ; accepter ou refuser une invitation (F-028) |
| E-09 Relation d'amitié | Le joueur, et le téléphone quand un bot accepte ou invite (FL-19, FL-20) | Accepter, refuser, retirer, bloquer, débloquer (F-028, F-077 à F-079) |
| E-10 Conversation | Le téléphone, avec l'amitié (D-071) | La lire, ce qui la marque lue (F-038) |
| E-11 Message | Le joueur, ou le téléphone pour l'ami (D-270) | Le lire, y répondre ; effacé avec la conversation (F-077, F-078) |
| E-12 Story | Le joueur, ou le téléphone pour un ami (FL-20) | La voir, ce qui la marque vue (F-036) ; le téléphone note quels amis ont vu celles du joueur (D-284) |
| E-13 Recherche | Le téléphone : graine et tendances du jour (D-307, D-308) | La lancer (F-052, F-053) |
| E-14 Minuteur de couleur | Le téléphone (D-230) | Régler la durée, réinitialiser (F-060, F-061) |
| E-17 Préférences d'interface | Le joueur, sur le téléphone (D-103) | — |
| E-19 Déblocage du jeu | Le téléphone, à part, d'après le store (D-253, D-280) ; l'achat est au compte du store | Acheter, restaurer (F-083, F-084) ; « Effacer mes données » n'y touche pas (D-253) |
| E-20 Geste attendu | Le téléphone, pour un bot (D-352) | Rien, sinon « en train d'écrire » avant une réponse prévue (F-038, D-270, D-367) ; ses gestes l'annulent (D-352, D-355) |

Le registre règle chaque cas : ce graphe ne laisse aucune question ouverte. L'incohérence trouvée en l'écrivant, Q-16 (la galerie de P-12 et la permission des photos, docs/questions.md), est réglée par D-368.

## Contrats de pages

Étape 8, prompts 13 et 14 de la méthode ; leurs choix sont dans D-367. Les 35 contrats sont dans le dépôt, un fichier par page, de docs/pages/P-03.yaml à docs/pages/P-42.yaml : 409 composants, chacun avec sa feature, la primitive qui le dessine (UI-01 à UI-33), les colonnes qu'il lit ou écrit, les flux qui les portent et les conditions qui le montrent ou l'activent. Les IDs de composants retirés par D-220 ne sont pas repris.

### Manques trouvés (prompt 13)

Aucun MANQUANT ne reste : chaque manque trouvé en écrivant les contrats est réglé.

| Page | Manque | Réglé par |
| --- | --- | --- |
| Toutes, sauf P-27 et P-36 | Aucune primitive ne dessinait le grisage (F-024) | UI-33 « filtre-gris », dans docs/design-system.yaml |
| P-04 | Une notification « commentaire » ne disait pas quel commentaire elle cite | TB-48.commentaire\_id |
| P-37 | « Vue par » met le dernier venu en haut, et TB-53 ne gardait aucun ordre | TB-53.vue\_le |

### Contrôle des contrats (prompt 14)

Les contrôles du registre sur les contrats passent (L10-01 à L10-13, B10-02, B10-03, BDS-02). Les écarts lus en plus sont de classe A et corrigés :

| Écart | Correction |
| --- | --- |
| TB-48.story\_id : aucun écran ne la lit, et aucune notification ne vise une story (FL-22) | Colonne retirée |
| TB-57.id : aucun écran ne la lit, et sa raison manquait | Sa raison dit à quoi elle sert |
| Des composants lisent ou écrivent une entité que leur feature ne cite pas : F-009, F-016, F-018, F-026, F-031, F-038, F-062, F-075 | Le registre ajoute ces entités aux features, et ces features aux entités (D-367) |

Q-16, la galerie de P-12 et la permission des photos, est réglée par D-368, que citent les contrats de P-12 et de P-38.
