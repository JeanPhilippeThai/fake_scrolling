<!-- Source: https://claude.ai/artifact/JrVRgnJKXnwGC28FuPVUwz, tab "Tab 1", rev 292, exported 2026-12-16 -->
# Fake scrolling — inventaire des écrans

Nov 15, 2026 · @Jp

Le design compte 35 écrans, de P-03 à P-42, plus 48 états de page dessinés à part (D-040, D-041). Ils suivent l'ordre du parcours : Accueil, Messages, Nouveau post, Recherche, Profil. Les panneaux de la création d'un post, ajoutés ensuite, sont à la fin (P-24 à P-26), suivis de la création du profil (P-27), premier écran au premier lancement (D-225), du panneau Amis proches (P-28), du post ouvert depuis Messages (P-30), du panneau Retirer ou bloquer (P-31), de la page Comptes bloqués (P-32) et de la page Débloquer le jeu (P-36), qui couvre l'appli après 30 min de jeu gratuit (D-253), du panneau Vue par (P-37), ouvert depuis sa propre story (D-282), et du panneau Albums (P-38), ouvert par « Récents » de P-12 (D-295), puis du post ouvert depuis le Profil (P-39, D-316), et de l'onglet « Enregistrés » du Profil : une collection (P-40), son panneau (P-41) et un post enregistré ouvert (P-42, D-324, D-327). P-01, P-02, P-22, P-29, P-33, P-34 et P-35 sont retirés (D-220, D-225, D-228).

- **Écran** : toute vue distincte, y compris un panneau qui se superpose à une autre page (notifications, commentaires, options…).
- **Pas de regroupement** : un même élément présent sur plusieurs pages (menu du bas, grisage) est relisté sur chacune.
- **Colonnes** : élément (verbe + objet), description en une ligne, données affichées ou modifiées, états visibles. Un état qui n'existe pas dans le design est noté « aucun dessiné ».
- **« à confirmer »** : comportement déduit, ou propre à la maquette de démo, et non visible dans le design.

**États de page** : un écran dessiné à part qui montre une page dans un état (chargement, vide, erreur, succès). Son ID est celui de sa page plus une lettre (P-03.a). Chaque page liste les siens sous son tableau, avec leur artboard dans le design (D-040).

**Vocabulaire** : « légende » désigne le texte d'un post ; « description » est réservé au profil.

## P-03 Accueil — fil

Fil plein écran, un post à la fois, avec actions en colonne à droite et cloche en haut à droite.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Passer au post suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position dans le fil ; 8 posts de plus chargés près de la fin | En cours de glisser ; retour en place si glisser trop court ; chargement des posts suivants (P-03.a) ; erreur de chargement (P-03.b) |
| Voir un post photo | Image plein écran de formes colorées | Image du post (art généré à partir de la photo, jamais le vrai média (D-086, D-224, D-262)) | Couleur ou grisage selon les cycles |
| Voir un post vidéo | Formes animées en boucle, environ 30 % des posts simples | Durée de 8 à 20 s | Lecture en boucle ; aucune pause dessinée |
| Suivre la lecture d'une vidéo | Fine ligne blanche collée au menu, avec un point au bout | Progression de la vidéo | Se remplit puis repart ; on ne peut pas la faire glisser |
| Faire défiler un carrousel | Glisser à gauche ou à droite entre 3 à 5 photos ou vidéos mêlées (D-167), environ 35 % des posts | Photo affichée | Une photo ou une vidéo à la fois ; une vidéo ne joue, en boucle avec sa ligne de progression, que quand elle est affichée, et repart du début quand on revient sur elle (D-170) |
| Voir la position dans le carrousel | Points centrés juste au-dessus du pseudo, sans fond | Numéro de la photo, nombre total | Point blanc plein = photo affichée ; autres semi-transparents |
| Lire un carrousel de pause | Post de @fakescrolling tous les 5 à 8 posts : 4 phrases courtes, une par photo | Une des 5 séries de phrases | Fond pastel différent par phrase ; masqué si l'interrupteur de P-23 est désactivé |
| Suivre un post Inspire / Expire | Cercle qui grandit et rétrécit avec « Inspire » puis « Expire », environ 1 post sur 8 | Cycle de 8 s | Animation continue ; figée si l'appareil réduit les animations |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 | Nombre d'enregistrements | Vide ; plein quand enregistré |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 | Nombre de partages | — |
| Voir la photo du publieur | Rond en haut de la colonne de droite | Photo floue du publieur | Non cliquable |
| Lire le pseudo du publieur | Nom en blanc au-dessus de la légende | Pseudo en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Ouvrir les notifications | Cloche blanche en haut à droite, ouvre P-04 | Nombre de nouveautés | Pastille rouge avec chiffre ; sans pastille quand tout est vu |
| Lire une confirmation | Message noir en bas après une action | Texte de l'action (enregistré, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés, durée réglée dans P-17 | De couleur à noir et blanc après 10 cycles ; aucun message |
| Ouvrir l'Accueil | Icône maison du menu du bas | Aucune | Active (verte) sur cette page |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-03.a | Fil : chargement | « Chargement des posts suivants… » sous le dernier post chargé | `Etat-P03-fil-chargement.dc.html` |
| P-03.b | Fil : erreur de chargement | « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P03-fil-erreur.dc.html` |
| P-03.d | Post publié | Toast « Post publié. » sur le post qu’on vient de publier | `Etat-P13-publication-succes.dc.html` |

## P-04 Accueil — panneau Notifications

Panneau centré sous la cloche, par-dessus le fil : invitations d'amis puis activité : likes, commentaires et identifications reçus, et invitations acceptées par un bot (D-056, D-061, D-238).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer les notifications | Tap sur la partie assombrie autour du panneau | Aucune | — |
| Faire défiler les notifications | Liste qui défile, sans barre de défilement | Aucune | — |
| Voir les invitations d'amis | Section « Invitations » : photo floue, pseudo, @ | 3 demandes en démo (hors démo : vraies demandes reçues et en attente, D-044) | Section masquée quand toutes sont refusées |
| Accepter une invitation | Bouton vert « Accepter » | Statut de la demande | Devient « Ami » en vert |
| Refuser une invitation | Bouton « Refuser » | Statut de la demande | La ligne disparaît |
| Voir l'activité reçue | Section « Activité » : photo floue, « X a aimé ton post », « X a commenté ton post : « … » » ou « X t’a identifié·e dans son post », puis l'ancienneté (« · 9 min ») et la miniature du post | 7 notifications en démo (4 likes, 2 commentaires, 1 identification), pseudo, ancienneté | Chargement (P-04.b) ; erreur (P-04.c) ; panneau vide : « Aucune notification » (P-04.a) |
| Voir qu'un bot a accepté son invitation | Première ligne de « Activité » : photo floue, « X a accepté ton invitation » et l'ancienneté (« · 1 min »), sans miniature (D-238) | Pseudo du bot, ancienneté ; 1 en démo | Un tap ne fait rien |
| Voir le post liké | Miniature carrée à droite de chaque like | Aperçu du post | Non cliquable : un tap ne fait rien (D-274) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-04.a | Aucune notification | « Aucune notification » · « Les invitations, les likes, les commentaires et les identifications reçus s’affichent ici. » (D-066) | `Etat-P04-notifications-vide.dc.html` |
| P-04.b | Notifications : chargement | Panneau avec indicateur de chargement | `Etat-P04-notifications-chargement.dc.html` |
| P-04.c | Notifications : erreur | « Les notifications n’ont pas pu être chargées. » avec « Réessayer » | `Etat-P04-notifications-erreur.dc.html` |

## P-05 Panneau Commentaires

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) ou un de ses posts (P-39, D-318) ou un post enregistré (P-42, D-327) : on lit, on like et on publie des commentaires.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer les commentaires | Croix en haut à droite ou tap sur le fond assombri | Aucune | — |
| Lire les commentaires | Liste : photo floue, pseudo · ancienneté, texte | 6 commentaires en démo + les miens en tête ; texte en charabia + émojis | Chargement (P-05.a) ; vide (P-05.b) ; erreur (P-05.d) |
| Liker un commentaire | Petit cœur à droite de chaque commentaire, compteur dessous | Nombre de likes du commentaire | Vide gris ; plein rouge quand liké (+1) |
| Écrire un commentaire | Champ « Ajouter un commentaire… » en bas, avec sa photo | Texte (150 caractères max) | Vide ; rempli |
| Publier un commentaire | Bouton « Publier » à droite du champ | Nouveau commentaire signé moi.ici · à l'instant ; compteur du post +1 | Gris si champ vide ; texte tapé visible moins d'1 s puis charabia (émojis gardés) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-05.a | Commentaires : chargement | Panneau sans commentaires, indicateur de chargement | `Etat-P05-commentaires-chargement.dc.html` |
| P-05.b | Aucun commentaire | « Aucun commentaire » · « Écris le premier. » | `Etat-P05-commentaires-vide.dc.html` |
| P-05.d | Commentaires : erreur | « Les commentaires n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P05-commentaires-erreur.dc.html` |

## P-06 Panneau Enregistrer dans une collection

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) ou un de ses posts (P-39, D-318) ou un post enregistré (P-42, D-327) : on range le post dans une collection.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri | Aucune | — |
| Enregistrer dans une collection | Ligne par collection avec pastille de couleur et nom | 1 collection au départ : Favoris, créée avec le compte (D-161) | Collection choisie encadrée en vert avec « enregistré » ; le panneau se ferme |
| Retirer d'une collection | Tap sur la collection déjà choisie | Enregistrement du post | Message « Retiré de … » |
| Créer une collection | Ligne en pointillé « Nouvelle collection » ; un tap la remplace par le champ « Nom de la nouvelle collection » et le bouton « Créer » (D-320) | Nom tapé, 24 caractères au plus, avec le compteur « n/24 » (D-326) ; il devient du charabia, émojis gardés (D-320) | « Créer » gris tant que le nom est vide ou fait seulement d'espaces ; le post y est enregistré aussitôt, avec « Enregistré dans … » (D-320) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-07 Panneau Partager

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) ou un de ses posts (P-39, D-318) ou un post enregistré (P-42, D-327) : deux façons de partager le post (D-242).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri | Aucune | — |
| Envoyer à un ami | Rangée « Envoyer à » en tête du panneau, ses amis du plus récent échange au plus ancien, dans l'ordre des discussions de P-08 (D-321) ; un tap envoie le post à cet ami ; cachée tant que le joueur n'a aucun ami (P-07.b) | Post envoyé en message (reçu dans la conversation de l'ami, D-044) ; message « Envoyé à … » sur P-03, P-16, P-30, P-39 ou P-42 | Chargement de la rangée : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) |
| Partager ailleurs | Ligne vers d'autres apps | Image générée du post, via la feuille de partage du téléphone (D-242) | Message « Partagé. » sur P-03, P-16, P-30, P-39 et P-42 (D-051) ; grisé et sans effet tant que l'image du post n'est pas prête, ou après un dessin échoué jusqu'à la fermeture du panneau (P-07.c, D-336) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-07.b | Partager sans ami | Le joueur n'a aucun ami : la rangée « Envoyer à » est cachée, seul « Partager ailleurs » reste (D-321) | `Etat-P07-partager-sans-ami.dc.html` |
| P-07.c | « Partager ailleurs » grisé | L'image du post n'est pas encore prête, ou son dessin a échoué : « Partager ailleurs » est gris pâle et ne fait rien au toucher ; la rangée « Envoyer à » reste active (D-336, D-337) | `Etat-P07-partager-image-en-attente.dc.html` |

## P-08 Messages — liste des discussions

Titre, loupe et + en haut, rangée de stories, puis la liste des discussions.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Rechercher une discussion | Petite loupe en haut à droite, ouvre un champ « Rechercher » sous le titre | Texte saisi ; filtre par prénom ou @ | Champ masqué ; affiché ; liste filtrée ; liste vide sans message si rien ne correspond |
| Ajouter un ami | Bouton + en haut à droite, ouvre P-11 | Aucune | — |
| Ajouter à sa story | Premier rond « Ta story » : son petit + vert, ou le rond entier quand le joueur n'a aucune story en cours, ouvre P-12 avec Story présélectionnée | Destination de publication : Story | Sans story en cours : rond sans cercle, tout le rond ouvre P-12 ; avec une story en cours : seul le petit + ouvre P-12 (D-282) |
| Revoir sa story | Tap sur la photo cerclée de « Ta story », tant que le joueur a une story en cours ; ouvre P-10 | Sa story ; en démo, une story publiée il y a 1 h, ou celle partagée depuis la création | Cercle vert = pas encore revue ; gris = revue ; une nouvelle story le remet au vert (D-282, D-284) |
| Voir la story d'un ami depuis la rangée | Rond cerclé avec le prénom dessous, ouvre P-10 | 6 amis avec une story en démo | Cercle vert = non vue ; gris = vue |
| Faire défiler les stories | Glisser la rangée de gauche à droite | Aucune | — |
| Voir la story d'un ami depuis la liste | Tap sur la photo cerclée d'une discussion, ouvre P-10 | Story de l'ami | Cercle vert ou gris ; photo sans cercle si pas de story |
| Ouvrir une discussion | Tap sur le nom ou l'aperçu, ouvre P-09 | Discussion ; passe en lu | — |
| Lire l'aperçu d'une discussion | Pseudo, dernier message (« Toi : », « Photo ») · heure ; « Nouvel ami » · heure tant que la conversation d'un nouvel ami n'a aucun message | 9 discussions en démo, dont un nouvel ami en tête, texte en charabia | Non lu : gras et point bleu ; nouvel ami : « Nouvel ami · 1 min », normal, sans point bleu, un tap ouvre « Aucun message » (D-257, D-263, D-267) ; lu : normal ; vide (P-08.a) ; chargement (P-08.c) ; erreur (P-08.d) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas | Aucune | Active (verte) sur cette page |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-08.a | Aucune discussion | « Aucune discussion » · « Ajoute un ami pour commencer à discuter. » avec « Ajouter un ami » | `Etat-P08-discussions-vide.dc.html` |
| P-08.b | Story publiée | Toast « Story publiée. » sur la liste des discussions ; « Ta story » porte un cercle vert et son petit + | `Etat-P13-story-succes.dc.html` |
| P-08.c | Discussions : chargement | Liste sans discussions, indicateur de chargement | `Etat-P08-discussions-chargement.dc.html` |
| P-08.d | Discussions : erreur | « Les discussions n’ont pas pu être chargées. » avec « Réessayer » | `Etat-P08-discussions-erreur.dc.html` |

## P-09 Messages — conversation

Fil de discussion avec un ami ; le menu du bas est masqué.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux discussions | Flèche en haut à gauche, ouvre P-08 | Aucune | — |
| Voir la story du contact | Tap sur sa photo cerclée en haut, ouvre P-10 | Story du contact | Cercle vert ou gris ; sans cercle si pas de story |
| Lire le nom du contact | Pseudo et @ en haut | Pseudo en charabia, @ en clair | — |
| Ouvrir les options du contact | Bouton « ⋯ » en haut à droite ; ouvre le panneau P-31 (D-190) | Aucune | — |
| Lire les messages | Bulles vertes (moi) à droite, grises (contact) à gauche, repère « Aujourd'hui » | Messages en charabia + émojis | Chargement (P-09.a) ; vide (P-09.b) ; erreur (P-09.d) |
| Voir une photo envoyée ou reçue | Image dans le fil de messages | Photo floutée | — |
| Voir un post reçu | Carte : photo ronde, pseudo et @ de l'auteur, puis photo floue du post ; un tap ouvre P-30 (D-162, D-163) | Post envoyé par l'ami (F-019.a) | Post plus disponible : case grise « Ce post n’est plus disponible. », rien à ouvrir (D-153) |
| Répondre à un message | Glisser un message vers la droite | Message cité | Flèche de réponse qui apparaît ; sélectionné au-delà d'un seuil |
| Voir le message cité | Bandeau « Réponse à … » au-dessus du champ, puis petite bulle au-dessus du message envoyé | Extrait du message cité | — |
| Annuler la réponse | Croix dans le bandeau « Réponse à … » | Message cité | Bandeau disparaît |
| Écrire un message | Champ « Message… » en bas | Texte saisi | Vide ; rempli |
| Envoyer un message | « Envoyer » apparaît dans la bulle dès qu'on tape | Nouveau message | Texte tapé visible moins d'1 s puis charabia (émojis gardés) |
| Envoyer une photo | Icône image tout à droite dans la bulle, visible quand le champ est vide | Photo floutée (choix de la photo : à confirmer, la maquette envoie une image de démo) | Masquée quand on tape |
| Voir que le contact écrit | Bulle grise à trois points | Saisie du contact | Quelques secondes avant la réponse du bot, qui répond environ 3 fois sur 4 (D-222, D-270) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-09.a | Conversation : chargement | Conversation sans messages, indicateur de chargement | `Etat-P09-conversation-chargement.dc.html` |
| P-09.b | Aucun message | « Aucun message » · « Écris le premier message à Léa. » | `Etat-P09-conversation-vide.dc.html` |
| P-09.d | Conversation : erreur | « Les messages n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P09-conversation-erreur.dc.html` |

## P-10 Messages — lecteur de story

Story d'un ami, ou sa propre story, en plein écran, image par image.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Regarder une story | Image plein écran, parfois avec un court texte | Image floutée ; texte en charabia + émoji | Chargement (P-10.a) ; erreur (P-10.b) |
| Suivre la progression | Barres fines en haut, une par image | 2 ou 3 images, 5 s chacune | Barre en cours qui se remplit ; passées pleines ; à venir vides |
| Passer à l'image suivante | Tap sur les deux tiers droits de l'écran | Image affichée | Ferme la story après la dernière |
| Revenir à l'image précédente | Tap sur le tiers gauche de l'écran | Image affichée | Reste sur la première |
| Voir l'auteur de la story | Photo, prénom et ancienneté en haut ; « Ta story » pour la sienne | Prénom en charabia, « 2 h »… | — |
| Fermer la story | Croix en haut à droite, ou fin automatique | Story marquée vue | Cercle gris ensuite dans P-08 et P-09 |
| Voir qui a vu sa story | Seulement sur sa propre story : « Vue par » et le nombre en bas à gauche, avec un œil ; un tap met la story en pause et ouvre P-37 | Amis qui ont vu cette story-là (5 en démo) ; le joueur ne compte jamais (D-282, D-284) | « Pas encore vue », rien à toucher, tant qu'aucun ami ne l'a vue ; le nombre grandit à mesure que ses amis la voient (D-271, D-272) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-10.a | Story : chargement | Lecteur sans image, indicateur de chargement | `Etat-P10-story-chargement.dc.html` |
| P-10.b | Story : erreur | « La story n’a pas pu être chargée. » avec « Réessayer » | `Etat-P10-story-erreur.dc.html` |

## P-11 Messages — Ajouter un ami

On cherche un compte par son @ et on lui envoie une demande d'ami ; on peut aussi annuler une demande ou bloquer le compte.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la liste | Flèche en haut à gauche, ouvre P-08 | Aucune | — |
| Saisir un identifiant | Champ précédé d'un @, prêt à taper | Identifiant (minuscules, sans espace) | Vide ; rempli |
| Voir les comptes trouvés | Lignes : photo floue, @, pseudo | Jusqu'à 8 comptes dont le @ commence par la saisie (annuaire de 20 comptes en démo ; vrai annuaire : à confirmer) | Rien tant que le champ est vide ; liste de résultats ; recherche en cours (P-11.a) ; erreur (P-11.b) |
| Envoyer une demande d'ami | Bouton vert « Ajouter » | Demande d'ami | Devient « Demandé », gris ; un tap sur « Demandé » annule la demande et le bouton redevient « Ajouter » (D-191) |
| Voir qu'un compte est déjà ami | Bouton « Ami » gris et désactivé | Lien d'amitié existant | — |
| Voir qu'un compte est bloqué | Bouton « Bloqué » gris et désactivé, sans « ⋯ » ; on débloque depuis P-32 (D-190) | Blocage décidé par soi | — |
| Ouvrir les options d'un compte | Bouton « ⋯ » à droite de chaque compte non bloqué ; ouvre le panneau P-31 (D-190) | Aucune | — |
| Lire l'absence de résultat | Texte « Aucun compte trouvé. » | Aucune | Affiché seulement si la saisie ne peut pas être un identifiant (D-266) ; le compte du joueur n'est jamais dans les résultats |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-11.a | Recherche de comptes : chargement | Identifiant saisi, indicateur de recherche en cours | `Etat-P11-comptes-chargement.dc.html` |
| P-11.b | Recherche de comptes : erreur | « La recherche n’a pas abouti. » avec « Réessayer » | `Etat-P11-comptes-erreur.dc.html` |

## P-12 Nouveau post — choix des photos

Première étape de publication : aperçu carré en haut, galerie en dessous ; le menu du bas est masqué.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer la création | Croix en haut à gauche, revient à la page d'où la création a été ouverte (D-062) ; depuis la Recherche, la maquette rouvre P-14 | Brouillon abandonné, sans confirmation ni sauvegarde (D-045) | — |
| Voir l'aperçu de la photo ou de la vidéo | Grand carré sous le titre | Photo ou vidéo affichée | Une vidéo joue en boucle, sans son, avec sa durée en bas à gauche et une fine ligne de progression (D-168) |
| Voir sa position dans la sélection | Pastille « 2/4 » sur l'aperçu | Rang de la photo, nombre choisi | Visible seulement en sélection multiple |
| Choisir un album | Bouton « Récents » avec chevron, ouvre P-38 | Album choisi parmi ceux de la galerie du téléphone (D-254, D-295) | « Récents » par défaut ; puis le nom de l'album choisi, et la grille ne montre que ses photos et ses vidéos ; la sélection reste (D-295, D-298) |
| Activer la sélection multiple | Rond à deux carrés à droite de « Récents » | Mode simple ou multiple | Fond noir quand actif ; repasse à une seule photo quand on désactive |
| Ouvrir l'appareil photo | Rond avec appareil photo | La photo prise devient la photo du post ou de la story (D-296) | Ouvre l'appareil photo du téléphone, une fenêtre du système non dessinée (D-197, D-296) ; accès refusé : bandeau gris entre les boutons et la grille, qui reste tant que P-12 est ouverte (P-12.d ; sur Android P-12.e, D-298) |
| Choisir une photo ou une vidéo | Tap dans la grille de 4 colonnes | Les photos et vidéos de la galerie du téléphone (D-254 ; la demande d'accès est une fenêtre du système, D-197) ; l'art de la photo se prépare en arrière-plan sur le téléphone dès le choix (D-224, D-232) | Photo affichée voilée de blanc ; en multiple : numéro de 1 à 10, second tap retire ; vidéo : sa durée en bas à droite de la vignette (D-165) ; en multiple, photos et vidéos mêlées (D-167) ; vidéo de plus d'1 min voilée de blanc, un tap montre « Vidéo trop longue (1 min max). » sans la choisir (D-169) ; galerie vide (P-12.a) ; accès refusé (P-12.b ; sur Android P-12.c, D-199) |
| Passer à la légende | Lien « Suivant » en haut à droite, ouvre P-13 | Photos choisies | Toujours actif (au moins une photo choisie) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-12.a | Galerie vide | « Aucune photo » · « Ta galerie est vide. Prends une photo pour créer un post. » avec « Ouvrir l’appareil photo » | `Etat-P12-galerie-vide.dc.html` |
| P-12.b | Accès aux photos refusé (iPhone) | « Accès aux photos refusé » avec « Ouvrir les réglages » du téléphone | `Etat-P12-galerie-acces-refuse.dc.html` |
| P-12.c | Accès aux photos refusé (Android) | Sur Android : « Accès aux photos refusé » · « …dans les paramètres du téléphone. » avec « Ouvrir les paramètres » (D-199) | `Etat-P12-galerie-acces-refuse-android.dc.html` |
| P-12.d | Accès à l'appareil photo refusé (iPhone) | Aperçu, boutons et grille gardés ; entre les boutons et la grille, bandeau gris « Accès à l’appareil photo refusé » · « Pour prendre une photo, autorise fake scrolling à utiliser l’appareil photo dans les réglages du téléphone. » avec « Ouvrir les réglages » (D-296, D-298) | `Etat-P12-appareil-photo-refuse.dc.html` |
| P-12.e | Accès à l'appareil photo refusé (Android) | Comme P-12.d, avec « …dans les paramètres du téléphone. » et « Ouvrir les paramètres » (D-199) | `Etat-P12-appareil-photo-refuse-android.dc.html` |

## P-13 Nouveau post — légende

Deuxième étape : légende, destination (fil ou story), options, puis publication.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux photos | Flèche en haut à gauche, ouvre P-12 | Photos choisies conservées | — |
| Voir la miniature du post | Petit carré à gauche du champ | Première photo choisie | Pastille avec le nombre de photos si carrousel |
| Écrire une légende | Champ « Écris une légende… » | Légende, 500 caractères au plus, sans compteur (D-294) | Vide ; rempli |
| Choisir où publier | Choix « Publier dans » : Fil d'actualité ou Story | Destination du post | Fil d'actualité par défaut ; Story présélectionnée si l'on vient de « Ta story » (P-08) |
| Identifier des personnes | Ligne avec chevron, ouvre P-24 | Personnes identifiées | Vide ; @ de la personne ; « N personnes » |
| Ajouter un lieu | Ligne avec chevron, ouvre P-25 | Lieu | Vide ; nom du lieu choisi |
| Choisir l'audience | Ligne « Audience » avec la valeur à droite, ouvre P-26 | Tout le monde, Amis ou Amis proches | Valeur choisie affichée |
| Partager le post | Bouton vert « Partager dans le fil » (ouvre P-03) ou « Partager en story » (ouvre P-08) | Post publié : légende en charabia (D-118), photos en art généré (D-086, D-119) | Libellé selon la destination ; « Publication… » et fondu vers l'art généré et le charabia (P-13.c, D-120) ; succès : toast sur l'Accueil (P-03.d) ou dans Messages (P-08.b) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-13.c | Transformation avant publication | Une fois le post enregistré, la vraie photo et la vraie légende s’effacent en fondu pour l’art généré et le charabia (émojis gardés), puis le toast de succès (D-120) | `Etat-P13-transformation.dc.html` |

## P-14 Recherche — suggestions et tendances

Champ de recherche vide : suggestions puis tendances.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Saisir une recherche | Champ « Rechercher » en haut, ouvre P-15 dès qu'on tape | Texte saisi | Vide (cet écran) |
| Lancer une suggestion | 8 lignes empilées : loupe, texte, flèche en diagonale | Recherches en charabia (« vralo mizé »…), tirées au hasard à chaque ouverture parmi les mots des posts du téléphone (D-089, D-158) | Remplit le champ et ouvre P-15 ; chargement (P-14.a) ; erreur (P-14.b) |
| Lancer une tendance | 6 lignes classées : rang, texte, nombre de posts, 3 bandes de couleur | 6 mots du jour en charabia, nombre de posts inventé (« 24,1 k posts »), 3 couleurs des premiers résultats (D-308) | Remplit le champ et ouvre P-15 |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas | Aucune | Active (verte) sur cette page |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-14.a | Suggestions : chargement | Champ vide, indicateur de chargement à la place des suggestions | `Etat-P14-suggestions-chargement.dc.html` |
| P-14.b | Suggestions : erreur | « Les suggestions n’ont pas pu être chargées. » avec « Réessayer » | `Etat-P14-suggestions-erreur.dc.html` |

## P-15 Recherche — résultats

Toute recherche non vide donne une grille de 18 posts, les plus proches du point que le mot place sur une ligne (D-307).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Modifier la recherche | Champ « Rechercher » en haut | Texte saisi ; sa graine, un point sur une ligne (D-307) | Les résultats changent à chaque frappe |
| Revenir aux suggestions | Vider le champ, retour à P-14 avec les mêmes suggestions (D-309) | Aucune | — |
| Parcourir les résultats | Grille de 3 colonnes, tuiles verticales | 18 posts, les plus proches du point (D-307), nombre de likes | Toujours 18 ; chargement (P-15.a) ; erreur (P-15.c) |
| Ouvrir un résultat | Tap sur une tuile, ouvre P-16 | Post choisi | — |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas | Aucune | Active (verte) sur cette page |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-15.a | Recherche : chargement | Grille vide, indicateur de recherche en cours | `Etat-P15-recherche-chargement.dc.html` |
| P-15.c | Recherche : erreur | « La recherche n’a pas abouti. » avec « Réessayer » | `Etat-P15-recherche-erreur.dc.html` |

## P-16 Recherche — post ouvert

Les 18 résultats en plein écran, un post à la fois à partir de celui qu'on a touché, par-dessus la grille ; le menu du bas reste visible. Chaque post se comporte comme un post du fil, P-03 (D-046, D-049).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux résultats | Flèche blanche en haut à gauche ou touche Échap, ouvre P-15 | Aucune | — |
| Passer au résultat suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position parmi les 18 résultats | En cours de glisser ; retour en place si glisser trop court ; résistance au premier et au dernier résultat ; pas de posts suivants à charger (D-049) |
| Voir le post | Art généré du post en plein écran (D-139) | Formes du post | Couleur ou grisage selon les cycles |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur, sans animation si l'appareil réduit les animations ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 (D-050) | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 (D-050) | Nombre d'enregistrements | Vide ; plein quand enregistré |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 (D-050) | Nombre de partages | — |
| Voir la photo du publieur | Rond en haut de la colonne de droite | Photo floue du publieur | Non cliquable |
| Lire le pseudo du publieur | Nom en blanc au-dessus de la légende | Pseudo en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères (D-049) |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Lire une confirmation | Message noir en bas, au-dessus du menu, après une action | Texte de l'action (enregistré, retiré, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Active (verte) sur cette page |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

## P-17 Profil

Son propre profil : identité, minuteur de couleur, puis ses posts et ses collections, en deux onglets (D-324).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Ouvrir les options | Engrenage en haut à gauche, ouvre P-20 | Aucune | — |
| Modifier le profil | Lien « Modifier » en haut à droite, ouvre P-19 | Aucune | — |
| Lire son pseudo | Grand titre sur une ligne, à gauche de la photo | Pseudo en charabia, 16 caractères max | Texte tapé visible moins d'1 s après modification, puis charabia |
| Lire son @ | Identifiant sous le pseudo | @moi.ici, en clair | — |
| Voir ses compteurs | Ligne « 12 posts · 48 amis · 1 204 likes », chiffres en gras | Nombres fixes en démo (calcul réel : à confirmer) | — |
| Lire sa description | Paragraphe sous la photo | Description en charabia + émojis, 80 caractères max | Même bascule que le pseudo après modification |
| Changer sa photo de profil | Photo ronde à droite avec badge appareil photo, ouvre P-18 | Photo floutée | Nette environ 1 s après un changement, puis floutée |
| Suivre le minuteur | Titre « Minuteur » et ligne d'état ; en bas de la carte, sous un trait fin, une ligne grise toujours visible, aussi sur P-17.a à P-17.c : « Les couleurs reviennent après 4 h sans jouer. » (D-288, D-289) | Cycle en cours sur 10, % de gris, temps restant (mm:ss) | Après 10 cycles : « Noir et blanc. Réinitialise pour retrouver les couleurs. » |
| Voir l'avancement des cycles | 10 segments sous la ligne d'état | Cycles écoulés | Gris foncé = passé ou en cours ; gris clair = à venir |
| Allonger le cycle | Petite flèche haut dans la case « 2 min », à droite | Durée : 1, 2, 3, 5, 10, 15, 20 ou 30 min (2 par défaut) | Flèche grisée à 30 min |
| Raccourcir le cycle | Petite flèche bas dans la même case | Durée du cycle | Flèche grisée à 1 min |
| Réinitialiser les cycles | Bouton « Réinitialiser » sous la case, à droite | Repart du cycle 1, couleurs revenues partout | — |
| Voir ses posts | Onglet « Tes posts » (D-051, D-324), choisi à l'ouverture du Profil, et grille de 3 colonnes ; un tap sur une tuile ouvre ce post sur P-39 (D-316, D-318) | 9 posts floutés, sans jours restants : un post n’expire pas (D-097) | Vide (P-17.a) ; chargement (P-17.b) ; erreur (P-17.c) |
| Voir ses collections | Onglet « Enregistrés » à côté de « Tes posts » (F-085, D-324) : une carte par collection, avec ses 4 derniers posts floutés, sa pastille de couleur, son nom et son nombre de posts ; un tap ouvre P-40 ; dessous, « Touche le signet d’un post pour l’enregistrer dans une collection. » | Collections du joueur (E-07) ; dans la maquette, « Favoris » avec 5 posts enregistrés (D-327) | Collection sans post : carte à sa couleur avec un signet, « Aucun post » ; cartes affichées tout de suite, chaque tuile à la couleur de la collection tant que son art n'est pas prêt ou si son dessin échoue, sans anneau ni erreur (D-331) ; posts d'un compte bloqué cachés (D-325, non dessiné) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas | Aucune | Active (verte) sur cette page |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-17.a | Aucun post | « Aucun post pour l’instant » · « Tes posts s’affichent ici. » (D-051, D-097), avec « Créer un post » | `Etat-P17-posts-vide.dc.html` |
| P-17.b | Mes posts : chargement | Grille remplacée par un indicateur de chargement | `Etat-P17-posts-chargement.dc.html` |
| P-17.c | Mes posts : erreur | « Tes posts n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P17-posts-erreur.dc.html` |

## P-18 Profil — panneau Photo de profil

Panneau qui monte du bas pour changer de photo de profil.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri | Aucune | — |
| Choisir dans sa galerie | Bouton noir « Choisir dans ta galerie » | Vraie image de l'appareil, choisie dans la fenêtre photo du téléphone, sans demande d'accès (D-210) | Fichier refusé (P-18.a) |
| Choisir une image de démo | 4 ronds sous « Ou une image de démo » | Image choisie | Image actuelle cerclée de noir ; le panneau se ferme et P-17 montre la photo nette puis floutée ; propre à la maquette, hors registre (décision D-020) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-18.a | Photo : erreur de fichier | « Cette image n’a pas pu être utilisée. Choisis-en une autre. » | `Etat-P18-photo-erreur.dc.html` |

## P-19 Modifier le profil

Page plein écran pour changer son pseudo et sa description (pas le @).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Annuler la modification | Lien « Annuler » en haut à gauche, revient à P-17 | Saisies abandonnées | — |
| Saisir son pseudo | Champ « Pseudo », compteur « 0/16 » dessous | Pseudo (16 caractères max) | Prérempli avec le charabia du pseudo actuel (D-098) ; frappe bloquée à 16 |
| Saisir sa description | Champ « Description » sur 3 lignes, compteur « 0/80 » dessous | Description (80 caractères max) | Préremplie avec le charabia (D-098) ; frappe bloquée à 80 |
| Enregistrer le profil | Lien vert « Enregistrer » en haut à droite, revient à P-17 | Pseudo et description | Pseudo vide : l'ancien est gardé ; description vidable (D-099) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-20 Panneau Options

Panneau qui glisse depuis la gauche et couvre la moitié de l'écran du Profil.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir les options | Titre « Options » et trois lignes icône + texte | Aucune | Entrée en glissant depuis la gauche ; le reste de l'écran s'assombrit |
| Gérer son compte | Ligne « Gérer mon compte », ouvre P-21 | Aucune | — |
| Régler l'interface | Ligne « Interface de l'appli », ouvre P-23 | Aucune | — |
| Débloquer le jeu | Ligne « Débloquer le jeu complet » avec un cadenas, sous les deux autres ; ouvre P-36 avec sa croix (D-253, D-260) | Déblocage du jeu | Affichée tant que le jeu n'est pas débloqué ; aucun temps restant affiché |
| Fermer les options | Tap sur la partie assombrie | Aucune | Sortie en glissant vers la gauche |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-21 Mon compte

La page ouvre la liste des comptes bloqués et permet d'effacer ses données de ce téléphone pour commencer une nouvelle partie (D-226, D-237).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux options | Flèche en haut à gauche, rouvre le panneau Options (P-20) | Aucune | — |
| Voir son identifiant | « Identifiant » puis @moi.ici (D-237) | @ en clair | — |
| Voir ses comptes bloqués | Ligne encadrée « Comptes bloqués » sous l'identifiant, avec leur nombre et une flèche ; ouvre P-32 (D-190) | Nombre de comptes bloqués | — |
| Effacer ses données | Bouton rouge encadré « Effacer mes données » (D-237) | Aucune | Ouvre une confirmation |
| Confirmer l'effacement | Fenêtre « Tout effacer ? » · « Ton profil, tes posts, tes amis, tes messages et tes réglages seront effacés de ce téléphone. Tu recommenceras une nouvelle partie. » ; bouton rouge « Tout effacer », qui demande d'abord le déverrouillage du téléphone (D-176, D-237) | Profil, posts, amis, messages et réglages, effacés du téléphone (D-226) | Puis P-27 s'ouvre pour une nouvelle partie (D-226) ; échec (P-21.a) |
| Annuler l'effacement | Bouton « Annuler » dans la fenêtre | Aucune | La fenêtre se ferme |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-21.a | Effacement échoué | Dans la fenêtre de confirmation : « Tes données n’ont pas pu être effacées. Rien n’a été effacé. » avec « Réessayer » (D-237) | `Etat-P21-suppression-echec.dc.html` |

## P-23 Interface de l'appli

Choix du thème de l'icône, puis deux interrupteurs : les carrousels de pause et les vidéos avec les données mobiles.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux options | Flèche en haut à gauche, rouvre le panneau Options (P-20) | Aucune | — |
| Voir la nouvelle icône | Grand carré arrondi avec un F blanc, « fake scrolling » dessous | Thème choisi | Noir ; dégradé orange ; rouge |
| Choisir un thème | Trois cases Noir, Orange, Rouge avec mini-icône | Thème, gardé sur le téléphone (D-103) ; il change aussi l'icône de l'écran d'accueil du téléphone, et celle de P-36 (D-338, D-339) | Case choisie cerclée de noir |
| Activer les carrousels de pause | Interrupteur « Carrousels de pause », « Toutes les 5 à 8 publications. » | Réglage oui/non, gardé sur le téléphone (D-103) | Vert = actif ; gris = inactif : les carrousels de pause disparaissent du fil |
| Télécharger les vidéos avec les données mobiles | Interrupteur « Télécharger les vidéos avec les données mobiles », « Sinon, seulement en Wi-Fi. », sous les carrousels de pause (D-375, D-387) | Réglage oui/non, gardé sur le téléphone avec les préférences d’interface (E-17) | Gris = inactif, au départ : les vidéos du catalogue ne se téléchargent que sur Wi-Fi ; vert = actif : aussi avec les données mobiles |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-24 Nouveau post — panneau Identifier des personnes

Panneau qui monte du bas sur P-13 pour identifier des amis dans le post.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri | Aucune | — |
| Rechercher un ami | Champ « Rechercher », filtre par pseudo ou @ | Texte saisi | Vide ; liste filtrée |
| Identifier un ami | Ligne avec photo floue, pseudo, @ et case ronde à cocher | Personnes identifiées (tous ses amis, D-293) | Case vide ; cochée en vert ; second tap décoche ; chargement de la liste : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) |
| Lire l'absence de résultat | Texte « Aucun ami trouvé. » | Aucune | Affiché si rien ne correspond |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-25 Nouveau post — panneau Ajouter un lieu

Panneau qui monte du bas sur P-13 pour rattacher un lieu au post. Le lieu est tapé librement, sans liste de lieux (D-157).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri ; garde le lieu tapé | Aucune | — |
| Taper un lieu | Champ « Lieu » avec une icône de repère | Lieu du post, 60 caractères au plus, envoyé lisible (D-157) | Vide ; rempli ; la saisie s'arrête à 60 caractères |
| Retirer le lieu | Lien rouge « Retirer le lieu » sous le champ | Lieu du post | Visible seulement si le post a un lieu |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-26 Nouveau post — panneau Audience

Panneau qui monte du bas sur P-13 : qui peut voir le post.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri | Aucune | — |
| Choisir l'audience | Titre « Qui peut voir ce post ? » et trois lignes : Tout le monde, Amis, Amis proches, chacune avec une phrase | Audience du post | Choix coché en vert ; le panneau se ferme ; tant que la liste d'amis proches est vide, « Amis proches » est grisé, sa phrase gardée, et ne se coche pas (P-26.a, D-292) |
| Modifier la liste d'amis proches | Lien vert « Modifier la liste » sous les trois choix, avec le nombre d'amis proches à droite ; ouvre P-28 (D-060) | Liste d'amis proches | « Aucun ami proche », « 1 ami proche » ou « N amis proches » |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-26.a | Amis proches grisé (aucun ami proche) | « Amis » choisi ; « Amis proches », sa phrase et sa case en gris, sans pouvoir se cocher ; « Aucun ami proche » à droite de « Modifier la liste », qui reste vert (D-292, D-298) | `Etat-P26-amis-proches-vide.dc.html` |

## P-27 Création du profil

Premier écran au premier lancement, quand ce téléphone n'a pas encore de profil : on choisit son pseudo et son identifiant, gardés sur le téléphone, puis l'Accueil s'ouvre (D-225, D-063). Pas de flèche retour. Jamais grisée (D-052). Dans le design, c'est l'artboard `Inscription.dc.html`, au début du canvas.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Lire l'invitation | Titre « Crée ton profil » et phrase « Choisis comment les autres te verront. » (D-235) | Aucune | — |
| Saisir son pseudo | Champ « Pseudo » | Pseudo, 16 caractères au plus | Vide ; rempli |
| Saisir son identifiant | Champ « Identifiant » précédé d'un @, avec « 3 à 20 caractères : minuscules, chiffres, point et tiret bas. Tes amis te trouvent avec. » (D-236) | Identifiant : 3 à 20 caractères, lettres minuscules, chiffres, point et tiret bas ; une autre touche ne s'écrit pas ; jamais celui d'un compte fictif, donc toujours libre (D-145, D-236) | Vide ; rempli |
| Commencer la partie | Bouton vert « Commencer », ouvre P-03 (D-235) | Profil : pseudo et identifiant, gardés sur le téléphone (D-225) | Gris tant que le pseudo est vide ou que l'identifiant a moins de 3 caractères |
| Lire la suite | « Photo et description : plus tard, depuis ton profil. » (D-063) | Aucune | — |

## P-28 Nouveau post — panneau Amis proches

Panneau qui monte du bas sur P-13, ouvert par « Modifier la liste » de P-26 : la liste des amis proches (D-060).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri, rouvre P-26 ; si la liste est vide alors que « Amis proches » est choisi, l'audience repasse à « Amis » (D-292) | Aucune | — |
| Lire l'explication | « Coche les amis qui voient ce que tu publies pour « Amis proches ». » | Aucune | — |
| Rechercher un ami | Champ « Rechercher », filtre par pseudo ou @ | Texte saisi | Vide ; liste filtrée |
| Choisir un ami proche | Ligne avec photo floue, pseudo, @ et case ronde à cocher | Amis proches (8 amis en démo, 3 cochés au départ, gardés d'une visite à l'autre) | Case vide ; cochée en vert ; second tap décoche ; chargement : anneau centré ; erreur : message sur place avec « Réessayer » (F-072, D-067, non dessinés) |
| Lire l'absence de résultat | Texte « Aucun ami trouvé. » | Aucune | Affiché si rien ne correspond |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-30 Messages — post ouvert

Un post reçu dans une conversation, ouvert seul en plein écran par un tap sur sa carte dans P-09 (D-162, D-163) ; pas de menu du bas. Il se comporte comme un post de P-16, sans glisser vers d'autres posts. Dans la maquette, il s'ouvre par-dessus la conversation, dans l'artboard `Chat.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la conversation | Flèche blanche en haut à gauche, ouvre P-09 | Aucune | — |
| Voir le post | Image plein écran floutée | Photo du post | Couleur ou grisage selon les cycles ; chargement : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 (D-163) | Nombre de commentaires | Sans effet dans la maquette (D-347) |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 (D-163) | Nombre d'enregistrements | Sans effet dans la maquette (D-347) |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 (D-163) | Nombre de partages | Sans effet dans la maquette (D-347) |
| Voir la photo du publieur | Rond en haut de la colonne de droite | Photo floue du publieur | Non cliquable |
| Lire le pseudo du publieur | Nom en blanc au-dessus de la légende | Pseudo en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia | — |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-31 Messages — panneau Retirer ou bloquer

Panneau du bas ouvert par « ⋯ » en haut d'une conversation (P-09) ou sur un compte trouvé dans « Ajouter un ami » (P-11) (D-190). Dans la maquette, il s'ouvre par-dessus la page, dans l'artboard `Chat.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir le compte | Photo floue, pseudo et @ en haut du panneau | Pseudo en charabia, @ en clair, photo | — |
| Retirer de mes amis | Ligne encadrée grise avec une icône, ouvre la confirmation du retrait | Aucune | Seulement pour un ami |
| Bloquer | Ligne encadrée rouge avec une icône, ouvre la confirmation du blocage | Aucune | Toujours |
| Fermer le panneau | Bouton « Annuler » en bas, ou un tap sur le fond assombri | Aucune | — |
| Confirmer le retrait | Fenêtre « Retirer … de tes amis ? » · « Votre discussion sera effacée pour vous deux. … n’en sera pas prévenu·e. », bouton rouge « Retirer » | Amitié, conversation et messages effacés chez les deux (D-186) | Retour à P-08 depuis P-09, ou « Ajouter » dans P-11 |
| Confirmer le blocage | Fenêtre « Bloquer @… ? » · « Ce compte ne pourra plus te trouver, ni te demander en ami, ni voir tes posts et tes stories. », l'amitié et la discussion effacées s'ils sont amis, « Il n’en sera pas prévenu. », bouton rouge « Bloquer » | Blocage ; amitié, conversation, likes, commentaires, identifications et demandes entre eux effacés (D-186, D-190) | Retour à P-08 depuis P-09, ou « Bloqué » dans P-11 |
| Annuler dans la fenêtre | Bouton « Annuler » sous le bouton rouge | Aucune | La fenêtre et le panneau se ferment |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-32 Comptes bloqués

Les comptes qu'on a bloqués, ouverts depuis « Comptes bloqués » de Mon compte (P-21), avec « Débloquer » sur chacun (D-190) ; pas de menu du bas. Dans la maquette, la page est dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à Mon compte | Flèche en haut à gauche, ouvre P-21 | Aucune | — |
| Lire ce que fait un blocage | Phrase grise en haut : « Ils ne peuvent pas te trouver, te demander en ami ni voir tes posts et tes stories. Ils ne savent pas que tu les as bloqués. » | Texte fixe | Affichée s'il y a au moins un compte |
| Voir les comptes bloqués | Lignes : photo floue, @, pseudo | Comptes bloqués par soi | Chargement (P-32.a) ; aucun (P-32.b) ; erreur (P-32.c) |
| Débloquer un compte | Bouton encadré gris « Débloquer » sur chaque ligne, sans confirmation | Blocage retiré ; l'amitié ne revient pas | La ligne disparaît (D-239) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-32.a | Comptes bloqués : chargement | Anneau centré sous le titre | `Etat-P32-chargement.dc.html` |
| P-32.b | Aucun compte bloqué | « Aucun compte bloqué » · « Tu peux bloquer un compte depuis une conversation ou depuis « Ajouter un ami ». » | `Etat-P32-vide.dc.html` |
| P-32.c | Comptes bloqués : erreur | « La liste n’a pas pu être chargée. » avec « Réessayer » | `Etat-P32-erreur.dc.html` |

## P-36 Débloquer le jeu

Page qui couvre toute l'appli, sans menu du bas, pour acheter une fois le jeu complet à 2,99 € (D-253). Elle s'ouvre seule après 30 min de jeu gratuit, sans flèche retour ni croix, ou plus tôt depuis la ligne « Débloquer le jeu complet » du panneau Options (P-20), avec une croix. Jamais grisée (D-259). Dans le design, c'est l'artboard `Debloquer.dc.html`, à droite du Profil ; son réglage « Entrée » montre l'un ou l'autre cas.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer la page | Croix en haut à droite, ramène au Profil ; sur Android, le geste retour fait de même (D-259) | Aucune | Seulement ouverte depuis P-20 ; à la fin du temps gratuit, pas de croix et le geste retour d'Android quitte l'appli |
| Lire pourquoi la page s'ouvre | « Tes 30 minutes gratuites sont passées. » au-dessus du titre (D-259) | Temps de jeu gratuit passé | Seulement à la fin du temps gratuit |
| Lire l'offre | Icône de l'appli, au thème choisi sur P-23 (D-339), titre « Débloque le jeu complet », « Un seul achat, pour toujours. Rien n’est perdu : tu reprends là où tu en étais. », puis trois points cochés : « Tout le jeu, sans limite de temps », « Rien d’autre à acheter, jamais », « Tes amis, tes posts et tes messages restent là » | Texte fixe | — |
| Acheter le jeu | Bouton vert « Débloquer pour 2,99 € », puis « Paiement unique, par le store de ton téléphone. » ; ouvre la fenêtre d'achat du store | Déblocage du jeu, selon le store | Achat en cours (P-36.a) ; échec (P-36.b) ; paiement en attente (P-36.c) ; achat annulé dans la fenêtre du store : rien ne change ; réussi : P-36 se ferme et le jeu reprend |
| Restaurer l'achat | Lien vert « Restaurer l’achat » sous le bouton (F-084) | Déblocage déjà payé avec le même compte du store | « Restauration en cours… » (P-36.a) ; aucun achat (P-36.d) ; échec (P-36.b) ; achat trouvé : P-36 se ferme |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-36.a | Achat en cours | Bouton gris avec un anneau et « Achat en cours… » ; lien « Restaurer l’achat » grisé (pour une restauration : « Restauration en cours… ») | `Etat-P36-achat-en-cours.dc.html` |
| P-36.b | Achat échoué | « Le store n’a pas répondu. Vérifie ta connexion, puis réessaie. » en rouge au-dessus du bouton, qui devient « Réessayer » | `Etat-P36-achat-echoue.dc.html` |
| P-36.c | Paiement en attente | À la place du bouton : « Paiement en attente. Le jeu se débloquera dès que le store l’aura confirmé. » | `Etat-P36-paiement-en-attente.dc.html` |
| P-36.d | Aucun achat à restaurer | « Aucun achat à restaurer avec le compte du store de ce téléphone. » au-dessus du bouton d'achat | `Etat-P36-aucun-achat.dc.html` |

## P-37 Messages — panneau Vue par

Panneau du bas ouvert par « Vue par » en bas de sa propre story (P-10) : les amis qui ont vu cette story (D-282, D-284). La story est en pause tant qu'il est ouvert. Dans la maquette, il s'ouvre par-dessus la story, dans l'artboard `Chat.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Lire le nombre de vues | Titre « Vue par » et le nombre | Nombre d'amis qui ont vu cette story | — |
| Voir qui a vu sa story | Une ligne par ami : photo floue et pseudo, le dernier venu en haut | Amis qui ont vu cette story (5 en démo), pseudo en charabia | Un ami retiré ou bloqué quitte la liste, et le nombre baisse d'un (D-284) ; chargement de la liste : anneau centré ; erreur : message sur place avec « Réessayer » (D-290, non dessinés) |
| Fermer le panneau | Croix en haut à droite, ou un tap sur le fond assombri | Aucune | L'image en cours de la story repart |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-38 Nouveau post — panneau Albums

Panneau du bas ouvert par « Récents » de P-12 : les albums de la galerie du téléphone (D-295, D-298). Dans la maquette, il s'ouvre par-dessus P-12, dans l'artboard `Compose.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri, rouvre P-12 | Aucune | — |
| Choisir un album | Titre « Albums » et une ligne par album : vignette, nom, nombre de photos et vidéos, case ronde | Albums de la galerie du téléphone qui ont au moins une photo ou une vidéo, ceux que le téléphone donne (D-254, D-300) ; 4 en démo : Récents, Favoris, Vidéos, Captures d'écran | Album choisi coché en vert ; un tap en choisit un et ferme le panneau ; son nom remplace « Récents » sur P-12 (D-295) ; ni chargement ni erreur : la liste s'affiche aussitôt (D-300) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-39 Profil — post ouvert

Ses posts en plein écran, un à la fois, à partir de celui qu'on a touché dans la grille « Tes posts » de P-17, du plus récent au plus ancien ; le menu du bas reste visible. Chaque post se comporte comme un post de P-16 (D-316, D-318). Dans la maquette, il s'ouvre par-dessus P-17, dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir au Profil | Flèche blanche en haut à gauche, touche Échap ou geste retour d'Android, ouvre P-17 | Aucune | La grille telle quelle |
| Passer à son post suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position parmi ses posts, du plus récent au plus ancien (D-155) | En cours de glisser ; retour en place si glisser trop court ; résistance au premier et au dernier post ; posts suivants comme sur P-03 : anneau et « Chargement des posts suivants… », erreur « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (D-317, non dessinés ici) |
| Voir le post | Art généré du post en plein écran (D-224) ; dans la maquette, flouté comme sa tuile | Formes du post | Couleur ou grisage selon les cycles |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur, sans animation si l'appareil réduit les animations ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 | Nombre d'enregistrements | Vide ; plein quand enregistré |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 | Nombre de partages | — |
| Voir sa photo | Rond en haut de la colonne de droite | Photo de profil du joueur, floue | Non cliquable |
| Lire son pseudo | Nom en blanc au-dessus de la légende | Pseudo du joueur en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères (D-049) |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Lire une confirmation | Message noir en bas, au-dessus du menu, après une action | Texte de l'action (enregistré, retiré, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Active (verte) sur cette page |

## P-40 Profil — collection

Les posts d'une collection, ouverte par sa carte dans l'onglet « Enregistrés » de P-17, en grille ; le menu du bas reste visible (F-085, D-324). Dans la maquette, elle s'ouvre par-dessus P-17, dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à Enregistrés | Flèche en haut à gauche, rouvre l'onglet « Enregistrés » de P-17 | Aucune | — |
| Lire le nom de la collection | Titre en haut, avec sa pastille de couleur, et le nombre de posts dessous | Nom en charabia, émojis gardés (D-320) ; « 5 posts », « 1 post » ou « Aucun post » | Le nouveau nom après un renommage (P-41) |
| Ouvrir les options de la collection | Bouton « ⋯ » en haut à droite, ouvre P-41 | Aucune | — |
| Voir les posts de la collection | Grille de 3 colonnes, du dernier enregistré au premier ; un tap sur une tuile ouvre ce post sur P-42 (D-327) | Posts enregistrés dans la collection, floutés, chargés par lots au défilement (D-327) | Vide (P-40.a) ; chargement (P-40.b) ; erreur (P-40.c) ; posts d'un compte bloqué cachés (D-325, non dessiné) |
| Lire une confirmation | Message noir en bas, au-dessus du menu | « Collection renommée. » | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Active (verte) sur cette page |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-40.a | Aucun post dans la collection | « Aucun post ici » · « Touche le signet d’un post pour l’enregistrer dans cette collection. » | `Etat-P40-collection-vide.dc.html` |
| P-40.b | Collection : chargement | Grille remplacée par un anneau centré | `Etat-P40-collection-chargement.dc.html` |
| P-40.c | Collection : erreur | « Les posts n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P40-collection-erreur.dc.html` |

## P-41 Profil — panneau Collection

Panneau qui monte du bas sur P-40 par « ⋯ » : renommer ou supprimer la collection (F-086, D-324). Dans la maquette, il s'ouvre par-dessus P-40, dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri, revient à P-40 | Aucune | — |
| Lire le nom | Titre du panneau | Nom de la collection en charabia | — |
| Renommer la collection | Ligne « Renommer » ; un tap la remplace par le champ « Nouveau nom », prérempli avec le nom, et le bouton « Renommer » | Nom tapé, 24 caractères au plus, compteur « n/24 » (D-326) ; il devient du charabia, émojis gardés (D-320) ; la couleur ne change pas (D-324) | « Renommer » gris tant que le nom est vide ou fait seulement d'espaces ; le panneau se ferme et P-40 montre « Collection renommée. » |
| Supprimer la collection | Ligne rouge « Supprimer la collection », ouvre une confirmation | Aucune | Absente pour « Favoris », remplacée par « « Favoris » ne peut pas être supprimée. » (D-324) |
| Confirmer la suppression | Fenêtre « Supprimer « … » ? », bouton rouge « Supprimer » et « Annuler » | « Les N posts qu’elle contient ne seront plus enregistrés. », « Le post qu’elle contient ne sera plus enregistré. » ou « Elle ne contient aucun post. » ; la collection et l'enregistrement de ses posts | « Supprimer » : P-17 revient sur « Enregistrés » avec « Collection supprimée. » ; « Annuler » : revient à P-40 |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-42 Profil — post enregistré ouvert

Les posts d'une collection en plein écran, un à la fois, à partir de celui qu'on a touché dans la grille de P-40, du dernier enregistré au premier ; le menu du bas reste visible. Chaque post se comporte comme un post de P-16 (F-009.c, F-010.c, D-327). Dans la maquette, il s'ouvre par-dessus P-40, dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la collection | Flèche blanche en haut à gauche, touche Échap ou geste retour d'Android, ouvre P-40 | Aucune | La grille telle quelle ; un post retiré de la collection n'y est plus |
| Passer au post suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position parmi les posts de la collection, du dernier enregistré au premier (D-327) | En cours de glisser ; retour en place si glisser trop court ; résistance au premier et au dernier post ; posts suivants comme sur P-03 : anneau et « Chargement des posts suivants… », erreur « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (D-317, D-327, non dessinés ici) |
| Voir le post | Art généré du post en plein écran (D-224) ; dans la maquette, flouté comme sa tuile | Formes du post | Couleur ou grisage selon les cycles |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur, sans animation si l'appareil réduit les animations ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 | Nombre d'enregistrements | Plein ; retiré de sa collection, le post reste affiché jusqu'au retour sur P-40 (D-327) |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 | Nombre de partages | — |
| Voir la photo de l'auteur | Rond en haut de la colonne de droite | Photo de profil de l'auteur, floue | Non cliquable |
| Lire le pseudo de l'auteur | Nom en blanc au-dessus de la légende | Pseudo de l'auteur en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères (D-049) |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Lire une confirmation | Message noir en bas, au-dessus du menu, après une action | Texte de l'action (enregistré, retiré, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Inactive (grise) |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Active (verte) sur cette page |
