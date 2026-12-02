<!-- Source: https://claude.ai/artifact/JrVRgnJKXnwGC28FuPVUwz, tab "Tab 1", rev 209, exported 2026-12-02 -->
# Fake scrolling — inventaire des écrans

Nov 15, 2026 · @Jp

Le design compte 35 écrans, de P-01 à P-35, plus 87 états de page dessinés à part (D-040, D-041). Ils suivent l'ordre du parcours : connexion, Accueil, Messages, Nouveau post, Recherche, Profil. Les panneaux de la création d'un post, ajoutés ensuite, sont à la fin (P-24 à P-26), suivis de l'inscription (P-27), du panneau Amis proches (P-28), de la page « Mise à jour requise » (P-29), du post ouvert depuis Messages (P-30), du panneau Retirer ou bloquer (P-31), de la page Comptes bloqués (P-32), de la connexion sur Android (P-33), du panneau qui propose une clé d'accès (P-34) et de la page Clés d'accès (P-35).

- **Écran** : toute vue distincte, y compris un panneau qui se superpose à une autre page (notifications, commentaires, options…).
- **Pas de regroupement** : un même élément présent sur plusieurs pages (menu du bas, grisage) est relisté sur chacune.
- **Colonnes** : élément (verbe + objet), description en une ligne, données affichées ou modifiées, états visibles. Un état qui n'existe pas dans le design est noté « aucun dessiné ».
- **« à confirmer »** : comportement déduit, ou propre à la maquette de démo, et non visible dans le design.

**États de page** : un écran dessiné à part qui montre une page dans un état (chargement, vide, erreur, succès). Son ID est celui de sa page plus une lettre (P-01.a). Chaque page liste les siens sous son tableau, avec leur artboard dans le design (D-040).

**Vocabulaire** : « légende » désigne le texte d'un post ; « description » est réservé au profil.

## P-01 Connexion (iPhone)

Premier écran sur iPhone : on se connecte avec une clé d'accès, Google, Apple ou un code envoyé par e-mail (D-201, D-202). Sur Android, c'est P-33.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir le logo de l'appli | Carré arrondi avec un F blanc, puis le nom « fake scrolling » | Thème d'icône choisi dans P-23 (Noir par défaut) | Fond noir, dégradé orange ou rouge selon le thème |
| Se connecter avec une clé d'accès | Premier bouton, vert avec une clé : Face ID, empreinte ou code du téléphone dans la fenêtre du système (non dessinée, D-197), puis ouvre P-03 (D-205) | Clé d'accès gardée par le téléphone (D-201) | Normal ; grisé pendant une autre connexion ou un envoi de code (P-01.a, P-01.d) ; chargement et erreur comme pour Google, non dessinés (D-206) |
| Continuer avec Google | Bouton blanc qui connecte et ouvre P-03 | Compte Google, choisi dans une fenêtre du système non dessinée (D-197) ; fenêtre fermée : retour sans message (D-209) | Normal ; chargement (P-01.a) ; erreur (P-01.b) |
| Continuer avec Apple | Bouton noir qui connecte et ouvre P-03 | Compte Apple, choisi dans une fenêtre du système non dessinée (D-197) ; fenêtre fermée : retour sans message (D-209) | Normal ; chargement et erreur comme pour Google, non dessinés (D-036) |
| Saisir son adresse e-mail | Champ « Adresse e-mail », exemple toi@exemple.fr | Adresse e-mail (modifiée) | Vide ; rempli ; adresse invalide (P-01.c) |
| Recevoir un code | Demande l'envoi d'un code et ouvre P-02 | Adresse e-mail saisie (envoi réel du mail : à confirmer) | Désactivé gris tant que l'adresse n'est pas valide ; actif vert ; envoi en cours (P-01.d) ; erreur d'envoi (P-01.e) ; trop de demandes (P-01.f) |
| Lire la mention sans mot de passe | Phrase sous le bouton : pas de mot de passe, un code par e-mail | Texte fixe | Toujours affichée |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-01.a | Compte tiers : chargement (iPhone) | « Connexion avec Google… » à la place du bouton Google | `Etat-P01-tiers-chargement.dc.html` |
| P-01.b | Compte tiers : erreur (iPhone) | « La connexion avec Google n’a pas abouti. Réessaie, ou utilise ton adresse e-mail. » | `Etat-P01-tiers-erreur.dc.html` |
| P-01.c | Adresse invalide (iPhone) | « Cette adresse e-mail n’est pas valide. » sous le champ | `Etat-P01-email-invalide.dc.html` |
| P-01.d | Envoi du code (iPhone) | « Envoi du code… » à la place de « Recevoir un code » | `Etat-P01-email-envoi.dc.html` |
| P-01.e | Envoi du code : erreur (iPhone) | « Le code n’a pas pu être envoyé. Vérifie ta connexion et réessaie. » avec « Réessayer » | `Etat-P01-email-erreur.dc.html` |
| P-01.f | Trop de demandes de code (iPhone) | « Trop de demandes. Réessaie dans 15 min. » sous le champ, « Recevoir un code » gris (D-179) | `Etat-P01-code-limite.dc.html` |

## P-02 Code reçu par e-mail

On saisit le code à 6 chiffres reçu par e-mail pour se connecter.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la connexion | Flèche en haut à gauche vers P-01 | Aucune | — |
| Lire la consigne | Titre « Entre le code » et phrase sur le code à 6 chiffres envoyé par e-mail | Texte fixe ; l'adresse e-mail n'est pas rappelée | Toujours affichée |
| Saisir le code à 6 chiffres | Six cases qui se remplissent au fil de la frappe, clavier numérique | Code (modifié), chiffres seulement ; remplissage auto depuis l'e-mail : à confirmer selon le téléphone | Vide ; case en cours encadrée en noir ; partiel ; complet |
| Se connecter | Valide le code et ouvre P-03 | Code saisi (vérification réelle : à confirmer, la maquette accepte tout code) | Désactivé gris sous 6 chiffres ; actif vert ; code faux (P-02.a) ; code expiré (P-02.b) ; attente imposée (P-02.c) : gris |
| Attendre pour renvoyer le code | Texte « Renvoyer le code dans 30 s » | Secondes restantes | Décompte de 30 à 0 |
| Renvoyer le code | Lien affiché à 0 s, vide les cases et relance le décompte | Nouvel envoi du code (à confirmer) | Visible seulement après le décompte ; code expiré (P-02.b) : bouton « Renvoyer un code » à la place de « Se connecter » ; trop de demandes (P-02.c) : ni décompte ni lien |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-02.a | Code faux | « Ce code n’est pas le bon. Vérifie-le et réessaie. » | `Etat-P02-code-faux.dc.html` |
| P-02.b | Code expiré | « Ce code a expiré. Demande-en un nouveau. » avec « Renvoyer un code » | `Etat-P02-code-expire.dc.html` |
| P-02.c | Code : attente imposée | « Trop de demandes. Réessaie dans 15 min. » sous les cases, « Se connecter » gris, ni décompte ni lien (D-179) | `Etat-P02-code-attente.dc.html` |

## P-03 Accueil — fil

Fil plein écran, un post à la fois, avec actions en colonne à droite et cloche en haut à droite.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Passer au post suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position dans le fil ; 8 posts de plus chargés près de la fin | En cours de glisser ; retour en place si glisser trop court ; chargement des posts suivants (P-03.a) ; erreur de chargement (P-03.b) |
| Voir un post photo | Image plein écran de formes colorées | Image du post (formes générées en démo ; vrais médias : à confirmer) | Couleur ou grisage selon les cycles |
| Voir un post vidéo | Formes animées en boucle, environ 30 % des posts simples | Durée de 8 à 20 s | Lecture en boucle ; aucune pause dessinée |
| Suivre la lecture d'une vidéo | Fine ligne blanche collée au menu, avec un point au bout | Progression de la vidéo | Se remplit puis repart ; on ne peut pas la faire glisser |
| Faire défiler un carrousel | Glisser à gauche ou à droite entre 3 à 5 photos ou vidéos mêlées (D-167), environ 35 % des posts | Photo affichée | Une photo ou une vidéo à la fois ; une vidéo ne joue, en boucle avec sa ligne de progression, que quand elle est affichée, et repart du début quand on revient sur elle (D-170) |
| Voir la position dans le carrousel | Points centrés juste au-dessus du pseudo, sans fond | Numéro de la photo, nombre total | Point blanc plein = photo affichée ; autres semi-transparents |
| Lire un carrousel de pause | Post de @fakescrolling tous les 5 à 8 posts : 4 phrases courtes, une par photo | Une des 5 séries de phrases | Fond pastel différent par phrase ; masqué si l'interrupteur de P-23 est désactivé |
| Suivre un post Inspire / Expire | Cercle qui grandit et rétrécit avec « Inspire » puis « Expire », environ 1 post sur 8 | Cycle de 8 s | Animation continue ; figée si l'appareil réduit les animations |
| Voir un post Premium | Après 1 h dans l'app, 1 post sur 20 propose de soutenir le projet | Temps passé, icône du thème, prix 1,99 € | Absent avant 1 h ou si déjà soutenu |
| Soutenir le projet | Bouton noir « Soutenir le projet » du post Premium | Achat 1,99 € (achat unique dans le store, D-092) | Bouton ; puis « Merci pour ton soutien. » ; paiement échoué (P-03.c) |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké ; échec : redevient vide (P-03.e) |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 | Nombre d'enregistrements | Vide ; plein quand enregistré ; échec : redevient vide (P-03.f) |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 | Nombre de partages | — |
| Voir la photo du publieur | Rond en haut de la colonne de droite | Photo floue du publieur | Non cliquable |
| Lire le pseudo du publieur | Nom en blanc au-dessus de la légende | Pseudo en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Ouvrir les notifications | Cloche blanche en haut à droite, ouvre P-04 | Nombre de nouveautés | Pastille rouge avec chiffre ; sans pastille quand tout est vu |
| Lire une confirmation | Message noir en bas après une action | Texte de l'action (enregistré, lien copié, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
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
| P-03.c | Paiement échoué | Post Premium : « Le paiement n’a pas abouti. Tu n’as pas été débité. » avec « Réessayer » | `Etat-P03-premium-echec.dc.html` |
| P-03.d | Post publié | Toast « Post publié. » sur le post qu’on vient de publier | `Etat-P13-publication-succes.dc.html` |
| P-03.e | Like non enregistré | Cœur redevenu vide ; « Le like n’a pas été enregistré. » en bas du fil | `Etat-P03-like-echec.dc.html` |
| P-03.f | Enregistrement : échec | Signet redevenu vide ; « Le post n’a pas été enregistré. » en bas du fil | `Etat-P03-enregistrement-echec.dc.html` |
| P-03.g | Clé d'accès créée | Toast « Clé d’accès créée. » sur l'Accueil, après « Créer une clé d’accès » dans P-34 (D-207) | `Etat-P34-cle-creee.dc.html` |

## P-04 Accueil — panneau Notifications

Panneau centré sous la cloche, par-dessus le fil : invitations d'amis puis activité : likes, commentaires et identifications reçus (D-056, D-061).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer les notifications | Tap sur la partie assombrie autour du panneau | Aucune | — |
| Faire défiler les notifications | Liste qui défile, sans barre de défilement | Aucune | — |
| Voir les invitations d'amis | Section « Invitations » : photo floue, pseudo, @ | 3 demandes en démo (hors démo : vraies demandes reçues et en attente, D-044) | Section masquée quand toutes sont refusées |
| Accepter une invitation | Bouton vert « Accepter » | Statut de la demande | Devient « Ami » en vert ; réponse en cours (P-04.d) ; erreur (P-04.e) |
| Refuser une invitation | Bouton « Refuser » | Statut de la demande | La ligne disparaît |
| Voir l'activité reçue | Section « Activité » : photo floue, « X a aimé ton post », « X a commenté ton post : « … » » ou « X t’a identifié·e dans son post », puis l'ancienneté (« · 9 min ») et la miniature du post | 7 notifications en démo (4 likes, 2 commentaires, 1 identification), pseudo, ancienneté | Chargement (P-04.b) ; erreur (P-04.c) ; panneau vide : « Aucune notification » (P-04.a) |
| Voir le post liké | Miniature carrée à droite de chaque like | Aperçu du post | Non cliquable (ouverture du post : à confirmer) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-04.a | Aucune notification | « Aucune notification » · « Les invitations, les likes, les commentaires et les identifications reçus s’affichent ici. » (D-066) | `Etat-P04-notifications-vide.dc.html` |
| P-04.b | Notifications : chargement | Panneau avec indicateur de chargement | `Etat-P04-notifications-chargement.dc.html` |
| P-04.c | Notifications : erreur | « Les notifications n’ont pas pu être chargées. » avec « Réessayer » | `Etat-P04-notifications-erreur.dc.html` |
| P-04.d | Invitation : réponse en cours | Indicateur dans « Accepter », les deux boutons désactivés | `Etat-P04-invitation-envoi.dc.html` |
| P-04.e | Invitation : erreur | « Ta réponse n’a pas été envoyée. » avec « Réessayer » sous l’invitation | `Etat-P04-invitation-erreur.dc.html` |

## P-05 Panneau Commentaires

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) : on lit, on like et on publie des commentaires.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer les commentaires | Croix en haut à droite ou tap sur le fond assombri | Aucune | — |
| Lire les commentaires | Liste : photo floue, pseudo · ancienneté, texte | 6 commentaires en démo + les miens en tête ; texte en charabia + émojis | Chargement (P-05.a) ; vide (P-05.b) ; erreur (P-05.d) |
| Liker un commentaire | Petit cœur à droite de chaque commentaire, compteur dessous | Nombre de likes du commentaire | Vide gris ; plein rouge quand liké (+1) ; échec : redevient gris, « Le like n’a pas été enregistré. » en bas du panneau pendant 2 s (D-043, non dessiné) |
| Écrire un commentaire | Champ « Ajouter un commentaire… » en bas, avec sa photo | Texte (150 caractères max) | Vide ; rempli |
| Publier un commentaire | Bouton « Publier » à droite du champ | Nouveau commentaire signé moi.ici · à l'instant ; compteur du post +1 | Gris si champ vide ; texte tapé visible moins d'1 s puis charabia (émojis gardés) ; échec : « Non publié. » (P-05.c) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-05.a | Commentaires : chargement | Panneau sans commentaires, indicateur de chargement | `Etat-P05-commentaires-chargement.dc.html` |
| P-05.b | Aucun commentaire | « Aucun commentaire » · « Écris le premier. » | `Etat-P05-commentaires-vide.dc.html` |
| P-05.c | Commentaire non publié | Mon commentaire marqué « Non publié. » avec « Réessayer » | `Etat-P05-commentaire-echec.dc.html` |
| P-05.d | Commentaires : erreur | « Les commentaires n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P05-commentaires-erreur.dc.html` |

## P-06 Panneau Enregistrer dans une collection

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) : on range le post dans une collection.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri | Aucune | — |
| Enregistrer dans une collection | Ligne par collection avec pastille de couleur et nom | 1 collection au départ : Favoris, créée avec le compte (D-161) | Collection choisie encadrée en vert avec « enregistré » ; le panneau se ferme |
| Retirer d'une collection | Tap sur la collection déjà choisie | Enregistrement du post | Message « Retiré de … » |
| Créer une collection | Ligne en pointillé « Nouvelle collection » | Nouvelle collection nommée automatiquement « Collection 4 »… (saisie du nom : à confirmer) | Le post y est enregistré aussitôt ; création en cours (P-06.a) ; erreur (P-06.b) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-06.a | Nouvelle collection : création | Indicateur dans la ligne « Nouvelle collection », désactivée | `Etat-P06-collection-envoi.dc.html` |
| P-06.b | Nouvelle collection : erreur | « La collection n’a pas été créée. » avec « Réessayer » | `Etat-P06-collection-erreur.dc.html` |

## P-07 Panneau Partager

Panneau qui monte du bas sur un post du fil (P-03) ou un résultat de recherche (P-16, D-050) : trois façons de partager le post.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Croix ou tap sur le fond assombri | Aucune | — |
| Envoyer à un ami | Rangée d'amis en tête du panneau ; un tap envoie le post à cet ami | Post envoyé en message (reçu dans la conversation de l'ami, D-044) ; message « Envoyé à … » sur P-03 ou P-16 | Chargement de la rangée : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) ; échec de l'envoi : « Non envoyé à … » (P-07.a) |
| Copier le lien | Ligne qui copie le lien du post | Lien du post, copié dans le presse-papiers (D-044) | Message « Lien copié. » sur P-03 et P-16 (D-051) |
| Partager ailleurs | Ligne vers d'autres apps | Post, via la feuille de partage du téléphone (D-044) | Message « Partagé. » sur P-03 et P-16 (D-051) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-07.a | Envoi à un ami : échec | Ami cerclé de rouge, « Non envoyé à … » avec « Réessayer » ; le panneau reste ouvert | `Etat-P07-envoi-ami-echec.dc.html` |

## P-08 Messages — liste des discussions

Titre, loupe et + en haut, rangée de stories, puis la liste des discussions.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Rechercher une discussion | Petite loupe en haut à droite, ouvre un champ « Rechercher » sous le titre | Texte saisi ; filtre par prénom ou @ | Champ masqué ; affiché ; liste filtrée ; liste vide sans message si rien ne correspond |
| Ajouter un ami | Bouton + en haut à droite, ouvre P-11 | Aucune | — |
| Ajouter à sa story | Premier rond « Ta story » avec un + vert, ouvre P-12 avec Story présélectionnée | Destination de publication : Story | — |
| Voir la story d'un ami depuis la rangée | Rond cerclé avec le prénom dessous, ouvre P-10 | 6 amis avec une story en démo | Cercle vert = non vue ; gris = vue |
| Faire défiler les stories | Glisser la rangée de gauche à droite | Aucune | — |
| Voir la story d'un ami depuis la liste | Tap sur la photo cerclée d'une discussion, ouvre P-10 | Story de l'ami | Cercle vert ou gris ; photo sans cercle si pas de story |
| Ouvrir une discussion | Tap sur le nom ou l'aperçu, ouvre P-09 | Discussion ; passe en lu | — |
| Lire l'aperçu d'une discussion | Pseudo, dernier message (« Toi : », « Photo ») · heure | 8 discussions en démo, texte en charabia | Non lu : gras et point bleu ; lu : normal ; vide (P-08.a) ; chargement (P-08.c) ; erreur (P-08.d) |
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
| P-08.b | Story publiée | Toast « Story publiée. » sur la liste des discussions | `Etat-P13-story-succes.dc.html` |
| P-08.c | Discussions : chargement | Liste sans discussions, indicateur de chargement | `Etat-P08-discussions-chargement.dc.html` |
| P-08.d | Discussions : erreur | « Les discussions n’ont pas pu être chargées. » avec « Réessayer » | `Etat-P08-discussions-erreur.dc.html` |

## P-09 Messages — conversation

Fil de discussion avec un ami ; le menu du bas est masqué.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux discussions | Flèche en haut à gauche, ouvre P-08 | Aucune | — |
| Voir la story du contact | Tap sur sa photo cerclée en haut, ouvre P-10 | Story du contact | Cercle vert ou gris ; sans cercle si pas de story |
| Lire le nom du contact | Pseudo et @ en haut | Pseudo en charabia, @ en clair | — |
| Appeler le contact | Icône téléphone en haut à droite | Aucune | Sans effet dans la maquette (appel : à confirmer) |
| Ouvrir les options du contact | Bouton « ⋯ » en haut à droite, après le téléphone ; ouvre le panneau P-31 (D-190) | Aucune | — |
| Lire les messages | Bulles vertes (moi) à droite, grises (contact) à gauche, repère « Aujourd'hui » | Messages en charabia + émojis | Chargement (P-09.a) ; vide (P-09.b) ; erreur (P-09.d) |
| Voir une photo envoyée ou reçue | Image dans le fil de messages | Photo floutée | — |
| Voir un post reçu | Carte : photo ronde, pseudo et @ de l'auteur, puis photo floue du post ; un tap ouvre P-30 (D-162, D-163) | Post envoyé par l'ami (F-019.a) | Post plus disponible : case grise « Ce post n’est plus disponible. », rien à ouvrir (D-153) |
| Répondre à un message | Glisser un message vers la droite | Message cité | Flèche de réponse qui apparaît ; sélectionné au-delà d'un seuil |
| Voir le message cité | Bandeau « Réponse à … » au-dessus du champ, puis petite bulle au-dessus du message envoyé | Extrait du message cité | — |
| Annuler la réponse | Croix dans le bandeau « Réponse à … » | Message cité | Bandeau disparaît |
| Écrire un message | Champ « Message… » en bas | Texte saisi | Vide ; rempli |
| Envoyer un message | « Envoyer » apparaît dans la bulle dès qu'on tape | Nouveau message | Texte tapé visible moins d'1 s puis charabia (émojis gardés) ; échec : « Non envoyé. » (P-09.c) |
| Envoyer une photo | Icône image tout à droite dans la bulle, visible quand le champ est vide | Photo floutée (choix de la photo : à confirmer, la maquette envoie une image de démo) | Masquée quand on tape ; échec : « Non envoyée. » (P-09.e) |
| Voir que le contact écrit | Bulle grise à trois points | Saisie du contact | Réponse automatique de démo (vraies réponses : à confirmer) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-09.a | Conversation : chargement | Conversation sans messages, indicateur de chargement | `Etat-P09-conversation-chargement.dc.html` |
| P-09.b | Aucun message | « Aucun message » · « Écris le premier message à Léa. » | `Etat-P09-conversation-vide.dc.html` |
| P-09.c | Message non envoyé | Mon dernier message marqué « Non envoyé. » avec « Réessayer » | `Etat-P09-message-echec.dc.html` |
| P-09.d | Conversation : erreur | « Les messages n’ont pas pu être chargés. » avec « Réessayer » | `Etat-P09-conversation-erreur.dc.html` |
| P-09.e | Photo non envoyée | Ma dernière photo cerclée de rouge, « Non envoyée. » avec « Réessayer » | `Etat-P09-photo-echec.dc.html` |

## P-10 Messages — lecteur de story

Story d'un ami en plein écran, image par image.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Regarder une story | Image plein écran, parfois avec un court texte | Image floutée ; texte en charabia + émoji | Chargement (P-10.a) ; erreur (P-10.b) |
| Suivre la progression | Barres fines en haut, une par image | 2 ou 3 images, 5 s chacune | Barre en cours qui se remplit ; passées pleines ; à venir vides |
| Passer à l'image suivante | Tap sur les deux tiers droits de l'écran | Image affichée | Ferme la story après la dernière |
| Revenir à l'image précédente | Tap sur le tiers gauche de l'écran | Image affichée | Reste sur la première |
| Voir l'auteur de la story | Photo, prénom et ancienneté en haut | Prénom en charabia, « 2 h »… | — |
| Fermer la story | Croix en haut à droite, ou fin automatique | Story marquée vue | Cercle gris ensuite dans P-08 et P-09 |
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
| Envoyer une demande d'ami | Bouton vert « Ajouter » | Demande d'ami | Devient « Demandé », gris ; un tap sur « Demandé » annule la demande et le bouton redevient « Ajouter » (D-191) ; envoi en cours (P-11.c) ; erreur (P-11.d) ; annulation échouée (P-11.e) |
| Voir qu'un compte est déjà ami | Bouton « Ami » gris et désactivé | Lien d'amitié existant | — |
| Voir qu'un compte est bloqué | Bouton « Bloqué » gris et désactivé, sans « ⋯ » ; on débloque depuis P-32 (D-190) | Blocage décidé par soi | — |
| Ouvrir les options d'un compte | Bouton « ⋯ » à droite de chaque compte non bloqué ; ouvre le panneau P-31 (D-190) | Aucune | — |
| Lire l'absence de résultat | Texte « Aucun compte trouvé. » | Aucune | Affiché si rien ne correspond |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-11.a | Recherche de comptes : chargement | Identifiant saisi, indicateur de recherche en cours | `Etat-P11-comptes-chargement.dc.html` |
| P-11.b | Recherche de comptes : erreur | « La recherche n’a pas abouti. » avec « Réessayer » | `Etat-P11-comptes-erreur.dc.html` |
| P-11.c | Demande d’ami : envoi | Indicateur dans « Ajouter », désactivé | `Etat-P11-ajout-envoi.dc.html` |
| P-11.d | Demande d’ami : erreur | « La demande n’a pas été envoyée. » avec « Réessayer » ; le bouton redevient « Ajouter » | `Etat-P11-ajout-erreur.dc.html` |
| P-11.e | Annulation de la demande : erreur | Sous le compte : « La demande n’a pas été annulée. » avec « Réessayer » ; le bouton reste « Demandé » (D-191) | `Etat-P11-annulation-erreur.dc.html` |

## P-12 Nouveau post — choix des photos

Première étape de publication : aperçu carré en haut, galerie en dessous ; le menu du bas est masqué.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer la création | Croix en haut à gauche, revient à la page d'où la création a été ouverte (D-062) ; depuis la Recherche, la maquette rouvre P-14 | Brouillon abandonné, sans confirmation ni sauvegarde (D-045) | — |
| Voir l'aperçu de la photo ou de la vidéo | Grand carré sous le titre | Photo ou vidéo affichée | Une vidéo joue en boucle, sans son, avec sa durée en bas à gauche et une fine ligne de progression (D-168) |
| Voir sa position dans la sélection | Pastille « 2/4 » sur l'aperçu | Rang de la photo, nombre choisi | Visible seulement en sélection multiple |
| Choisir un album | Bouton « Récents » avec chevron | Album (liste des albums : à confirmer) | Sans effet dans la maquette |
| Activer la sélection multiple | Rond à deux carrés à droite de « Récents » | Mode simple ou multiple | Fond noir quand actif ; repasse à une seule photo quand on désactive |
| Ouvrir l'appareil photo | Rond avec appareil photo | Aucune (prise de photo : à confirmer) | Sans effet dans la maquette |
| Choisir une photo ou une vidéo | Tap dans la grille de 4 colonnes | 24 photos et vidéos de démo (vraie galerie : à confirmer ; la demande d'accès est une fenêtre du système, D-197) ; la graine de la photo part au serveur dès le choix (D-120) | Photo affichée voilée de blanc ; en multiple : numéro de 1 à 10, second tap retire, et le serveur efface sa graine (D-121) ; vidéo : sa durée en bas à droite de la vignette (D-165) ; en multiple, photos et vidéos mêlées (D-167) ; vidéo de plus d'1 min voilée de blanc, un tap montre « Vidéo trop longue (1 min max). » sans la choisir (D-169) ; galerie vide (P-12.a) ; accès refusé (P-12.b ; sur Android P-12.c, D-199) |
| Passer à la légende | Lien « Suivant » en haut à droite, ouvre P-13 | Photos choisies | Toujours actif (au moins une photo choisie) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-12.a | Galerie vide | « Aucune photo » · « Ta galerie est vide. Prends une photo pour créer un post. » avec « Ouvrir l’appareil photo » | `Etat-P12-galerie-vide.dc.html` |
| P-12.b | Accès aux photos refusé (iPhone) | « Accès aux photos refusé » avec « Ouvrir les réglages » du téléphone | `Etat-P12-galerie-acces-refuse.dc.html` |
| P-12.c | Accès aux photos refusé (Android) | Sur Android : « Accès aux photos refusé » · « …dans les paramètres du téléphone. » avec « Ouvrir les paramètres » (D-199) | `Etat-P12-galerie-acces-refuse-android.dc.html` |

## P-13 Nouveau post — légende

Deuxième étape : légende, destination (fil ou story), options, puis publication.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux photos | Flèche en haut à gauche, ouvre P-12 | Photos choisies conservées | — |
| Voir la miniature du post | Petit carré à gauche du champ | Première photo choisie | Pastille avec le nombre de photos si carrousel |
| Écrire une légende | Champ « Écris une légende… » | Légende (pas de limite de longueur affichée) | Vide ; rempli |
| Choisir où publier | Choix « Publier dans » : Fil d'actualité ou Story | Destination du post | Fil d'actualité par défaut ; Story présélectionnée si l'on vient de « Ta story » (P-08) |
| Identifier des personnes | Ligne avec chevron, ouvre P-24 | Personnes identifiées | Vide ; @ de la personne ; « N personnes » |
| Ajouter un lieu | Ligne avec chevron, ouvre P-25 | Lieu | Vide ; nom du lieu choisi |
| Choisir l'audience | Ligne « Audience » avec la valeur à droite, ouvre P-26 | Tout le monde, Amis ou Amis proches | Valeur choisie affichée |
| Partager le post | Bouton vert « Partager dans le fil » (ouvre P-03) ou « Partager en story » (ouvre P-08) | Post publié : légende en charabia (D-118), photos en art généré (D-086, D-119) | Libellé selon la destination ; envoi en cours (P-13.a) ; fondu vers l'art généré et le charabia (P-13.c, D-120) ; erreur (P-13.b), sans fondu ; succès : toast sur l'Accueil (P-03.d) ou dans Messages (P-08.b) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-13.a | Publication en cours | « Publication… » à la place du bouton de partage | `Etat-P13-publication-envoi.dc.html` |
| P-13.b | Publication : erreur | « Le post n’a pas été publié. Tes photos et ta légende sont gardées. » avec « Réessayer » | `Etat-P13-publication-erreur.dc.html` |
| P-13.c | Transformation avant publication | Une fois le post enregistré, la vraie photo et la vraie légende s’effacent en fondu pour l’art généré et le charabia (émojis gardés), puis le toast de succès (D-120) | `Etat-P13-transformation.dc.html` |

## P-14 Recherche — suggestions et tendances

Champ de recherche vide : suggestions puis tendances.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Saisir une recherche | Champ « Rechercher » en haut, ouvre P-15 dès qu'on tape | Texte saisi | Vide (cet écran) |
| Lancer une suggestion | 8 lignes empilées : loupe, texte, flèche en diagonale | Recherches en charabia (« vralo mizé »…) ; origine des suggestions : à confirmer | Remplit le champ et ouvre P-15 ; chargement (P-14.a) ; erreur (P-14.b) |
| Lancer une tendance | 6 lignes classées : rang, texte, nombre de posts, 3 bandes de couleur | Recherche en charabia, « 24,1 k posts » (chiffres de démo), palette d'arrivée | Remplit le champ et ouvre P-15 |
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

Toute recherche non vide donne une grille de posts dans l'une des 5 palettes.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Modifier la recherche | Champ « Rechercher » en haut | Texte saisi ; palette = somme des codes des caractères modulo 5 | Les résultats changent à chaque frappe |
| Revenir aux suggestions | Vider le champ, retour à P-14 | Aucune | — |
| Parcourir les résultats | Grille de 3 colonnes, tuiles verticales | 18 posts de la palette (soleil, océan, forêt, lavande ou terre), nombre de likes | Toujours 18 ; chargement (P-15.a) ; aucun résultat (P-15.b) ; erreur (P-15.c) |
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
| P-15.b | Aucun résultat | « Aucun résultat » · « Aucun post ne correspond à « xkqzw ». Essaie un autre mot. » | `Etat-P15-recherche-vide.dc.html` |
| P-15.c | Recherche : erreur | « La recherche n’a pas abouti. » avec « Réessayer » | `Etat-P15-recherche-erreur.dc.html` |

## P-16 Recherche — post ouvert

Les 18 résultats en plein écran, un post à la fois à partir de celui qu'on a touché, par-dessus la grille ; le menu du bas reste visible. Chaque post se comporte comme un post du fil, P-03 (D-046, D-049).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux résultats | Flèche blanche en haut à gauche ou touche Échap, ouvre P-15 | Aucune | — |
| Passer au résultat suivant ou précédent | Glisser vers le haut ou le bas, molette, flèches du clavier ; un post entier à la fois | Position parmi les 18 résultats | En cours de glisser ; retour en place si glisser trop court ; résistance au premier et au dernier résultat ; pas de posts suivants à charger (D-049) |
| Voir le post | Image plein écran aux couleurs de la palette | Formes du post | Couleur ou grisage selon les cycles |
| Liker un post par double tap | Double tap sur l'image : grand cœur animé | Like du post (+1) | Animation du cœur, sans animation si l'appareil réduit les animations ; ne retire jamais le like |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké ; échec : comme P-03.e, non dessiné ici (D-046) |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 (D-050) | Nombre de commentaires (+ les miens) | — |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 (D-050) | Nombre d'enregistrements | Vide ; plein quand enregistré ; échec : comme P-03.f, non dessiné ici (D-046) |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 (D-050) | Nombre de partages | — |
| Voir la photo du publieur | Rond en haut de la colonne de droite | Photo floue du publieur | Non cliquable |
| Lire le pseudo du publieur | Nom en blanc au-dessus de la légende | Pseudo en charabia | — |
| Lire la légende | Texte blanc en bas, sans fond | Légende en charabia + émojis | Tronquée au-delà d'environ 80 caractères (D-049) |
| Déplier ou replier la légende | Lien « plus » ou « moins » à la fin du texte | Légende complète | Repliée ; dépliée |
| Lire une confirmation | Message noir en bas, au-dessus du menu, après une action | Texte de l'action (enregistré, retiré, lien copié, partagé, envoyé à un ami) | Visible 2 s puis disparaît |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |
| Ouvrir l'Accueil | Icône maison du menu du bas, ouvre P-03 | Aucune | Inactive (grise) |
| Ouvrir Messages | Icône bulle du menu du bas, ouvre P-08 | Aucune | Inactive (grise) |
| Publier un post | Bouton + noir au centre du menu, ouvre P-12 | Aucune | — |
| Ouvrir la Recherche | Icône loupe du menu du bas, ouvre P-14 | Aucune | Active (verte) sur cette page |
| Ouvrir le Profil | Icône silhouette du menu du bas, ouvre P-17 | Aucune | Inactive (grise) |

## P-17 Profil

Son propre profil : identité, minuteur de couleur, puis ses posts.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Ouvrir les options | Engrenage en haut à gauche, ouvre P-20 | Aucune | — |
| Modifier le profil | Lien « Modifier » en haut à droite, ouvre P-19 | Aucune | — |
| Lire son pseudo | Grand titre sur une ligne, à gauche de la photo | Pseudo en charabia, 16 caractères max | Texte tapé visible moins d'1 s après modification, puis charabia |
| Lire son @ | Identifiant sous le pseudo | @moi.ici, en clair | — |
| Voir ses compteurs | Ligne « 12 posts · 48 amis · 1 204 likes », chiffres en gras | Nombres fixes en démo (calcul réel : à confirmer) | — |
| Lire sa description | Paragraphe sous la photo | Description en charabia + émojis, 80 caractères max | Même bascule que le pseudo après modification |
| Changer sa photo de profil | Photo ronde à droite avec badge appareil photo, ouvre P-18 | Photo floutée | Nette environ 1 s après un changement, puis floutée |
| Suivre le minuteur | Titre « Minuteur » et ligne d'état | Cycle en cours sur 10, % de gris, temps restant (mm:ss) | Après 10 cycles : « Noir et blanc. Réinitialise pour retrouver les couleurs. » |
| Voir l'avancement des cycles | 10 segments sous la ligne d'état | Cycles écoulés | Gris foncé = passé ou en cours ; gris clair = à venir |
| Allonger le cycle | Petite flèche haut dans la case « 2 min », à droite | Durée : 1, 2, 3, 5, 10, 15, 20 ou 30 min (2 par défaut) | Flèche grisée à 30 min |
| Raccourcir le cycle | Petite flèche bas dans la même case | Durée du cycle | Flèche grisée à 1 min |
| Réinitialiser les cycles | Bouton « Réinitialiser » sous la case, à droite | Repart du cycle 1, couleurs revenues partout | — |
| Voir ses posts | Titre « Tes posts » (D-051) et grille de 3 colonnes | 9 posts floutés, sans jours restants : un post n’expire pas (D-097) | Non cliquables ; vide (P-17.a) ; chargement (P-17.b) ; erreur (P-17.c) |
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
| Enregistrer le profil | Lien vert « Enregistrer » en haut à droite, revient à P-17 | Pseudo et description | Pseudo vide : l'ancien est gardé ; description vidable (D-099) ; enregistrement (P-19.a) ; erreur (P-19.b) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-19.a | Profil : enregistrement | Indicateur d’enregistrement à la place de « Enregistrer » | `Etat-P19-profil-envoi.dc.html` |
| P-19.b | Profil : erreur | « Tes modifications n’ont pas été enregistrées. Vérifie ta connexion et réessaie. » avec « Réessayer » | `Etat-P19-profil-erreur.dc.html` |

## P-20 Panneau Options

Panneau qui glisse depuis la gauche et couvre la moitié de l'écran du Profil.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir les options | Titre « Options » et trois lignes icône + texte | Aucune | Entrée en glissant depuis la gauche ; le reste de l'écran s'assombrit |
| Gérer son compte | Ligne « Gérer mon compte », ouvre P-21 | Aucune | — |
| Ouvrir Premium | Ligne « Premium », ouvre P-22 | Aucune | — |
| Régler l'interface | Ligne « Interface de l'appli », ouvre P-23 | Aucune | — |
| Fermer les options | Tap sur la partie assombrie | Aucune | Sortie en glissant vers la gauche |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-21 Mon compte

La page ouvre la liste des comptes bloqués et celle des clés d'accès, et permet de se déconnecter, sur ce téléphone ou sur tous, ou de supprimer son compte.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux options | Flèche en haut à gauche, rouvre le panneau Options (P-20) | Aucune | — |
| Voir son identifiant | « Compte » puis @moi.ici | @ en clair | — |
| Voir ses comptes bloqués | Ligne encadrée « Comptes bloqués » sous l'identifiant, avec leur nombre et une flèche ; ouvre P-32 (D-190) | Nombre de comptes bloqués | — |
| Voir ses clés d'accès | Ligne encadrée « Clés d’accès » sous « Comptes bloqués », avec une clé, leur nombre et une flèche ; ouvre P-35 (D-214, D-215) | Nombre de clés d'accès du compte | — |
| Se déconnecter | Bouton encadré gris « Se déconnecter », au-dessus de « Supprimer mon compte » ; ouvre P-01 sans confirmation (D-065) | Session de l'appareil fermée (D-053) | — |
| Déconnecter tous les appareils | Bouton encadré gris « Déconnecter tous les appareils », sous « Se déconnecter » ; ouvre P-01 sans confirmation (D-174) | Toutes les sessions du compte fermées, sur tous les téléphones (D-174), et toutes ses clés d'accès effacées (D-208) | Échec (P-21.b) |
| Supprimer son compte | Bouton rouge encadré « Supprimer mon compte » | Aucune | Ouvre une confirmation |
| Confirmer la suppression | Fenêtre « Supprimer ton compte ? » : posts, messages et amis effacés, définitif ; bouton rouge « Supprimer définitivement », qui demande d'abord le déverrouillage du téléphone (D-176) | Compte, posts, messages, amis ; session de l'appareil fermée (D-053) ; effacés tout de suite et pour de bon, partout (D-101) | Puis état « Compte supprimé » + « Merci d'être passé·e. », 2 s, puis P-01 s'ouvre (D-069) ; échec (P-21.a) |
| Annuler la suppression | Bouton « Annuler » dans la fenêtre | Aucune | La fenêtre se ferme |
| Recommencer la démo | Lien souligné après la suppression | Compte rétabli | Propre à la maquette, hors registre (décision D-020) ; touché dans les 2 s, il annule l'ouverture de P-01 |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-21.a | Suppression échouée | Dans la fenêtre de confirmation : « Ton compte n’a pas pu être supprimé. Rien n’a été effacé. » avec « Réessayer » | `Etat-P21-suppression-echec.dc.html` |
| P-21.b | Déconnexion partout : échec | Sous « Déconnecter tous les appareils » : « La déconnexion n’a pas abouti. Vérifie ta connexion et réessaie. » (D-174) | `Etat-P21-deconnexion-echec.dc.html` |

## P-22 Premium

Temps passé dans l'app et, après une heure, offre de soutien à 1,99 €.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux options | Flèche en haut à gauche, rouvre le panneau Options (P-20) | Aucune | — |
| Voir l'en-tête Premium | Icône F, « PREMIUM », titre « Soutenir fake scrolling » | Thème d'icône choisi | Couleur selon le thème |
| Voir son temps passé | Grand anneau avec « 23 min » et « passées ici » | Temps passé sur tous les écrans | Anneau qui se remplit jusqu'à 1 h |
| Lire le temps restant | Deux lignes « Après une heure dans l'appli, / tu pourras soutenir le projet. » + « encore 37 min » | Minutes restantes avant 1 h | Avant 1 h seulement |
| Voir l'offre | Deux lignes « Une heure passée ici. / Soutiens un projet indépendant. », « 1,99 € », « un seul paiement » | Prix | À partir de 1 h |
| Soutenir le projet | Bouton noir arrondi « Soutenir le projet » | Achat 1,99 €, partagé avec le post Premium de P-03 (achat unique dans le store, D-092) | Puis « Merci pour ton soutien. » ; paiement échoué (P-22.a) ; paiement annulé (P-22.b) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-22.a | Paiement échoué | « Le paiement n’a pas abouti. Tu n’as pas été débité. » avec « Réessayer » | `Etat-P22-paiement-echec.dc.html` |
| P-22.b | Paiement annulé | « Paiement annulé. Tu n’as pas été débité. » et de nouveau « Soutenir le projet » | `Etat-P22-paiement-annule.dc.html` |

## P-23 Interface de l'appli

Choix du thème de l'icône, puis un interrupteur pour le fil.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir aux options | Flèche en haut à gauche, rouvre le panneau Options (P-20) | Aucune | — |
| Voir la nouvelle icône | Grand carré arrondi avec un F blanc, « fake scrolling » dessous | Thème choisi | Noir ; dégradé orange ; rouge |
| Choisir un thème | Trois cases Noir, Orange, Rouge avec mini-icône | Thème, gardé sur le téléphone (D-103) et repris par P-01 et P-22 (changement réel de l'icône du téléphone : à confirmer) | Case choisie cerclée de noir |
| Activer les carrousels de pause | Interrupteur « Carrousels de pause », « Toutes les 5 à 8 publications. » | Réglage oui/non, gardé sur le téléphone (D-103) | Vert = actif ; gris = inactif : les carrousels de pause disparaissent du fil |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-24 Nouveau post — panneau Identifier des personnes

Panneau qui monte du bas sur P-13 pour identifier des amis dans le post.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri | Aucune | — |
| Rechercher un ami | Champ « Rechercher », filtre par pseudo ou @ | Texte saisi | Vide ; liste filtrée |
| Identifier un ami | Ligne avec photo floue, pseudo, @ et case ronde à cocher | Personnes identifiées (8 amis en démo ; vraie liste d'amis : à confirmer) | Case vide ; cochée en vert ; second tap décoche ; chargement de la liste : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) |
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
| Choisir l'audience | Titre « Qui peut voir ce post ? » et trois lignes : Tout le monde, Amis, Amis proches, chacune avec une phrase | Audience du post | Choix coché en vert ; le panneau se ferme |
| Modifier la liste d'amis proches | Lien vert « Modifier la liste » sous les trois choix, avec le nombre d'amis proches à droite ; ouvre P-28 (D-060) | Liste d'amis proches | « Aucun ami proche », « 1 ami proche » ou « N amis proches » |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-27 Inscription

À la première connexion, après P-01 ou P-02, si aucun compte n'existe : on choisit son pseudo et son identifiant (D-052, D-063). Jamais grisée (D-052). Dans la maquette, P-27 est un artboard à part : P-02 mène toujours à P-03.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la connexion | Flèche en haut à gauche, ouvre P-01 sans créer de compte | Aucune | — |
| Lire l'invitation | Titre « Crée ton compte » et phrase « Choisis comment les autres te verront. » | Aucune | — |
| Saisir son pseudo | Champ « Pseudo » | Pseudo, 16 caractères au plus | Vide ; rempli |
| Saisir son identifiant | Champ « Identifiant » précédé d'un @, avec « Minuscules, sans espace. Tes amis te trouvent avec. » | Identifiant (lettres minuscules, chiffres, point et tiret bas en démo ; longueur et message s'il est pris : à confirmer ; minuscules seulement, unique (D-145)) | Vide ; rempli |
| Créer son compte | Bouton vert « Créer mon compte », ouvre P-03 | Compte : pseudo et identifiant | Gris tant qu'un champ est vide ; envoi (P-27.a) ; erreur (P-27.b) ; inscription expirée (P-27.c) |
| Lire la suite | « Photo et description : plus tard, depuis ton profil. » (D-063) | Aucune | — |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-27.a | Création du compte | Champs grisés, anneau et « Création du compte… » dans le bouton (D-064) | `Etat-P27-inscription-envoi.dc.html` |
| P-27.b | Création : erreur | « Ton compte n’a pas été créé. Vérifie ta connexion et réessaie. » avec « Réessayer », saisies gardées (D-064) | `Etat-P27-inscription-erreur.dc.html` |
| P-27.c | Inscription expirée | « Ton inscription a expiré. Reconnecte-toi pour la finir. » et le bouton vert « Me reconnecter », qui ouvre P-01 (D-154, D-164) | `Etat-P27-inscription-expiree.dc.html` |

## P-28 Nouveau post — panneau Amis proches

Panneau qui monte du bas sur P-13, ouvert par « Modifier la liste » de P-26 : la liste des amis proches (D-060).

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Fermer le panneau | Lien « OK » en haut à droite ou tap sur le fond assombri, rouvre P-26 | Aucune | — |
| Lire l'explication | « Coche les amis qui voient ce que tu publies pour « Amis proches ». » | Aucune | — |
| Rechercher un ami | Champ « Rechercher », filtre par pseudo ou @ | Texte saisi | Vide ; liste filtrée |
| Choisir un ami proche | Ligne avec photo floue, pseudo, @ et case ronde à cocher | Amis proches (8 amis en démo, 3 cochés au départ, gardés d'une visite à l'autre) | Case vide ; cochée en vert ; second tap décoche ; chargement : anneau centré ; erreur : message sur place avec « Réessayer » (F-072, D-067, non dessinés) |
| Lire l'absence de résultat | Texte « Aucun ami trouvé. » | Aucune | Affiché si rien ne correspond |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

## P-29 Mise à jour requise

Page affichée à la place de toute autre quand la version de l'appli est trop vieille pour le serveur (D-141, D-142). Jamais grisée, comme P-01 (D-009). Dans la maquette, P-29 est un artboard à part, `MiseAJour.dc.html` : aucune page n'y mène.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir le logo | Carré arrondi avec un « F » blanc, de la couleur du thème choisi, comme sur P-01 | Thème de l'icône | Noir, orange ou rouge |
| Lire le message | Titre « Mise à jour requise » et phrase « Cette version de l’appli est trop ancienne. Mets-la à jour pour continuer : ton compte et tes envois en attente sont gardés. » (D-142) | Aucune | — |
| Mettre à jour l'appli | Bouton vert « Mettre à jour » en bas de page, ouvre l'appli dans l'App Store ou Google Play (F-074 ; sans effet dans la maquette) | Aucune | Toujours actif (D-142) |

## P-30 Messages — post ouvert

Un post reçu dans une conversation, ouvert seul en plein écran par un tap sur sa carte dans P-09 (D-162, D-163) ; pas de menu du bas. Il se comporte comme un post de P-16, sans glisser vers d'autres posts. Dans la maquette, il s'ouvre par-dessus la conversation, dans l'artboard `Chat.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à la conversation | Flèche blanche en haut à gauche, ouvre P-09 | Aucune | — |
| Voir le post | Image plein écran floutée | Photo du post | Couleur ou grisage selon les cycles ; chargement : anneau centré ; erreur : message sur place avec « Réessayer » (D-043, non dessinés) |
| Liker ou retirer son like | Cœur blanc dans la colonne de droite | Nombre de likes | Vide blanc ; plein rose quand liké |
| Ouvrir les commentaires | Bulle dans la colonne de droite, ouvre P-05 (D-163) | Nombre de commentaires | Sans effet dans la maquette |
| Enregistrer un post | Signet dans la colonne de droite, ouvre P-06 (D-163) | Nombre d'enregistrements | Sans effet dans la maquette |
| Partager un post | Flèche dans la colonne de droite, ouvre P-07 (D-163) | Nombre de partages | Sans effet dans la maquette |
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
| Confirmer le retrait | Fenêtre « Retirer … de tes amis ? » · « Votre discussion sera effacée pour vous deux. … n’en sera pas prévenu·e. », bouton rouge « Retirer » | Amitié, conversation et messages effacés chez les deux (D-186) | Envoi : anneau dans le bouton ; puis retour à P-08 depuis P-09, ou « Ajouter » dans P-11 ; échec (P-31.a) |
| Confirmer le blocage | Fenêtre « Bloquer @… ? » · « Ce compte ne pourra plus te trouver, ni te demander en ami, ni voir tes posts et tes stories. », l'amitié et la discussion effacées s'ils sont amis, « Il n’en sera pas prévenu. », bouton rouge « Bloquer » | Blocage ; amitié, conversation, likes, commentaires, identifications et demandes entre eux effacés (D-186, D-190) | Envoi : anneau dans le bouton ; puis retour à P-08 depuis P-09, ou « Bloqué » dans P-11 ; échec (P-31.a) |
| Annuler dans la fenêtre | Bouton « Annuler » sous le bouton rouge | Aucune | La fenêtre et le panneau se ferment |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-31.a | Retrait ou blocage : erreur | Dans la fenêtre, sous le bouton rouge : « Le blocage n’a pas abouti. Vérifie ta connexion et réessaie. » (« Le retrait n’a pas abouti. … » pour un retrait) ; la fenêtre reste ouverte | `Etat-P31-action-erreur.dc.html` |

## P-32 Comptes bloqués

Les comptes qu'on a bloqués, ouverts depuis « Comptes bloqués » de Mon compte (P-21), avec « Débloquer » sur chacun (D-190) ; pas de menu du bas. Dans la maquette, la page est dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à Mon compte | Flèche en haut à gauche, ouvre P-21 | Aucune | — |
| Lire ce que fait un blocage | Phrase grise en haut : « Ils ne peuvent pas te trouver, te demander en ami ni voir tes posts et tes stories. Ils ne savent pas que tu les as bloqués. » | Texte fixe | Affichée s'il y a au moins un compte |
| Voir les comptes bloqués | Lignes : photo floue, @, pseudo | Comptes bloqués par soi | Chargement (P-32.a) ; aucun (P-32.b) ; erreur (P-32.c) |
| Débloquer un compte | Bouton encadré gris « Débloquer » sur chaque ligne, sans confirmation | Blocage retiré ; l'amitié ne revient pas | Envoi : anneau dans le bouton, puis la ligne disparaît ; échec (P-32.d) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-32.a | Comptes bloqués : chargement | Anneau centré sous le titre | `Etat-P32-chargement.dc.html` |
| P-32.b | Aucun compte bloqué | « Aucun compte bloqué » · « Tu peux bloquer un compte depuis une conversation ou depuis « Ajouter un ami ». » | `Etat-P32-vide.dc.html` |
| P-32.c | Comptes bloqués : erreur | « La liste n’a pas pu être chargée. » avec « Réessayer » | `Etat-P32-erreur.dc.html` |
| P-32.d | Déblocage : erreur | Sous la ligne : « Le déblocage n’a pas abouti. » avec « Réessayer » | `Etat-P32-deblocage-erreur.dc.html` |

## P-33 Connexion (Android)

Premier écran sur Android : P-01 sans « Continuer avec Apple » (D-202). Mêmes textes et même ordre ; ses états dessinés à part sont ceux de P-01, sans Apple.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir le logo de l'appli | Carré arrondi avec un F blanc, puis le nom « fake scrolling » | Thème d'icône choisi dans P-23 (Noir par défaut) | Fond noir, dégradé orange ou rouge selon le thème |
| Se connecter avec une clé d'accès | Premier bouton, vert avec une clé : empreinte, visage ou code du téléphone dans la fenêtre du système (non dessinée, D-197), puis ouvre P-03 (D-205) | Clé d'accès gardée par le téléphone (D-201) | Normal ; grisé pendant une autre connexion ou un envoi de code (P-33.a, P-33.d) ; chargement et erreur comme pour Google, non dessinés (D-206) |
| Continuer avec Google | Bouton blanc qui connecte et ouvre P-03 | Compte Google, choisi dans une fenêtre du système non dessinée (D-197) ; fenêtre fermée : retour sans message (D-209) | Normal ; chargement (P-33.a) ; erreur (P-33.b) |
| Saisir son adresse e-mail | Champ « Adresse e-mail », exemple toi@exemple.fr | Adresse e-mail (modifiée) | Vide ; rempli ; adresse invalide (P-33.c) |
| Recevoir un code | Demande l'envoi d'un code et ouvre P-02 | Adresse e-mail saisie (envoi réel du mail : à confirmer) | Désactivé gris tant que l'adresse n'est pas valide ; actif vert ; envoi en cours (P-33.d) ; erreur d'envoi (P-33.e) ; trop de demandes (P-33.f) |
| Lire la mention sans mot de passe | Phrase sous le bouton : pas de mot de passe, un code par e-mail | Texte fixe | Toujours affichée |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-33.a | Compte tiers : chargement (Android) | « Connexion avec Google… » à la place du bouton Google | `Etat-P33-tiers-chargement.dc.html` |
| P-33.b | Compte tiers : erreur (Android) | « La connexion avec Google n’a pas abouti. Réessaie, ou utilise ton adresse e-mail. » | `Etat-P33-tiers-erreur.dc.html` |
| P-33.c | Adresse invalide (Android) | « Cette adresse e-mail n’est pas valide. » sous le champ | `Etat-P33-email-invalide.dc.html` |
| P-33.d | Envoi du code (Android) | « Envoi du code… » à la place de « Recevoir un code » | `Etat-P33-email-envoi.dc.html` |
| P-33.e | Envoi du code : erreur (Android) | « Le code n’a pas pu être envoyé. Vérifie ta connexion et réessaie. » avec « Réessayer » | `Etat-P33-email-erreur.dc.html` |
| P-33.f | Trop de demandes de code (Android) | « Trop de demandes. Réessaie dans 15 min. » sous le champ, « Recevoir un code » gris (D-179) | `Etat-P33-code-limite.dc.html` |

## P-34 Accueil — panneau Proposition de clé d'accès

Panneau qui monte du bas sur l'Accueil (P-03), proposé une seule fois après une connexion ou une inscription faite sans clé sur ce téléphone ; le même sur iPhone et sur Android (D-201, D-205). Dans la maquette, il s'ouvre après Google ou Apple sur P-01, « Se connecter » sur P-02 et « Créer mon compte » sur P-27, dans l'artboard `CleAcces.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Voir l'Accueil derrière | Le fil assombri sous le panneau | Fil du jour | — |
| Lire la proposition | Clé verte, « Connecte-toi plus vite la prochaine fois » · « Plus besoin de code : ton visage, ton empreinte ou le code de ton téléphone suffit. » | Texte fixe | Toujours affichée |
| Créer une clé d'accès | Bouton vert, ouvre la fenêtre du système (non dessinée, D-197) qui crée la clé | Clé d'accès du compte, gardée par le téléphone (D-201) | Création (P-34.a) ; erreur (P-34.b) ; créée : le panneau se ferme, toast sur l'Accueil (P-03.g) ; fenêtre fermée par la personne : le panneau reste tel quel (D-207) |
| Remettre à plus tard | Bouton texte « Plus tard », sous le bouton vert | Aucune ; la proposition ne revient qu'à la prochaine connexion sans clé sur un téléphone (D-201) | Grisé pendant la création (P-34.a) ; ferme le panneau sans message ; le retour d'Android, un tap sur le fond assombri ou la poignée glissée vers le bas font de même, sauf pendant la création (D-212) |
| Voir l'app se griser | Le panneau et l'Accueil derrière perdent 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-34.a | Création de la clé | Anneau et « Création de la clé… » dans le bouton, « Plus tard » grisé | `Etat-P34-creation-envoi.dc.html` |
| P-34.b | Création de la clé : erreur | « La clé d’accès n’a pas pu être créée. » avec « Réessayer » et « Plus tard » | `Etat-P34-creation-erreur.dc.html` |

## P-35 Clés d'accès

Les clés d'accès du compte, ouvertes depuis « Clés d’accès » de Mon compte (P-21), avec « Retirer » sur chacune et « Créer une clé d’accès » en bas (D-214, D-215) ; pas de menu du bas. La même page sur iPhone et sur Android : l'exemple montre une clé de chaque gestionnaire. Dans la maquette, la page est dans l'artboard `Profile.dc.html`.

| Élément | Description | Données | États visibles |
| --- | --- | --- | --- |
| Revenir à Mon compte | Flèche en haut à gauche, ouvre P-21 | Aucune | — |
| Lire ce que fait une clé | Phrase grise en haut : « Chaque clé ouvre ton compte avec ton visage, ton empreinte ou le code du téléphone. Retire celle d’un téléphone perdu : les autres restent. » | Texte fixe | Affichée s'il y a au moins une clé |
| Voir ses clés | Lignes : clé verte, gestionnaire qui la garde (« Trousseau iCloud », « Gestionnaire de mots de passe de Google »), « Créée le 12 novembre 2026 » | Clés d'accès du compte : gestionnaire, date de création | Chargement (P-35.a) ; aucune (P-35.b) ; erreur (P-35.c) |
| Retirer une clé | Bouton encadré gris « Retirer » sur chaque ligne ; ouvre une confirmation | Aucune | Ouvre une confirmation |
| Confirmer le retrait | Fenêtre « Retirer cette clé ? » : « La clé « Trousseau iCloud » n’ouvrira plus ton compte. Tu pourras toujours te connecter avec un code reçu par e-mail. » ; bouton rouge « Retirer » et « Annuler » | Clé effacée ; e-mail « Clé d’accès retirée de ton compte » (D-215) | La fenêtre se ferme et la ligne disparaît, sans toast ; échec (P-35.d) |
| Créer une clé d'accès | Bouton vert en bas de la page, ouvre la fenêtre du système (non dessinée, D-197) | Nouvelle clé du compte, gardée par le téléphone ; e-mail « Nouvelle clé d’accès sur ton compte » (D-203) | Création : anneau et « Création de la clé… » dans le bouton ; créée : la clé s'ajoute en haut de la liste, toast « Clé d’accès créée. » ; erreur (P-35.e) ; clé déjà sur ce téléphone (P-35.f) ; fenêtre fermée par la personne : rien ne change (D-215) |
| Voir l'app se griser | Toute la page perd 10 % de couleur par cycle | Cycles écoulés | De couleur à noir et blanc |

**États dessinés à part**

| État | Nom | Ce qu'il montre | Artboard |
| --- | --- | --- | --- |
| P-35.a | Clés d’accès : chargement | Anneau centré sous le titre | `Etat-P35-chargement.dc.html` |
| P-35.b | Aucune clé d'accès | « Aucune clé d’accès » · « Avec une clé, ton visage, ton empreinte ou le code du téléphone suffit pour te connecter. », avec « Créer une clé d’accès » | `Etat-P35-vide.dc.html` |
| P-35.c | Clés d’accès : erreur | « La liste n’a pas pu être chargée. » avec « Réessayer » | `Etat-P35-erreur.dc.html` |
| P-35.d | Retrait de la clé : erreur | Dans la fenêtre de confirmation : « La clé n’a pas pu être retirée. », le bouton rouge devient « Réessayer » | `Etat-P35-retrait-erreur.dc.html` |
| P-35.e | Création de la clé : erreur (Clés d’accès) | Sous le bouton : « La clé d’accès n’a pas pu être créée. », le bouton devient « Réessayer » | `Etat-P35-creation-erreur.dc.html` |
| P-35.f | Clé déjà sur ce téléphone | Sous le bouton : « Ce téléphone a déjà une clé d’accès pour ton compte. » | `Etat-P35-cle-existante.dc.html` |
