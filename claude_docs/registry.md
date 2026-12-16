<!-- Source: https://claude.ai/artifact/A5qaJU9xAkPWfJ6JUNfWHV, tab "Tab 1", rev 1293, exported 2026-12-16 -->
# Registre canonique – Fake scrolling

Nov 19, 2026 · @Jp

## YAML

Le registre en vigueur, en blocs YAML lus dans l'ordre comme un seul fichier (importé en claude\_docs/registry.md). Pour le lire en tableau, interroger la base du registre (registry-db) ; la doc ne garde que le YAML et ses notes (D-039).

```yaml
roles:
  - id: R-01
    nom: Nouveau joueur
    portee: 'aucun profil encore sur ce téléphone : premier lancement de l''appli (D-225)'
  - id: R-02
    nom: Joueur
    portee: son propre profil, gardé sur ce téléphone (D-225)

pages:
  - id: P-03
    nom: Accueil — fil
    plateforme: mobile
    features: [F-009, F-010, F-011, F-012, F-012.a, F-014, F-016, F-016.a, F-017, F-018, F-019, F-020, F-021, F-022, F-024, F-025, F-026]
  - id: P-03.a
    nom: 'Fil : chargement'
    plateforme: mobile
    features: [F-009]
  - id: P-03.b
    nom: 'Fil : erreur de chargement'
    plateforme: mobile
    features: [F-009]
  - id: P-03.d
    nom: Post publié
    plateforme: mobile
    features: [F-051]
  - id: P-04
    nom: Accueil — panneau Notifications
    plateforme: mobile
    features: [F-022, F-024, F-027.a, F-028, F-028.a]
  - id: P-04.a
    nom: Aucune notification
    plateforme: mobile
    features: [F-022]
  - id: P-04.b
    nom: 'Notifications : chargement'
    plateforme: mobile
    features: [F-022]
  - id: P-04.c
    nom: 'Notifications : erreur'
    plateforme: mobile
    features: [F-022]
  - id: P-05
    nom: Panneau Commentaires
    plateforme: mobile
    features: [F-016.b, F-017, F-024, F-027, F-030]
  - id: P-05.a
    nom: 'Commentaires : chargement'
    plateforme: mobile
    features: [F-017]
  - id: P-05.b
    nom: Aucun commentaire
    plateforme: mobile
    features: [F-017]
  - id: P-05.d
    nom: 'Commentaires : erreur'
    plateforme: mobile
    features: [F-017]
  - id: P-06
    nom: Panneau Enregistrer dans une collection
    plateforme: mobile
    features: [F-018, F-024, F-027, F-031]
  - id: P-07
    nom: Panneau Partager
    plateforme: mobile
    features: [F-019.a, F-019.c, F-024, F-027]
  - id: P-07.b
    nom: Partager sans ami
    plateforme: mobile
    features: [F-019.c, F-024, F-027]
  - id: P-07.c
    nom: '« Partager ailleurs » grisé'
    plateforme: mobile
    features: [F-019.a, F-019.c, F-024, F-027]
  - id: P-08
    nom: Messages — liste des discussions
    plateforme: mobile
    features: [F-024, F-025, F-026, F-026.a, F-033, F-034, F-036, F-037]
  - id: P-08.a
    nom: Aucune discussion
    plateforme: mobile
    features: [F-037, F-034]
  - id: P-08.b
    nom: Story publiée
    plateforme: mobile
    features: [F-051]
  - id: P-08.c
    nom: 'Discussions : chargement'
    plateforme: mobile
    features: [F-037]
  - id: P-08.d
    nom: 'Discussions : erreur'
    plateforme: mobile
    features: [F-037]
  - id: P-09
    nom: Messages — conversation
    plateforme: mobile
    features: [F-005, F-024, F-036, F-038, F-040, F-041, F-042, F-075, F-078]
  - id: P-09.a
    nom: 'Conversation : chargement'
    plateforme: mobile
    features: [F-038]
  - id: P-09.b
    nom: Aucun message
    plateforme: mobile
    features: [F-038]
  - id: P-09.d
    nom: 'Conversation : erreur'
    plateforme: mobile
    features: [F-038]
  - id: P-10
    nom: Messages — lecteur de story
    plateforme: mobile
    features: [F-024, F-036]
  - id: P-10.a
    nom: 'Story : chargement'
    plateforme: mobile
    features: [F-036]
  - id: P-10.b
    nom: 'Story : erreur'
    plateforme: mobile
    features: [F-036]
  - id: P-11
    nom: Messages — Ajouter un ami
    plateforme: mobile
    features: [F-005, F-024, F-034, F-034.a, F-043, F-078]
  - id: P-11.a
    nom: 'Recherche de comptes : chargement'
    plateforme: mobile
    features: [F-043]
  - id: P-11.b
    nom: 'Recherche de comptes : erreur'
    plateforme: mobile
    features: [F-043]
  - id: P-12
    nom: Nouveau post — choix des photos
    plateforme: mobile
    features: [F-005.a, F-024, F-044, F-045, F-046, F-046.a]
  - id: P-12.a
    nom: Galerie vide
    plateforme: mobile
    features: [F-044, F-046.a]
  - id: P-12.b
    nom: Accès aux photos refusé (iPhone)
    plateforme: mobile
    features: [F-044]
  - id: P-12.c
    nom: Accès aux photos refusé (Android)
    plateforme: mobile
    features: [F-044]
  - id: P-12.d
    nom: Accès à l'appareil photo refusé (iPhone)
    plateforme: mobile
    features: [F-046]
  - id: P-12.e
    nom: Accès à l'appareil photo refusé (Android)
    plateforme: mobile
    features: [F-046]
  - id: P-13
    nom: Nouveau post — légende
    plateforme: mobile
    features: [F-005, F-024, F-047, F-048, F-049, F-050, F-051, F-068]
  - id: P-13.c
    nom: Transformation avant publication
    plateforme: mobile
    features: [F-051]
  - id: P-14
    nom: Recherche — suggestions et tendances
    plateforme: mobile
    features: [F-024, F-025, F-026, F-052, F-053, F-053.a]
  - id: P-14.a
    nom: 'Suggestions : chargement'
    plateforme: mobile
    features: [F-053]
  - id: P-14.b
    nom: 'Suggestions : erreur'
    plateforme: mobile
    features: [F-053]
  - id: P-15
    nom: Recherche — résultats
    plateforme: mobile
    features: [F-024, F-025, F-026, F-052, F-054]
  - id: P-15.a
    nom: 'Recherche : chargement'
    plateforme: mobile
    features: [F-052]
  - id: P-15.c
    nom: 'Recherche : erreur'
    plateforme: mobile
    features: [F-052]
  - id: P-16
    nom: Recherche — post ouvert
    plateforme: mobile
    features: [F-005, F-009.a, F-010.a, F-011, F-012, F-016, F-016.a, F-017, F-018, F-019, F-020, F-021, F-024, F-025, F-026]
  - id: P-17
    nom: Profil
    plateforme: mobile
    features: [F-024, F-025, F-026, F-055, F-056, F-057, F-058, F-059, F-060, F-061, F-062, F-085]
  - id: P-17.a
    nom: Aucun post
    plateforme: mobile
    features: [F-062, F-026]
  - id: P-17.b
    nom: 'Mes posts : chargement'
    plateforme: mobile
    features: [F-062]
  - id: P-17.c
    nom: 'Mes posts : erreur'
    plateforme: mobile
    features: [F-062]
  - id: P-18
    nom: Profil — panneau Photo de profil
    plateforme: mobile
    features: [F-024, F-027, F-058]
  - id: P-18.a
    nom: 'Photo : erreur de fichier'
    plateforme: mobile
    features: [F-058]
  - id: P-19
    nom: Modifier le profil
    plateforme: mobile
    features: [F-005.b, F-024, F-056]
  - id: P-20
    nom: Panneau Options
    plateforme: mobile
    features: [F-024, F-027.b, F-055, F-083]
  - id: P-21
    nom: Mon compte
    plateforme: mobile
    features: [F-005, F-024, F-057.a, F-063, F-079]
  - id: P-21.a
    nom: Effacement échoué
    plateforme: mobile
    features: [F-063]
  - id: P-23
    nom: Interface de l'appli
    plateforme: mobile
    features: [F-002.b, F-005, F-024, F-066, F-067, F-087]
  - id: P-24
    nom: Nouveau post — panneau Identifier des personnes
    plateforme: mobile
    features: [F-024, F-027, F-048]
  - id: P-25
    nom: Nouveau post — panneau Ajouter un lieu
    plateforme: mobile
    features: [F-024, F-027, F-049]
  - id: P-26
    nom: Nouveau post — panneau Audience
    plateforme: mobile
    features: [F-024, F-027, F-050, F-072]
  - id: P-26.a
    nom: Amis proches grisé (aucun ami proche)
    plateforme: mobile
    features: [F-050, F-072]
  - id: P-27
    nom: Création du profil
    plateforme: mobile
    features: [F-070]
  - id: P-28
    nom: Nouveau post — panneau Amis proches
    plateforme: mobile
    features: [F-024, F-027, F-072]
  - id: P-30
    nom: Messages — post ouvert
    plateforme: mobile
    features: [F-005, F-011, F-012, F-012.a, F-014, F-016, F-016.a, F-017, F-018, F-019, F-020, F-024, F-075]
  - id: P-31
    nom: Messages — panneau Retirer ou bloquer
    plateforme: mobile
    features: [F-024, F-027, F-077, F-078]
  - id: P-32
    nom: Comptes bloqués
    plateforme: mobile
    features: [F-005, F-024, F-079]
  - id: P-32.a
    nom: 'Comptes bloqués : chargement'
    plateforme: mobile
    features: [F-079]
  - id: P-32.b
    nom: Aucun compte bloqué
    plateforme: mobile
    features: [F-079]
  - id: P-32.c
    nom: 'Comptes bloqués : erreur'
    plateforme: mobile
    features: [F-079]
  - id: P-36
    nom: Débloquer le jeu
    plateforme: mobile
    features: [F-002, F-083, F-084]
  - id: P-36.a
    nom: Achat en cours
    plateforme: mobile
    features: [F-083, F-084]
  - id: P-36.b
    nom: Achat échoué
    plateforme: mobile
    features: [F-083, F-084]
  - id: P-36.c
    nom: Paiement en attente
    plateforme: mobile
    features: [F-083]
  - id: P-36.d
    nom: Aucun achat à restaurer
    plateforme: mobile
    features: [F-084]
  - id: P-37
    nom: Messages — panneau Vue par
    plateforme: mobile
    features: [F-024, F-027, F-036]
  - id: P-38
    nom: Nouveau post — panneau Albums
    plateforme: mobile
    features: [F-024, F-027, F-045]
  - id: P-39
    nom: Profil — post ouvert
    plateforme: mobile
    features: [F-005, F-009.b, F-010.b, F-011, F-012, F-016, F-016.a, F-017, F-018, F-019, F-020, F-021, F-024, F-025, F-026, F-062]
  - id: P-40
    nom: Profil — collection
    plateforme: mobile
    features: [F-005, F-024, F-025, F-026, F-085, F-086]
  - id: P-40.a
    nom: Aucun post dans la collection
    plateforme: mobile
    features: [F-085]
  - id: P-40.b
    nom: 'Collection : chargement'
    plateforme: mobile
    features: [F-085]
  - id: P-40.c
    nom: 'Collection : erreur'
    plateforme: mobile
    features: [F-085]
  - id: P-41
    nom: Profil — panneau Collection
    plateforme: mobile
    features: [F-024, F-027, F-086]
  - id: P-42
    nom: Profil — post enregistré ouvert
    plateforme: mobile
    features: [F-005, F-009.c, F-010.c, F-011, F-012, F-012.a, F-014, F-016, F-016.a, F-017, F-018, F-019, F-020, F-021, F-024, F-025, F-026, F-085]
```

```yaml
features:

  - id: F-002
    nom: Afficher l'icône de l'appli
    description: Carré arrondi avec un F blanc dont la couleur suit le thème choisi sur ce téléphone (D-103), aussi en haut de P-36 (D-339).
    pages: [P-23, P-36]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-002.b
        pages: [P-23]
        plateforme: mobile
        difference: Grand aperçu « nouvelle icône » avec le nom de l'appli dessous
    entites: [E-17]
    operations: [lecture]
    etats_ui:
      - thème Noir
      - thème Orange (dégradé)
      - thème Rouge
    questions_ouvertes: []

  - id: F-005
    nom: Revenir à l'écran précédent
    description: Flèche retour en haut à gauche ; sur Android, aussi le geste ou le bouton retour du système, sur toute page (D-200).
    pages: [P-09, P-11, P-12, P-13, P-16, P-19, P-21, P-23, P-30, P-32, P-39, P-40, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-005.a
        pages: [P-12]
        plateforme: mobile
        difference: Croix « Fermer » qui abandonne la création du post et revient à la page d'où elle a été ouverte (D-062) ; ouverte depuis la Recherche (P-14 à P-16), sur P-14 (D-090)
      - id: F-005.b
        pages: [P-19]
        plateforme: mobile
        difference: Lien « Annuler » qui abandonne les saisies du profil
    entites: [E-04]
    operations: [lecture, suppression]
    etats_ui: []
    questions_ouvertes: []

  - id: F-009
    nom: Faire défiler le fil
    description: 'Un post plein écran à la fois, par glisser, molette ou clavier ; 8 posts chargés près de la fin. Les posts des amis, du joueur et de comptes fictifs, du plus récent au plus ancien ; le fil ne finit jamais (D-269) ; jamais ceux d''un compte bloqué (D-276).'
    pages: [P-03, P-03.a, P-03.b, P-16, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-009.a
        pages: [P-16]
        plateforme: mobile
        difference: 'Résultats de recherche : les 18 résultats, à partir de celui qu''on a touché ; ni chargement ni erreur de posts suivants (D-049)'
      - id: F-009.b
        pages: [P-39]
        plateforme: mobile
        difference: 'Ses posts, ouverts depuis le Profil : du plus récent au plus ancien, à partir de celui qu''on a touché ; les suivants chargés par lots, avec le chargement et l''erreur de posts suivants du fil (D-316, D-317)'
      - id: F-009.c
        pages: [P-42]
        plateforme: mobile
        difference: 'Posts d''une collection, ouverts depuis P-40 : du dernier enregistré au premier, à partir de celui qu''on a touché ; les suivants chargés par lots, avec le chargement et l''erreur de posts suivants du fil (D-327)'
    entites: [E-03, E-01, E-07, E-09, E-04]
    operations: [lecture]
    etats_ui:
      - en cours de glisser
      - retour en place si glisser trop court
      - 'chargement : anneau et « Chargement des posts suivants… » en bas du fil'
      - 'erreur : « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (D-032)'
    questions_ouvertes: []

  - id: F-010
    nom: Voir un post en plein écran
    description: Image du post sur tout l'écran.
    pages: [P-03, P-16, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-010.a
        pages: [P-16]
        plateforme: mobile
        difference: 'Résultat de recherche : par-dessus la grille, flèche retour vers P-15 ; se comporte comme un post du fil, avec les mêmes actions (D-046, D-049)'
      - id: F-010.b
        pages: [P-39]
        plateforme: mobile
        difference: 'Post du Profil : par-dessus la grille de P-17, flèche retour vers P-17, la grille telle quelle ; se comporte comme un post du fil, avec les mêmes actions (D-316, D-318)'
      - id: F-010.c
        pages: [P-42]
        plateforme: mobile
        difference: 'Post enregistré : par-dessus la grille de P-40, flèche retour vers P-40, la grille telle quelle ; se comporte comme un post du fil, avec les mêmes actions ; retiré de sa collection, il reste affiché jusqu''au retour sur P-40 (D-327)'
    entites: [E-03, E-04]
    operations: [lecture]
    etats_ui:
      - en couleur
      - grisé selon les cycles
    questions_ouvertes: []

  - id: F-011
    nom: Regarder une vidéo
    description: Post vidéo en boucle avec une fine ligne de progression collée au menu ; sans son, sans pause ni déplacement (D-341) ; dans le fil et sur les pages d'un post ouvert (D-345).
    pages: [P-03, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-04]
    operations: [lecture]
    etats_ui:
      - lecture en boucle
      - progression qui se remplit puis repart
      - 'post revenu à l''écran : elle repart du début, sa ligne vide (D-342)'
    questions_ouvertes: []

  - id: F-012
    nom: Faire défiler un carrousel
    description: Glisser entre les photos ou vidéos du post, 3 à 5 pour un post inventé par le téléphone (amis, comptes fictifs), toutes celles que le joueur a choisies pour le sien, de 2 à 10, dans l'ordre du choix (D-348) ; points de position au-dessus du pseudo ; une vidéo joue en boucle quand elle est affichée (D-167).
    pages: [P-03, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-012.a
        pages: [P-03, P-30, P-42]
        plateforme: mobile
        difference: 'Carrousel de pause de @fakescrolling tous les 5 à 8 posts : 4 phrases courtes, une par image, fond pastel par phrase ; masqué du fil si l''interrupteur de P-23 est désactivé ; enregistré ou envoyé, il s''ouvre sur P-42 ou P-30 (D-343)'
    entites: [E-03, E-04, E-17]
    operations: [lecture]
    etats_ui:
      - point plein = photo affichée
      - autres points semi-transparents
      - 'vidéo affichée : elle joue en boucle (D-167)'
      - 'vidéo de nouveau affichée : elle repart du début (D-170)'
      - 'post revenu à l''écran : à l''image où on l''a laissé (D-342)'
    questions_ouvertes: []

  - id: F-014
    nom: Suivre un post Inspire / Expire
    description: Cercle qui grandit puis rétrécit avec « Inspire » et « Expire », environ 1 post sur 8, toujours présent. Enregistré ou envoyé, il s'ouvre sur P-42 ou P-30 (D-343).
    pages: [P-03, P-30, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03]
    operations: [lecture]
    etats_ui:
      - animation continue
      - figée si l'appareil réduit les animations
    questions_ouvertes: []

```

```yaml
  - id: F-016
    nom: Liker un contenu
    description: Cœur qui ajoute ou retire un like et met à jour le compteur.
    pages: [P-03, P-05, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-016.a
        pages: [P-03, P-16, P-30, P-39, P-42]
        plateforme: mobile
        difference: 'Double tap sur l''image : grand cœur animé, ne retire jamais le like'
      - id: F-016.b
        pages: [P-05]
        plateforme: mobile
        difference: 'Like d''un commentaire : petit cœur rouge et compteur sous le cœur'
    entites: [E-06, E-03, E-05, E-08, E-20, E-01, E-04]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - vide
      - plein (liké)
    questions_ouvertes: []

  - id: F-017
    nom: Consulter les commentaires
    description: Bulle du post puis panneau listant les commentaires.
    pages: [P-03, P-05, P-05.a, P-05.b, P-05.d, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-05, E-03, E-01, E-04]
    operations: [lecture]
    etats_ui:
      - liste
      - 'chargement : anneau centré'
      - 'vide : « Aucun commentaire » · « Écris le premier. »'
      - 'erreur : « Les commentaires n’ont pas pu être chargés. » avec « Réessayer »'
    questions_ouvertes: []

  - id: F-018
    nom: Enregistrer un post dans une collection
    description: 'Signet du post puis choix d''une collection, une seule par post ; signet plein : P-06 se rouvre sur la collection choisie, un tap la retire, un tap sur une autre y déplace le post (D-057). Le joueur revoit ses collections et leurs posts dans l''onglet « Enregistrés » de son Profil (F-085, D-319, D-324).'
    pages: [P-03, P-06, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-07, E-03, E-04]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - signet vide
      - signet plein
      - collection choisie encadrée « enregistré »
      - message « Enregistré dans … » ou « Retiré de … » en bas du fil pendant 2 s
    questions_ouvertes: []

  - id: F-019
    nom: Partager un post
    description: Flèche du post puis panneau de partage.
    pages: [P-03, P-07, P-07.b, P-07.c, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-019.a
        pages: [P-07, P-07.c]
        plateforme: mobile
        difference: 'Envoyer à un ami : rangée d''amis en tête du panneau, un tap envoie le post à cet ami'
      - id: F-019.c
        pages: [P-07, P-07.b, P-07.c]
        plateforme: mobile
        difference: 'Partager ailleurs : la feuille de partage du téléphone, avec l''image générée du post (D-242)'
    entites: [E-03, E-11, E-10, E-01, E-04, E-09, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - message « Envoyé à … » ou « Partagé. » en bas du fil ou du résultat pendant 2 s, sans mention du flou (D-051)
      - 'rangée d''amis (F-019.a) en chargement : anneau centré ; en échec : message sur place avec « Réessayer » (D-043)'
      - 'aucun ami : la rangée « Envoyer à » est cachée, seul « Partager ailleurs » reste (D-321)'
      - 'rangée d''amis : les derniers échanges d''abord, dans l''ordre des discussions de P-08 (D-321)'
      - '« Partager ailleurs » : l''image à l''écran, image en cours d''un carrousel ou instant d''une vidéo (D-323) ; feuille fermée sans appli choisie : ni message ni partage compté (D-322)'
      - 'rangée « Envoyer à » figée tant que le panneau est ouvert : le nouvel ordre et un nouvel ami se voient à la prochaine ouverture (D-328)'
      - '« Partager ailleurs » grisé et sans effet tant que l''art de l''image à l''écran n''est pas prêt, actif dès qu''il l''est, panneau ouvert ; dessin échoué : reste grisé jusqu''à la fermeture du panneau, sans message (P-07.c, D-336)'
    questions_ouvertes: []

  - id: F-020
    nom: Lire l'auteur et la légende d'un post
    description: Photo, pseudo et légende en blanc en bas du post.
    pages: [P-03, P-16, P-30, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-01, E-04]
    operations: [lecture]
    etats_ui:
      - pseudo et légende en charabia
    questions_ouvertes: []

  - id: F-021
    nom: Déplier la légende
    description: Lien « plus » ou « moins » au-delà d'environ 80 caractères.
    pages: [P-03, P-16, P-39, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03]
    operations: [lecture]
    etats_ui: [repliée, dépliée]
    questions_ouvertes: []

  - id: F-022
    nom: Consulter ses notifications
    description: Cloche avec pastille puis panneau des invitations, des likes, des commentaires et des identifications reçus des bots, et des invitations qu'ils acceptent (D-056, D-061, D-221, D-223) ; leur rythme est celui de D-271 et D-273.
    pages: [P-03, P-04, P-04.a, P-04.b, P-04.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-08, E-09, E-06, E-05, E-01, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - 'pastille avec le nombre de notifications non vues ; ouvrir P-04 les marque toutes vues et la pastille disparaît (D-106)'
      - sans pastille
      - section Invitations masquée si vide
      - 'miniature du post d''un like, d''un commentaire ou d''une identification : un tap ne fait rien (D-274)'
      - 'invitation acceptée par un bot : ligne « … a accepté ton invitation » dans « Activité », avec l''ancienneté, sans miniature ; un tap ne fait rien (D-238) ; appli fermée, elle est là à la prochaine ouverture, datée du moment où le bot a accepté (D-255) ; appli ouverte, elle arrive aussitôt et la pastille s''allume (D-265)'
      - 'vide : « Aucune notification » · « Les invitations, les likes, les commentaires et les identifications reçus s’affichent ici. » (D-066)'
      - 'chargement : anneau centré'
      - 'erreur : « Les notifications n’ont pas pu être chargées. » avec « Réessayer »'
    questions_ouvertes: []

  - id: F-024
    nom: Voir l'app se griser
    description: Toute l'interface perd 10 % de couleur par cycle, noir et blanc après 10 cycles, sans message. Seul le temps passé dans l'appli ouverte compte (D-075), sur ce téléphone (D-230), et jamais pendant que P-36 est ouverte (D-278). Après 4 h d'affilée sans jouer, les couleurs reviennent d'elles-mêmes (D-288).
    pages: [P-03, P-04, P-05, P-06, P-07, P-07.b, P-07.c, P-08, P-09, P-10, P-11, P-12, P-13, P-14, P-15, P-16, P-17, P-18, P-19, P-20, P-21, P-23, P-24, P-25, P-26, P-28, P-30, P-31, P-32, P-37, P-38, P-39, P-40, P-41, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-14]
    operations: [lecture, écriture]
    etats_ui:
      - de 0 à 100 % de gris
    questions_ouvertes: []

  - id: F-025
    nom: Naviguer entre les sections
    description: 'Menu du bas : Accueil, Messages, Recherche, Profil.'
    pages: [P-03, P-08, P-14, P-15, P-16, P-17, P-39, P-40, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: []
    operations: [lecture]
    etats_ui:
      - section active en vert
      - autres en gris
    questions_ouvertes: []

  - id: F-026
    nom: Ouvrir la création d'un post
    description: Bouton + noir au centre du menu du bas. Aussi depuis « Créer un post » de l'état vide de P-17 (D-035).
    pages: [P-03, P-08, P-14, P-15, P-16, P-17, P-17.a, P-39, P-40, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-026.a
        pages: [P-08]
        plateforme: mobile
        difference: 'Depuis le + du rond « Ta story », ou depuis le rond entier quand le joueur n''a aucune story en cours : la création s''ouvre avec Story présélectionnée (D-282)'
    entites: [E-01, E-12]
    operations: [lecture]
    etats_ui: []
    questions_ouvertes: []

  - id: F-027
    nom: Fermer un panneau
    description: Croix, « OK » ou tap sur le fond assombri autour du panneau.
    pages: [P-04, P-05, P-06, P-07, P-07.b, P-07.c, P-18, P-20, P-24, P-25, P-26, P-28, P-31, P-37, P-38, P-41]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-027.a
        pages: [P-04]
        plateforme: mobile
        difference: Tap autour seulement, pas de croix
      - id: F-027.b
        pages: [P-20]
        plateforme: mobile
        difference: Tap autour seulement, sortie en glissant vers la gauche
    entites: []
    operations: [lecture]
    etats_ui: []
    questions_ouvertes: []

  - id: F-028
    nom: Répondre à une invitation d'ami
    description: 'Boutons « Accepter » et « Refuser » sur une invitation du panneau Notifications. Accepter crée une conversation vide entre les deux amis (D-071), sans notifier l''expéditeur (D-072) ; répondre supprime la notification « invitation » (D-070).'
    pages: [P-04]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-028.a
        pages: [P-04]
        plateforme: mobile
        difference: 'Refuser : la demande est supprimée et la ligne disparaît'
    entites: [E-09, E-08, E-10, E-20]
    operations: [écriture, suppression]
    etats_ui:
      - 'Accepter : devient « Ami » en vert'
    questions_ouvertes: []

  - id: F-030
    nom: Publier un commentaire
    description: Champ « Ajouter un commentaire… » et bouton « Publier ». Le téléphone change le texte en charabia avant l'envoi (D-118).
    pages: [P-05]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-05, E-03, E-08, E-04, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - bouton gris si vide
      - texte tapé visible moins d'1 s puis charabia
    questions_ouvertes: []

  - id: F-031
    nom: Créer une collection
    description: 'Ligne « Nouvelle collection » qui ouvre un champ pour le nom de la collection, puis la crée et y enregistre aussitôt le post (D-320).'
    pages: [P-06]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-07, E-03, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - 'champ du nom ; le bouton pour créer reste gris tant que le nom est vide ou fait seulement d''espaces (D-320)'
      - 'nom tapé changé en charabia à la création, émojis gardés (D-320)'
      - message « Enregistré dans … » en bas du fil pendant 2 s
      - 'nom de 24 caractères au plus, compteur « n/24 » sous le champ (D-326)'
    questions_ouvertes: []

  - id: F-033
    nom: Rechercher une discussion
    description: Loupe qui ouvre un champ et filtre les discussions par prénom ou @.
    pages: [P-08]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-10, E-01]
    operations: [lecture]
    etats_ui:
      - champ masqué
      - champ affiché
      - liste filtrée
      - liste vide sans message
    questions_ouvertes: []

  - id: F-034
    nom: Ajouter un ami
    description: 'Bouton + des Messages puis « Ajouter » sur un compte fictif trouvé : le bot accepte après un délai tiré au hasard entre 5 secondes et 5 minutes, avec une notification (D-221, D-264), même appli fermée (D-255) ; appli ouverte, cela se voit aussitôt (D-265). Aussi depuis « Ajouter un ami » de l''état vide de P-08 (D-035). Sur un compte qui a déjà envoyé une invitation, « Ajouter » l''accepte (D-073).'
    pages: [P-08, P-11, P-08.a]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-034.a
        pages: [P-11]
        plateforme: mobile
        difference: 'Annuler : un tap sur « Demandé » efface la demande, sans prévenir le bot ; le bouton redevient « Ajouter » (D-191). Le bot n''accepte jamais une demande annulée ; un nouvel « Ajouter » tire un nouveau délai (D-256, D-264)'
    entites: [E-09, E-08, E-10, E-20]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - Ajouter
      - 'devient « Demandé », gris ; un tap l''annule (F-034.a, D-191)'
      - 'invitation déjà reçue de ce compte : « Ajouter » l''accepte et devient « Ami » (D-073)'
    questions_ouvertes: []

  - id: F-036
    nom: Voir une story
    description: Story plein écran, image par image, une barre de progression par image ; une photo dure 5 s, une vidéo sa propre durée, 1 min au plus, sans son. Celle d'un ami a 2 ou 3 images, 5 s chacune pour une photo et sa propre durée pour une vidéo du catalogue (D-374, D-382) ; celle du joueur passe toutes ses photos et vidéos, de 1 à 10, dans l'ordre du choix (D-349). Tap à droite ou à gauche, croix pour fermer. Les stories en cours d'un ami s'enchaînent, de la plus ancienne à la plus récente (D-081) ; seuls ses amis la voient (D-080). Le joueur revoit aussi les siennes, avec les amis qui les ont vues (D-282).
    pages: [P-08, P-09, P-10, P-10.a, P-10.b, P-37]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-12, E-09, E-01, E-04, E-08, E-20]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - 'cercle vert : une story en cours pas encore vue (D-078, D-081)'
      - 'cercle gris : toutes vues'
      - 'sans cercle ni rond dans la rangée : aucune story en cours (D-079) ; à la fin de la dernière story d''un ami, son rond part aussitôt, même page ouverte (D-281)'
      - '« vue » enregistrée à la fermeture (D-078)'
      - 'fin : 24 h après la publication, la story disparaît du téléphone, images et « vue par » (D-079, D-234)'
      - 'fin atteinte pendant la lecture sur P-10 : la story est lue jusqu''au bout, puis n''est plus proposée (D-234)'
      - 'ordre de la rangée : après « Ta story », les amis qui ont une story pas encore vue, puis les autres ; dans chaque groupe, la publication la plus récente d''abord ; refait à chaque arrivée sur P-08, jamais sous les yeux du joueur (D-283)'
      - '« Ta story » avec une story en cours : un cercle, vert, puis gris une fois revue ; un tap lit ses stories sur P-10 avec en bas « Vue par » et le nombre d''amis qui ont vu celle-ci, ou « Pas encore vue » tant qu''aucun ne l''a vue ; un tap sur « Vue par » ouvre P-37, la liste de ces amis ; le + ouvre la création (D-282, D-284)'
      - 'ami retiré ou bloqué : il quitte aussitôt la liste « Vue par » et le nombre baisse d''un (D-284) ; un ami décoché des amis proches y reste (D-297)'
      - barres de progression
      - 'chargement : anneau blanc centré'
      - 'erreur : « La story n’a pas pu être chargée. » avec « Réessayer »'
      - 'liste « Vue par » (P-37) en chargement : anneau centré dans la liste ; en échec : message sur place avec « Réessayer » (D-290)'
    questions_ouvertes: []
```

```yaml
  - id: F-037
    nom: Consulter ses discussions
    description: Liste des discussions avec dernier message et heure, mis à jour en direct (D-084, D-085) ; tap pour ouvrir et passer en lu. Seulement entre amis (D-082).
    pages: [P-08, P-08.a, P-08.c, P-08.d]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-10, E-01, E-04, E-11]
    operations: [lecture, écriture]
    etats_ui:
      - 'non lu : gras et point bleu'
      - 'nouvel ami : conversation vide en haut de la liste, sans gras ni point bleu, avec « Nouvel ami » et le temps écoulé depuis l''acceptation à la place du dernier message (D-071, D-257, D-263, D-267)'
      - lu
      - 'vide : « Aucune discussion » · « Ajoute un ami pour commencer à discuter. » avec « Ajouter un ami » (F-034, D-035)'
      - 'chargement : anneau centré'
      - 'erreur : « Les discussions n’ont pas pu être chargées. » avec « Réessayer »'
    questions_ouvertes: []

  - id: F-038
    nom: Lire une conversation
    description: Bulles vertes à droite, grises à gauche. Le bot répond en charabia après un délai, « en train d'écrire » pendant qu'il tape (D-222, D-270, D-277). Texte en charabia (D-083), photos en art généré (D-086).
    pages: [P-09, P-09.a, P-09.b, P-09.d]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-11, E-10, E-01, E-04, E-03, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - bot en train d'écrire (D-222)
      - 'message reçu pendant que P-09 est ouverte : la conversation reste lue (D-085)'
      - 'chargement : anneau centré'
      - 'vide : « Aucun message » · « Écris le premier message à Léa. »'
      - 'erreur : « Les messages n’ont pas pu être chargés. » avec « Réessayer »'
      - 'post reçu (F-019.a) : carte avec la photo ronde, le pseudo et le @ de l''auteur, puis la photo floue du post ; un tap l''ouvre en P-30 (F-075, D-162, D-163)'
      - 'post qui n''est plus disponible : case grise « Ce post n’est plus disponible. » (D-153)'
    questions_ouvertes: []

  - id: F-040
    nom: Répondre à un message
    description: Glisser un message vers la droite pour le citer.
    pages: [P-09]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-11]
    operations: [lecture, écriture]
    etats_ui:
      - flèche qui apparaît
      - bandeau « Réponse à … »
      - bandeau annulé
    questions_ouvertes: []

  - id: F-041
    nom: Envoyer un message
    description: Champ « Message… » et « Envoyer » dans la bulle. Le téléphone change le texte en charabia avant l'envoi (D-083) ; l'envoi met à jour la conversation (D-085).
    pages: [P-09]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-11, E-10, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - texte tapé visible moins d'1 s puis charabia ; seul le charabia part (D-083)
    questions_ouvertes: []

  - id: F-042
    nom: Envoyer une photo dans une conversation
    description: 'Icône image à droite dans la bulle de saisie : elle ouvre la fenêtre photo du téléphone (D-369). La photo devient un art généré sur le téléphone (D-086, D-224) ; l''envoi met à jour la conversation (D-085).'
    pages: [P-09]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-11, E-04, E-10, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - visible quand le champ est vide
    questions_ouvertes:
      - 'Art généré (D-086, D-119) : quelles briques au départ, et comment pour une vidéo ?'

  - id: F-043
    nom: Rechercher un compte par identifiant
    description: Champ précédé d'un @ ; l'appli invente jusqu'à 8 comptes fictifs dont le @ commence par la saisie (D-221). La même saisie donne toujours les mêmes comptes (D-258) ; le compte du joueur n'y est jamais (D-266).
    pages: [P-11, P-11.a, P-11.b]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-09, E-01, E-04]
    operations: [lecture]
    etats_ui:
      - rien tant que vide
      - résultats avec le statut de chaque compte (Ajouter, Demandé, Ami, Bloqué) ; « Demandé » passe à « Ami » dès que le bot accepte (D-265) ; une invitation reçue s'affiche « Ajouter » (D-073) ; un compte bloqué s'affiche « Bloqué », gris et désactivé, sans « ⋯ » (D-190)
      - '« Aucun compte trouvé. » : seulement si la saisie ne peut pas être un identifiant (D-266)'
      - 'chargement : anneau centré'
      - 'erreur : « La recherche n’a pas abouti. » avec « Réessayer »'
    questions_ouvertes: []

  - id: F-044
    nom: Choisir les photos d'un post
    description: Aperçu carré, grille de photos, sélection multiple jusqu'à 10, « Suivant », pour un post ou une story (D-068). Dès qu'une photo est choisie, l'art se prépare en arrière-plan sur le téléphone (D-120, D-224). On peut aussi y choisir une vidéo, montrée avec sa durée (D-165), et mêler photos et vidéos dans un même post (D-167) ; une vidéo de plus d'1 min ne peut pas être choisie (D-169).
    pages: [P-12, P-12.a, P-12.b, P-12.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-04, E-03, E-12]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - photo affichée voilée
      - numéros 1 à 10 en multiple
      - position « 2/4 »
      - 'vidéo : sa durée sur la vignette (D-165)'
      - 'aperçu d''une vidéo : elle joue en boucle, avec sa durée et une fine ligne de progression (D-168)'
      - 'en multiple : photos et vidéos mêlées, numérotées de 1 à 10 (D-167)'
      - 'vidéo de plus d''1 min : vignette voilée de blanc ; un tap montre « Vidéo trop longue (1 min max). » (D-169)'
      - 'galerie vide : « Aucune photo » · « Ta galerie est vide. Prends une photo pour créer un post. » avec « Ouvrir l’appareil photo » (F-046.a, D-033, D-047)'
      - 'accès refusé : « Accès aux photos refusé » avec « Ouvrir les réglages » du téléphone (D-034)'
      - 'accès refusé sur Android (P-12.c) : « …dans les paramètres du téléphone. » avec « Ouvrir les paramètres » (D-199)'
      - 'accès limité : la grille ne montre que les photos que le joueur partage avec l''appli (D-368)'
    questions_ouvertes: []

  - id: F-045
    nom: Choisir un album
    description: 'Bouton « Récents » avec chevron : ouvre la liste des albums de la galerie du téléphone ; un album choisi ne montre que ses photos et ses vidéos, et son nom remplace « Récents » (D-295).'
    pages: [P-12, P-38]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-04]
    operations: [lecture]
    etats_ui:
      - « Récents » par défaut
      - nom de l'album choisi
      - 'liste des albums ouverte : panneau P-38 qui monte du bas, chaque album avec sa vignette, son nom et son nombre de photos et vidéos, l''album choisi coché en vert ; un tap le choisit et ferme le panneau (D-298)'
      - 'un album sans photo ni vidéo n''est pas dans la liste ; la liste s''affiche aussitôt, sans chargement ni erreur (D-300)'
      - 'accès limité : seulement les albums et les photos que le joueur partage avec l''appli (D-368)'
    questions_ouvertes: []

  - id: F-046
    nom: Prendre une photo
    description: 'Bouton appareil photo au-dessus de la grille : la photo prise devient la photo du post ou de la story (D-068). Son art se prépare aussitôt en arrière-plan sur le téléphone (D-120, D-224). Ouvre l''appareil photo du téléphone, une fenêtre du système (D-296).'
    pages: [P-12, P-12.d, P-12.e]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-046.a
        pages: [P-12, P-12.a]
        plateforme: mobile
        difference: '« Ouvrir l''appareil photo » depuis la galerie vide (D-047)'
    entites: [E-04, E-03, E-12]
    operations: [écriture]
    etats_ui:
      - 'ouvre l''appareil photo du téléphone (D-296)'
      - 'galerie vide : bouton « Ouvrir l''appareil photo » (F-046.a)'
      - 'accès à l''appareil photo refusé (P-12.d ; sur Android P-12.e) : bandeau gris entre les boutons et la grille, « Accès à l''appareil photo refusé » avec « Ouvrir les réglages » du téléphone (« Ouvrir les paramètres » sur Android, D-199) ; les photos restent choisissables, et le bandeau reste tant que P-12 est ouverte (D-296, D-298)'
    questions_ouvertes: []

  - id: F-047
    nom: Rédiger la légende
    description: Champ « Écris une légende… » à côté de la miniature, pour un post ou une story (D-068). Part en charabia à la publication (D-118).
    pages: [P-13]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-12]
    operations: [écriture]
    etats_ui:
      - vide
      - rempli
      - pastille du nombre de photos si carrousel
      - 'une seule vidéo : sa durée sur la miniature (D-165)'
      - '500 caractères au plus : la saisie s''arrête, sans compteur (D-294)'
    questions_ouvertes: []

  - id: F-048
    nom: Identifier des personnes
    description: 'Ligne de la légende qui ouvre un panneau : recherche et cases à cocher parmi tous ses amis, et seulement eux, pour un post ou une story (D-059, D-293). Un bot qui identifie le joueur le notifie (D-061) ; un ami identifié par le joueur n''a pas de notification (D-293).'
    pages: [P-13, P-24]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-12, E-09, E-01, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - aucune personne
      - '@ de la personne'
      - « N personnes »
      - « Aucun ami trouvé. »
      - 'chargement : anneau centré dans la liste (D-043)'
      - 'échec du chargement : message sur place avec « Réessayer » (D-043)'
    questions_ouvertes: []

  - id: F-049
    nom: Ajouter un lieu
    description: 'Ligne de la légende qui ouvre un panneau où l''on tape un seul lieu, 60 caractères au plus, pour un post ou une story (D-059, D-157).'
    pages: [P-13, P-25]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-12]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - aucun lieu
      - lieu affiché sur la ligne
      - 'champ « Lieu » de 60 caractères au plus ; « OK » garde le lieu tapé (D-157)'
      - « Retirer le lieu »
    questions_ouvertes: []

  - id: F-050
    nom: Choisir l'audience
    description: 'Ligne « Audience » qui ouvre un panneau : Tout le monde, Amis ou Amis proches, avec une phrase par choix, pour un post ou une story (D-059). Sous « Amis proches », « Modifier la liste » ouvre P-28 (F-072, D-060).'
    pages: [P-13, P-26, P-26.a]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-12, E-09]
    operations: [lecture, écriture]
    etats_ui:
      - choix coché
      - valeur affichée sur la ligne
      - '« Amis proches » grisé, sa phrase gardée, et ne se coche pas tant que la liste d''amis proches est vide (P-26.a, D-292, D-298)'
    questions_ouvertes: []

  - id: F-051
    nom: Publier le post
    description: Bouton vert « Partager dans le fil » (ouvre l'Accueil) ou « Partager en story » (ouvre Messages). Une fois le post enregistré, la vraie photo et la vraie légende se changent en fondu en art généré et en charabia (D-120).
    pages: [P-13, P-03.d, P-08.b, P-13.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-04, E-12, E-08, E-20]
    operations: [lecture, écriture]
    etats_ui:
      - libellé selon la destination choisie
      - 'transformation : la vraie photo et la vraie légende s''effacent en fondu pour l''art généré et le charabia (P-13.c, D-120) ; le fondu attend que l''art soit prêt ; si le dessin échoue, pas de fondu (D-291)'
      - 'succès fil : l''Accueil affiche le toast « Post publié. » (D-031)'
      - 'succès story : Messages affiche le toast « Story publiée. » (D-031)'
    questions_ouvertes: []

  - id: F-052
    nom: Rechercher des posts
    description: Le téléphone change la saisie en une graine ; toujours 18 posts, les plus proches de cette graine d'abord, s'affichent, trouvés et générés sur le téléphone (D-088, D-139, D-224, D-307, D-310) ; jamais ceux d'un compte bloqué (D-276).
    pages: [P-14, P-15, P-15.a, P-15.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-13, E-03, E-04, E-09, E-06]
    operations: [lecture, écriture]
    etats_ui:
      - 'champ vide : suggestions'
      - 'champ rempli : résultats'
      - 'chargement : anneau centré (P-15)'
      - 'erreur : « La recherche n’a pas abouti. » avec « Réessayer » (P-15)'
    questions_ouvertes: []
```

```yaml
  - id: F-053
    nom: Lancer une recherche proposée
    description: Tap sur une suggestion qui remplit le champ et affiche les résultats.
    pages: [P-14, P-14.a, P-14.b]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-053.a
        pages: [P-14]
        plateforme: mobile
        difference: 'Tendance : rang, nombre de posts et 3 bandes de la palette d''arrivée'
    entites: [E-13, E-03, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - 'chargement : anneau centré'
      - 'erreur : « Les suggestions n’ont pas pu être chargées. » avec « Réessayer » ; le champ reste utilisable'
    questions_ouvertes: []

  - id: F-054
    nom: Ouvrir un résultat de recherche
    description: Tap sur une tuile de la grille.
    pages: [P-15]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03]
    operations: [lecture]
    etats_ui: []
    questions_ouvertes: []

  - id: F-055
    nom: Ouvrir les options
    description: Engrenage du Profil puis panneau sur la moitié gauche de l'écran.
    pages: [P-17, P-20]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: []
    operations: [lecture]
    etats_ui:
      - entrée et sortie en glissant
      - fond assombri
    questions_ouvertes: []

  - id: F-056
    nom: Modifier son profil
    description: Lien « Modifier » puis page avec pseudo (16 max) et description (80 max), envoyés en charabia (D-098).
    pages: [P-17, P-19]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-01]
    operations: [lecture, écriture]
    etats_ui:
      - prérempli avec le charabia actuel (D-098)
      - compteurs 0/16 et 0/80
      - texte tapé visible moins d'1 s, sur ce téléphone seulement, puis charabia (D-098)
      - 'pseudo vide : l''ancien est gardé, sans message ; description vidable (D-099)'
      - 'champ non modifié : son charabia reste (D-313)'
    questions_ouvertes: []

  - id: F-057
    nom: Voir son profil
    description: Pseudo, @, compteurs posts, amis, likes et description.
    pages: [P-17, P-21]
    plateformes: [mobile]
    acces: [R-02]
    variantes:
      - id: F-057.a
        pages: [P-21]
        plateforme: mobile
        difference: Identifiant @ seul, sous le libellé « Compte »
    entites: [E-01, E-03, E-06, E-09]
    operations: [lecture]
    etats_ui:
      - pseudo sur une ligne, sans troncature
    questions_ouvertes: []

  - id: F-058
    nom: Changer sa photo de profil
    description: Photo ronde avec badge puis panneau de choix ; la galerie s'ouvre dans la fenêtre photo du téléphone, sans demande d'accès (D-210) ; la photo se floute. Avant tout choix, une image inventée au hasard dès la création du profil (D-314).
    pages: [P-17, P-18, P-18.a]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-01, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - nette environ 1 s, et tant que son art n'est pas prêt, puis art généré (D-091, D-315)
      - floutée
      - 'erreur de fichier : « Cette image n’a pas pu être utilisée. Choisis-en une autre. » (P-18)'
      - 'enregistrement : appliqué tout de suite (D-224)'
      - 'art raté : l''ancienne photo revient, P-18 se rouvre sur P-18.a (D-315)'
    questions_ouvertes: []

  - id: F-059
    nom: Suivre le minuteur de couleur
    description: Cycle en cours sur 10, % de gris, temps restant et 10 segments. Dessous, une ligne grise toujours visible, « Les couleurs reviennent après 4 h sans jouer. » (D-288).
    pages: [P-17]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-14]
    operations: [lecture]
    etats_ui:
      - segments gris foncé passés ou en cours
      - gris clair à venir
      - message noir et blanc après 10 cycles
      - 'couleurs revenues d''elles-mêmes après 4 h sans jouer : cycle 1, 0 % de gris (D-288)'
    questions_ouvertes: []

  - id: F-060
    nom: Régler la durée du cycle
    description: 'Petites flèches haut et bas : 1, 2, 3, 5, 10, 15, 20 ou 30 min. Les cycles déjà écoulés restent ; la nouvelle durée vaut à partir du cycle en cours (D-076), et le temps déjà passé dans ce cycle compte (D-286).'
    pages: [P-17]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-14]
    operations: [écriture]
    etats_ui:
      - flèche grisée aux bornes
      - 'enregistrement : appliqué tout de suite'
    questions_ouvertes: []

  - id: F-061
    nom: Réinitialiser les cycles
    description: Bouton « Réinitialiser » qui rend les couleurs partout.
    pages: [P-17]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-14]
    operations: [écriture]
    etats_ui:
      - 'enregistrement : appliqué tout de suite'
    questions_ouvertes: []

  - id: F-062
    nom: Voir ses posts
    description: Grille de tous ses posts floutés, du plus récent au plus ancien, chargés par lots au défilement (D-155). Un post touché s'ouvre en plein écran, comme un résultat de recherche (D-316).
    pages: [P-17, P-17.a, P-17.b, P-17.c, P-39]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-04, E-01]
    operations: [lecture]
    etats_ui:
      - 'touché : ouvert en plein écran sur P-39, puis ses autres posts en glissant (D-316, D-318)'
      - 'vide : « Aucun post pour l’instant » · « Tes posts s’affichent ici. » avec « Créer un post » (F-026, D-035, D-097)'
      - 'chargement : anneau centré'
      - 'erreur : « Tes posts n’ont pas pu être chargés. » avec « Réessayer »'
    questions_ouvertes: []

  - id: F-063
    nom: Effacer ses données
    description: Bouton rouge puis confirmation ; efface du téléphone le profil, les posts, les amis, les messages et les réglages, puis rouvre P-27 pour une nouvelle partie (D-226). La confirmation demande d'abord le déverrouillage du téléphone (D-176).
    pages: [P-21, P-21.a]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-14, E-17, E-20]
    operations: [suppression]
    etats_ui:
      - 'bouton rouge « Effacer mes données » (D-237)'
      - 'confirmation : « Tout effacer ? » · « Ton profil, tes posts, tes amis, tes messages et tes réglages seront effacés de ce téléphone. Tu recommenceras une nouvelle partie. », bouton rouge « Tout effacer » et « Annuler » (D-237)'
      - 'déverrouillage du téléphone (Face ID, empreinte ou code du téléphone) annulé ou raté : la confirmation reste ouverte, rien n''est effacé, aucun message (D-176)'
      - 'données effacées : P-27 s''ouvre (D-226)'
      - 'échec (P-21.a) : « Tes données n’ont pas pu être effacées. Rien n’a été effacé. » avec « Réessayer » (D-237)'
    questions_ouvertes: []

  - id: F-066
    nom: Choisir le thème de l'icône
    description: 'Trois cases Noir, Orange, Rouge ; le thème touché change aussi l''icône de l''appli sur l''écran d''accueil du téléphone (D-338).'
    pages: [P-23]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-17]
    operations: [lecture, écriture]
    etats_ui:
      - case choisie cerclée
    questions_ouvertes: []

  - id: F-067
    nom: Activer ou désactiver les carrousels de pause
    description: 'Interrupteur « Carrousels de pause » : désactivé, les carrousels de pause (F-012.a) disparaissent du fil.'
    pages: [P-23]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-17]
    operations: [lecture, écriture]
    etats_ui: [vert actif, gris inactif]
    questions_ouvertes: []

  - id: F-068
    nom: Choisir où publier
    description: 'Choix « Publier dans » : Fil d''actualité ou Story, sous la légende.'
    pages: [P-13]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-03, E-12]
    operations: [écriture]
    etats_ui:
      - Fil d'actualité par défaut
      - Story présélectionnée depuis « Ta story »
    questions_ouvertes: []

  - id: F-070
    nom: Créer son profil
    description: 'Au premier lancement, choix du pseudo et de l''identifiant (@), gardés sur le téléphone, le pseudo en charabia (D-249), puis ouverture de l''Accueil (D-225). Seulement ces deux champs : photo et description plus tard sur P-19 (D-063). Crée aussi le minuteur (D-114), la collection « Favoris » (D-161) et une photo de profil en art généré, tirée au hasard (D-314).'
    pages: [P-27]
    plateformes: [mobile]
    acces: [R-01]
    variantes: []
    entites: [E-01, E-14, E-07, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - 'titre « Crée ton profil », sans flèche retour (D-225, D-235)'
      - 'identifiant : 3 à 20 caractères, minuscules, chiffres, point et tiret bas ; une autre touche ne s''écrit pas (D-236)'
      - '« Commencer » gris tant que le pseudo est vide ou que l''identifiant a moins de 3 caractères, puis ouvre l''Accueil (D-235)'
      - 'temps gratuit déjà passé sans achat : P-36 couvre l''Accueil dès « Commencer » (D-261)'
    questions_ouvertes: []

  - id: F-072
    nom: Choisir ses amis proches
    description: 'Lien « Modifier la liste » sous « Amis proches » du panneau Audience : panneau de ses amis avec recherche et cases rondes à cocher, comme P-24 (D-060).'
    pages: [P-26, P-26.a, P-28]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-09, E-01, E-04]
    operations: [lecture, écriture]
    etats_ui:
      - case vide
      - cochée en vert
      - « Aucun ami trouvé. »
      - 'chargement : anneau centré dans la liste (D-067)'
      - 'échec du chargement : message sur place avec « Réessayer » (D-067)'
      - 'sur P-26 : nombre d''amis proches à droite de « Modifier la liste » (« Aucun ami proche », « 1 ami proche », « N amis proches »)'
      - 'liste vidée alors que « Amis proches » est choisi : l''audience repasse à « Amis » à la fermeture de P-28 (D-292)'
    questions_ouvertes: []

  - id: F-075
    nom: Ouvrir un post reçu
    description: 'Tap sur la carte d''un post dans une conversation (P-09, D-162), envoyé par l''ami (D-346) ou par le joueur : le post s''ouvre seul en plein écran (P-30), avec like, commentaires, enregistrement et partage comme sur P-16 ; la flèche ramène à la conversation (D-163).'
    pages: [P-09, P-30]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-11, E-03, E-04, E-01, E-09]
    operations: [lecture]
    etats_ui:
      - 'post en plein écran, flèche « Retour à la conversation »'
      - 'chargement : anneau centré (D-043), non dessiné'
      - 'erreur : message sur place avec « Réessayer » (D-043), non dessiné'
      - 'post plus disponible : case grise, rien à ouvrir (D-153)'
    questions_ouvertes: []

  - id: F-077
    nom: Retirer un ami
    description: '« ⋯ » en haut de la conversation (P-09) ou sur un ami trouvé dans P-11, puis « Retirer de mes amis » dans le panneau P-31 et sa confirmation : l''amitié et la conversation sont effacées chez les deux, sans prévenir l''autre ; likes, commentaires et identifications restent (D-186, D-190).'
    pages: [P-31]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-09, E-10, E-11, E-12, E-01, E-04, E-20]
    operations: [lecture, suppression]
    etats_ui:
      - 'panneau : photo, pseudo et @ de l''ami, « Retirer de mes amis », « Bloquer » en rouge, « Annuler »'
      - 'confirmation : « Retirer … de tes amis ? » · « Votre discussion sera effacée pour vous deux. … n’en sera pas prévenu·e. », bouton rouge « Retirer » et « Annuler »'
      - 'fait : le panneau se ferme ; depuis P-09, retour à P-08 sans la conversation ; dans P-11, le bouton redevient « Ajouter »'
    questions_ouvertes: []

  - id: F-078
    nom: Bloquer un compte
    description: '« ⋯ » en haut de la conversation (P-09) ou sur un compte trouvé dans P-11, puis « Bloquer » dans le panneau P-31 et sa confirmation. Le compte bloqué ne trouve plus la personne, ne peut plus lui demander d''être ami et ne voit plus ses posts ni ses stories ; s''ils étaient amis, l''amitié et la conversation sont effacées ; ses likes et commentaires sur les posts de la personne, les identifications entre eux et les demandes en attente sont effacés ; ses posts et ses stories n''apparaissent plus chez la personne (D-276) ; il n''est pas prévenu (D-186, D-190).'
    pages: [P-09, P-11, P-31]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-09, E-10, E-11, E-08, E-06, E-05, E-03, E-12, E-01, E-04, E-20]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - 'confirmation : « Bloquer @… ? » · « Ce compte ne pourra plus te trouver, ni te demander en ami, ni voir tes posts et tes stories. », « Votre amitié et votre discussion seront effacées. » s''ils sont amis, « Il n’en sera pas prévenu. », bouton rouge « Bloquer » et « Annuler »'
      - 'fait : le panneau se ferme ; depuis P-09, retour à P-08 sans la conversation ; dans P-11, le compte montre « Bloqué », gris et désactivé, sans « ⋯ »'
    questions_ouvertes: []

  - id: F-079
    nom: Débloquer un compte
    description: 'Ligne « Comptes bloqués » de Mon compte (P-21), qui ouvre la liste des comptes bloqués (P-32) avec « Débloquer » sur chacun ; débloquer, sans confirmation, ne rend pas l''amitié (D-190).'
    pages: [P-21, P-32, P-32.a, P-32.b, P-32.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-09, E-01, E-04]
    operations: [lecture, suppression]
    etats_ui:
      - 'ligne « Comptes bloqués » de P-21 avec leur nombre'
      - 'liste : photo floue, @ et pseudo, « Débloquer » ; au-dessus, « Ils ne peuvent pas te trouver, te demander en ami ni voir tes posts et tes stories. Ils ne savent pas que tu les as bloqués. »'
      - 'chargement (P-32.a) : anneau centré'
      - 'vide (P-32.b) : « Aucun compte bloqué » · « Tu peux bloquer un compte depuis une conversation ou depuis « Ajouter un ami ». »'
      - 'erreur (P-32.c) : « La liste n’a pas pu être chargée. » avec « Réessayer »'
      - 'déblocage : la ligne disparaît (D-239)'
    questions_ouvertes: []

  - id: F-083
    nom: Débloquer le jeu complet
    description: 'Après 30 min de jeu gratuit, jamais comptées sur P-27 (D-261), P-36 couvre l''appli ; avant, la ligne « Débloquer le jeu complet » du panneau Options (P-20) l''ouvre. Un seul achat, à 2,99 €, sur l''App Store ou Google Play, débloque tout le jeu pour toujours (D-253).'
    pages: [P-20, P-36, P-36.a, P-36.b, P-36.c]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-19]
    operations: [lecture, écriture]
    etats_ui:
      - 'ligne « Débloquer le jeu complet » de P-20, tant que le jeu n''est pas débloqué ; aucun temps restant affiché'
      - 'page : icône de l''appli, « Débloque le jeu complet », « Un seul achat, pour toujours. Rien n’est perdu : tu reprends là où tu en étais. », trois points cochés (« Tout le jeu, sans limite de temps », « Rien d’autre à acheter, jamais », « Tes amis, tes posts et tes messages restent là »), bouton vert « Débloquer pour 2,99 € », « Paiement unique, par le store de ton téléphone. » et le lien « Restaurer l’achat » (F-084) ; jamais grisée (D-259)'
      - 'fin du temps gratuit : P-36 s''ouvre par-dessus la page en cours, sans flèche retour ni croix, avec « Tes 30 minutes gratuites sont passées. » au-dessus du titre ; rien n''est perdu ; sur Android, le geste retour quitte l''appli (D-259)'
      - 'ouverte depuis P-20 : P-36 a une croix en haut à droite qui la ferme et ramène au Profil, et pas la phrase du temps gratuit ; sur Android, le geste retour fait comme la croix (D-200, D-259)'
      - 'temps gratuit fini pendant que P-36 est ouverte depuis P-20 : la page ne se ferme pas, la croix disparaît et « Tes 30 minutes gratuites sont passées. » s''affiche au-dessus du titre ; sur Android, le geste retour quitte alors l''appli (D-279)'
      - 'temps gratuit fini pendant qu''une fenêtre du système est ouverte (appareil photo, photos, partage, déverrouillage) : elle reste ouverte jusqu''à ce que le joueur la finisse, ce qu''il y fait reste, et P-36 couvre déjà la page en cours à son retour (D-299)'
      - 'minuteur de couleur arrêté tant que P-36 est ouverte, qu''elle couvre l''appli ou ait été ouverte depuis P-20 : après l''achat, l''appli est aussi grise qu''avant (D-278)'
      - 'achat en cours (P-36.a) : la fenêtre du store est ouverte ou sa réponse attendue ; le bouton, gris, montre un anneau et « Achat en cours… »'
      - 'achat annulé dans la fenêtre du store : P-36 reste telle quelle, aucun message'
      - 'échec (P-36.b) : « Le store n’a pas répondu. Vérifie ta connexion, puis réessaie. » au-dessus du bouton, qui devient « Réessayer », par exemple sans réseau'
      - 'paiement en attente (P-36.c) : le store n''a pas encore confirmé le paiement ; à la place du bouton, « Paiement en attente. Le jeu se débloquera dès que le store l’aura confirmé. » ; le jeu se débloque dès qu''il le confirme'
      - 'partage familial de l''App Store : un déblocage acheté vaut pour la famille, rien à dessiner (D-259)'
      - 'jeu débloqué : P-36 se ferme et la ligne de P-20 disparaît'
      - 'à chaque ouverture, l''appli demande au store, sans rien afficher, si le jeu est acheté : un achat trouvé le débloque sans P-36, un achat remboursé le reverrouille ; sans réponse du store, le dernier état connu reste (D-280)'
    questions_ouvertes: []

  - id: F-084
    nom: Restaurer l'achat
    description: 'Lien « Restaurer l''achat » de P-36 : redemande au store un déblocage déjà payé avec le même compte App Store ou Google Play, par exemple sur un nouveau téléphone ou après une réinstallation (D-253).'
    pages: [P-36, P-36.a, P-36.b, P-36.d]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-19]
    operations: [lecture, écriture]
    etats_ui:
      - 'restauration en cours (P-36.a) : le bouton, gris, montre un anneau et « Restauration en cours… »'
      - 'achat trouvé : le jeu se débloque et P-36 se ferme'
      - 'aucun achat (P-36.d) : « Aucun achat à restaurer avec le compte du store de ce téléphone. » au-dessus du bouton d''achat ; P-36 reste ouverte'
      - 'échec (P-36.b) : le même message que pour l''achat, et « Réessayer » relance la restauration'
    questions_ouvertes: []

  - id: F-085
    nom: Revoir ses posts enregistrés
    description: 'Onglet « Enregistrés » du Profil, à côté de « Tes posts » : une carte par collection, avec sa couleur (D-160), son nom, son nombre de posts et ses 4 derniers posts floutés. Un tap ouvre la collection sur P-40 : ses posts en grille, du dernier enregistré au premier, chargés par lots ; un post touché s''ouvre en plein écran sur P-42 (D-319, D-324, D-327).'
    pages: [P-17, P-40, P-40.a, P-40.b, P-40.c, P-42]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-07, E-03, E-04, E-09]
    operations: [lecture]
    etats_ui:
      - 'onglets « Tes posts » et « Enregistrés » ; « Tes posts » choisi à l''ouverture du Profil'
      - 'collection sans post : carte à sa couleur avec un signet, « Aucun post »'
      - 'cartes affichées tout de suite, avec leur couleur, leur nom et leur nombre de posts ; chacune des 4 tuiles d''une carte reste à la couleur de la collection tant que son art n''est pas prêt, et la garde si son dessin échoue ; ni anneau ni message d''erreur sur l''onglet (D-331)'
      - 'vide (P-40.a) : « Aucun post ici » · « Touche le signet d’un post pour l’enregistrer dans cette collection. »'
      - 'chargement (P-40.b) : anneau centré'
      - 'erreur (P-40.c) : « Les posts n’ont pas pu être chargés. » avec « Réessayer »'
      - 'post d''un compte bloqué : caché tant que le compte est bloqué (D-325)'
    questions_ouvertes: []

  - id: F-086
    nom: Renommer ou supprimer une collection
    description: 'Bouton « ⋯ » de P-40, qui ouvre P-41. « Renommer » ouvre un champ prérempli avec le nom ; le nouveau nom devient du charabia, émojis gardés (D-320, D-326). « Supprimer la collection » demande une confirmation ; ses posts ne sont alors plus enregistrés, et P-17 revient sur « Enregistrés ». « Favoris » se renomme mais ne se supprime pas (D-324).'
    pages: [P-40, P-41]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-07, E-03]
    operations: [lecture, écriture, suppression]
    etats_ui:
      - 'bouton « Renommer » gris tant que le nom est vide ou fait seulement d''espaces ; compteur « n/24 » (D-326)'
      - 'confirmation : « Supprimer « … » ? » · « Les N posts qu’elle contient ne seront plus enregistrés. », bouton rouge « Supprimer » et « Annuler »'
      - '« Favoris » : pas de « Supprimer la collection », mais « « Favoris » ne peut pas être supprimée. » (D-324)'
      - 'message « Collection renommée. » ou « Collection supprimée. » pendant 2 s'
    questions_ouvertes: []

  - id: F-087
    nom: Télécharger les vidéos avec les données mobiles
    description: 'Interrupteur « Télécharger les vidéos avec les données mobiles », éteint au départ : allumé, le téléphone télécharge aussi sans Wi-Fi les vidéos du catalogue pour le fil (D-374) ; éteint, seulement sur Wi-Fi (D-375).'
    pages: [P-23]
    plateformes: [mobile]
    acces: [R-02]
    variantes: []
    entites: [E-17]
    operations: [lecture, écriture]
    etats_ui: [vert actif, gris inactif]
    questions_ouvertes: []

```

```yaml
entites:

  - id: E-01
    nom: Compte utilisateur
    champs:
      - pseudo, en charabia (D-098)
      - identifiant (@), en minuscules, unique (D-145)
      - description, en charabia (D-098)
      - photo de profil (art généré, tirée au hasard à la création du profil, D-314)
      - nombre de posts, compté à partir de E-03 (D-159, D-353)
      - nombre d'amis, compté à partir de E-09 (D-159, D-353)
      - nombre de likes reçus, compté à partir de E-06 (D-159, D-353)
    utilisee_par: [F-009, F-016, F-017, F-019, F-020, F-022, F-026, F-033, F-036, F-037, F-038, F-043, F-048, F-056, F-057, F-058, F-062, F-063, F-070, F-072, F-075, F-077, F-078, F-079]

  - id: E-03
    nom: Post
    champs:
      - auteur (le @ du compte ; son pseudo et sa photo du moment, D-249, D-353)
      - type (photo, vidéo, carrousel, pause, inspire-expire)
      - légende, en charabia (D-118)
      - nombre de likes
      - nombre de commentaires
      - nombre d'enregistrements
      - nombre de partages
      - audience
      - personnes identifiées
      - lieu
      - moment de la publication (D-353)
      - 'état : brouillon, inventé ou gardé (SM-E-03, D-351)'
      - 'pour un post de @fakescrolling : phrases et fonds d''un carrousel de pause, couleur d''un Inspire / Expire (D-343, D-351)'
    utilisee_par: [F-009, F-010, F-011, F-012, F-014, F-016, F-017, F-018, F-019, F-020, F-021, F-030, F-031, F-038, F-044, F-046, F-047, F-048, F-049, F-050, F-051, F-052, F-053, F-054, F-057, F-062, F-063, F-068, F-075, F-078, F-085, F-086]

  - id: E-04
    nom: Média
    champs:
      - graine (empreinte de la photo ou de la vidéo, qui ne quitte pas le téléphone, D-086, D-224)
      - algorithme qui dessine l'art généré, choisi par le téléphone (D-224)
      - 'vidéo du catalogue, pour un compte fictif : son identifiant ; la graine est alors celle de la vidéo du catalogue (D-374, D-375)'
      - durée de la vidéo
      - rang dans le carrousel
      - 'état : brouillon, en mémoire, ou rattaché à un post, une story, un message ou un profil ; une seule photo de profil par compte (SM-E-04, D-353)'
    utilisee_par: [F-005, F-009, F-010, F-011, F-012, F-016, F-017, F-018, F-019, F-020, F-022, F-030, F-031, F-036, F-037, F-038, F-042, F-043, F-044, F-045, F-046, F-048, F-051, F-052, F-053, F-058, F-062, F-063, F-070, F-072, F-075, F-077, F-078, F-079, F-085]

  - id: E-05
    nom: Commentaire
    champs:
      - auteur
      - texte, en charabia (D-118)
      - ancienneté
      - nombre de likes
    utilisee_par: [F-016, F-017, F-022, F-030, F-063, F-078]

  - id: E-06
    nom: Like
    champs:
      - cible (post ou commentaire)
      - auteur
      - date
    utilisee_par: [F-016, F-022, F-052, F-057, F-063, F-078]

  - id: E-07
    nom: Collection
    champs:
      - nom
      - couleur
      - posts enregistrés
    utilisee_par: [F-009, F-018, F-031, F-063, F-070, F-085, F-086]

  - id: E-08
    nom: Notification
    champs:
      - type (like, commentaire, invitation, invitation acceptée (D-221, D-238), identification)
      - auteur
      - ancienneté
      - post concerné (miniature)
      - vue / non vue (ouvrir P-04 les marque toutes vues, D-106)
    utilisee_par: [F-016, F-022, F-028, F-030, F-034, F-036, F-051, F-063, F-078]

  - id: E-09
    nom: Relation d'amitié
    champs:
      - compte (son @ ; pseudo et photo lus du compte, D-249, D-258, D-353)
      - statut (en attente, demandé, ami, bloqué par le joueur, D-190 ; SM-E-09 ; débloquer efface la relation, D-353)
      - ami proche (oui/non, D-060)
    utilisee_par: [F-009, F-019, F-022, F-028, F-034, F-036, F-043, F-048, F-050, F-052, F-057, F-063, F-072, F-075, F-077, F-078, F-079, F-085]

  - id: E-10
    nom: Conversation
    champs:
      - contact (son @ ; pseudo et photo lus du compte, D-249, D-258, D-353)
      - dernier message
      - heure
      - lu / non lu par le joueur (D-085, D-329, D-364)
    utilisee_par: [F-019, F-028, F-033, F-034, F-037, F-038, F-041, F-042, F-063, F-077, F-078]

  - id: E-11
    nom: Message
    champs: [expéditeur, texte en charabia (D-083), photo en graine (D-086), 'message cité (renvoi au message de la même conversation, D-353)', post partagé (D-351), date]
    utilisee_par: [F-019, F-037, F-038, F-040, F-041, F-042, F-063, F-075, F-077, F-078]

  - id: E-12
    nom: Story
    champs:
      - auteur
      - images
      - texte, en charabia (D-118)
      - ancienneté
      - vue par (comptes qui l'ont vue, D-078 ; le joueur voit qui a vu les siennes, D-282)
      - fin, 24 h après la publication (D-079)
      - revue par le joueur, pour sa propre story (D-284, D-353)
      - 'état : brouillon ou en cours (SM-E-12)'
      - audience (D-059)
      - personnes identifiées
      - lieu
    utilisee_par: [F-026, F-036, F-044, F-046, F-047, F-048, F-049, F-050, F-051, F-063, F-068, F-077, F-078]

  - id: E-13
    nom: Recherche
    champs:
      - texte saisi (en mémoire seulement, jamais gardé, D-087, D-309)
      - graine obtenue, un point sur une ligne (sur le téléphone, D-139, D-224, D-307)
      - suggestions (8, tirées au hasard à chaque ouverture de la Recherche, sans historique, D-089, D-309)
      - tendances (6 mots du jour, rang et nombre de posts inventé, D-308 ; gardées avec leur date jusqu'au premier passage sur P-14 d'un autre jour, D-353)
    utilisee_par: [F-052, F-053]

  - id: E-14
    nom: Minuteur de couleur
    champs:
      - téléphone, pas le compte (D-230)
      - durée du cycle
      - temps passé appli ouverte dans le cycle en cours (D-075)
      - cycles écoulés
      - pourcentage de gris
      - temps restant
      - moment où l'appli a quitté le premier plan (D-288)
    utilisee_par: [F-024, F-059, F-060, F-061, F-063, F-070]

  - id: E-17
    nom: Préférences d'interface
    champs:
      - téléphone, pas le compte (D-103)
      - thème d'icône (Noir, Orange, Rouge)
      - carrousels de pause (oui/non)
      - vidéos avec les données mobiles (oui/non, non au départ, D-375)
    utilisee_par: [F-002, F-012, F-063, F-066, F-067, F-087]

  - id: E-19
    nom: Déblocage du jeu
    champs:
      - téléphone, gardé à part des données du jeu (D-253)
      - temps de jeu gratuit passé, appli ouverte et au premier plan (D-075), jamais sur P-27 (D-261)
      - débloqué (oui/non), selon le store, redemandé à chaque ouverture ; sans réponse, le dernier état connu (D-280) ; un paiement en attente n'est pas gardé ici, le store le redit (D-353)
    utilisee_par: [F-083, F-084]

  - id: E-20
    nom: Geste attendu
    champs:
      - compte fictif qui fera le geste (son @, D-258)
      - geste (accepter une demande, inviter, répondre, écrire le premier, envoyer un post, liker, commenter, regarder une story, publier un post ou une story, identifier le joueur)
      - cible (la demande, le post, le commentaire, la story ou la conversation visés)
      - moment où il arrive, tiré au hasard (D-264, D-270, D-271, D-273)
      - 'état : prévu (SM-E-20, D-352)'
    utilisee_par: [F-016, F-019, F-028, F-030, F-034, F-036, F-038, F-041, F-042, F-051, F-063, F-077, F-078]

```

```yaml
decisions:
  - id: D-001
    sujet: Doublon F-026 / F-035
    choix: F-035 « Ajouter à sa story » fusionnée dans F-026.a ; « Ta story » présélectionne Story. L'ID F-035 est retiré et ne sera pas réutilisé.
    raison: 'Le même écran de création était ouvert par deux entrées : doublon de comportement.'
    impacte: [F-026, F-068]
  - id: D-002
    sujet: Doublon F-012 / F-013
    choix: F-013 « Lire un carrousel de pause » fusionnée dans F-012.a (même geste de carrousel). L'ID F-013 est retiré et ne sera pas réutilisé.
    raison: Le carrousel de pause se fait défiler avec le même geste que les autres carrousels.
    impacte: [F-012, F-067]
  - id: D-003
    sujet: Doublon F-019.a / F-025
    choix: « Envoyer à un ami » envoie le post depuis le panneau (rangée d'amis) au lieu d'ouvrir Messages.
    raison: L'option faisait la même chose que l'icône Messages du menu.
    impacte: [F-019]
  - id: D-004
    sujet: Doublon F-002.b / F-066
    choix: Le changement en direct de l'icône appartient à F-066 ; F-002.b ne décrit que l'aperçu.
    raison: Le même changement en direct était décrit dans deux features.
    impacte: [F-002, F-066]
  - id: D-005
    sujet: Doublon F-015 / F-065
    choix: Le temps restant avant 1 h appartient à F-065 ; F-015 ne couvre que l'offre et l'achat.
    raison: Le même affichage avant 1 h était décrit dans deux features.
    impacte: [F-015, F-065]
  - id: D-006
    sujet: Doublon F-034 / F-043
    choix: F-043 affiche les comptes et leur statut ; F-034 ne couvre que l'envoi de la demande.
    raison: La liste des comptes appartient à la recherche ; l'ajout ne couvre que l'envoi.
    impacte: [F-034, F-043]
  - id: D-007
    sujet: Doublon F-019.b, F-019.c / F-023
    choix: Les messages de confirmation appartiennent à F-023 ; les variantes de partage ne les décrivent plus. Remplacée par D-017.
    raison: Les confirmations étaient décrites deux fois.
    impacte: [F-019]
  - id: D-008
    sujet: Page de F-023
    choix: F-023 est rattachée à P-03 seulement, où le message s'affiche. Remplacée par D-017.
    raison: Le message s'affiche sur P-03, pas sur P-06.
    impacte: []
  - id: D-009
    sujet: Pages de F-024
    choix: Le grisage couvre toutes les pages sauf la connexion (P-01, P-02).
    raison: Le design grise tous les écrans après la connexion.
    impacte: [F-024]
  - id: D-010
    sujet: Menu sur P-16
    choix: F-025 et F-026 incluent P-16, où le menu est visible.
    raison: Le menu du bas est visible sur P-16.
    impacte: [F-025, F-026]
  - id: D-011
    sujet: Vocabulaire
    choix: « Légende » désigne le texte d'un post ; « description » est réservé au profil.
    raison: Deux mots désignaient le texte d'un post.
    impacte: [F-020, F-021, F-047, F-056, F-057]
  - id: D-012
    sujet: Création d'un post
    choix: Ajout des écrans P-24, P-25, P-26 (panneaux) et de la feature F-068 « Choisir où publier ».
    raison: Demandes faites en commentaire sur l'écran de création.
    impacte: [F-048, F-049, F-050, F-051, F-068]
  - id: D-013
    sujet: 'Cas 1 : liker un commentaire'
    choix: Le like de commentaire reste une variante (F-016.b) de « Liker un contenu ».
    raison: Même intention ; seule la donnée change (commentaire au lieu de post).
    impacte: [F-016]
  - id: D-014
    sujet: 'Cas 2 : les trois recherches'
    choix: Les recherches de posts, de discussions et de comptes restent trois features séparées.
    raison: Données, écrans et résultats différents.
    impacte: [F-033, F-043, F-052]
  - id: D-015
    sujet: 'Cas 3 : répondre à une invitation'
    choix: F-029 « Refuser une invitation » fusionnée dans F-028.a ; F-028 devient « Répondre à une invitation d'ami ». L'ID F-029 est retiré et ne sera pas réutilisé.
    raison: Même invitation, même panneau, deux réponses possibles.
    impacte: [F-028]
  - id: D-016
    sujet: 'Cas 4 : navigation et fermeture'
    choix: Revenir en arrière, le menu du bas et la fermeture des panneaux restent des features.
    raison: Ce sont des actions faites par l'utilisateur, visibles page par page.
    impacte: [F-005, F-025, F-027]
  - id: D-017
    sujet: 'Cas 5 : messages de confirmation'
    choix: 'F-023 retirée : les messages deviennent des états de F-018, F-019 et F-031. L''ID F-023 ne sera pas réutilisé.'
    raison: Le message n'existe que comme retour d'une autre action.
    impacte: [F-018, F-019, F-031]
  - id: D-018
    sujet: 'Cas 6 : explications sur le flou'
    choix: Les deux textes sont supprimés du design (panneaux Partager et Photo de profil). F-032 retirée, ID non réutilisé.
    raison: L'app n'explique nulle part ailleurs le flou ni le charabia.
    impacte: [F-019, F-058]
  - id: D-019
    sujet: 'Cas 7 : grisage de la connexion'
    choix: Les écrans de connexion (P-01, P-02) ne sont pas grisés.
    raison: Avant la connexion, aucun minuteur n'est lié à un compte.
    impacte: [F-024]
  - id: D-020
    sujet: 'Cas 8 : éléments de maquette'
    choix: « Recommencer la démo » (F-064) et les images de démo de la photo de profil (F-058.a) sont exclus du registre ; ils restent dans le design pour les tests. IDs non réutilisés.
    raison: Ces éléments n'existent que pour la démo.
    impacte: [F-058, F-063]
  - id: D-021
    sujet: 'Cas 9 : interrupteurs d''interface'
    choix: 'Les posts Inspire / Expire sont toujours présents : leur interrupteur (F-067.a) est supprimé. L''interrupteur des carrousels de pause masque F-012.a quand il est désactivé.'
    raison: Les posts Inspire / Expire font partie du principe de l'app ; les pauses restent un choix.
    impacte: [F-067, F-012, F-014]
  - id: D-022
    sujet: 'Cas 10 : posts spéciaux'
    choix: Les posts Inspire / Expire (F-014) et Premium (F-015.a) restent à part.
    raison: Contenu et comportement propres (animation, achat).
    impacte: [F-014, F-015]
  - id: D-023
    sujet: 'Cas 11 : retour depuis les options'
    choix: Depuis Mon compte, Premium et Interface de l'appli, la flèche retour rouvre le panneau Options.
    raison: On revient là d'où l'on vient.
    impacte: [F-005, F-055]
  - id: D-024
    sujet: Rôles et accès
    choix: 'Deux rôles : R-01 Personne non connectée (P-01, P-02) et R-02 Utilisateur connecté (P-03 à P-26). Le compte @fakescrolling est un contenu système, pas un rôle. Un lien de post ouvert sans connexion mène à P-01. Un seul rôle avant connexion : le backend détecte s''il faut passer à l''inscription. F-002 et F-005 sont à [R-01, R-02], leurs variantes à [R-02]. Les conditions plus fines (ami, audience, 1 h, soutien, compte ou appareil) restent des questions ouvertes.'
    raison: 'Le design ne montre que deux états d''accès, avant et après connexion : aucun badge, écran réservé ni profil d''un autre utilisateur.'
    impacte: [F-001, F-002, F-005, F-007, F-019]
  - id: D-025
    sujet: États vide, chargement et erreur non dessinés
    choix: 'Tous les états non dessinés des 18 features concernées sont dessinés dans le design mobile avant d''écrire les flows : chargement, erreur, vide, échec d''envoi ou de paiement, code faux ou expiré, galerie vide ou accès refusé. Ces features portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: L'étape 1 de la méthode demande les états vide, chargement et erreur ; les dessiner tous maintenant évite de les découvrir pendant les flows ou les specs.
    impacte: [F-001, F-003, F-007, F-009, F-015, F-017, F-022, F-030, F-037, F-038, F-041, F-044, F-051, F-052, F-056, F-058, F-062, F-063]
  - id: D-026
    sujet: Emplacement des états dans le design
    choix: 'Chaque état est un artboard statique à part, sous les écrans du design mobile (titre « États vides, chargement et erreur »), nommé par page et feature (ex. « P-02 · F-007 · Code faux »). Les 7 écrans interactifs ne changent pas.'
    raison: Voir tous les états côte à côte sans toucher aux écrans existants.
    impacte: [F-001, F-003, F-007, F-009, F-015, F-017, F-022, F-030, F-037, F-038, F-041, F-044, F-051, F-052, F-056, F-058, F-062, F-063]
  - id: D-027
    sujet: Affichage des erreurs
    choix: 'Erreur sur place avec « Réessayer » : message rouge sous le champ pour les formulaires (e-mail, code, profil) ; le contenu envoyé reste affiché, marqué « Non publié » ou « Non envoyé », avec « Réessayer » (commentaire, message, post) ; message sur place avec « Réessayer » pour le paiement et la suppression du compte. Rien de ce qui a été saisi n''est perdu.'
    raison: Un toast disparaît en 2 s et n'offre pas de reprise ; une feuille plein écran est trop lourde pour un commentaire.
    impacte: [F-001, F-003, F-007, F-009, F-015, F-030, F-041, F-051, F-056, F-058, F-063]
  - id: D-028
    sujet: Affichage du chargement
    choix: 'Un anneau qui tourne : centré dans une liste qui charge, en bas du fil, et dans le bouton pressé (désactivé pendant ce temps).'
    raison: Lisible tout de suite et dans le style sobre de l'app, sans nouveau motif par liste.
    impacte: [F-001, F-003, F-009, F-017, F-038, F-051, F-052, F-056]
  - id: D-029
    sujet: États vides
    choix: 'Un titre court, une phrase grise et un bouton quand une action existe (ex. « Aucun post pour l''instant » + « Créer un post » ; « Aucun résultat » sans bouton). Pas d''illustration.'
    raison: Indiquer la suite sans ajouter d'icônes au design.
    impacte: [F-017, F-022, F-037, F-038, F-044, F-052, F-062]
  - id: D-030
    sujet: Commentaire ou message non envoyé
    choix: Un commentaire ou un message qui échoue propose seulement « Réessayer » ; pas d'action « Supprimer ».
    raison: Même comportement pour les deux, sans nouvelle action à spécifier.
    impacte: [F-030, F-041]
  - id: D-031
    sujet: Confirmation de publication
    choix: 'Après « Partager dans le fil », l''Accueil affiche le toast « Post publié. » ; après « Partager en story », Messages affiche le toast « Story publiée. ».'
    raison: Les deux destinations confirment de la même façon.
    impacte: [F-051]
  - id: D-032
    sujet: Échec de chargement du fil
    choix: 'Si les posts suivants ne se chargent pas, le bas du fil affiche « Les posts suivants n''ont pas pu être chargés. » avec « Réessayer ».'
    raison: Les flows du fil en ont besoin ; même motif que les autres erreurs.
    impacte: [F-009]
  - id: D-033
    sujet: Appareil photo depuis la galerie vide
    choix: '« Ouvrir l''appareil photo », dans l''état galerie vide de P-12, devient la feature F-069 « Prendre une photo pour un post ». Le design reste tel quel. Remplacée en partie par D-047 : F-069 devient la variante F-046.a.'
    raison: Le bouton donne une issue à une galerie vide.
    impacte: [F-044, F-069]
  - id: D-034
    sujet: Accès aux photos refusé
    choix: '« Ouvrir les réglages » est un état de F-044 qui ouvre les réglages du téléphone, sans nouvel ID.'
    raison: C'est la réponse au refus d'autorisation du système, pas une action propre à l'appli.
    impacte: [F-044]
  - id: D-035
    sujet: Boutons des états vides
    choix: '« Créer un post » (état vide de P-17) et « Ajouter un ami » (état vide de P-08) sont une seconde entrée vers F-026 et F-034, notée dans leur description ; pas de variante ni de nouvel ID.'
    raison: Même action, même comportement ; seul l'endroit change.
    impacte: [F-026, F-034, F-037, F-062]
  - id: D-036
    sujet: États dessinés pour un seul cas
    choix: 'Le chargement et l''erreur de F-001, dessinés pour Google, valent aussi pour Apple (F-001.a). Le paiement annulé, dessiné sur P-22, vaut aussi pour le post Premium de P-03 (F-015.a). Pas de nouvel artboard.'
    raison: Seul le fournisseur ou l'emplacement change ; le motif est le même (D-027).
    impacte: [F-001, F-015]
  - id: D-037
    sujet: Conventions de workflow_claude 1374eff
    choix: 'Le registre importé s''appelle claude_docs/registry.yaml, nom fixé par la méthode quel que soit le titre de la page. Chaque ID retiré figure dans ids_retires avec la décision qui l''a retiré. Un ID garde son nombre de chiffres : il n''est jamais complété ni renuméroté. Remplacée en partie par D-038 : le registre importé s''appelle claude_docs/registry.md.'
    raison: 'La méthode fixe le nom du registre (L0-05), et G-02 bloque désormais le build quand un ID cité n''est ni défini ni listé dans ids_retires.'
    impacte: []
  - id: D-038
    sujet: Registre dans une Claude Doc
    choix: 'Le registre en vigueur est la Claude Doc « Registre canonique – Fake scrolling » (https://claude.ai/artifact/A5qaJU9xAkPWfJ6JUNfWHV), importée en claude_docs/registry.md. L''ancienne page HTML (https://claude.ai/artifact/W2ibtgK7oF536LDXh5AAAV) est archivée et exclue de l''import.'
    raison: 'La méthode veut le registre dans une Claude Doc, jamais une page (L0-05) : une Claude Doc se modifie sur place, alors que les tableaux d''une page sont à régénérer à la main à chaque changement.'
    impacte: []
  - id: D-039
    sujet: Registre en YAML seulement
    choix: 'La Claude Doc du registre ne garde que ses blocs YAML et ses notes (regroupements effectués, cas ambigus). Les tableaux des rôles, pages, features, entités, décisions et IDs retirés sont supprimés ; pour lire le registre en tableau, interroger la base du registre (registry-db).'
    raison: 'Un tableau qui répète le YAML diverge dès le premier changement ; la méthode (workflow_claude 4a29adc) n''en veut aucun dans la doc du registre.'
    impacte: []
  - id: D-040
    sujet: États de page dessinés à part
    choix: 'Chacun des 33 artboards d''état du design (D-025, D-026) est un état de page, P-xx.a, P-xx.b…, lettré dans l''ordre du canvas, juste après sa page dans pages. Un état liste seulement la feature dont il montre l''état, plus celle que lance un bouton propre à l''état (P-08.a : F-034 ; P-12.a : F-046.a, ex-F-069 (D-047) ; P-17.a : F-026) ; le menu du bas et le reste de l''écran restent sur la page. Les toasts de succès appartiennent à la page qui les affiche (D-031) : P-03.d et P-08.b. Le design n''est pas modifié : l''inventaire des écrans donne l''artboard de chaque état.'
    raison: 'La méthode (synchro du 2026-11-19) donne un ID à chaque écran dessiné à part (L2-01). Lister le menu sur chaque état le répéterait sur 15 états à tenir à jour ; l''inventaire relie déjà chaque écran à son ID.'
    impacte: [P-01, P-02, P-03, P-04, P-05, P-08, P-09, P-12, P-13, P-15, P-17, P-18, P-19, P-21, P-22]
  - id: D-041
    sujet: États encore non dessinés
    choix: 'Les états manquants de 16 features sont dessinés comme pour D-025 et D-026 : chargement et erreur des listes (F-017, F-022, F-036, F-037, F-038, F-043, F-052, F-053, F-062), échec des actions (F-016, F-018, F-019.a, F-028, F-031, F-034, F-042). Leurs 25 artboards sont des états de page (D-040), de P-03.e à P-17.c. Dessinés et rapprochés du registre dans la même passe (prompt 9), ces features ne portent pas design_a_mettre_a_jour.'
    raison: 'Même motif que D-025 : l''étape 1 de la méthode demande les états chargement et erreur de chaque écran, et aucune décision ne disait que ces features n''en ont pas (L1-02).'
    impacte: [F-016, F-017, F-018, F-019, F-022, F-028, F-031, F-034, F-036, F-037, F-038, F-042, F-043, F-052, F-053, F-062]
  - id: D-042
    sujet: Échec d'une action en un tap
    choix: 'Le like (F-016) et l''enregistrement (F-018) changent aussitôt ; si le serveur échoue, ils reviennent en arrière et un message le dit en bas du fil pendant 2 s (en bas du panneau des commentaires pour le like d''un commentaire, D-043). Accepter ou refuser une invitation (F-028), ajouter un ami (F-034) et créer une collection (F-031) montrent l''anneau dans le bouton (D-028), puis l''erreur sur place avec « Réessayer » (D-027). Envoyer un post à un ami (F-019.a) ou une photo (F-042) suit D-027 : « Non envoyé » avec « Réessayer ».'
    raison: 'Un like ou un signet doit rester instantané et se refait d''un tap ; une invitation, une demande d''ami ou une collection crée ou change une donnée, on attend la réponse du serveur.'
    impacte: [F-016, F-018, F-019, F-028, F-031, F-034, F-042]
  - id: D-043
    sujet: États de chargement et d'erreur par analogie
    choix: 'La liste d''amis de P-24 (F-048), la recherche de lieux de P-25 (F-049) et la rangée d''amis de P-07 (F-019.a) suivent D-028 et D-027 : un anneau centré dans la liste pendant le chargement, puis un message sur place avec « Réessayer » si elle échoue. L''échec du like d''un commentaire (F-016.b) suit D-042 : le petit cœur redevient gris et « Le like n’a pas été enregistré. » s''affiche pendant 2 s en bas du panneau des commentaires (P-05), au-dessus du champ « Ajouter un commentaire… ». Pas de nouvel artboard.'
    raison: 'Même motif que les états dessinés pour D-041 ; seul l''emplacement change, comme pour D-036. P-05 n''a pas de fil : le bas du panneau en tient lieu.'
    impacte: [F-016, F-019, F-048, F-049]
  - id: D-044
    sujet: Ce que la maquette simule
    choix: 'Hors démo, l''app fait pour de vrai ce que la maquette simule : P-04 montre les vraies invitations reçues et en attente (E-09) ; un post envoyé à un ami (F-019.a) arrive en message (E-11, champ post partagé) dans sa conversation avec l''expéditeur (E-10, P-09) ; « Copier le lien » (F-019.b) copie le lien du post dans le presse-papiers du téléphone ; « Partager ailleurs » (F-019.c) ouvre la feuille de partage du téléphone.'
    raison: 'Ces « à confirmer » de l''inventaire ne portaient que sur la démo ; le design dit déjà ce que fait l''app (L2-03).'
    impacte: [F-019, F-022, F-028]
  - id: D-045
    sujet: Brouillon abandonné
    choix: 'La croix « Fermer » de P-12 (F-005.a) abandonne le post en cours sans confirmation ni sauvegarde : rien n''est repris à la prochaine ouverture.'
    raison: 'C''est ce que montre le design ; garder un brouillon ajouterait une feature et une donnée stockée.'
    impacte: [F-005]
  - id: D-046
    sujet: Actions sur un résultat de recherche
    choix: 'Un post ouvert depuis la recherche (P-16) a les mêmes actions que dans le fil (P-03) : liker (F-016), commenter (F-017), enregistrer (F-018), partager (F-019). P-16 est à redessiner : F-010, F-016, F-017, F-018 et F-019 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : un post trouvé se traite comme un post du fil (L2-03, « mêmes actions que P-03 ? »).'
    impacte: [F-010, F-016, F-017, F-018, F-019]
  - id: D-047
    sujet: Une seule feature pour prendre une photo
    choix: 'F-069 « Prendre une photo pour un post » devient la variante F-046.a de F-046 « Prendre une photo » et est retiré (ids_retires). Le bouton appareil photo au-dessus de la grille (P-12) et « Ouvrir l''appareil photo » de la galerie vide (P-12.a) prennent la même photo pour le post. Le design reste tel quel.'
    raison: 'Choix du propriétaire : deux boutons, une seule intention et les mêmes données (E-04, E-03), regroupés comme pour D-001 et D-015. La raison de D-033 (« aucune feature existante ne prend de photo ») oubliait F-046 (L3-07).'
    impacte: [F-044, F-046]
  - id: D-048
    sujet: Invitation refusée
    choix: 'Refuser une invitation (F-028.a) supprime la demande : la relation d''amitié (E-09) n''a pas de statut « refusé », et l''expéditeur peut envoyer une nouvelle demande.'
    raison: 'Choix du propriétaire : le design ne montre jamais de statut « refusé », et F-028.a dit déjà que la demande est supprimée (B3-02).'
    impacte: [F-028]
  - id: D-049
    sujet: Un résultat de recherche se comporte comme un post du fil
    choix: 'Un post ouvert depuis la recherche (P-16) se comporte en tout comme un post du fil (P-03) : photo du publieur, légende tronquée au-delà d''environ 80 caractères avec « plus » / « moins » (F-020, F-021), like par double tap (F-016.a), défilement vertical des 18 résultats à partir de celui qu''on a touché (F-009.a), en plus des actions de D-046. F-020.a « Sans photo du publieur, légende jamais tronquée » est retiré (ids_retires). Le design de P-16 correspond au registre : F-010, F-016, F-017 et F-018 ne portent plus design_a_mettre_a_jour.'
    raison: 'Choix du propriétaire : le redessin de P-16 du 2026-11-21 va plus loin que D-046 et suit sa raison, « un post trouvé se traite comme un post du fil » (G-04).'
    impacte: [F-009, F-010, F-016, F-020, F-021]
  - id: D-050
    sujet: Panneaux ouverts depuis un résultat de recherche
    choix: 'Les panneaux Commentaires, Enregistrer dans une collection et Partager ouverts depuis P-16 sont les pages P-05, P-06 et P-07, avec les mêmes features et les mêmes états qu''ouverts depuis P-03. Leur nom perd « Accueil — ».'
    raison: 'Choix du propriétaire : mêmes panneaux, mêmes données, mêmes états ; de nouveaux IDs les dupliqueraient (L2-01).'
    impacte: [F-017, F-018, F-019]
  - id: D-051
    sujet: Plus aucune mention du flou
    choix: 'Le flou n''est expliqué nulle part. Sur P-03 comme sur P-16, les messages du partage sont « Lien copié. » et « Partagé. » ; le titre des posts du Profil (P-17, P-17.a à P-17.c) devient « Tes posts » ; le texte de l''état vide P-17.a devient « Tes posts s’affichent ici, avec leurs jours restants. ». F-019 et F-062 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : la raison de D-018, « L''app n''explique nulle part ailleurs le flou ni le charabia », doit rester vraie (T-04, G-04).'
    impacte: [F-019, F-062]
  - id: D-052
    sujet: 'FL-01 : aucun compte à la connexion'
    choix: 'Quand le backend ne trouve aucun compte pour la connexion (F-001, F-001.a ou F-007), l''appli ouvre P-27 Inscription : F-070 fait choisir le pseudo (16 caractères au plus, comme F-056) et l''identifiant (@), puis ouvre P-03. P-27 relève de R-01 comme P-01 et P-02 (D-024), n''est pas grisé (D-009, D-019) et permet de revenir à P-01 (F-005). F-070 porte design_a_mettre_a_jour: true jusqu''à ce que P-27 soit dessinée.'
    raison: 'Choix du propriétaire : E-01 a besoin d''un pseudo et d''un identifiant, et aucun écran ne les faisait choisir (questions ouvertes de F-001 et F-007).'
    impacte: [F-001, F-005, F-007, F-070, P-27, E-01]
  - id: D-053
    sujet: 'FL-01 : session gardée et déconnexion'
    choix: 'La session reste ouverte sur l''appareil (E-02) : l''appli s''ouvre sur P-03 tant qu''on ne se déconnecte pas. F-071 « Se déconnecter », sur P-21 Mon compte, ferme la session et ramène à P-01 ; la suppression du compte (F-063) y ramène aussi. F-071 porte design_a_mettre_a_jour: true.'
    raison: 'Choix du propriétaire : seule la suppression du compte permettait de sortir.'
    impacte: [F-063, F-071, P-21, E-02]
  - id: D-054
    sujet: 'FL-01 : lien de post ouvert sans connexion'
    choix: 'Après la connexion qu''un lien de post a demandée (D-024), P-03 s''ouvre sur le post partagé, puis le fil continue comme d''habitude (F-009).'
    raison: 'Choix du propriétaire : le lien ne se perd pas à la connexion.'
    impacte: [F-009, F-019]
  - id: D-055
    sujet: 'FL-02 : notification d''un like'
    choix: 'Liker un post (F-016, F-016.a) crée une notification (E-08) pour son auteur ; retirer le like la supprime. Liker un commentaire (F-016.b) ne notifie personne. F-016 écrit E-08.'
    raison: 'Choix du propriétaire : P-04 montre les likes reçus (F-022), mais aucune feature n''écrivait E-08.'
    impacte: [F-016, F-022, E-08]
  - id: D-056
    sujet: 'FL-02 : notification d''un commentaire'
    choix: 'Publier un commentaire (F-030) crée une notification de type « commentaire » (E-08) pour l''auteur du post. P-04 montre aussi les commentaires reçus ; son état vide devient « Les invitations, les likes et les commentaires reçus s’affichent ici. ». F-022 porte design_a_mettre_a_jour: true jusqu''à ce que P-04 soit redessiné.'
    raison: 'Choix du propriétaire : l''auteur d''un post apprend qu''on l''a commenté.'
    impacte: [F-022, F-030, E-05, E-08]
  - id: D-057
    sujet: 'FL-02 : enregistrer un post'
    choix: 'Un post est dans une collection au plus (E-07). Un signet plein rouvre P-06, la collection choisie encadrée : un tap dessus retire le post (« Retiré de … »), un tap sur une autre, ou sur « Nouvelle collection » (F-031), l''y déplace (« Enregistré dans … »).'
    raison: 'Choix du propriétaire, conforme au design de P-06 : une seule collection encadrée, le panneau se ferme au choix.'
    impacte: [F-018, F-031, E-07]
  - id: D-058
    sujet: 'FL-02 : compteur de partages'
    choix: 'Chaque partage compte une fois dans le nombre de partages du post (E-03) : envoi à un ami (F-019.a), copie du lien (F-019.b) et feuille de partage du téléphone (F-019.c).'
    raison: 'Choix du propriétaire : les trois façons de partager se valent.'
    impacte: [F-019, E-03]
  - id: D-059
    sujet: 'FL-03 : options d''une story'
    choix: 'Identifier des personnes (F-048), le lieu (F-049) et l''audience (F-050) valent aussi pour une story : E-12 prend les champs audience, personnes identifiées et lieu. Le design ne change pas.'
    raison: 'Choix du propriétaire : P-13 offre les mêmes lignes quelle que soit la destination (F-068).'
    impacte: [F-048, F-049, F-050, F-051, E-12]
  - id: D-060
    sujet: 'FL-03 : liste d''amis proches'
    choix: 'L''audience « Amis proches » s''appuie sur une liste que l''utilisateur tient : E-09 prend le champ « ami proche (oui/non) ». Un lien « Modifier la liste » sous « Amis proches » dans P-26 ouvre le nouveau panneau P-28 : ses amis, une recherche et des cases rondes à cocher, comme P-24 (nouvelle feature F-072). F-050 et F-072 portent design_a_mettre_a_jour: true jusqu''à ce que P-26 et P-28 soient dessinés.'
    raison: 'Choix du propriétaire : la liste se règle là où elle sert.'
    impacte: [F-050, F-072, P-26, P-28, E-09]
  - id: D-061
    sujet: 'FL-03 : notification d''une identification'
    choix: 'Publier un post ou une story (F-051) où des personnes sont identifiées (F-048) crée pour chacune une notification de type « identification » (E-08). P-04 la montre ; F-022 garde design_a_mettre_a_jour: true jusqu''à ce que P-04 soit redessiné.'
    raison: 'Choix du propriétaire : comme pour un like (D-055) ou un commentaire (D-056), la personne apprend qu''on l''a identifiée.'
    impacte: [F-022, F-048, F-051, E-08]
  - id: D-062
    sujet: 'FL-03 : fermer la création d''un post'
    choix: 'La croix « Fermer » de P-12 (F-005.a) revient à la page d''où la création a été ouverte (P-03, P-08, P-14 à P-17), et non plus toujours à l''Accueil. Le brouillon reste abandonné (D-045). F-005 porte design_a_mettre_a_jour: true jusqu''à ce que le design le fasse.'
    raison: 'Choix du propriétaire : depuis « Ta story » ou le Profil, revenir à l''Accueil fait perdre sa place.'
    impacte: [F-005, F-026]
  - id: D-063
    sujet: 'Inscription : champs demandés'
    choix: 'P-27 demande seulement le pseudo et l''identifiant (@). La photo de profil et la description se règlent plus tard sur P-19 (F-056).'
    raison: 'Choix du propriétaire : le chemin le plus court jusqu''au fil.'
    impacte: [F-070, P-27]
  - id: D-064
    sujet: 'Inscription : états de chargement et d''erreur'
    choix: 'P-27 a deux états dessinés, selon D-027 et D-028 : P-27.a « Création du compte » (anneau dans le bouton, champs grisés) et P-27.b « Création : erreur » (message rouge avec « Réessayer », saisies gardées). Le cas « identifiant déjà pris » attend les règles de l''identifiant (question ouverte de F-070).'
    raison: 'Choix du propriétaire : mêmes états que le reste de l''appli.'
    impacte: [F-070, P-27]
  - id: D-065
    sujet: 'Déconnexion sans confirmation'
    choix: '« Se déconnecter » (F-071) sur P-21 ferme la session dès le premier tap et ouvre P-01, sans fenêtre de confirmation.'
    raison: 'Choix du propriétaire : se reconnecter est facile et rien n''est perdu.'
    impacte: [F-071]
  - id: D-066
    sujet: 'Texte du panneau Notifications vide'
    choix: 'P-04.a dit « Les invitations, les likes, les commentaires et les identifications reçus s’affichent ici. », avec les identifications de D-061.'
    raison: 'Choix du propriétaire : le texte nomme tout ce que le panneau peut montrer.'
    impacte: [F-022]
  - id: D-067
    sujet: 'États de chargement et d''erreur du panneau Amis proches'
    choix: 'La liste d''amis de P-28 (F-072) suit D-043, comme celle de P-24 : un anneau centré dans la liste pendant le chargement, puis un message sur place avec « Réessayer » si elle échoue. Pas de nouvel artboard.'
    raison: 'Choix du propriétaire : P-28 copie P-24 (D-060), seul l''emplacement change, comme pour D-036 (L1-02).'
    impacte: [F-072, P-28]
  - id: D-068
    sujet: 'FL-03 : photos et légende d''une story'
    choix: 'Une story garde les photos choisies (F-044, F-046) et la légende (F-047) : ces features écrivent aussi E-12 (« images », « texte »), comme D-059 pour les autres options. Le design ne change pas.'
    raison: 'Choix du propriétaire : P-12 et P-13 sont les mêmes pour les deux destinations (F-068) (L5-02).'
    impacte: [F-044, F-046, F-047, E-12]
  - id: D-069
    sujet: 'FL-01 : du compte supprimé à la Connexion'
    choix: 'Après « Supprimer définitivement » (F-063), « Compte supprimé » et « Merci d’être passé·e. » restent 2 s, puis P-01 s''ouvre ; la session de l''appareil est fermée (D-053). F-063 porte design_a_mettre_a_jour: true.'
    raison: 'Choix du propriétaire : l''au revoir reste visible et il n''y a plus rien à faire sur la page (T-04).'
    impacte: [F-063, P-21, P-01, E-02]
  - id: D-070
    sujet: 'FL-04 : notification d''une demande d''ami'
    choix: 'Envoyer une demande d''ami (F-034) crée une notification de type « invitation » (E-08) pour le destinataire ; elle compte dans la pastille de la cloche (F-022). Accepter ou refuser l''invitation (F-028, F-028.a) la supprime. Le design ne change pas.'
    raison: 'Choix du propriétaire : E-08 avait un type « invitation » qu''aucune feature n''écrivait, comme avant D-055 et D-061 (question ouverte de F-034).'
    impacte: [F-022, F-028, F-034, E-08]
  - id: D-071
    sujet: 'FL-04 : première conversation entre amis'
    choix: 'Accepter une invitation (F-028) crée une conversation vide (E-10) entre les deux amis : elle apparaît dans P-08 (F-037) chez l''un et l''autre et s''ouvre sur P-09.b « Aucun message ». Le design ne change pas.'
    raison: 'Choix du propriétaire : P-08.a dit « Ajoute un ami pour commencer à discuter. », mais aucune feature n''ouvrait de conversation avec un nouvel ami.'
    impacte: [F-028, F-034, F-037, F-038, E-10]
  - id: D-072
    sujet: 'FL-04 : invitation acceptée'
    choix: 'L''expéditeur n''est pas notifié quand sa demande est acceptée : il voit le nouvel ami dans P-08 (D-071) et « Ami » dans P-11 (F-043). E-08 ne prend pas de nouveau type.'
    raison: 'Choix du propriétaire : la nouvelle conversation suffit, sans redessiner P-04.'
    impacte: [F-028, F-043, E-08]
  - id: D-073
    sujet: 'FL-04 : demandes croisées'
    choix: 'Sur P-11, un compte qui a déjà envoyé une invitation à l''utilisateur (E-09 « en attente ») s''affiche avec « Ajouter » ; le toucher (F-034) accepte cette invitation comme F-028 : le bouton devient « Ami », la conversation est créée (D-071) et la notification supprimée (D-070). Le design ne change pas.'
    raison: 'Choix du propriétaire : les deux veulent être amis ; un quatrième statut demanderait de redessiner P-11.'
    impacte: [F-034, F-043, E-09]
  - id: D-074
    sujet: 'FL-05 : minuteur lié au compte'
    choix: 'Le minuteur de couleur (E-14) appartient au compte (E-01) et est gardé sur le serveur : même gris et même durée sur chaque téléphone. Ni la déconnexion (F-071) ni une réinstallation ne le remettent à zéro ; seul « Réinitialiser » (F-061) le fait.'
    raison: 'Choix du propriétaire : D-019 lie déjà le minuteur au compte (questions ouvertes de F-059, F-060 et F-061).'
    impacte: [F-024, F-059, F-060, F-061, E-14]
  - id: D-075
    sujet: 'FL-05 : temps qui fait griser'
    choix: 'Les cycles n''avancent que pendant que l''appli est ouverte et au premier plan, comme le temps d''utilisation (E-15) ; appli fermée ou en arrière-plan, le minuteur s''arrête. E-14 garde le temps passé dans le cycle en cours au lieu du début du cycle, et F-024 l''écrit. La maquette, qui compte le temps réel, ne change pas.'
    raison: 'Choix du propriétaire : on grise le temps passé à faire défiler, pas le temps loin de l''appli.'
    impacte: [F-024, F-059, E-14]
  - id: D-076
    sujet: 'FL-05 : changer la durée du cycle'
    choix: 'Changer la durée (F-060) garde les cycles déjà écoulés : la nouvelle durée vaut à partir du cycle en cours, et le gris ne saute jamais.'
    raison: 'Choix du propriétaire : la maquette recalculait tout avec la nouvelle durée, ce qui pouvait passer l''appli en noir et blanc d''un coup.'
    impacte: [F-060, E-14]
  - id: D-077
    sujet: 'FL-05 : enregistrement du minuteur'
    choix: 'Un changement de durée (F-060) ou une réinitialisation (F-061) s''applique tout de suite sur le téléphone, puis est renvoyé au serveur sans message jusqu''à ce qu''il soit enregistré. Pas d''état d''erreur, pas de nouvel artboard.'
    raison: 'Choix du propriétaire : le réglage ne regarde que son propriétaire ; un message d''erreur gênerait pour rien.'
    impacte: [F-060, F-061, E-14]
  - id: D-078
    sujet: 'FL-06 : story vue par compte'
    choix: 'Une story est vue ou non pour chaque compte qui la regarde : E-12 remplace « vue / non vue » par « vue par » (les comptes qui l''ont vue). Elle compte comme vue quand le lecteur P-10 se ferme (croix ou fin automatique), quelle que soit l''image atteinte ; une story dont aucune image ne s''est affichée (P-10.b) reste non vue. F-036 écrit « vue par » ; si le serveur ne l''a pas, le cercle passe quand même au gris et c''est renvoyé sans message, comme D-077. Le design ne change pas.'
    raison: 'Choix du propriétaire : c''est ce que montre la maquette, et chaque ami a ses propres cercles (question ouverte de F-036).'
    impacte: [F-036, E-12]
  - id: D-079
    sujet: 'FL-06 : durée d''une story'
    choix: 'Une story dure 24 h après sa publication (F-051) : ensuite elle disparaît de la rangée et des cercles de P-08 et P-09, et ne se rouvre plus. E-12 prend le champ « fin ». Ouverte juste après sa fin, elle montre P-10.b ; son cercle disparaît au chargement suivant. Le design ne change pas.'
    raison: 'Choix du propriétaire : E-12 avait une ancienneté mais aucune fin, et aucune feature ne retirait une story.'
    impacte: [F-036, F-051, E-12]
  - id: D-080
    sujet: 'FL-06 : qui voit une story'
    choix: 'Une story ne se montre qu''aux amis de son auteur (E-09 « ami »). Les audiences « Tout le monde » et « Amis » (F-050) la montrent à tous ses amis ; « Amis proches », seulement aux amis cochés dans sa liste (D-060). P-08 et P-09 ne montrent que les stories qu''on peut voir. F-036 lit E-09.'
    raison: 'Choix du propriétaire : seul Messages montre des stories, et seulement celles des amis (question ouverte de F-036).'
    impacte: [F-036, F-050, E-09, E-12]
  - id: D-081
    sujet: 'FL-06 : plusieurs stories d''un ami'
    choix: 'Un ami a un seul cercle, même avec plusieurs stories en cours : P-10 les enchaîne de la plus ancienne à la plus récente, les barres de progression repartant à chaque story, et se ferme après la dernière image de la dernière. Le cercle reste vert tant qu''une de ses stories n''est pas vue. À la fermeture, chaque story dont une image a été montrée compte comme vue (D-078). Le design ne change pas.'
    raison: 'Choix du propriétaire : la rangée de P-08 montre un rond par ami, pas par story.'
    impacte: [F-036, E-12]
  - id: D-082
    sujet: 'FL-07 : discuter seulement entre amis'
    choix: 'Une conversation (E-10) n''existe qu''entre deux amis (E-09 « ami ») : elle naît quand une invitation est acceptée (D-071), et rien ne permet d''écrire à un autre compte. F-037 à F-042 ne portent que sur ces conversations. Le design ne change pas.'
    raison: 'Choix du propriétaire : P-08.a dit déjà « Ajoute un ami pour commencer à discuter. » (questions ouvertes de F-037 à F-042).'
    impacte: [F-037, F-038, F-039, F-040, F-041, F-042, E-09, E-10]
  - id: D-083
    sujet: 'FL-07 : un message part en charabia'
    choix: 'Le téléphone change le texte d''un message en charabia, émojis gardés, avant de l''envoyer (F-041) : le vrai texte ne quitte jamais le téléphone, et personne, l''expéditeur compris, ne peut le relire. Un message cité (F-040) l''est en charabia. E-11 ne garde que le charabia. Le design ne change pas.'
    raison: 'Choix du propriétaire : le texte tapé n''est visible que moins d''1 s ; le garder ailleurs ne servirait à rien.'
    impacte: [F-040, F-041, E-11]
  - id: D-084
    sujet: 'FL-07 : recevoir un message'
    choix: 'Hors démo, les messages d''un ami arrivent en direct (D-044) : ils s''ajoutent à P-09 si elle est ouverte, et la conversation passe en gras avec le point bleu dans P-08 (F-037). « En train d''écrire » (F-038) montre la vraie saisie de l''ami ; les réponses automatiques de démo disparaissent. Aucune notification (E-08), aucune pastille sur l''icône Messages. Le design ne change pas.'
    raison: 'Choix du propriétaire : ce que simule la maquette, sans nouvel écran ni nouveau type de notification (question ouverte de F-038).'
    impacte: [F-037, F-038, E-08, E-10, E-11]
  - id: D-085
    sujet: 'FL-07 : la conversation suit les messages'
    choix: 'Envoyer un message (F-041) ou une photo (F-042) met à jour la conversation (E-10) : dernier message (« Toi : … » ou « Photo »), heure, et « non lu » chez l''ami. « Lu / non lu » est gardé pour chacun des deux amis : ouvrir la conversation (F-037) la passe en lu, et un message reçu pendant que P-09 est ouverte (F-038) la laisse lue. F-038, F-041 et F-042 écrivent E-10. Le design ne change pas.'
    raison: 'Choix du propriétaire : sans cela, P-08 ne montrerait jamais le dernier message ni le non-lu (L5-02).'
    impacte: [F-037, F-038, F-041, F-042, E-10]
  - id: D-086
    sujet: 'Photos et vidéos en art généré'
    choix: 'Dans toute l''app, une photo ou une vidéo n''est jamais montrée telle quelle : le téléphone en tire une graine (son empreinte), et des algorithmes simples dessinent à partir d''elle une image ou une vidéo générée, propre à chaque photo. Seuls la graine et le choix de l''algorithme quittent le téléphone, jamais la vraie photo. E-04 garde la graine et l''algorithme au lieu de l''image et de sa version floutée. Le flou du design tient lieu de cet art jusqu''au développement : le design ne change pas et aucune feature ne porte design_a_mettre_a_jour. Remplacée en partie par D-119 : seule la graine quitte le téléphone ; le serveur choisit l''algorithme et le téléphone dessine.'
    raison: 'Choix du propriétaire : un art qui naît de la photo remplace le flou, et, comme le charabia (D-083), rien de la vraie photo n''est envoyé.'
    impacte: [F-010, F-011, F-012, F-042, F-044, F-045, F-046, F-051, F-058, E-04, E-11]
  - id: D-087
    sujet: 'FL-08 : ce que trouve une recherche'
    choix: 'Le téléphone change le texte saisi en l''une des 5 palettes (soleil, océan, forêt, lavande, terre), par la somme des codes des caractères modulo 5 ; seule la palette est envoyée, jamais le texte. Les résultats (F-052) sont jusqu''à 18 posts de cette palette qu''on peut voir (D-088), les plus récents d''abord ; P-15.b « Aucun résultat » ne s''affiche que si aucun ne reste. E-13 reste sur le téléphone. Le design ne change pas. Remplacée en partie par D-139 : le texte devient une graine, plus une palette.'
    raison: 'Choix du propriétaire : comme le charabia (D-083), le texte tapé ne quitte pas le téléphone ; la grille par palette est déjà dessinée (question ouverte de F-052).'
    impacte: [F-052, P-15, E-03, E-13]
  - id: D-088
    sujet: 'FL-08 : qui voit un post'
    choix: 'L''audience d''un post (F-050) décide qui peut le voir : « Tout le monde », tout utilisateur connecté (R-02) ; « Amis », les amis de l''auteur (E-09 « ami ») ; « Amis proches », les amis cochés dans sa liste (D-060). L''auteur voit toujours les siens. Les résultats de recherche (F-052) et le post ouvert depuis eux (F-054, P-16) ne montrent que les posts qu''on peut voir. F-052 lit E-09.'
    raison: 'Choix du propriétaire : la recherche est le seul écran qui peut montrer des posts de non-amis, et « Tout le monde » n''aurait sinon aucun sens (questions ouvertes de F-010, F-050, F-052 et F-054).'
    impacte: [F-010, F-050, F-052, F-054, E-03, E-09]
  - id: D-089
    sujet: 'FL-08 : suggestions et tendances'
    choix: 'Suggestions et tendances (F-053, F-053.a) sont des mots de charabia que l''app tire elle-même. À chaque ouverture de P-14, 8 suggestions sont tirées au hasard ; aucun historique des recherches n''est gardé. Les 6 tendances sont classées par le nombre de posts qu''on peut voir dans leur palette d''arrivée (D-087, D-088), et ce nombre est celui affiché. Rien des recherches n''est envoyé ni gardé : E-13 reste sur le téléphone. F-053 lit E-03. Le design ne change pas. Remplacée en partie par D-139 : il n''y a plus de palette.'
    raison: 'Choix du propriétaire : sans texte envoyé (D-087), le serveur ne peut ni garder d''historique ni compter les recherches (question ouverte de F-053).'
    impacte: [F-053, E-03, E-13]
  - id: D-090
    sujet: 'FL-08 : fermer une création ouverte depuis la Recherche'
    choix: 'Ouverte depuis P-14, P-15 ou P-16, la création d''un post se ferme (F-005.a) sur P-14 : la recherche repart de zéro, comme le fait la maquette. D-062 vaut pour les autres pages. Le design ne change pas.'
    raison: 'Choix du propriétaire : la maquette le fait déjà, et une recherche se relance en une saisie.'
    impacte: [F-005, F-026, P-14]
  - id: D-091
    sujet: 'Photo de profil nette environ 1 s'
    choix: 'Après un changement de photo de profil (F-058), la photo choisie se montre telle quelle environ 1 s, sur le téléphone de son propriétaire seulement, puis laisse place à son art généré (D-086), comme le texte tapé avant le charabia (D-083). Seuls la graine et l''algorithme quittent le téléphone. Le design ne change pas. Remplacée en partie par D-119 : seule la graine quitte le téléphone.'
    raison: 'Choix du propriétaire : c''est ce que dessine la maquette, et la vraie photo ne quitte jamais le téléphone (T-04).'
    impacte: [F-058, E-04]

  - id: D-092
    sujet: 'FL-09 : paiement du soutien'
    choix: 'Le soutien (F-015, F-015.a) est un achat unique dans l''App Store ou Google Play, à 1,99 €, une seule fois par compte : le serveur garde le statut dans E-16, rendu sur un autre téléphone ou après une réinstallation.'
    raison: 'Choix du propriétaire : les stores imposent leur paiement pour un achat numérique dans une appli.'
    impacte: [F-015, E-16]

  - id: D-093
    sujet: 'FL-09 : temps d''utilisation lié au compte'
    choix: 'Le temps d''utilisation (E-15) appartient au compte (E-01) et est gardé sur le serveur, comme le minuteur de couleur (D-074) : même temps sur chaque téléphone, gardé après une déconnexion ou une réinstallation. Il ne compte que pendant que l''appli est ouverte et au premier plan, connecté (D-075).'
    raison: 'Choix du propriétaire : l''heure qui ouvre l''offre est celle passée sur le compte, pas sur un téléphone.'
    impacte: [E-15, F-065, F-015, F-073]

  - id: D-094
    sujet: 'FL-09 : après le soutien'
    choix: 'Comme la maquette : sur P-22, l''anneau et l''offre restent, et « Merci pour ton soutien. » remplace le bouton pour de bon. Le post Premium (F-015.a) montre le même merci jusqu''au prochain chargement du fil, puis n''est plus jamais proposé.'
    raison: 'Choix du propriétaire : c''est ce que dessine la maquette ; le design ne change pas.'
    impacte: [F-015, E-16]

  - id: D-095
    sujet: 'FL-09 : soutien payé mais pas enregistré'
    choix: '« Merci pour ton soutien. » s''affiche dès que le store confirme l''achat. Si le serveur ne l''enregistre pas dans E-16, l''appli le renvoie sans message à chaque ouverture jusqu''à ce qu''il le soit, comme D-077. P-22.a et P-03.c ne s''affichent que si le store n''a pas débité.'
    raison: 'Choix du propriétaire : on n''affiche jamais une erreur à quelqu''un qui a payé.'
    impacte: [F-015, E-16]

  - id: D-096
    sujet: 'FL-09 : qui compte le temps d''utilisation'
    choix: 'Nouvelle feature F-073 « Compter le temps d''utilisation », tâche de fond sans élément visible, sur les mêmes pages que F-024 : chaque seconde passée appli ouverte et au premier plan s''ajoute à E-15 (D-093). Elle continue après les 10 cycles de F-024. F-065 ne fait que lire E-15.'
    raison: 'Choix du propriétaire : aucune feature n''écrivait E-15, et F-024 grise et s''arrête après 10 cycles.'
    impacte: [F-073, E-15, F-065]

  - id: D-097
    sujet: Durée de vie d'un post du fil
    choix: 'Un post du fil (E-03) n''expire jamais : il reste dans le fil, la recherche et le profil tant que le compte de son auteur existe (F-063). Aucun flow d''expiration. E-03 perd le champ « jours restants avant expiration ». P-17 n''affiche plus de jours restants, et le texte de l''état vide P-17.a devient « Tes posts s’affichent ici. » (au lieu de celui fixé par D-051). F-062 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond. Les stories gardent leurs 24 h (D-079).'
    raison: Choix du propriétaire.
    impacte: [E-03, F-062, F-051, F-009]

  - id: D-098
    sujet: 'FL-11 : pseudo et description en charabia'
    choix: 'Le téléphone change le pseudo et la description en charabia, émojis gardés, avant de les envoyer (F-056), comme un message (D-083) : le vrai texte ne quitte jamais le téléphone, et personne, le titulaire compris, ne peut le relire. E-01 ne garde que le charabia, et P-19 est prérempli avec ce charabia. Le texte tapé reste visible moins d''1 s sur P-17, sur ce téléphone seulement. L''identifiant (@) reste en clair (F-043, F-057). La maquette, qui préremplit P-19 avec le texte tapé plus tôt dans la même session, ne change pas.'
    raison: 'Choix du propriétaire : le profil suit la règle des messages (D-083) et de la recherche (D-087).'
    impacte: [F-056, F-057, E-01, P-19]

  - id: D-099
    sujet: 'FL-11 : pseudo ou description vides'
    choix: 'Sur P-19, « Enregistrer » avec un pseudo vide garde l''ancien pseudo, sans message ; la description peut être vidée. Le design ne change pas.'
    raison: 'Choix du propriétaire : c''est ce que fait la maquette, et un compte garde toujours un pseudo (question ouverte de F-056).'
    impacte: [F-056, E-01]

  - id: D-100
    sujet: 'FL-11 : enregistrement de la photo de profil'
    choix: 'Une nouvelle photo de profil (F-058) s''applique tout de suite sur le téléphone, puis sa graine et son algorithme (D-086) sont renvoyés au serveur sans message jusqu''à ce qu''ils soient enregistrés, comme D-077. Pas d''état d''erreur réseau : P-18.a ne sert qu''à un fichier inutilisable. Pas de nouvel artboard. Remplacée en partie par D-119 : seule la graine est renvoyée, le serveur choisit l''algorithme.'
    raison: 'Choix du propriétaire : comme le minuteur, la photo se renvoie d''elle-même ; un message gênerait pour rien.'
    impacte: [F-058, E-01, E-04]

  - id: D-101
    sujet: 'FL-11 : ce qu''efface la suppression du compte'
    choix: '« Supprimer définitivement » (F-063) efface tout de suite et pour de bon, sans délai de grâce, tout ce qui vient du compte : E-01 ; ses sessions sur tous les téléphones (E-02), un autre téléphone ouvrant P-01 à son prochain échange avec le serveur ; ses posts (E-03) et leurs médias (E-04) ; ses stories (E-12) ; ses commentaires (E-05) et ses likes (E-06) ; ses collections (E-07) ; les notifications qu''il a reçues ou causées (E-08) ; ses relations d''amitié et invitations (E-09) ; ses conversations et leurs messages (E-10, E-11), qui disparaissent aussi du P-08 de ses amis ; son minuteur (E-14), son temps d''utilisation (E-15) et son soutien (E-16), si bien qu''un nouveau compte de la même personne repart non soutenu. Les compteurs des autres comptes baissent d''autant. Ce qui attendait d''être renvoyé pour ce compte (D-077, D-078, D-095, D-100 ; D-109) est abandonné. L''effacement est tout ou rien : s''il échoue, P-21.a dit que rien n''a été effacé. Précisée par D-128 : les sauvegardes du serveur, gardées 7 jours au plus, et le seul numéro interne du compte, gardé 7 jours (FL-15). Le design ne change pas.'
    raison: 'Choix du propriétaire : la fenêtre de confirmation dit déjà que posts, messages et amis sont effacés, et que c''est définitif (question ouverte de F-063).'
    impacte: [F-063, E-01, E-02, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-14, E-15, E-16]

  - id: D-102
    sujet: 'FL-11 : identifiant d''un compte supprimé'
    choix: 'L''identifiant (@) d''un compte supprimé (F-063) est libéré tout de suite : n''importe qui peut le prendre à l''inscription (F-070). Rien du compte n''est gardé, pas même son @, sauf son seul numéro interne, 7 jours (précisée par D-128). Les autres règles de l''identifiant restent une question ouverte de F-070.'
    raison: 'Choix du propriétaire : ses amitiés étant effacées (D-101), personne ne peut prendre le nouveau titulaire pour l''ancien.'
    impacte: [F-063, F-070, E-01]

  - id: D-103
    sujet: 'FL-11 : préférences d''interface sur le téléphone'
    choix: 'Les préférences d''interface (E-17 : thème de l''icône, carrousels de pause) appartiennent au téléphone, pas au compte : gardées sur le téléphone, jamais envoyées. P-01 montre donc le thème choisi sur ce téléphone avant toute connexion (F-002). Un nouveau téléphone, ou une réinstallation, part du thème Noir avec les carrousels de pause activés ; ni la déconnexion (F-071) ni la suppression du compte (F-063) ne les changent. P-23 fait partie de FL-11. Le design ne change pas.'
    raison: 'Choix du propriétaire : l''icône de l''appli est un réglage du téléphone, et P-01 en a besoin avant la connexion (questions ouvertes de F-002, F-066 et F-067).'
    impacte: [F-002, F-012, F-066, F-067, E-17]

  - id: D-104
    sujet: 'FL-11 : envois en attente à la déconnexion'
    choix: 'À la déconnexion (F-071), ce qui attend encore d''être renvoyé au serveur (minuteur, D-077 ; « vue » d''une story, D-078, D-109 ; soutien, D-095 ; photo de profil, D-100) reste sur le téléphone, rattaché au compte, et part à sa prochaine connexion sur ce téléphone. Rien n''est jamais envoyé pour un autre compte qui se connecte sur le même téléphone. Le design ne change pas.'
    raison: 'Choix du propriétaire : se déconnecter ne fait rien perdre (D-065).'
    impacte: [F-071, F-015, F-058, F-060, F-061, E-02]

  - id: D-105
    sujet: 'Étape 6 : deux téléphones ouverts en même temps'
    choix: 'Le minuteur de couleur (E-14) et le temps d''utilisation (E-15) du compte avancent tant qu''au moins un de ses téléphones a l''appli ouverte et au premier plan ; les secondes où deux téléphones sont ouverts ensemble ne comptent qu''une fois. Les questions ouvertes de F-024 et F-073 sont closes. Le design ne change pas.'
    raison: 'Choix du propriétaire : le gris et l''offre de soutien suivent le vrai temps passé, quel que soit le nombre de téléphones.'
    impacte: [F-024, F-073, E-14, E-15]

  - id: D-106
    sujet: 'Étape 6 : pastille de la cloche'
    choix: 'Une notification (E-08) est vue ou non vue. La pastille de la cloche (F-022) compte les notifications non vues ; ouvrir le panneau P-04 les marque toutes vues et la pastille disparaît. F-022 écrit E-08. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien ne disait ce qui fait disparaître la pastille, et E-08 n''avait pas d''état « vue ».'
    impacte: [F-022, E-08]

  - id: D-107
    sujet: 'Étape 6 : diagrammes d''états et modèles TLA+'
    choix: 'Huit entités ont un diagramme d''états dans la Conception système : SM-E-02 Connexion, SM-E-03 Post, SM-E-08 Notification, SM-E-09 Relation d''amitié, SM-E-10 Conversation, SM-E-12 Story, SM-E-14 Minuteur de couleur, SM-E-16 Soutien. Les autres entités ne font qu''exister puis être effacées. Auront un modèle TLA+ : SM-E-09, SM-E-12, SM-E-14, SM-E-16, et un modèle de synchronisation des envois en attente et des téléphones ouverts ensemble (D-104, D-105). Complété par D-124 : SM-E-04 Média et son modèle.'
    raison: 'Choix du propriétaire : ce sont les entités où deux comptes, deux téléphones, le store ou un renvoi peuvent se croiser.'
    impacte: [E-02, E-03, E-08, E-09, E-10, E-12, E-14, E-16]

  - id: D-108
    sujet: 'Étape 5 : renvoi des envois en attente'
    choix: 'Le renvoi au serveur de ce qui attend d''être enregistré (minuteur, D-077 ; « vue » d''une story, D-078 ; soutien, D-095 ; photo de profil, D-100) est une tâche de fond décrite par un flow à elle, FL-12 : quand elle part, dans quel ordre, et ce qui se passe si le serveur refuse un envoi pour de bon. Les lignes « renvoyé sans message » de FL-05, FL-06, FL-09 et FL-11 y renvoient. Le design ne change pas.'
    raison: 'Choix du propriétaire : le modèle TLA+ de synchronisation (D-107) a besoin de ces règles, éparpillées dans quatre flows.'
    impacte: [F-015, F-036, F-058, F-060, F-061, E-12, E-14, E-16]

  - id: D-109
    sujet: 'Étape 5 : « vue » d''une story en attente'
    choix: 'Une « vue » de story pas encore enregistrée (D-078) suit les mêmes règles que les trois autres envois en attente : gardée à la déconnexion pour le même compte sur ce téléphone (D-104), abandonnée avec le compte (D-101). D-101, D-104 et FL-11 la nomment avec les autres. Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule règle pour tous les envois en attente.'
    impacte: [F-036, F-063, F-071, E-12]

  - id: D-110
    sujet: 'Étape 5 : fin d''une story'
    choix: 'Quand la fin d''une story est atteinte (champ « fin » de E-12, 24 h après la publication, D-079), une tâche de fond du serveur la passe à Finie et l''efface du serveur : ses images et sa liste « vue par ». Le flow FL-13 la décrit. La question ouverte de F-036 sur une story finie est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien dans l''appli ne rouvre une story finie, donc rien n''a besoin de la garder.'
    impacte: [F-036, E-12]

  - id: D-111
    sujet: 'Étape 5 : réglages du minuteur venus de deux téléphones'
    choix: 'Quand deux téléphones du même compte ont changé le minuteur hors connexion (durée, F-060 ; réinitialisation, F-061), le serveur garde le changement fait le plus tard selon l''heure des téléphones, quel que soit l''ordre où ils arrivent. La question ouverte de F-060 est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : c''est le dernier choix de la personne qui compte.'
    impacte: [F-060, F-061, E-14]

  - id: D-112
    sujet: 'FL-12 : quand partent les envois en attente'
    choix: 'Les envois en attente (D-108) partent à chaque ouverture de l''appli ou retour au premier plan, et dès que le réseau revient pendant que l''appli est ouverte, toujours pour le compte connecté (D-104). Cela élargit le « à chaque ouverture » de D-095. Le design ne change pas.'
    raison: 'Choix du propriétaire : le serveur, et donc les autres téléphones du compte, rattrapent plus tôt.'
    impacte: [F-015, F-036, F-058, F-060, F-061]

  - id: D-113
    sujet: 'FL-12 : envoi refusé pour de bon'
    choix: 'Quand le serveur refuse pour de bon un envoi en attente (compte supprimé, story déjà effacée par D-110, données invalides), et non parce qu''il est injoignable, l''envoi est abandonné sans message, et au chargement suivant le téléphone montre ce que le serveur a. Un soutien (D-095) n''est jamais abandonné ainsi : il est renvoyé jusqu''à ce qu''il soit enregistré. Le design ne change pas.'
    raison: 'Choix du propriétaire : le serveur fait foi, sauf pour un achat déjà débité.'
    impacte: [F-036, F-058, F-060, F-061, E-01, E-04, E-12, E-14]

  - id: D-114
    sujet: 'Étape 6 : ce que crée la création du compte'
    choix: 'Créer son compte (F-070) crée aussi, à leurs valeurs de départ, le minuteur de couleur (E-14 : arrêté, aucun cycle écoulé), le temps d''utilisation (E-15 : 0 s) et le soutien (E-16 : non soutenu) du compte. F-070 les ajoute à ses entités. Le design ne change pas.'
    raison: 'Choix du propriétaire : SM-E-14 et SM-E-16 partent déjà de F-070 ; un compte a ses compteurs dès sa création.'
    impacte: [F-070, E-14, E-15, E-16]

  - id: D-115
    sujet: 'Étape 6 : un seul soutien par compte'
    choix: 'Le serveur n''enregistre qu''un soutien par compte (D-092) : E-16 ne passe à Soutenu qu''une fois. Un second achat fait sur un autre téléphone du compte avant que le serveur ait enregistré le premier (D-095) n''y change rien ; ce qu''il devient chez le store est une question ouverte de F-015. La règle « un compte ne paie qu''une fois » du modèle SM-E-16 devient « le serveur n''enregistre qu''un soutien par compte ». Le design ne change pas.'
    raison: 'Choix du propriétaire : l''appli ne peut pas empêcher deux achats faits sur deux téléphones dans cette fenêtre, et le cas est rare.'
    impacte: [F-015, E-16]

  - id: D-116
    sujet: 'Étape 6 : soutien en attente d''un compte supprimé'
    choix: 'Précise D-113 : un soutien en attente (D-095) est abandonné quand son compte est supprimé, sur ce téléphone ou sur un autre (D-101), comme les autres envois en attente. Hors suppression du compte, il est toujours renvoyé jusqu''à ce qu''il soit enregistré. Le design ne change pas.'
    raison: 'Choix du propriétaire : le compte n''existe plus et rien ne peut enregistrer le soutien ; sinon il attendrait pour toujours sur le téléphone.'
    impacte: [F-015, F-063, E-16]

  - id: D-117
    sujet: 'Étape 6 : temps passé sans réseau'
    choix: 'Les secondes passées appli ouverte et au premier plan sans réseau comptent pour le minuteur (E-14, F-024) et le temps d''utilisation (E-15, F-073). Le téléphone note chaque période (début et fin, à l''heure du téléphone) et la renvoie comme un envoi en attente de FL-12 (D-108, D-112), avec les mêmes règles (D-101, D-104, D-109). Le serveur la fusionne avec les périodes des autres téléphones du compte : une seconde où deux téléphones sont ouverts ne compte qu''une fois (D-105). Comme pour D-111, l''heure des téléphones ordonne périodes et réglages : seules les secondes après la dernière réinitialisation (F-061) comptent pour le minuteur. Pendant l''attente, le téléphone grise déjà selon son propre compte. Le design ne change pas.'
    raison: 'Choix du propriétaire : sinon le mode avion arrêterait le gris et le compte vers 1 h.'
    impacte: [F-024, F-061, F-073, E-14, E-15]

  - id: D-118
    sujet: 'Tout texte écrit part en charabia'
    choix: 'Dans toute l''app, le téléphone change en charabia, émojis gardés, tout texte qu''un utilisateur écrit, avant de l''envoyer : légende d''un post ou d''une story (F-047, F-051), commentaire (F-030), message (D-083), pseudo et description (D-098). Le vrai texte ne quitte jamais le téléphone, et personne, l''auteur compris, ne peut le relire : E-03, E-05 et E-12 ne gardent que le charabia. Le charabia est fait de faux mots qu''on peut prononcer, comme le dessine le design (« vralo mizé »). Seuls restent lisibles l''identifiant (@) que chacun choisit (F-043, F-057) et les textes de l''app elle-même. La légende reste lisible dans le brouillon, sur ce téléphone seulement (D-068), et part en charabia à la publication. Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule règle pour tout texte écrit, au lieu de la redire feature par feature (D-083, D-098) ; elle clôt la question ouverte de F-051 sur la légende.'
    impacte: [F-030, F-047, F-051, E-03, E-05, E-12]

  - id: D-119
    sujet: 'Art généré : le serveur choisit, le téléphone dessine'
    choix: 'Précise D-086 : seule la graine quitte le téléphone. Le serveur choisit l''algorithme de chaque photo ou vidéo et le garde avec elle (E-04) : le même média montre le même art à tous et le garde quand d''autres algorithmes s''ajoutent, et le serveur peut lui en donner un autre quand il veut. Il envoie au téléphone la graine et l''algorithme, décrit en données (des briques et leurs réglages : palette, formes, bruit, mouvement…), et le téléphone dessine l''art. Un nouvel algorithme fait de briques existantes ne demande pas de mise à jour de l''app ; une nouvelle brique, si. Le design ne change pas.'
    raison: 'Choix du propriétaire : créer de nouveaux algorithmes côté serveur sans mise à jour de l''app. Un art simple se dessine en quelques millisecondes sur un téléphone, et des graines et des données pèsent bien moins que des images ou des vidéos.'
    impacte: [F-010, F-011, F-012, F-042, F-044, F-045, F-046, F-051, F-058, E-04]

  - id: D-120
    sujet: 'Publier : la graine part tôt, le post se transforme en fondu'
    choix: 'Dès qu''une photo ou une vidéo est choisie ou prise (F-044, F-046), le téléphone envoie sa graine au serveur, qui choisit l''algorithme (D-119), et dessine l''art généré en arrière-plan pendant que l''utilisateur écrit la légende. Sans réseau, la graine part dès qu''il revient, au plus tard avec la publication. Jusqu''à la publication, P-12 et P-13 montrent la vraie photo et la vraie légende, sur ce téléphone seulement. Après « Partager dans le fil » ou « Partager en story » (F-051), P-13.a « Publication… » reste affiché jusqu''à ce que le serveur ait enregistré le post et que l''art soit prêt. Puis P-13.c : la vraie photo et la vraie légende s''effacent en fondu et laissent place à l''art généré et au charabia (D-118), et l''Accueil affiche « Post publié. » ou Messages « Story publiée. » (D-031). En cas d''échec (P-13.b), pas de fondu : la vraie photo et la vraie légende restent. Pareil pour un post et une story. P-13.c est dessiné.'
    raison: 'Choix du propriétaire : l''utilisateur voit son post devenir ce que verront les autres, et l''art est prêt sans attente au moment de publier.'
    impacte: [F-044, F-046, F-051, P-13.c, E-04]

  - id: D-121
    sujet: 'Graines d''une photo qui ne sera pas publiée'
    choix: 'Quand une photo choisie est retirée de la sélection (F-044) ou que le brouillon est abandonné par la croix « Fermer » (F-005.a, D-045), le serveur efface aussitôt les graines déjà envoyées (D-120) et leur algorithme (E-04). Une graine pas encore envoyée ne l''est jamais. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien ne doit survivre d''un post qui n''est pas publié.'
    impacte: [F-044, F-046, F-005, E-04]

  - id: D-122
    sujet: 'FL-12 : graines et effacements de graines en attente'
    choix: 'La graine d''une photo choisie ou prise (D-120) et l''effacement des graines d''une photo retirée ou d''un brouillon abandonné (D-121) sont, sans réseau, des envois en attente de FL-12, avec ses règles : quand ils partent (D-112), du plus ancien au plus récent, abandonnés sans message si le serveur les refuse pour de bon (D-113), rattachés au compte à la déconnexion (D-104) et abandonnés avec lui (D-101). Une graine encore en attente quand son brouillon disparaît (croix « Fermer », appli fermée de force, téléphone éteint) n''est jamais envoyée (D-121) ; à la publication (F-051), celles qui attendent encore partent avec elle (D-120). Élargit la liste de D-108. Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule règle pour tout envoi qui attend le réseau.'
    impacte: [F-005, F-044, F-046, F-051, E-04]

  - id: D-123
    sujet: 'Graines orphelines : effacées après 24 h'
    choix: 'Une tâche de fond du serveur efface, 24 h après son arrivée, toute graine rattachée à rien (ni post, ni story, ni message, ni photo de profil), avec son algorithme (E-04). Elle couvre le brouillon perdu sans « Fermer » (appli fermée de force, téléphone éteint) et l''effacement qui n''arrive jamais (D-121, D-122). Le flow FL-14 la décrit. Une publication faite plus tard renvoie les graines que le serveur n''a plus (F-051). La question ouverte de F-044 est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : la même durée qu''une story (D-079) ; rien ne survit longtemps d''un post qui n''est pas publié (D-121).'
    impacte: [F-044, F-051, E-04]

  - id: D-124
    sujet: 'Étape 6 : diagramme d''états et modèle TLA+ du média'
    choix: 'Complète D-107 : E-04 Média a son diagramme d''états, SM-E-04, dans la Conception système : en attente sur le téléphone (FL-12, D-122), graine d''un brouillon sur le serveur (D-120), rattachée à un post, une story, un message ou une photo de profil, puis effacée (D-121, D-123, D-125, F-063). Il a aussi un modèle TLA+, SM_E_04.tla, où se croisent la publication, le retrait d''une photo, le brouillon perdu, l''effacement en attente et le ménage des 24 h (FL-14). Le design ne change pas.'
    raison: 'Choix du propriétaire : depuis D-120 et D-121, ce que devient une graine dépend de son état, et le téléphone, FL-12 et FL-14 peuvent se croiser.'
    impacte: [E-04, F-005, F-044, F-046, F-051, F-058]


```

```yaml
  - id: D-125
    sujet: 'Graine de l''ancienne photo de profil'
    choix: 'Quand le serveur enregistre une nouvelle photo de profil (F-058, D-100), il efface aussitôt la graine de l''ancienne et son algorithme (E-04) : il ne garde qu''une graine de photo de profil par compte. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien ne reste d''une photo qu''on n''affiche plus, comme pour un brouillon abandonné (D-121).'
    impacte: [F-058, E-04]

  - id: D-126
    sujet: 'Étape 7 : rapidité de l''appli'
    choix: 'Sur un téléphone d''environ 5 ans (téléphones de référence : iPhone 12 sous iOS, Samsung Galaxy A52 sous Android), en 4G : le fil montre son premier post au plus 2 s après le toucher de l''icône ; les posts suivants s''affichent au plus 0,5 s après l''arrivée en bas du fil ; le message d''un ami s''affiche au plus 2 s après son envoi, les deux téléphones en ligne ; le défilement reste à 60 images par seconde, art généré compris. Ce sont NFR-X-10 à NFR-X-13 de la Conception système. Le design ne change pas.'
    raison: 'Choix du propriétaire : une appli qui paraît rapide sur un téléphone ancien, sans le coût d''un objectif instantané.'
    impacte: [F-009, F-010, F-011, F-041, F-042]

  - id: D-127
    sujet: 'Étape 7 : validité du code de connexion'
    choix: 'Le code à 6 chiffres reçu par e-mail (F-003) vaut 10 min ; après 5 essais faux (F-007), il ne marche plus, même juste, et P-02 montre l''état « code expiré » (P-02.b) avec « Renvoyer un code » (F-008). C''est NFR-X-8. La question ouverte de F-007 sur la durée et les essais est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : le temps d''aller lire l''e-mail et de revenir, et assez d''essais pour une faute de frappe, pas assez pour deviner un code.'
    impacte: [F-003, F-007, F-008, E-02]

  - id: D-128
    sujet: 'Étape 7 : sauvegardes et compte supprimé'
    choix: 'Précise D-101 : les sauvegardes du serveur sont gardées 7 jours au plus, si bien qu''un compte supprimé (F-063) a disparu partout 7 jours après. Pour qu''une sauvegarde restaurée ne le fasse pas revenir, le serveur garde 7 jours le seul numéro interne du compte supprimé, sans rien d''autre (ni @, ni adresse, ni contenu, D-102), et l''efface à nouveau de toute sauvegarde restaurée. C''est NFR-X-4. Le flow FL-15 la décrit. Le design ne change pas.'
    raison: 'Choix du propriétaire : un filet de sécurité en cas de panne du serveur, sans qu''un compte supprimé survive plus d''une semaine.'
    impacte: [F-063, E-01]

  - id: D-129
    sujet: 'Étape 7 : services extérieurs'
    choix: 'L''appli ne parle qu''à son serveur, sauf pour ce qu''un flow exige (connexion Google ou Apple, F-001 ; paiement du store, D-092 ; envoi du code par e-mail, F-003) et pour les rapports de plantage. Un rapport de plantage ne porte que des données techniques (modèle et système du téléphone, version de l''appli, endroit du plantage), jamais un contenu, un texte tapé, une graine, un identifiant de compte ou une adresse e-mail. Aucune mesure d''audience, aucun traceur publicitaire. C''est NFR-X-5. Le design ne change pas.'
    raison: 'Choix du propriétaire : trouver les plantages sans suivre les gens, dans l''esprit du charabia et de l''art généré (D-083, D-086).'
    impacte: [F-001, F-003, F-015]

  - id: D-130
    sujet: 'Étape 7 : accessibilité'
    choix: 'Sur iOS et Android : le lecteur d''écran (VoiceOver, TalkBack) nomme chaque bouton, champ et lien ; chaque zone à toucher fait au moins 44 × 44 pt (iOS) ou 48 × 48 dp (Android) ; les textes de l''appli elle-même suivent la taille de texte du téléphone jusqu''à 200 % et gardent un contraste d''au moins 4,5:1 (3:1 en grand texte) à chaque niveau de gris ; si le téléphone demande moins d''animations, le fondu de la publication (D-120) devient un changement net et l''art généré des vidéos reste immobile, comme Inspire / Expire (F-014). Le gris (F-024), le charabia (D-118) et l''art généré (D-086) restent tels quels. Ce sont NFR-X-14 à NFR-X-17. Le design ne change pas.'
    raison: 'Choix du propriétaire : l''appli reste utilisable par qui voit mal ou touche mal, sans toucher à ce qui fait son propos.'
    impacte: [F-014, F-024, F-051]

  - id: D-131
    sujet: 'Étape 6 : renvoi du code de connexion'
    choix: 'Un nouveau code (F-008) remplace le précédent : seul le dernier code envoyé marche, avec 10 min et 5 essais neufs (D-127, NFR-X-8). Dans l''appli réelle, le serveur vérifie vraiment le code (F-007) et « Renvoyer un code » envoie vraiment un nouvel e-mail (F-008). Cela clôt la question ouverte de F-007 sur la vérification réelle du code et celle de F-008 sur le nouvel envoi. Le design ne change pas.'
    raison: 'Choix du propriétaire : un seul code valide à la fois est plus simple à comprendre et plus sûr ; la maquette acceptait tout code, l''appli réelle non.'
    impacte: [F-007, F-008, E-02]

  - id: D-132
    sujet: 'Étape 8 : appli mobile'
    choix: 'Une seule appli pour iOS et Android, en React Native avec Expo, écrite en TypeScript. L''art généré (D-086, D-119) est dessiné par Skia (react-native-skia), le même moteur sur les deux téléphones : le même média y montre le même art, à 60 images par seconde (NFR-X-13). Les noms accessibles (NFR-X-14) passent par les propriétés d''accessibilité de React Native, lues par VoiceOver et TalkBack. Le design ne change pas.'
    raison: 'Choix du propriétaire : chaque feature est faite une fois pour les deux téléphones, l''art est identique partout, et la langue est celle du serveur (D-133), si bien que ce qu''ils s''envoient est décrit une seule fois.'
    impacte: [E-04, F-010, F-011, F-042]

  - id: D-133
    sujet: 'Étape 8 : serveur'
    choix: 'Le serveur est écrit en TypeScript sur Node.js, avec Fastify. Il reçoit les requêtes de l''appli en HTTPS (NFR-X-6) et pousse en direct les messages et « en train d''écrire » (D-084) par une connexion WebSocket ouverte tant que l''appli est au premier plan. Les types des échanges et la description des algorithmes d''art en données (D-119) sont écrits une fois, dans un paquet partagé par l''appli (D-132) et le serveur. Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule langue de bout en bout, et Node tient sans peine les premières dizaines de milliers de comptes.'
    impacte: [E-04, E-11, F-038, F-041]

  - id: D-134
    sujet: 'Étape 8 : stockage du serveur'
    choix: 'Le serveur garde tout dans une seule base PostgreSQL, hébergée et gérée par l''hébergeur : comptes, connexions, posts, médias (graines et algorithmes), commentaires, likes, collections, notifications, amitiés, conversations, messages, stories, minuteurs, temps d''utilisation, soutiens, et la liste des comptes supprimés de D-128. Les sauvegardes sont gardées 7 jours au plus (D-128, NFR-X-4). Un message est poussé à l''autre téléphone par LISTEN/NOTIFY de PostgreSQL, sans autre stockage ni file. Le design ne change pas.'
    raison: 'Choix du propriétaire : amitiés, audiences et compteurs restent toujours d''accord entre eux (NFR-X-7), et la suppression d''un compte efface tout en une seule transaction (D-101).'
    impacte: [E-01, E-02, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-14, E-15, E-16, F-063]

  - id: D-135
    sujet: 'Étape 8 : stockage du téléphone'
    choix: 'Le téléphone garde dans une base SQLite (expo-sqlite) les envois en attente de FL-12, dans l''ordre, l''état de la recherche (E-13, sans historique, D-089) et les préférences d''interface (E-17). La session est dans le stockage sécurisé (Trousseau sur iOS, Keystore sur Android) par expo-secure-store (NFR-X-9). Le brouillon d''un post ou d''une story reste en mémoire et se perd si l''appli est fermée de force (D-121). Le design ne change pas.'
    raison: 'Choix du propriétaire : les envois en attente survivent à une fermeture forcée ou une batterie vide et partent toujours du plus ancien au plus récent (D-108).'
    impacte: [E-02, E-13, E-17]

  - id: D-136
    sujet: 'Étape 8 : ce que fait le serveur, ce que fait le téléphone'
    choix: 'Le serveur est seul à décider de ce que plusieurs comptes ou plusieurs téléphones partagent : comptes et sessions (E-01, E-02), vérification du code (D-131), droits à chaque requête (NFR-X-7), posts du fil et résultats de recherche selon l''audience (D-088), compteurs (E-01, E-03, E-05), notifications (E-08), amitiés et conversations (E-09, E-10), algorithme d''art de chaque média (D-119), fusion du minuteur et du temps d''utilisation entre téléphones (D-105, D-111), vérification de l''achat auprès du store (D-092), tâches de fond FL-13, FL-14 et FL-15. Le téléphone fait ce qui ne doit pas le quitter ou doit marcher sans réseau : charabia (D-118), graine d''une photo (D-086) et d''une recherche (D-139), dessin de l''art (D-119), brouillon (D-068), recherche et préférences d''interface (E-13, E-17, D-103), gris affiché et secondes comptées (D-117), envois en attente (FL-12). Il place aussi lui-même dans le fil les carrousels de pause (F-012.a) et les posts Inspire / Expire (F-014), qui ne portent aucune donnée de compte : le serveur ne connaît pas l''interrupteur de P-23 (NFR-X-3). Le serveur dit seulement, à chaque chargement du fil, si le post Premium (F-015.a) est à proposer (D-094), et le téléphone le place 1 post sur 20. Là où le design le dessine (like, enregistrement, FL-02), le téléphone montre le changement avant la réponse du serveur et revient en arrière s''il refuse. Le détail est dans la Conception système, section « Serveur, téléphone et API ». Le design ne change pas.'
    raison: 'Découle des décisions déjà prises : rien d''écrit ni de photographié ne quitte le téléphone (NFR-X-1 à NFR-X-3), et le serveur tient ce qui doit rester d''accord entre comptes (D-134, NFR-X-7).'
    impacte: [F-009, F-012, F-014, F-015]

  - id: D-137
    sujet: 'Étape 8 : découpage de l''API'
    choix: 'L''appli parle au serveur par une seule API en HTTPS et JSON (D-133, NFR-X-6), rangée en 10 groupes, un par domaine : connexion (FL-01), fil et posts (FL-02, FL-03), médias (FL-03, FL-14), amis et notifications (FL-04), minuteur et temps d''utilisation (FL-05, FL-09), stories (FL-06, FL-13), messages (FL-07), recherche (FL-08), soutien (FL-09), profil et compte (FL-11, FL-15). Chaque point d''entrée appartient à une seule feature ; ses types sont dans le paquet partagé (D-133). La connexion WebSocket ne sert qu''au direct : message reçu et « en train d''écrire » (D-084) ; envoyer un message passe par l''API. Règles communes : la session est un jeton opaque gardé par le serveur et envoyé à chaque requête (NFR-X-9) ; chaque écriture porte un numéro fait par le téléphone, si bien qu''un « Réessayer » ou un renvoi de FL-12 n''est jamais enregistré deux fois (D-115) ; les listes arrivent par pages (8 posts pour le fil, F-009) ; une erreur dit si l''envoi peut repartir ou s''il est refusé pour de bon (D-113) ; chaque réponse porte l''heure du serveur (D-140) ; chaque requête porte la version de l''API, et le serveur garde une version tant qu''une appli acceptée s''en sert (D-141). Le tableau des groupes est dans la Conception système, section « Serveur, téléphone et API ». Le design ne change pas.'
    raison: 'Un groupe par domaine suit les flows et les dossiers de features du serveur ; les règles communes tiennent les promesses déjà faites (pas de double enregistrement, refus pour de bon, vieilles versions qui marchent encore).'
    impacte: [F-009, F-038, F-041]

  - id: D-138
    sujet: 'Agir sur un post suit son audience'
    choix: 'On ne peut liker (F-016), commenter (F-017, F-030), enregistrer (F-018) ou partager (F-019) qu''un post qu''on a le droit de voir (D-088) ; le serveur le vérifie à chaque action (NFR-X-7). Si ce droit a été perdu pendant que le post était à l''écran (l''auteur vient de retirer la personne de ses amis proches), l''action est refusée : l''appli montre l''état d''échec déjà dessiné (P-03.e, P-03.f, P-05.c, P-05.d, P-07.a) et le post disparaît au chargement suivant. Les questions ouvertes d''accès de F-016, F-017, F-018, F-020, F-030 et F-050 sont closes ; reste, dans F-019, le partage d''un post « Amis proches ». Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule règle pour voir et pour agir.'
    impacte: [F-016, F-017, F-018, F-019, F-020, F-030, F-050]

  - id: D-139
    sujet: 'Recherche par graine'
    choix: 'Remplace en partie D-087 et D-089 : le téléphone change le texte saisi en une graine, et seule la graine est envoyée, jamais le texte. Les résultats (F-052) sont jusqu''à 18 posts qu''on peut voir (D-088), les plus proches de cette graine d''abord, comparée à la graine des médias de chaque post (E-04). Les 5 palettes disparaissent de la recherche : E-03 perd le champ « palette », E-13 garde la graine obtenue au lieu de la palette, et la question ouverte de F-051 sur la palette d''un post est close. La règle exacte (comment un texte devient une graine, ce que « proche » veut dire, si un post trop loin est écarté) reste ouverte dans F-052 ; ce que comptent et montrent les tendances reste ouvert dans F-053. Les tuiles de P-15 et le post de P-16 montrent l''art généré de chaque post (D-086), dont les formes du design tiennent lieu : le design ne change pas.'
    raison: 'Choix du propriétaire : la recherche suit une graine, comme l''art généré, plutôt que 5 couleurs fixes ; l''algorithme reste à inventer.'
    impacte: [F-051, F-052, F-053, E-03, E-04, E-13]

  - id: D-140
    sujet: 'Heure des téléphones corrigée par celle du serveur'
    choix: 'Complète D-111 : chaque réponse du serveur porte son heure (D-137) ; le téléphone en tire son écart et l''applique, sans rien montrer, à l''heure de chaque envoi en attente (FL-12) et de chaque seconde comptée sans réseau (D-117). Un téléphone dont l''horloge est fausse ne fait donc plus gagner un réglage plus ancien. Sans réseau, il garde le dernier écart connu. La question ouverte de F-060 est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : le dernier réglage de la personne gagne vraiment (D-111), même si l''horloge d''un téléphone est fausse.'
    impacte: [F-024, F-060, F-061, F-073, E-14, E-15]

  - id: D-141
    sujet: 'Étape 8 : appli trop vieille'
    choix: 'Quand la version de l''appli est trop vieille pour le serveur (D-137), l''appli ouvre la nouvelle page P-29 « Mise à jour requise » à la place de toute autre : un message, et un bouton qui ouvre l''appli dans l''App Store ou Google Play (nouvelle feature F-074 « Mettre à jour l''appli »). Rien d''autre n''est utilisable ; la session et les envois en attente (FL-12) sont gardés et repartent après la mise à jour. P-29 n''est jamais grisée, comme P-01 (D-009). F-074 porte design_a_mettre_a_jour: true jusqu''à ce que P-29 soit dessinée.'
    raison: 'Choix du propriétaire : dire clairement quoi faire, plutôt que laisser l''appli échouer partout.'
    impacte: [F-074, P-29]

  - id: D-142
    sujet: 'Textes de P-29 « Mise à jour requise »'
    choix: 'P-29 montre le logo de l’appli, le titre « Mise à jour requise », le message « Cette version de l’appli est trop ancienne. Mets-la à jour pour continuer : ton compte et tes envois en attente sont gardés. » et un bouton vert « Mettre à jour », le même texte sur iPhone et Android, jamais désactivé (F-074, D-141). P-29 est dessinée (artboard MiseAJour.dc.html) : F-074 ne porte plus design_a_mettre_a_jour.'
    raison: 'Choix du propriétaire : dire quoi faire et que rien n’est perdu ; un seul texte de bouton pour les deux stores.'
    impacte: [F-002, F-074, P-29]

  - id: D-143
    sujet: 'Étape 8 : vérification à l''exécution'
    choix: 'La commande app de la vérification à l''exécution (méthode, verification.md) s''appuie sur Maestro. Il pilote de l''extérieur l''appli telle qu''Expo la construit (D-132), sans rien y ajouter : il trouve chaque bouton, champ et lien par son nom accessible (NFR-X-14), lit ce que montre l''écran et prend les captures des preuves. L''audit de NFR-X-14 (0 élément sans nom) lit la même vue de l''écran. Les preuves tournent sur un simulateur iPhone et un émulateur Android, à chaque changement ; le test à deux téléphones de NFR-X-12 en lance deux à la fois. Les vrais téléphones ne sont vérifiés qu''à la main, avant une version. Le design ne change pas.'
    raison: 'Choix du propriétaire : Maestro marche avec une appli Expo sans changer sa construction et trouve les éléments comme un lecteur d''écran ; simulateur et émulateur ne coûtent rien et tournent à chaque changement.'
    impacte: []

  - id: D-144
    sujet: 'Étape 8 : modèle de données'
    choix: 'Le modèle de données est dans la Conception système, section « Modèle de données » : 33 tables, TB-01 à TB-33, dans la base PostgreSQL du serveur (N-01, D-134), la base SQLite du téléphone (N-02, D-135) et son stockage sécurisé (N-03). Règles : l''id de ce que crée un geste (post, média, commentaire, partage, message, story, notification…) est un uuid fait par le téléphone, si bien qu''un « Réessayer » ou un renvoi de FL-12 retombe sur la même ligne : c''est le numéro d''écriture de D-137 ; tout ce qui vient d''un compte pointe vers lui et s''efface avec lui, en une seule transaction (D-101) ; les compteurs (posts, amis, likes, commentaires, enregistrements, partages) sont comptés à la demande, jamais stockés ; un état se lit dans les lignes (l''absence d''amitié, une graine sans rattachement) plutôt que dans une colonne à part, sauf le statut d''une amitié, « vue » d''une notification et « lu » d''une conversation ; les types pause, inspire-expire et premium d''un post ne sont jamais stockés (D-136), et photo, vidéo ou carrousel se déduit de ses médias. Le design ne change pas.'
    raison: 'Chaque fait n''est gardé qu''à un endroit : rien à remettre d''accord, aucun compteur faux, et la suppression d''un compte n''oublie rien (NFR-X-4).'
    impacte: [E-01, E-02, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-15, E-16, E-17]

  - id: D-145
    sujet: 'Identifiant unique'
    choix: 'L''identifiant (@) d''un compte ne s''écrit qu''en minuscules, comme le dessine P-27 (« Minuscules, sans espace »), et il est unique : deux comptes ne peuvent pas avoir le même. Restent ouverts dans F-070 : longueur, caractères permis et message s''il est déjà pris. Le design ne change pas.'
    raison: 'Choix du propriétaire : personne ne peut passer pour un autre en changeant une majuscule.'
    impacte: [F-043, F-070, E-01]

  - id: D-146
    sujet: 'Amis proches : la liste du moment'
    choix: 'L''audience « Amis proches » (F-050) suit toujours la liste du moment (F-072), posts et stories déjà publiés compris : un ami retiré de la liste ne les voit plus, un ami ajouté les voit. C''est déjà ce que fait D-138 pour un post à l''écran. La question ouverte de F-072 sur les posts déjà publiés est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : une seule règle pour voir et pour agir (D-138), sans rien garder par post.'
    impacte: [F-050, F-072, E-03, E-09, E-12]

  - id: D-147
    sujet: 'Périodes au premier plan gardées 7 jours'
    choix: 'Précise D-105 et D-117 : pour qu''une seconde ne compte qu''une fois quand deux téléphones sont ouverts ensemble (D-105, D-117), le serveur garde les périodes où l''appli du compte était au premier plan, 7 jours au plus après leur fin ; la tâche FL-17 efface les plus vieilles. Une période arrivée plus de 7 jours après sa fin (téléphone longtemps sans réseau) compte en entier, même si un autre téléphone était ouvert en même temps. Le design ne change pas.'
    raison: 'Choix du propriétaire : le serveur ne garde pas l''historique de l''usage de l''appli, comme pour les sauvegardes (D-128) ; un téléphone sans réseau plus d''une semaine est rare.'
    impacte: [F-024, F-073, E-14, E-15]

  - id: D-148
    sujet: 'Notification d''un post ou d''une story effacé'
    choix: 'Quand un post ou une story est effacé, ses notifications (like, commentaire, identification, D-061) le sont aussi : une story finie (FL-13, D-110), un post ou une story effacé avec le compte de son auteur (D-101). P-04 ne montre jamais une notification qui mène à un contenu qui n''existe plus. Le design ne change pas.'
    raison: 'Choix du propriétaire : une notification mène toujours à quelque chose.'
    impacte: [F-022, E-08, E-12]

  - id: D-149
    sujet: 'Adresse e-mail oubliée après 1 h'
    choix: 'Le serveur oublie une adresse e-mail, ou un compte Google ou Apple, qui n''a pas mené à un compte, au plus 1 h après : le code envoyé (F-003, F-008) et l''inscription commencée (P-27, F-070) sont effacés par la tâche FL-16 1 h après l''envoi du code ou le début de l''inscription. Le code, lui, ne marche que 10 min (D-127). Ce que voit quelqu''un qui finit son inscription plus d''1 h après reste ouvert dans F-070. Le design ne change pas.'
    raison: 'Choix du propriétaire : le serveur ne garde pas l''adresse de quelqu''un qui n''a pas de compte.'
    impacte: [F-003, F-008, F-070, E-02]

  - id: D-150
    sujet: 'Dernier minuteur connu sur le téléphone'
    choix: 'Complète D-135 : le téléphone garde aussi dans SQLite le dernier état du minuteur (E-14) reçu du serveur pour le compte connecté, et le dernier écart d''heure avec le serveur (D-140). Rouverte sans réseau, l''appli montre donc le même gris et continue de compter (D-117) ; le serveur reprend la main au retour du réseau. L''état du minuteur est effacé à la déconnexion (F-071) et à la suppression du compte (F-063). Le design ne change pas.'
    raison: 'Choix du propriétaire : le gris ne disparaît pas parce que l''appli a été fermée sans réseau.'
    impacte: [F-024, F-059, E-14]

  - id: D-151
    sujet: 'Étape 8 : flux de données'
    choix: 'Le graphe des flux de données est dans la Conception système, section « Flux de données » : 14 nœuds (N-01 à N-14) et 84 flux (DF-01 à DF-84). Une appli par téléphone (iOS, Android), même si leur code est commun (D-132), parce que chacune parle à son store. Les deux rôles ne parlent qu''à l''appli. Un flux est sensible dès qu''il porte une donnée liée à un compte : compte, connexion, post, commentaire, like, collection, notification, amitié, conversation, message, story, temps passé dans l''appli ou soutien (E-01 à E-03, E-05 à E-12, E-14 à E-16) ; un lieu, une personne identifiée, un like ou une vue de story lient un compte à un endroit ou à un autre compte, même quand les textes sont en charabia (D-118). Seuls ne le sont pas les flux qui ne portent que des graines et leurs algorithmes (E-04, E-13). Le service de rapports de plantage est un nœud (N-14) : il ne reçoit aucune donnée d''entité (NFR-X-5), si bien qu''aucun flux DF ne le cite, mais le graphe montre ce chemin pour le threat model. Le design ne change pas.'
    raison: 'Suit la méthode (prompt 12). Choix du propriétaire pour les flux sensibles et le service de rapports de plantage : le threat model examine tout ce qui lie un compte à un lieu ou à un autre compte, et vérifie NFR-X-5.'
    impacte: []

  - id: D-152
    sujet: 'P-29 : le store ne s''ouvre pas'
    choix: 'Si « Mettre à jour » (F-074) n''ouvre pas l''App Store ou Google Play (pas de réseau, store absent), P-29 reste telle quelle et le bouton reste actif : le store montre ses propres erreurs. P-29 n''a pas d''état d''erreur. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien de plus à dessiner, le store dit lui-même ce qui ne va pas.'
    impacte: [F-074, P-29]

  - id: D-153
    sujet: 'Post partagé qui n''existe plus'
    choix: 'Un post envoyé à un ami (F-019.a) dont l''auteur a supprimé son compte (D-101), ou que l''ami n''a plus le droit de voir (D-088, D-138), reste un message de la conversation (E-11) : à la place du post, une case grise « Ce post n’est plus disponible. ». La question ouverte de F-019 sur ce cas est close. P-09 est à redessiner : F-019 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : la conversation garde sa suite, sans rien montrer du post.'
    impacte: [F-019, F-038, P-09, E-11]

  - id: D-154
    sujet: 'Inscription finie après 1 h'
    choix: 'Quand quelqu''un touche « Créer mon compte » (F-070) plus d''1 h après le début de son inscription, que le serveur a donc oubliée (FL-16, D-149), P-27 montre « Ton inscription a expiré. Reconnecte-toi pour la finir. », puis P-01 s''ouvre. La question ouverte de F-070 sur ce cas est close. Cet état est à dessiner sur P-27 : F-070 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : dire pourquoi, puis repartir de la connexion.'
    impacte: [F-070, P-27, P-01, FL-16]

  - id: D-155
    sujet: 'Grille des posts du profil'
    choix: 'La grille « Tes posts » de P-17 (F-062) montre tous les posts du compte, du plus récent au plus ancien ; les suivants se chargent par lots quand on descend. La question ouverte de F-062 sur le nombre de posts est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : les posts n''expirent plus (D-097), on doit pouvoir tous les revoir.'
    impacte: [F-062, P-17]

  - id: D-156
    sujet: 'Historique d''une conversation'
    choix: 'Une conversation (F-038, P-09) remonte jusqu''à son premier message ; les plus anciens se chargent par lots quand on remonte. Rien ne s''efface avec le temps, seulement avec le compte (D-101). La question ouverte de F-038 est close. Le design ne change pas.'
    raison: 'Choix du propriétaire : on garde toute la conversation.'
    impacte: [F-038, P-09]

  - id: D-157
    sujet: 'Lieu tapé librement'
    choix: 'Le lieu d''un post ou d''une story (F-049, D-059) est tapé librement, 60 caractères au plus, sans liste de lieux ni service de cartes. Il part lisible, comme l''identifiant (@) : c''est le seul texte écrit qui ne passe pas en charabia (une exception à la règle de D-118 et de NFR-X-1). Le panneau P-25 perd sa liste et « Aucun lieu trouvé. » ; il garde « OK », un champ « Lieu » et « Retirer le lieu ». La colonne lieu de TB-06 et de TB-19 est un varchar(60). La question ouverte de F-049 sur la recherche de lieux est close. P-25 est à redessiner : F-049 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : aucun service tiers ne voit ce qu''on cherche, et un lieu doit dire quelque chose de vrai.'
    impacte: [F-049, P-25, D-118, TB-06, TB-19]

  - id: D-158
    sujet: 'Suggestions et tendances'
    choix: 'Les 8 suggestions et les 6 tendances de P-14 (F-053, F-053.a) sont composées par le serveur à l''ouverture de la page, à partir des posts récents, comme le fil (D-136) : rien n''est gardé pour elles. La règle (quels mots, ce que compte le nombre de posts, les 3 bandes de couleur) reste ouverte dans F-053. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien de plus à stocker ni à tenir à jour à la main.'
    impacte: [F-053, P-14]

  - id: D-159
    sujet: 'Compteur de likes du profil'
    choix: 'Le nombre de likes de P-17 (F-057) compte les likes reçus sur les posts du compte (E-06), pas sur ses commentaires ; posts et amis comptent ses posts publiés et ses amitiés (E-03, E-09), à la demande (D-144). La question ouverte de F-057 est close. Le design ne change pas.'
    raison: 'Choix du propriétaire.'
    impacte: [F-057, P-17]

  - id: D-160
    sujet: 'Couleur d''une collection'
    choix: 'Chaque collection (E-07) reçoit sa couleur à sa création, choisie par l''appli, et la garde, même quand d''autres collections sont supprimées : E-07 prend le champ « couleur », TB-11 la colonne couleur. Le design ne change pas.'
    raison: 'Choix du propriétaire : une collection se reconnaît à sa couleur, qui ne doit pas changer.'
    impacte: [F-018, F-031, E-07, TB-11]

  - id: D-161
    sujet: 'Collection « Favoris » à l''inscription'
    choix: 'Un nouveau compte a une seule collection, « Favoris », créée par F-070 avec le compte ; les trois collections de la maquette (Pour plus tard, Formes calmes, Couleurs à garder) n''existent pas au départ. P-06 est à redessiner avec « Favoris » : F-018 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire.'
    impacte: [F-018, F-070, P-06, E-07]

  - id: D-162
    sujet: 'Post reçu dans une conversation'
    choix: 'Un post envoyé à un ami (F-019.a) s''affiche dans la conversation (P-09) en carte : la photo ronde, le pseudo et le @ de son auteur, puis la photo floue du post. La question ouverte de F-019 sur son aspect est close. Le design le montre sur P-09, avec la case grise de D-153.'
    raison: 'Choix du propriétaire : la case grise « Ce post n’est plus disponible. » remplace quelque chose qu''on voit.'
    impacte: [F-019, F-038, P-09, E-11]

  - id: D-163
    sujet: 'Ouvrir un post reçu'
    choix: 'Un tap sur la carte d''un post reçu (D-162) l''ouvre seul en plein écran sur une nouvelle page, P-30 « Messages — post ouvert » (F-075) : comme P-16, sans glisser vers d''autres posts. Like, commentaires (P-05), enregistrement (P-06) et partage (P-07) y marchent comme sur P-16 ; la flèche ramène à P-09. Le double tap y like aussi (F-016.a, D-350). Le design le montre dans l''artboard Messages.'
    raison: 'Choix du propriétaire.'
    impacte: [F-075, F-005, F-016, F-017, F-018, F-019, F-020, F-024, F-073, P-09, P-30, FL-07]

  - id: D-164
    sujet: 'Inscription expirée : retour à la connexion'
    choix: 'Sur P-27.c, sous « Ton inscription a expiré. Reconnecte-toi pour la finir. » (D-154), un bouton vert « Me reconnecter » ouvre P-01 ; rien ne s''ouvre sans ce tap. Le design le montre sur l''état P-27.c.'
    raison: 'Choix du propriétaire : le temps de lire pourquoi.'
    impacte: [F-070, P-27, P-01]

  - id: D-165
    sujet: 'Poster une vidéo'
    choix: 'On peut choisir une vidéo dans la galerie du téléphone (F-044), comme une photo, pour un post ou une story (D-068) ; sa graine part au serveur avec sa durée (TB-07.duree_video_ms), et le fil la joue en art généré (F-011, D-086). Le bouton appareil photo (F-046) ne prend que des photos. Sans ce choix, aucune vidéo ne pouvait être publiée. Ce que l''art généré fait d''une vidéo reste ouvert dans F-042. La galerie de P-12 est à redessiner avec des vidéos et leur durée : F-044 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : le fil joue des vidéos (F-011), il faut pouvoir en publier.'
    impacte: [F-044, F-046, F-011, P-12, E-04, TB-07]

  - id: D-166
    sujet: 'Graines des médias : flux sensibles'
    choix: 'Précise D-151 : les flux de la graine d''une photo ou d''une vidéo entre l''appli et le serveur (DF-18 à DF-21) sont sensibles, parce que le serveur la garde avec le compte et l''heure de son arrivée (TB-07.compte_id, TB-07.arrivee_le) : il sait quand chaque compte a choisi ou pris une photo. Seuls les flux de la graine d''une recherche (DF-38, DF-40) restent non sensibles : le serveur ne la garde pas (D-139). Le threat model examine donc 82 flux sensibles. Le design ne change pas.'
    raison: 'Choix du propriétaire : le threat model examine tout ce qui lie un compte à un moment, comme à un lieu ou à un autre compte.'
    impacte: [E-04, DF-18, DF-19, DF-20, DF-21, D-151]

  - id: D-167
    sujet: 'Photos et vidéos dans un même post'
    choix: 'Précise D-165 : en sélection multiple (F-044), photos et vidéos se mêlent, numérotées de 1 à 10 dans l''ordre du choix, pour un post ou une story. Dans le fil, le carrousel (F-012) fait défiler photos et vidéos, et une vidéo y joue en boucle quand elle est affichée, comme F-011. La galerie de P-12 le montre ; le carrousel de P-03 est à redessiner avec une vidéo : F-012 porte design_a_mettre_a_jour: true.'
    raison: 'Choix du propriétaire : une vidéo se choisit comme une photo.'
    impacte: [F-044, F-012, F-011, P-12, P-03, E-04]

  - id: D-168
    sujet: 'Aperçu d''une vidéo'
    choix: 'Quand le grand carré de P-12 (F-044) montre une vidéo, elle y joue en boucle, sans son, avec sa durée (« 0:12 ») en bas à gauche et une fine ligne de progression en bas, comme dans le fil (F-011). C''est la vraie vidéo, sur ce téléphone seulement (D-120). Si le téléphone demande moins d''animations, elle reste immobile. Le design le montre.'
    raison: 'Choix du propriétaire : voir la vidéo avant de la publier.'
    impacte: [F-044, P-12]

  - id: D-169
    sujet: 'Vidéo d''1 min au plus'
    choix: 'Une vidéo de plus de 60 s ne peut pas être choisie (F-044) : dans la galerie de P-12, sa vignette garde sa durée mais est voilée de blanc, et un tap montre en bas « Vidéo trop longue (1 min max). » pendant 2,5 s, sans rien choisir. Le serveur refuse une graine dont la durée dépasse 60 000 ms (TB-07.duree_video_ms). Le design le montre.'
    raison: 'Choix du propriétaire.'
    impacte: [F-044, P-12, TB-07]

  - id: D-170
    sujet: 'Vidéo d''un carrousel : elle repart du début'
    choix: 'Précise D-167 : dans un carrousel (F-012), une vidéo ne joue que quand elle est affichée. Quand on glisse vers une autre photo ou vidéo du post, elle s''arrête ; quand on revient sur elle, elle repart du début, sa ligne de progression vide (F-011). Le design le montre sur P-03.'
    raison: 'Choix du propriétaire : à chaque passage, on voit la vidéo en entier.'
    impacte: [F-012, F-011, P-03]

  - id: D-171
    sujet: 'Connexion : pas de passkeys'
    choix: 'La connexion reste le code par e-mail (F-003, F-007), Google ou Apple (F-001) : pas de passkey, pas de mot de passe, pas de second facteur. Le design ne change pas. Remplacée par D-201.'
    raison: 'Choix du propriétaire : gardée à côté du code, une passkey apporte du confort, pas de sécurité ; à sa place, elle demande des codes de secours et une récupération, trop pour cette appli, où la session reste ouverte (D-053) et où rien de lisible ne quitte le téléphone (NFR-X-1, NFR-X-2).'
    impacte: [F-001, F-003, F-007]

  - id: D-172
    sujet: 'Jetons de session'
    choix: 'Précise D-053 : la session d''un téléphone tient en deux jetons, gardés dans le stockage sécurisé (NFR-X-9). Le jeton d''accès vaut 15 min et accompagne chaque requête ; le jeton de renouvellement en donne un nouveau et change lui-même à chaque usage. Si un ancien jeton de renouvellement est présenté, le serveur ferme cette session et le téléphone ouvre P-01 à l''échange suivant ; sauf dans les 30 s qui suivent son remplacement, où il redonne les mêmes jetons (réponse perdue en route). Le serveur ne garde les jetons que hachés et vérifie la session à chaque requête : une déconnexion compte tout de suite (NFR-X-9). C''est NFR-X-19. Le design ne change pas.'
    raison: 'Choix du propriétaire : un jeton volé sert peu de temps, et sa copie se trahit dès que le vrai téléphone revient.'
    impacte: [E-02, F-071, TB-05, TB-32]

  - id: D-173
    sujet: 'Session fermée après 90 jours sans usage'
    choix: 'Une session dont le téléphone n''a pas parlé au serveur depuis 90 jours est fermée. À l''ouverture suivante, l''appli montre P-01, sans message, comme après « Se déconnecter » ; ce qui attendait d''être envoyé reste sur le téléphone pour le même compte (D-104). FL-16 efface ces sessions. C''est NFR-X-19. Le design ne change pas.'
    raison: 'Choix du propriétaire : un téléphone oublié ou revendu ne reste pas connecté pour toujours.'
    impacte: [E-02, F-071, FL-01, FL-16, TB-05]

  - id: D-174
    sujet: '« Déconnecter tous les appareils »'
    choix: 'Nouvelle feature F-076 sur P-21 Mon compte, sous « Se déconnecter » : un tap, sans confirmation (comme D-065), ferme toutes les sessions du compte sur tous les téléphones, celui-ci compris, et ouvre P-01. Les autres téléphones ouvrent P-01 à leur échange suivant (NFR-X-9) ; sur chacun, ce qui attendait d''être envoyé est gardé (D-104). Sans réseau ou en cas d''erreur, rien n''est fermé : nouvel état P-21.b, « La déconnexion n’a pas abouti. Vérifie ta connexion et réessaie. ». F-076 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : couper un téléphone perdu ou volé sans supprimer son compte.'
    impacte: [F-076, F-071, P-21, P-21.b, E-02, E-14, FL-11]

  - id: D-175
    sujet: 'Alerte par e-mail : connexion sur un nouveau téléphone'
    choix: 'Quand un compte existant ouvre une session sur un téléphone qu''il n''a jamais utilisé (F-001, F-007), le serveur envoie un e-mail à l''adresse du compte, relais Apple compris. Objet : « Nouvelle connexion à ton compte ». Texte : « Ton compte Fake scrolling vient d’être ouvert sur un nouveau téléphone, le … à … (date et heure de la connexion). Si c’est toi, tu n’as rien à faire. Sinon, ouvre l’appli, va dans Mon compte et touche « Déconnecter tous les appareils ». ». Pas d''alerte à la création du compte (F-070). Le téléphone se reconnaît à un identifiant tiré au hasard à la première ouverture de l''appli, gardé dans son stockage sécurisé et envoyé à la connexion ; il ne dit rien du téléphone ni de la personne. Le serveur garde, par compte, les identifiants déjà vus ; ils s''effacent avec le compte (D-101). Rien à dessiner dans l''appli.'
    raison: 'Choix du propriétaire : savoir qu''un inconnu est entré, et quoi faire.'
    impacte: [E-02, F-001, F-007, FL-01, TB-02, TB-34, TB-36]

  - id: D-176
    sujet: 'Supprimer son compte : déverrouillage du téléphone'
    choix: 'Complète D-101 : « Supprimer définitivement » (F-063) demande d''abord le déverrouillage du téléphone (Face ID, empreinte ou code du téléphone), dans la fenêtre du système. Réussi : la suppression part. Annulé ou raté : la confirmation reste ouverte, rien n''est effacé, aucun message. Un téléphone sans verrouillage supprime sans cette étape. La vérification se fait sur le téléphone : elle arrête quelqu''un qui tient le téléphone déverrouillé, pas un jeton volé (D-172). La fenêtre est celle du système : rien à dessiner.'
    raison: 'Choix du propriétaire : la suppression est immédiate et définitive (D-101).'
    impacte: [F-063, P-21, FL-11]

  - id: D-177
    sujet: 'Un compte par adresse e-mail vérifiée'
    choix: 'Une même adresse e-mail vérifiée ouvre un seul compte, quel que soit le moyen : le code par e-mail (F-007), Google quand il dit l''adresse vérifiée, ou Apple quand la personne partage sa vraie adresse (F-001). Une adresse de relais Apple (…@privaterelay.appleid.com) ne relie jamais : ce compte Apple garde son propre compte. Complétée par D-202 : un code envoyé à l''adresse de relais ouvre le compte Apple qui l''a. Un compte Google ou Apple déjà connu du serveur ouvre toujours son compte, même si son adresse a changé depuis. Une adresse que le fournisseur ne dit pas vérifiée ne relie pas. Le design ne change pas.'
    raison: 'Choix du propriétaire : une personne, un compte ; et personne ne prend un compte avec une adresse qu''il n''a pas prouvée.'
    impacte: [E-02, F-001, F-007, F-070, FL-01, TB-02]

  - id: D-178
    sujet: 'Vérifications du serveur à la connexion'
    choix: 'Le serveur vérifie la signature de chaque jeton d''identité Google ou Apple (F-001) et ses champs aud, iss, exp et nonce ; un jeton qui échoue à un seul contrôle est refusé, et l''appli montre P-01.b (NFR-X-20). Un code (F-007) ne sert qu''une fois et se compare en temps constant (NFR-X-8). La cible de sécurité de l''appli est OWASP MASVS niveau 1 (NFR-X-21) : pas le niveau 2, ni un test d''intrusion obligatoire. Le design ne change pas.'
    raison: 'Choix du propriétaire : le niveau standard suffit, puisque rien de lisible ne quitte le téléphone (NFR-X-1, NFR-X-2).'
    impacte: [F-001, F-007, E-02]

  - id: D-179
    sujet: 'Limites sur les codes de connexion'
    choix: 'Complète D-127 et D-131. Envois (F-003, F-008) : au plus 5 codes par heure pour une adresse, 10 pour un téléphone, 30 pour une adresse IP. Codes faux (F-007) : après 10 codes faux de suite pour une adresse (2 codes épuisés), cette adresse attend 15 min, puis 1 h, puis 24 h aux fois suivantes ; un bon code, ou 24 h sans essai, remet tout à zéro. Tant qu''une limite tient, aucun code ne part et aucun essai n''est accepté ; l''appli montre « Trop de demandes. Réessaie dans 15 min. », avec l''attente réelle : nouveaux états P-01.f (sur P-01) et P-02.c (sur P-02, où ni « Se connecter » ni « Renvoyer un code » ne marchent). Pour compter, le serveur garde une empreinte de l''adresse, du téléphone (D-175) et de l''adresse IP, jamais leur valeur, au plus 24 h après le dernier envoi, le dernier essai ou la fin de l''attente : cela précise D-149. C''est NFR-X-18. F-003, F-007 et F-008 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : sans limite, chaque renvoi redonnait 5 essais, sans fin ; quelqu''un qui se trompe une ou deux fois ne voit jamais ces limites.'
    impacte: [F-003, F-007, F-008, P-01.f, P-02.c, E-02, FL-01, FL-16, TB-35, D-149]

  - id: D-180
    sujet: 'Modèle de données : sessions, téléphones connus, limites'
    choix: 'Complète D-144 pour D-172 à D-179. TB-05 gagne le jeton d''accès haché et son échéance, le jeton de renouvellement précédent, l''identifiant du téléphone et la dernière utilisation ; TB-32 gagne le jeton d''accès ; TB-02 gagne l''adresse de l''alerte. Trois tables de plus : TB-34 téléphones connus d''un compte (serveur), TB-35 limites de connexion (serveur), TB-36 identifiant du téléphone (stockage sécurisé). Le modèle compte 36 tables, TB-01 à TB-36.'
    raison: 'Découle de D-172 à D-179.'
    impacte: [TB-02, TB-05, TB-32, TB-34, TB-35, TB-36, E-02, D-144]

  - id: D-181
    sujet: 'Prompt 9 : états de connexion et « Déconnecter tous les appareils » dessinés'
    choix: 'Le design montre D-174 et D-179 : P-01.f (artboard Etat-P01-code-limite.dc.html), P-02.c (Etat-P02-code-attente.dc.html : cases et message, « Se connecter » gris, ni décompte ni lien), le bouton « Déconnecter tous les appareils » sous « Se déconnecter » sur P-21 (Profile.dc.html) et P-21.b (Etat-P21-deconnexion-echec.dc.html : message sous le bouton). F-076 n''a pas d''état d''envoi : le bouton ouvre P-01 ou montre P-21.b. F-003, F-007, F-008 et F-076 ne portent plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-003, F-007, F-008, F-076, P-01.f, P-02.c, P-21, P-21.b]

  - id: D-182
    sujet: 'Étape 8 : modèle de menaces'
    choix: 'Le modèle de menaces est dans la Conception système, section « Modèle de menaces » : chaque groupe de flux sensibles (D-151, D-166), chaque stockage (N-01 à N-03) et le chemin des rapports de plantage (N-14) y a ses menaces, sa protection et l''exigence ou la décision qui la tient. Ce qu''il a trouvé sans protection est réglé par D-183 à D-189. Les deux pointillés du graphe vers N-14 restent hors des flux DF, comme le dit D-151. Il est à revoir à chaque changement des flux, des nœuds ou des stockages. Le design ne change pas.'
    raison: 'Suit la méthode (étape 8) : chaque flux sensible est examiné, et chaque manque devient une exigence ou une décision.'
    impacte: []

  - id: D-183
    sujet: 'Rien de l''appli dans la sauvegarde du téléphone'
    choix: 'Rien de l''appli ne va dans la sauvegarde du téléphone (iCloud, Google) ni dans un transfert vers un autre téléphone : ni la base SQLite (envois en attente, recherche, préférences d''interface, minuteur connu), ni le stockage sécurisé (session, identifiant du téléphone), gardé pour ce téléphone seulement. Sur un téléphone neuf ou restauré, la personne se reconnecte par un code, Google ou Apple ; c''est un nouveau téléphone pour l''alerte de D-175 ; le thème de l''icône et l''interrupteur des carrousels repartent de leur valeur de départ ; ce qui attendait d''être envoyé sur l''ancien téléphone est perdu. Cela complète D-135. C''est NFR-X-22. Le design ne change pas.'
    raison: 'Choix du propriétaire : une sauvegarde volée n''ouvre pas le compte, et rien ne quitte le téléphone par ce chemin (NFR-X-3).'
    impacte: [E-02, E-13, E-17, D-135]

  - id: D-184
    sujet: 'Journaux du serveur gardés 7 jours'
    choix: 'Le serveur note, pour chaque échange, le numéro interne du compte, la sorte d''action, l''heure et le résultat, et garde ces journaux 7 jours au plus, comme les sauvegardes (D-128) : un compte supprimé a donc disparu partout 7 jours après, journaux compris (NFR-X-4). Il n''y écrit jamais l''adresse IP, l''adresse e-mail, l''identifiant (@), un lieu, un texte, une graine, un code ni un jeton. L''adresse IP ne sert qu''aux limites (D-179, D-185), en empreinte. C''est NFR-X-23. Le design ne change pas.'
    raison: 'Choix du propriétaire : assez pour comprendre une panne ou une attaque, sans garder la trace de la vie des gens ni l''endroit d''où ils se connectent.'
    impacte: [D-128]

  - id: D-185
    sujet: 'Limites contre l''envoi en masse'
    choix: 'Le serveur limite ce qu''un compte fait : 15 likes, commentaires, messages, enregistrements ou partages par minute, tous ensemble (F-016, F-017, F-018, F-019, F-020, F-030, F-040, F-042) ; 15 recherches par minute, de posts (F-052) ou de comptes (F-043) ; 5 posts ou stories par heure (F-051) ; 25 demandes d''ami par jour (F-034). Une même adresse IP fait au plus 150 échanges par minute, comptés par son empreinte gardée en mémoire, jamais écrite (D-184). Au-delà, le serveur refuse l''action, qui peut repartir plus tard (D-113) : l''appli montre l''état d''échec déjà dessiné de cette action, sans message à part. Les limites des codes de connexion restent celles de D-179. C''est NFR-X-24. Le design ne change pas.'
    raison: 'Choix du propriétaire : des limites strictes, qu''une personne n''atteint pas à la main, contre un script qui inonde quelqu''un de demandes ou de messages ou qui copie tous les posts publics.'
    impacte: [F-016, F-017, F-018, F-019, F-020, F-030, F-034, F-040, F-042, F-043, F-051, F-052]

  - id: D-186
    sujet: 'Retirer un ami, bloquer un compte'
    choix: 'Une personne peut retirer un ami : l''amitié (E-09) et la conversation (E-10) avec ses messages (E-11) sont effacées chez les deux, et chacun ne voit plus de l''autre que ses posts « Tout le monde » (D-088). Elle peut aussi bloquer n''importe quel compte : le compte bloqué ne la trouve plus (F-043), ne peut plus lui demander d''être ami (F-034) et ne voit plus aucun de ses posts ni de ses stories ; s''ils étaient amis, l''amitié est d''abord retirée. Le serveur le vérifie à chaque requête (NFR-X-7). La question ouverte de F-034 « retirer un ami ou bloquer un compte » est close ; restent ouverts dans F-034 : où se trouvent ces deux gestes, comment débloquer, ce que voit le compte bloqué, et ce que deviennent les likes, commentaires et identifications déjà faits. Les deux gestes sont à dessiner ; leurs features, le blocage dans E-09 et SM-E-09, le modèle de données, les flux et les contrats de pages viennent avec ce dessin (prompt 9) : F-034 porte design_a_mettre_a_jour: true d''ici là.'
    raison: 'Choix du propriétaire : face à un ami ou à un compte gênant, la seule issue était de supprimer son propre compte (modèle de menaces, D-182).'
    impacte: [F-034, F-043, E-09, E-10, E-11, FL-04, FL-07]

  - id: D-187
    sujet: 'Un achat ne soutient qu''un compte'
    choix: 'Complète D-115 : un achat du store ne soutient qu''un seul compte. Le serveur refuse pour de bon (D-113) une preuve d''achat déjà enregistrée pour un autre compte : ce compte reste non soutenu et l''appli montre l''échec du paiement déjà dessiné (P-22.a, P-03.c). Pour le savoir encore après la suppression du compte qui l''a utilisée (D-101), le serveur garde l''empreinte de chaque achat enregistré, sans rien du compte, dans la nouvelle table TB-37 : le modèle compte 37 tables, TB-01 à TB-37. Le design ne change pas.'
    raison: 'Choix du propriétaire : on ne paie pas une fois pour soutenir plusieurs comptes.'
    impacte: [F-015, E-16, TB-25, TB-37, D-115]

  - id: D-188
    sujet: 'Risque accepté : appli refaite qui envoie un texte lisible'
    choix: 'Une appli refaite par quelqu''un peut envoyer à ses amis un texte lisible au lieu du charabia (D-118) : le serveur ne sait pas distinguer un charabia d''un texte, et ne le vérifie pas. Le risque est accepté : il ne touche que les amis de ce compte, qui peuvent le retirer ou le bloquer (D-186). NFR-X-1 reste une exigence de l''appli elle-même. Le design ne change pas.'
    raison: 'Choix du propriétaire : un contrôle du serveur n''arrêterait pas un tricheur décidé, et pourrait refuser des messages honnêtes.'
    impacte: [D-118]

  - id: D-189
    sujet: 'Protections du serveur et de ses accès'
    choix: 'La base du serveur (N-01) n''est joignable que par le serveur, et elle est chiffrée sur disque, sauvegardes comprises (NFR-X-25). Les secrets du serveur (mot de passe de la base, clés de Google, d''Apple, des stores et du service d''e-mails) ne sont jamais dans le code ni dans le dépôt ; seul le propriétaire ouvre l''hébergeur, la base, le service d''e-mails, les consoles des stores et le dépôt, avec une validation en deux étapes (NFR-X-26). La connexion WebSocket est fermée dès que sa session l''est (précise NFR-X-9). Le service de rapports de plantage ne garde pas l''adresse IP (précise D-129 et NFR-X-5). Le design ne change pas.'
    raison: 'Choix du propriétaire : les protections habituelles ; un hébergeur ou une sauvegarde volés ne livrent que des données chiffrées, et une session fermée ne reçoit plus rien.'
    impacte: [D-129, D-134]

  - id: D-190
    sujet: 'Retirer un ami, bloquer, débloquer : où et comment'
    choix: 'Complète D-186. Un bouton « ⋯ » en haut de P-09 et un « ⋯ » sur chaque compte trouvé de P-11 ouvrent le panneau P-31 : « Retirer de mes amis » pour un ami (F-077) et « Bloquer » pour tout compte (F-078), puis une confirmation qui dit ce qui sera effacé, avec un bouton rouge et « Annuler ». L''autre compte n''est jamais prévenu, par aucune notification. Retirer un ami garde les likes, commentaires et identifications ; bloquer efface les likes et commentaires du compte bloqué sur les posts de la personne, les identifications entre eux deux dans les deux sens, et les demandes et invitations en attente entre eux. Le compte bloqué voit la personne comme si elle n''existait plus : absente de sa recherche de comptes (F-043), ses posts et stories absents de son fil, de sa recherche de posts (F-052) et de sa rangée de stories, un post d''elle reçu plus tôt montré « Ce post n’est plus disponible. » (D-153) ; rien ne lui dit qu''il est bloqué. Celle qui bloque voit encore le compte dans sa recherche de comptes, avec « Bloqué » gris et désactivé, sans « ⋯ ». Elle débloque depuis la ligne « Comptes bloqués » de P-21, qui ouvre la page P-32 : ses comptes bloqués, avec « Débloquer » sur chacun (F-079) ; débloquer retire la ligne sans confirmation et ne rend pas l''amitié. Ferme les questions ouvertes de F-034 laissées par D-186.'
    raison: 'Choix du propriétaire : les gestes sont là où l''on croise l''autre compte, une confirmation évite d''effacer une conversation par erreur, et un compte qui ne sait pas qu''il est bloqué ne cherche pas à le contourner.'
    impacte: [F-034, F-043, F-052, F-077, F-078, F-079, P-09, P-11, P-21, P-31, P-32, E-03, E-05, E-06, E-08, E-09, E-10, E-11, D-186]

  - id: D-191
    sujet: 'Annuler une demande d''ami'
    choix: 'Sur P-11, « Demandé » n''est plus désactivé : un tap annule la demande envoyée (F-034.a), sans confirmation. La demande et la notification « invitation » du destinataire sont effacées, sans le prévenir, et le bouton redevient « Ajouter ». Pendant l''envoi, un anneau dans « Demandé » ; en cas d''échec, P-11.e : « La demande n’a pas été annulée. » avec « Réessayer », le bouton reste « Demandé ». Ferme la question ouverte de F-034.'
    raison: 'Choix du propriétaire : une demande envoyée par erreur se reprend d''un tap, comme elle s''envoie.'
    impacte: [F-034, P-11, P-11.e, E-08, E-09]

  - id: D-192
    sujet: 'Prompt 9 : retirer, bloquer, débloquer et annuler une demande dessinés'
    choix: 'Le design montre D-186, D-190 et D-191 : le « ⋯ » de P-09 et des lignes de P-11, le panneau P-31 et sa confirmation, « Demandé » actif et « Bloqué » sur P-11 (Chat.dc.html), la ligne « Comptes bloqués » de P-21 et la page P-32 (Profile.dc.html), et les états P-11.e, P-31.a, P-32.a à P-32.d, chacun dans son artboard. Nouveaux IDs : pages P-31 et P-32, états P-11.e, P-31.a, P-32.a à P-32.d, features F-077, F-078, F-079, variante F-034.a. E-09 et SM-E-09 gagnent l''état Bloquée, TB-15.statut la valeur « bloquee » ; F-077 à F-079 passent par le groupe « Amis et notifications » de l''API (DF-22 à DF-25) ; les contrats de P-09, P-11 et P-21 changent, P-31 et P-32 ont le leur. Ni table ni flux nouveau. F-034 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-034, F-077, F-078, F-079, P-09, P-11, P-21, P-31, P-32, E-09, TB-15]

  - id: D-193
    sujet: 'Nom lu par le lecteur d''écran : celui du contrat de page'
    choix: 'Le lecteur d''écran (VoiceOver, TalkBack) dit le nom_accessible du contrat de la page (NFR-X-14), par exemple « Liker le post » pour le cœur sous un post. Les aria-label du design sont des brouillons : ils ne sont ni tenus à jour ni redessinés pour suivre les contrats. Un élément qui montre des mots à l''écran a un nom qui contient ces mots, par exemple « Ajouter un ami pour discuter » pour le bouton « Ajouter un ami ». Le check L10-10 compare donc aux contrats le seul texte visible du design, pas ses aria-label ; un élément sans texte visible (icône, image, liste, grisage, temps d''utilisation) garde le nom de son contrat. Le design ne change pas.'
    raison: 'Choix du propriétaire : un seul endroit fixe le nom que l''appli fait lire et que les tests cherchent (D-143), sans redessiner les libellés cachés du design.'
    impacte: [D-130, D-143]

  - id: D-194
    sujet: 'Mots que contient le nom lu par le lecteur d''écran'
    choix: 'Les mots que D-193 demande dans le nom sont les mots fixes de l''élément, dans chacun de ses états : un élément dont les mots changent avec son état a un nom par état, écrit dans ses etats (« plus » puis « moins », « Envoi du code… », « Lien copié. »). Le contenu montré (pseudo, @, légende, description, aperçu d''une discussion, nom d''album ou de collection, nombre, valeur choisie à côté d''un libellé) n''est pas exigé : le bouton d''album reste « Choisir un album », sans « Récents ». Un contrat peut quand même le dire, écrit <…> (« Envoyé à <pseudo>. »). Un texte qui montre des mots fixes avec des nombres les dit tous, nombres compris, écrits <n> (« <n> posts, <n> amis, <n> likes », « encore <n> min »). Le design ne change pas.'
    raison: 'Choix du propriétaire : qui écoute le lecteur d''écran entend les mots qu''une personne voyante lit (WCAG 2.5.3, le libellé dans le nom), et les noms restent stables pour les tests (D-143).'
    impacte: [D-143, D-193]

  - id: D-195
    sujet: 'Durée dont l''unité change, dans un nom lu'
    choix: 'Une durée que l''écran montre avec une unité qui change (« 42 min », « 1 h 05 », « 12:34 ») est dite comme elle s''affiche et écrite <durée> dans le contrat, à la place de <n> et de son unité (« <durée> passées ici », « encore <durée> »). Un nombre dont l''unité ne change pas reste écrit <n> (D-194). Le design ne change pas.'
    raison: 'Choix du propriétaire : D-194 écrit les nombres <n>, mais une durée change d''unité ; l''écrire à part rend la règle explicite pour les tests (D-143).'
    impacte: [D-194]

  - id: D-196
    sujet: 'Apostrophe des noms lus et des textes cités dans les contrats'
    choix: 'Les noms lus et les textes de l''écran cités dans les contrats de pages s''écrivent avec l''apostrophe typographique ’, comme le design (« on t’envoie un code par e-mail. », « Plus d’options pour <pseudo> »). Le design ne change pas.'
    raison: 'Choix du propriétaire : un test qui cherche un élément par son texte le trouve tel que l''appli l''affiche (D-143) ; le lecteur d''écran dit les deux apostrophes de la même façon.'
    impacte: [D-143, D-193, D-194]

  - id: D-197
    sujet: 'Android et iPhone : un seul design mobile'
    choix: 'iOS et Android gardent le même design mobile (D-132). Une page n''a une version Android que là où les mots ou le comportement de l''appli elle-même diffèrent : P-12.c (D-199). Les fenêtres du système ne sont pas dessinées : le téléphone les dessine et l''appli ne peut pas les changer. Sur Android, ce sont le choix du compte Google (F-001), la page Apple dans le navigateur (F-001.a, D-198), la feuille de paiement de Google Play (F-015, F-015.a, D-092), la feuille de partage (F-019.c), la demande d''accès aux photos (F-044), le déverrouillage par empreinte ou code (F-063, D-176) et Google Play pour la mise à jour (F-074) ; sur iPhone, leurs équivalents chez Apple. Précisée par D-202 : P-01 et ses états ont aussi leur version Android, P-33 ; Apple n''est plus sur Android.'
    raison: 'Choix du propriétaire : des écrans propres à Android seulement là où Android diffère ; dessinées, les fenêtres du système divergeraient de ce que le téléphone montre.'
    impacte: [D-132, F-001, F-001.a, F-015, F-015.a, F-019.c, F-044, F-063, F-074]

  - id: D-198
    sujet: 'Connexion Apple sur Android'
    choix: '« Continuer avec Apple » (F-001.a) reste sur P-01 sous Android, au même endroit : la connexion Apple s''y fait dans une page du navigateur. P-01 ne change pas. Remplacée par D-202.'
    raison: 'Choix du propriétaire : un compte Apple qui cache son adresse (relais, D-177) ne s''ouvre qu''avec Apple ; garder le bouton sur Android évite de perdre ce compte en changeant de téléphone.'
    impacte: [F-001.a, D-177]

  - id: D-199
    sujet: 'Accès aux photos refusé : « paramètres » sur Android'
    choix: 'Sur Android, l''état accès refusé de F-044 dit « Pour créer un post, autorise fake scrolling à accéder à tes photos dans les paramètres du téléphone. » avec « Ouvrir les paramètres », le nom qu''Android donne à ses réglages : nouvelle page P-12.c, dessinée. Sur iPhone, P-12.b garde « réglages ».'
    raison: 'Choix du propriétaire : chaque téléphone nomme ses réglages avec ses propres mots.'
    impacte: [F-044, P-12.b, P-12.c, D-034]

  - id: D-200
    sujet: 'Geste retour d''Android'
    choix: 'Sur Android, le geste ou le bouton retour du système fait ce que fait la flèche retour, « Annuler » ou « Fermer » de la page (F-005). Sur une page principale sans retour, il ramène au fil (P-03) ; sur le fil, il quitte l''appli. Sur P-29 « Mise à jour requise », il quitte l''appli. Le design ne change pas.'
    raison: 'Choix du propriétaire : le geste fait ce qu''on attend sur Android sans ouvrir de chemin que l''appli n''a pas.'
    impacte: [F-005, P-03, P-29]

  - id: D-201
    sujet: 'Connexion : la clé d''accès d''abord'
    choix: 'Remplace D-171. On se connecte d''abord avec une clé d''accès (passkey) : Face ID, empreinte ou code du téléphone, dans la fenêtre du système (non dessinée, D-197). La clé est gardée par le trousseau iCloud sur iPhone et par le gestionnaire de mots de passe de Google sur Android : elle est déjà là sur un nouveau téléphone du même trousseau. P-01 gagne en premier un bouton « Se connecter avec une clé d’accès ». Après une connexion ou une inscription faite sans clé sur ce téléphone, l''appli propose une seule fois « Connecte-toi plus vite la prochaine fois » avec « Créer une clé d’accès » et « Plus tard » ; un tap crée la clé dans la fenêtre du système. Le code par e-mail (F-003, F-007), Google et Apple (F-001, D-202) restent comme moyens de secours, sans mot de passe ni codes de récupération. Le serveur suit WebAuthn : clé liée au domaine de l''appli, vérification de la personne exigée, défi tiré au hasard, à usage unique et valable 5 min. À dessiner, sur iPhone et sur Android (D-202) : le bouton de P-01 et la proposition après la connexion. F-001 et F-003 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, sur NIST SP 800-63B-4 (2025, section 3.1.3.2 : l''e-mail ne sert pas à s''authentifier) et OWASP ASVS 5.0 (V6.3.6) : une clé d''accès ne se hameçonne pas et reste la connexion la plus simple, sans code à taper ni à garder. Le code par e-mail, gardé en secours, garde son risque, réduit par D-203 et D-204.'
    impacte: [D-171, D-178, F-001, F-003, F-007, P-01]

  - id: D-202
    sujet: 'Apple seulement sur iPhone ; un écran par téléphone là où ils diffèrent'
    choix: 'Remplace D-198 et précise D-197. Sur Android, P-01 et ses états ne montrent pas « Continuer avec Apple » (F-001.a) : restent la clé d''accès, Google et le code par e-mail. Là où les écrans diffèrent, chaque téléphone a le sien, nommé pour lui : P-01 et ses états en une version iPhone (avec Apple) et une version Android (sans Apple), P-12.b pour l''iPhone et P-12.c pour Android (D-199). Les écrans identiques restent communs. Complète D-177 : le code par e-mail envoyé à l''adresse de relais Apple d''un compte (…@privaterelay.appleid.com), qu''Apple fait suivre, ouvre ce compte ; c''est ainsi que quelqu''un qui passe de l''iPhone à Android retrouve un compte Apple. Apple ne servant que sur iPhone, son retour vers l''appli Android par le navigateur (DF-62, DF-63) n''a plus lieu d''être. À dessiner : P-01 et ses états pour Android. F-001 porte design_a_mettre_a_jour: true. Partout où un document renvoie à la connexion (P-01), Android ouvre P-33.'
    raison: 'Choix du propriétaire : presque personne n''a de compte Apple sur Android, le passage par le navigateur ajoutait un risque, et chaque téléphone montre ce qui le concerne.'
    impacte: [D-177, D-197, D-198, F-001, F-001.a, P-01, P-12.b, P-12.c]

  - id: D-203
    sujet: 'Alertes par e-mail : nouvelle clé d''accès, connexion de secours'
    choix: 'Complète D-175. Le serveur envoie un e-mail à l''adresse du compte quand une clé d''accès y est ajoutée (objet « Nouvelle clé d’accès sur ton compte ») et quand un compte qui a déjà une clé d''accès s''ouvre par le code par e-mail (objet « Connexion de secours à ton compte »). Chaque texte dit le jour et l''heure, et finit comme celui de D-175 : « Si c’est toi, tu n’as rien à faire. Sinon, ouvre l’appli, va dans Mon compte et touche « Déconnecter tous les appareils ». ». Un même événement n''envoie qu''un e-mail : la connexion de secours remplace l''alerte de nouveau téléphone. Le design ne change pas.'
    raison: 'Choix du propriétaire, sur NIST SP 800-63B-4 (4.1.2.1 et 4.2.3) : un nouveau moyen de connexion et une récupération sont toujours signalés.'
    impacte: [D-175, D-201, F-003, F-007]

  - id: D-204
    sujet: 'E-mail du code : mise en garde'
    choix: 'L''e-mail qui porte le code de connexion (F-003, F-008) finit par « Ne donne jamais ce code à personne, même à quelqu’un qui dit travailler pour Fake scrolling. » Le design ne change pas.'
    raison: 'Choix du propriétaire : l''arnaque la plus courante sur un code par e-mail est de le faire lire à voix haute.'
    impacte: [F-003, F-008]
```

```yaml
  - id: D-205
    sujet: 'Clé d''accès : bouton et proposition dessinés'
    choix: 'Précise D-201. Sur P-01 (iPhone) et P-33 (Android), « Se connecter avec une clé d’accès » (F-080) est le premier bouton, vert avec une clé, au-dessus de Google et d''Apple ; il est grisé pendant une autre connexion ou un envoi de code. « Recevoir un code » ne change pas. La proposition (F-081) est un panneau du bas par-dessus l''Accueil (P-34), le même sur les deux téléphones : « Connecte-toi plus vite la prochaine fois », « Plus besoin de code : ton visage, ton empreinte ou le code de ton téléphone suffit. », « Créer une clé d’accès » et « Plus tard ». Suivant D-202, P-01 et ses états sont la version iPhone, P-33 et ses états, sans Apple, la version Android. Dessiné.'
    raison: 'Choix du propriétaire : à l''ouverture, la clé est le seul bouton vert, donc la voie la plus rapide se voit d''abord ; le panneau laisse voir le fil et se ferme d''un tap.'
    impacte: [D-201, D-202, F-080, F-081, P-01, P-33, P-34]

  - id: D-206
    sujet: 'Connexion par clé : chargement et erreur non dessinés'
    choix: 'Complète D-036. Le chargement et l''erreur de F-080 suivent ceux de Google (P-01.a, P-01.b) sans artboard : « Connexion… » dans le bouton, puis « La connexion avec la clé d’accès n’a pas abouti. Réessaie, ou utilise ton adresse e-mail. » au-dessus des boutons, par exemple quand le téléphone n''a pas de clé pour l''appli. Si la personne ferme elle-même la fenêtre du système, rien ne s''affiche.'
    raison: 'Choix du propriétaire : seul le bouton change, le motif est le même (D-036) ; fermer la fenêtre est un choix, pas une erreur.'
    impacte: [D-036, F-080, P-01, P-33]

  - id: D-207
    sujet: 'Création de la clé : succès et échec'
    choix: 'Après « Créer une clé d’accès » (F-081) : si la clé est créée, le panneau se ferme et l''Accueil affiche le toast « Clé d’accès créée. » (P-03.g) ; sinon, le panneau reste ouvert avec « La clé d’accès n’a pas pu être créée. », « Réessayer » et « Plus tard » (P-34.b). Si la personne ferme la fenêtre du système, le panneau reste tel quel. Dessiné.'
    raison: 'Choix du propriétaire : la personne sait si sa clé existe, et peut réessayer sans attendre la prochaine connexion.'
    impacte: [F-081, P-03.g, P-34, P-34.b]

  - id: D-208
    sujet: '« Déconnecter tous les appareils » efface aussi les clés d''accès'
    choix: 'Complète D-174 et D-203. F-076 ferme toutes les sessions du compte et efface aussi toutes ses clés d''accès (E-18) : on se reconnecte avec Google, Apple ou un code, et l''appli propose de nouveau de créer une clé (F-081). Le design ne change pas.'
    raison: 'Choix du propriétaire : une clé ajoutée par quelqu''un qui a pris le compte ne doit pas lui laisser d''entrée ; l''alerte de D-203 envoie justement vers ce bouton.'
    impacte: [D-174, D-203, F-076, F-081]

  - id: D-209
    sujet: 'Fenêtre du fournisseur fermée'
    choix: 'Complète D-197 et D-206. Si la personne ferme elle-même la fenêtre de Google ou d''Apple (F-001, F-001.a), elle revient sur P-01 ou P-33 tel qu''avant le tap, sans message, tous les boutons actifs. Le design ne change pas.'
    raison: 'Choix du propriétaire : fermer la fenêtre est un choix, pas une erreur, comme pour la clé d''accès (D-206).'
    impacte: [D-197, D-206, F-001, F-001.a, P-01, P-33]

  - id: D-210
    sujet: 'Photo de profil : la fenêtre photo du téléphone'
    choix: 'Complète D-197. « Choisir dans ta galerie » (F-058, P-18) ouvre la fenêtre photo du téléphone (PHPicker sur iPhone, sélecteur de photos d''Android), une fenêtre du système non dessinée. Elle ne demande pas l''accès à toute la galerie : cet accès ne peut pas être refusé, et P-18 n''a pas d''état « accès refusé ». L''erreur de fichier (P-18.a) reste. Le design ne change pas.'
    raison: 'Choix du propriétaire : pour une seule photo, la fenêtre du téléphone suffit, sans demande d''accès ni écran à dessiner.'
    impacte: [D-197, F-058, P-18]

  - id: D-211
    sujet: 'Code par e-mail : rempli par le téléphone'
    choix: 'Règle la question de F-007. Sur P-02, quand le téléphone propose au-dessus du clavier le code reçu par e-mail (sur iPhone, et sur certains Android), un tap dessus remplit les 6 cases d''un coup et active « Se connecter » ; un code collé fait de même. L''appli ne lit jamais les e-mails : c''est le téléphone qui propose le code. Le design ne change pas.'
    raison: 'Choix du propriétaire : la personne n''a pas à recopier 6 chiffres que son téléphone connaît déjà.'
    impacte: [F-007, P-02]

  - id: D-212
    sujet: 'Retour d''Android sur P-33 et P-34'
    choix: 'Complète D-200. Sur P-33, le geste ou le bouton retour d''Android quitte l''appli, comme sur P-03 et P-29. Sur P-34, le retour, un tap sur le fond assombri et un glissement vers le bas de la poignée font ce que fait « Plus tard » : le panneau se ferme sans message, et la proposition ne revient qu''à la prochaine connexion sans clé sur un téléphone (D-201). Pendant la création (P-34.a), ils ne font rien, comme « Plus tard » grisé. Le design ne change pas.'
    raison: 'Choix du propriétaire : chaque geste fait ce qu''il fait sur les autres pages et panneaux, et la clé reste proposée plus tard.'
    impacte: [D-200, F-005, F-081, P-33, P-34]

  - id: D-213
    sujet: 'Clé d''accès : taille du défi'
    choix: 'Précise D-201. Le défi que le serveur tire au hasard pour une connexion par clé (F-080) ou une création de clé (F-081) fait 32 octets ; WebAuthn en demande au moins 16. NFR-X-28 le teste. Le design ne change pas.'
    raison: 'Choix du propriétaire : 32 octets est la taille d''usage, au-delà du minimum du standard.'
    impacte: [D-201, F-080, F-081]

  - id: D-214
    sujet: 'Clés d''accès dans Mon compte'
    choix: 'Règle la question de F-081. Mon compte (P-21) gagne une rangée « Clés d’accès » : la liste des clés du compte, chacune avec le gestionnaire qui la garde (trousseau iCloud, gestionnaire de mots de passe de Google…) et sa date de création, « Retirer » sur chaque clé, et « Créer une clé d’accès », qui ouvre la même fenêtre du système que P-34. Une clé retirée n''ouvre plus le compte ; Google, Apple et le code par e-mail restent. À dessiner, sur iPhone et sur Android. F-081 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire : après « Plus tard », la personne crée une clé quand elle veut, et retire celle d''un téléphone perdu sans effacer les autres ; c''est ce que conseillent les guides des clés d''accès.'
    impacte: [F-076, F-081, P-21, E-18]

  - id: D-215
    sujet: 'Page Clés d''accès : retrait confirmé, alerte, clé déjà là'
    choix: 'Précise D-214 et complète D-203. La rangée « Clés d’accès » de Mon compte (P-21), avec le nombre de clés et une flèche, ouvre sa propre page (P-35), comme « Comptes bloqués ». « Retirer » ouvre d''abord la fenêtre « Retirer cette clé ? », avec un bouton rouge « Retirer » et « Annuler ». Une clé retirée envoie un e-mail à l''adresse du compte, objet « Clé d’accès retirée de ton compte », qui dit le jour et l''heure et finit comme ceux de D-203. « Créer une clé d’accès », en bas de la page, suit D-207 : la clé créée s''ajoute à la liste avec le toast « Clé d’accès créée. » ; un échec dit « La clé d’accès n’a pas pu être créée. » sous le bouton, qui devient « Réessayer » ; si le gestionnaire du téléphone a déjà une clé du compte, « Ce téléphone a déjà une clé d’accès pour ton compte. » sous le bouton ; la fenêtre du système fermée par la personne ne change rien. La page est la même sur iPhone et sur Android : un seul dessin, dont l''exemple montre une clé du trousseau iCloud et une du gestionnaire de mots de passe de Google. Voir et retirer ses clés est une feature à part, F-082 ; F-081 garde la création, depuis P-34 et depuis P-35.'
    raison: 'Choix du propriétaire : la page garde Mon compte court ; la confirmation évite de retirer une clé d''un doigt qui glisse, et l''e-mail fait remarquer un retrait qu''on n''a pas fait ; un seul dessin suffit quand seul le nom du gestionnaire change.'
    impacte: [D-203, D-207, D-214, F-081, F-082, P-21, P-35, E-18]

  - id: D-216
    sujet: 'Prompt 9 : clés d''accès dans Mon compte dessinées'
    choix: 'Le design montre D-214 et D-215 : la rangée « Clés d’accès » de P-21 et la page P-35 avec sa fenêtre « Retirer cette clé ? » (Profile.dc.html), et les états P-35.a à P-35.f, chacun dans son artboard. Nouveaux IDs : page P-35, états P-35.a à P-35.f, feature F-082. E-18 gagne le gestionnaire de la clé, gardé dans la nouvelle colonne TB-38.aaguid ; F-082 passe par le groupe « Connexion » de l''API (DF-10 à DF-13) et son e-mail par DF-66 ; le contrat de P-21 gagne C-21-11 et P-35 a le sien. F-081 ne porte plus design_a_mettre_a_jour ; ses deux questions sont closes par D-215 et par TB-38.aaguid.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [D-214, D-215, F-081, F-082, P-21, P-35, E-18, TB-38]

  - id: D-217
    sujet: 'Clé d''accès d''un gestionnaire inconnu'
    choix: 'Règle la question de F-082. Sur P-35, une clé dont l''appli ne reconnaît pas le gestionnaire (TB-38.aaguid nul ou absent de la liste que garde l''appli) porte le nom « Autre gestionnaire », avec sa date de création comme les autres. Le design ne change pas.'
    raison: 'Choix du propriétaire : un nom neutre ; la date suffit à distinguer les clés.'
    impacte: [F-082, P-35, TB-38]

  - id: D-218
    sujet: 'Étape 9 : hébergeur du serveur'
    choix: 'Le serveur (N-08, D-133) tourne sur Google Cloud Run et sa base PostgreSQL (N-01, D-134) sur Cloud SQL, dans la région de Paris (europe-west9). La base n''a qu''une adresse privée, joignable par le serveur seul, et elle est chiffrée sur disque, sauvegardes comprises (NFR-X-25) ; les journaux de Cloud Logging sont gardés 7 jours au plus (NFR-X-23). Une préproduction (staging) tourne à part, sur le même modèle. Le design ne change pas.'
    raison: 'Choix du propriétaire, parmi Render, Scaleway et Google Cloud : Google Cloud est le plus solide et tient NFR-X-23 et NFR-X-25 par ses réglages, au prix de plus de mise en place et d''une base payante dès le premier jour.'
    impacte: [D-133, D-134]

  - id: D-219
    sujet: 'Étape 9 : service de rapports de plantage'
    choix: 'Le service de rapports de plantage (N-14, D-129) est Sentry, dans sa région européenne, pour l''appli (iPhone et Android) et pour le serveur. Il ne garde pas l''adresse IP (D-189) et ne reçoit que les données techniques de NFR-X-5. Le design ne change pas.'
    raison: 'Choix du propriétaire : Sentry marche avec Expo sans autre réglage, a des serveurs en Europe, sait ne pas garder l''adresse IP et il est gratuit à cette taille.'
    impacte: [D-129, D-189]

  - id: D-220
    sujet: 'Refonte : un jeu hors ligne'
    choix: 'Fake scrolling devient un jeu vidéo qui imite un réseau social. L''appli n''a aucune fonction en ligne et n''utilise pas le réseau : pas de serveur de notre côté, pas de compte en ligne, pas de rapport de plantage envoyé par l''appli (ceux de l''App Store et de Google Play suffisent), pas de mise à jour imposée. Tout reste sur le téléphone : profil, posts, amis, messages, réglages. Les autres comptes sont des comptes fictifs que l''appli invente, et chaque ami est un bot (D-221 à D-223). Les décisions qui supposent un serveur, une connexion ou plusieurs téléphones ne s''appliquent plus ; la conception système repart de zéro. Retire F-074 et P-29, et tout ce que la conception système d''avant définissait : ses flows (FL), nœuds (N), tables (TB) et flux de données (DF), ses exigences (NFR) et ses diagrammes d''états (SM-E), les composants des contrats de pages (C) et les modèles TLA+.'
    raison: 'Choix du propriétaire, le 2026-12-07 : l''appli est un jeu, pas un vrai réseau social.'
    impacte: [D-129, D-133, D-134, D-218, D-219, F-074, P-29]

  - id: D-221
    sujet: 'Comptes fictifs et ajout d''un ami'
    choix: 'Remplace D-070 et D-072 pour l''ajout d''un ami. Sur P-11, l''appli invente jusqu''à 8 comptes fictifs dont le @ commence par la saisie (F-043), chacun avec un pseudo, une photo en art généré et des posts. « Ajouter » passe à « Demandé », puis le bot accepte après un délai tiré au hasard, de quelques secondes à quelques minutes : une notification le dit (F-022) et la conversation apparaît dans Messages (D-071). Un tap sur « Demandé » annule toujours la demande (F-034.a). À dessiner : la notification d''une invitation acceptée.'
    raison: 'Choix du propriétaire : l''ami accepte comme le ferait une vraie personne, sans attente trop longue.'
    impacte: [F-034, F-034.a, F-043, F-022, E-01, E-08, E-09, P-04, P-11, D-070, D-072]

  - id: D-222
    sujet: 'Les amis sont des bots qui répondent en charabia'
    choix: 'Remplace D-084. Chaque ami est un bot de l''appli. Il répond aux messages en charabia, comme tout texte de l''appli (D-083), après un délai ; « en train d''écrire » s''affiche pendant qu''il tape (F-038). Aucune personne réelle n''écrit dans l''appli. Le design ne change pas.'
    raison: 'Choix du propriétaire : hors ligne, léger, et cohérent avec le charabia déjà dessiné.'
    impacte: [F-037, F-038, F-041, F-042, D-084]

  - id: D-223
    sujet: 'Les bots vivent seuls'
    choix: 'Sans qu''on leur demande, les bots likent et commentent les posts du joueur, en charabia, lui envoient parfois une invitation (F-028) ou un premier message, et publient des posts et des stories. Le fil (F-009), les stories (F-036) et la recherche (F-052) ne montrent que les posts du joueur et ceux des comptes fictifs. Les likes, les commentaires et les invitations des bots arrivent dans le panneau Notifications (F-022).'
    raison: 'Choix du propriétaire : le jeu doit donner l''impression d''un réseau vivant.'
    impacte: [F-009, F-016, F-017, F-022, F-028, F-036, F-037, F-052, E-03, E-05, E-06, E-08, E-12]

  - id: D-224
    sujet: 'Images et vidéos générées dans l''appli'
    choix: 'Remplace D-119 et précise D-086. Les algorithmes qui dessinent les photos et les vidéos sont dans l''appli : le téléphone choisit l''algorithme de chaque média, le garde avec lui (E-04) et dessine l''art à partir de la graine. Rien ne quitte le téléphone, ni graine ni photo. Les posts et les stories des comptes fictifs sont générés de la même façon, et la recherche de posts (F-052) se fait sur le téléphone.'
    raison: 'Choix du propriétaire : pas de serveur (D-220).'
    impacte: [D-086, D-119, D-139, E-04, F-042, F-044, F-046, F-052, F-058]

  - id: D-225
    sujet: 'Premier lancement : créer son profil, sans connexion'
    choix: 'Remplace D-052. Il n''y a ni connexion, ni compte en ligne, ni clé d''accès, ni déconnexion. Au premier lancement, P-27 s''ouvre, sans flèche retour : le joueur choisit son pseudo et son identifiant (@), gardés sur le téléphone, puis l''Accueil s''ouvre (F-070). R-01 devient « Nouveau joueur » (pas encore de profil sur ce téléphone) et R-02 « Joueur ». Retire P-01, P-02, P-33, P-34, P-35 et leurs états, P-03.g, P-21.b, P-27.c, F-001, F-001.a, F-003, F-004, F-006, F-007, F-008, F-071, F-076, F-080, F-081, F-082, E-02 et E-18. À dessiner : P-27 comme premier écran, et Mon compte (P-21) sans « Se déconnecter », « Déconnecter tous les appareils » ni « Clés d’accès ».'
    raison: 'Choix du propriétaire : sans serveur, un profil sur le téléphone suffit.'
    impacte: [F-070, F-005, P-27, P-21, R-01, R-02, D-052]

  - id: D-226
    sujet: 'Effacer ses données au lieu de supprimer son compte'
    choix: 'Remplace D-069, D-101 et D-102. Le bouton rouge de Mon compte (P-21) efface du téléphone le profil, les posts, les amis, les messages et les réglages, après une confirmation et le déverrouillage du téléphone (D-176), puis rouvre P-27 pour une nouvelle partie (F-063). À dessiner : les libellés du bouton, de la confirmation et de l''échec.'
    raison: 'Choix du propriétaire : sans compte en ligne, il n''y a plus que les données du téléphone à effacer.'
    impacte: [F-063, P-21, P-21.a, D-069, D-101, D-102]

  - id: D-227
    sujet: 'Changer de téléphone : la sauvegarde du téléphone'
    choix: 'Les données de l''appli vont dans la sauvegarde habituelle du téléphone (iCloud sur iPhone, Google sur Android), qui les rend sur un nouveau téléphone ou après une réinstallation. L''appli n''a pas de sauvegarde à elle, ni d''écran pour cela, ni de synchronisation entre deux téléphones. Sans cette sauvegarde, réinstaller commence une nouvelle partie. Le design ne change pas.'
    raison: 'Choix du propriétaire : rien à construire, aucun serveur à nous.'
    impacte: [E-01, E-14, D-074]

  - id: D-228
    sujet: 'Fin du soutien et du temps d''utilisation'
    choix: 'Remplace D-092, D-093, D-094 et D-187. Rien n''est à acheter dans l''appli, et le temps d''utilisation n''est plus compté : la page Premium, l''offre du fil et l''anneau du temps passé disparaissent. Retire P-22 et ses états, P-03.c, F-015, F-015.a, F-065, F-073, F-002.a, E-15 et E-16. À dessiner : le panneau Options (P-20) sans sa ligne Premium, et le fil (P-03) sans le post Premium.'
    raison: 'Choix du propriétaire : plus de page qui demande 1,99 €, plus de limite de temps.'
    impacte: [F-015, F-065, F-073, F-055, P-20, D-092, D-093, D-094, D-187]

  - id: D-229
    sujet: 'Appli payante'
    choix: 'Complète D-228. L''appli se paie une fois, au téléchargement, sur l''App Store et sur Google Play. Rien n''est à acheter ensuite. Le prix reste à fixer (Q-03). Le design ne change pas.'
    raison: 'Choix du propriétaire.'
    impacte: [D-228]

  - id: D-230
    sujet: 'Le grisage reste, sur ce téléphone'
    choix: 'Le grisage (F-024) et le minuteur de couleur (F-059 à F-061) restent. Le minuteur appartient au téléphone : seul le temps passé dans l''appli ouverte et au premier plan compte (D-075). Les règles entre plusieurs téléphones (D-105, D-111, D-147) ne s''appliquent plus. Le design ne change pas.'
    raison: 'Choix du propriétaire : le grisage fait partie du jeu ; seuls le compteur de temps et l''anneau de la page Premium partent (D-228).'
    impacte: [F-024, F-059, F-060, F-061, E-14, D-074, D-105, D-111, D-147]

  - id: D-231
    sujet: 'Pas d''appel'
    choix: 'Retire F-039 : la conversation (P-09) n''a plus d''icône téléphone. À dessiner : l''en-tête de P-09.'
    raison: 'Choix du propriétaire : pas d''appel dans le jeu.'
    impacte: [F-039, F-038, P-09]

  - id: D-232
    sujet: 'Graines : tout reste sur le téléphone'
    choix: 'Remplace D-123 et la part serveur de D-100 et D-120, en suivant D-224. La graine et l''algorithme d''un média (E-04) restent sur le téléphone, qui choisit l''algorithme. L''art d''une photo choisie ou prise (F-044, F-046) se prépare en arrière-plan sur le téléphone. Une nouvelle photo de profil (F-058) s''applique tout de suite, sans rien envoyer. La graine d''une recherche (E-13) reste sur le téléphone. Plus de tâche qui efface après 24 h les graines rattachées à rien. Le design ne change pas.'
    raison: 'Choix du propriétaire : le jeu est hors ligne (D-220), rien ne quitte le téléphone (D-224).'
    impacte: [E-04, E-13, F-044, F-046, F-058, D-100, D-120, D-123]

  - id: D-233
    sujet: 'Cinq langues au lancement'
    choix: 'Au lancement, l''appli est en français, anglais, allemand, espagnol et chinois simplifié. Elle prend la langue du téléphone, et l''anglais quand celle-ci n''est pas l''une des cinq ; l''appli n''a pas de réglage de langue. Tout le texte de l''interface est traduit ; le charabia (D-083, D-098, D-118), celui des bots compris (D-222), reste du charabia dans toutes les langues. Les docs et le design restent en français, la langue de référence : les quatre autres langues n''existent que dans les fichiers de traduction du code. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : la langue du téléphone ne demande aucun écran de plus, et le charabia n''a rien à traduire.'
    impacte: [D-083, D-098, D-118, D-222]

  - id: D-234
    sujet: 'Stories : vue et fin sur le téléphone'
    choix: 'Remplace la part serveur de D-078 et D-110, en suivant D-220. La « vue » d''une story est enregistrée sur le téléphone à la fermeture de P-10 (D-078). 24 h après sa publication (D-079), la story disparaît du téléphone, images et « vue par ». Une story en cours de lecture sur P-10 quand sa fin arrive est lue jusqu''au bout, puis n''est plus proposée. Cela clôt la question ouverte de F-036. Le design ne change pas.'
    raison: 'Choix du propriétaire : le jeu est hors ligne (D-220) ; le joueur finit de regarder la story tranquillement, sans coupure.'
    impacte: [F-036, E-12, D-078, D-110]

  - id: D-235
    sujet: 'Premier écran : « Crée ton profil »'
    choix: 'Précise D-225. P-27 s''appelle « Création du profil » ; son titre dit « Crée ton profil » et son bouton « Commencer », gris tant que le pseudo est vide ou que l''identifiant a moins de 3 caractères (D-236) ; il ouvre l''Accueil (P-03). Le profil se crée sur le téléphone, sans attente ni échec : P-27 n''a ni état d''envoi ni état d''erreur (D-239). Dessiné.'
    raison: 'Choix du propriétaire : sans compte en ligne, le mot « compte » n''a plus de sens, et le bouton lance la partie.'
    impacte: [D-225, F-070, P-27]

  - id: D-236
    sujet: 'Règles de l''identifiant du joueur'
    choix: 'Règle les deux questions de F-070. L''identifiant (@) compte de 3 à 20 caractères : lettres minuscules, chiffres, point et tiret bas ; une autre touche ne s''écrit pas, une majuscule devient minuscule (D-145). L''appli n''invente jamais de compte fictif avec l''identifiant du joueur (D-221) : il est toujours libre, et P-27 n''a pas de message « déjà pris ». Sous le champ : « 3 à 20 caractères : minuscules, chiffres, point et tiret bas. Tes amis te trouvent avec. » Dessiné.'
    raison: 'Choix du propriétaire : la règle que le champ appliquait déjà ; deux comptes au même @ troubleraient la recherche.'
    impacte: [D-145, D-221, F-043, F-070, E-01, P-27]

  - id: D-237
    sujet: 'Effacer ses données : les libellés'
    choix: 'Précise D-226. Le bouton rouge de Mon compte (P-21) dit « Effacer mes données ». La confirmation dit « Tout effacer ? » · « Ton profil, tes posts, tes amis, tes messages et tes réglages seront effacés de ce téléphone. Tu recommenceras une nouvelle partie. », avec un bouton rouge « Tout effacer » et « Annuler ». L''échec (P-21.a, « Effacement échoué ») dit « Tes données n’ont pas pu être effacées. Rien n’a été effacé. » avec « Réessayer ». En haut de Mon compte, l''identifiant du joueur porte l''étiquette « Identifiant ». Dessiné.'
    raison: 'Choix du propriétaire : des mots simples qui disent ce qui part, sans parler de compte.'
    impacte: [D-226, F-063, P-21, P-21.a]

  - id: D-238
    sujet: 'Notification d''une invitation acceptée'
    choix: 'Précise D-221. Quand un bot accepte l''invitation du joueur, une ligne s''ajoute à la section « Activité » du panneau Notifications (P-04) : la photo du bot, « <pseudo> a accepté ton invitation » et l''ancienneté, sans miniature de post. Un tap sur la ligne ne fait rien, comme sur les autres lignes. Dessiné.'
    raison: 'Choix du propriétaire : la même forme que les autres notifications ; la conversation apparaît dans Messages (D-071).'
    impacte: [D-221, F-022, E-08, P-04]

  - id: D-239
    sujet: 'Plus d''échec d''envoi'
    choix: 'Règle Q-04. Rien ne passe par le réseau (D-220) : un like, un enregistrement, un commentaire, un message, une photo, une invitation ou sa réponse, son annulation, une collection, un envoi à un ami, une publication, une modification du profil, la création du profil, un retrait, un blocage et un déblocage se font tout de suite sur le téléphone, sans anneau d''envoi ni message d''échec. Retire P-03.e, P-03.f, P-04.d, P-04.e, P-05.c, P-06.a, P-06.b, P-07.a, P-09.c, P-09.e, P-11.c, P-11.d, P-11.e, P-13.a, P-13.b, P-19.a, P-19.b, P-27.a, P-27.b, P-31.a et P-32.d. Restent les états de chargement et d''erreur des listes et des images (fil, notifications, commentaires, discussions, conversation, stories, comptes, suggestions, recherche, posts, comptes bloqués), car dessiner l''art prend du temps et peut échouer (D-224), la transformation avant publication (P-13.c) et l''échec de l''effacement (P-21.a, D-237). Dessiné : leurs artboards sont retirés.'
    raison: 'Choix du propriétaire : sur le téléphone, un envoi ne peut pas échouer ; dessiner ou lire une image, si.'
    impacte: [F-016, F-018, F-019, F-028, F-030, F-031, F-034, F-034.a, F-041, F-042, F-051, F-056, F-070, F-077, F-078, F-079, P-03, P-04, P-05, P-06, P-07, P-09, P-11, P-13, P-19, P-27, P-31, P-32]

  - id: D-240
    sujet: 'Restes du design retirés'
    choix: 'Règle la question 3 du contrôle (constat #7). Le design ne garde plus de code que rien n''ouvre : le lecteur de stories et la recherche par couleur de l''Accueil (Main.dc.html), les listes « leaves » et « usageHint » du Profil (Profile.dc.html), et le compteur de temps d''utilisation de tous les écrans (D-228). Les stories s''ouvrent toujours depuis Messages (P-08, P-10). Rien ne change à l''écran.'
    raison: 'Choix du propriétaire : le design ne garde que ce qu''on voit.'
    impacte: [D-228, F-036, F-052, P-03, P-17]

  - id: D-241
    sujet: 'Prompt 9 : le jeu hors ligne dessiné'
    choix: 'Le design montre D-221, D-225, D-226, D-228, D-231 et D-235 à D-240 : P-27 en premier écran, sans flèche retour, au début du canvas (Inscription.dc.html) ; P-21 sans « Se déconnecter », « Déconnecter tous les appareils » ni « Clés d’accès », avec « Effacer mes données », qui rouvre P-27 ; P-20 sans « Premium » ; P-09 et ses états sans icône téléphone ; P-03 sans post Premium ; P-04 avec la ligne d''une invitation acceptée. Les écrans et les états retirés par D-220, D-225, D-228 et D-239 ne sont plus dans le design : 43 artboards au lieu de 98. Aucun nouvel ID. F-022, F-038, F-055, F-063 et F-070 ne portent plus design_a_mettre_a_jour ; E-08 gagne le type « invitation acceptée » et E-03 perd le type « premium ».'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-022, F-038, F-055, F-063, F-070, E-03, E-08, P-03, P-04, P-09, P-20, P-21, P-27]

  - id: D-242
    sujet: 'Partager un post : plus de « Copier le lien »'
    choix: 'Règle la question de F-019 sur le partage sans réseau. Le jeu n''a rien en ligne (D-220) : un lien de post n''ouvrirait rien. Retire F-019.b « Copier le lien » et son message « Lien copié. ». « Partager ailleurs » (F-019.c) reste : il ouvre la feuille de partage du téléphone avec l''image générée du post (D-086, D-224). Remplace la part de D-044 sur F-019.b ; le compteur de partages de D-058 ne compte plus que l''envoi à un ami (F-019.a) et la feuille de partage (F-019.c). À dessiner : le panneau Partager (P-07) sans « Copier le lien ».'
    raison: 'Choix du propriétaire, le 2026-12-07 : un lien qui n''ouvre rien n''a pas de sens hors ligne ; partager l''image du post garde un vrai partage.'
    impacte: [F-019, F-019.b, F-019.c, P-07, D-044, D-058]

  - id: D-243
    sujet: 'Décisions d''avant le jeu hors ligne : ce qui reste'
    choix: 'Règle la question 9 du contrôle (constat #49) et précise D-220. Ne s''appliquent plus, parce qu''elles supposent un serveur, une connexion, un compte en ligne, le soutien ou plusieurs téléphones : D-005, D-019, D-036, D-042 (remplacée par D-239), D-053, D-054, D-064 (remplacée par D-235 et D-239), D-065, D-095, D-096, D-104, D-107, D-108, D-109, D-112, D-113, D-115, D-116, D-121, D-122, D-124, D-125, D-127, D-128, D-131, D-136, D-137, D-138, D-140, D-141, D-142, D-144, D-149, D-150, D-151, D-152, D-154, D-164, D-166, D-171, D-172, D-173, D-174, D-175, D-177 à D-182, D-183 (remplacée par D-227), D-184, D-185, D-188, D-189, D-198, D-201, D-203 à D-209 et D-211 à D-217. S''appliquent seulement pour ce qui suit : D-009, le grisage couvre toutes les pages de F-024 ; D-022, Inspire / Expire (F-014) reste à part ; D-023, depuis Mon compte et Interface de l''appli, la flèche retour rouvre le panneau Options ; D-024, les rôles sont ceux de D-225, et le compte @fakescrolling est un contenu système, pas un rôle ; D-027, une erreur s''affiche sur place avec « Réessayer », sans rien perdre de ce qui a été saisi ; D-077, un changement de durée ou une réinitialisation du minuteur s''applique tout de suite ; D-087, le texte d''une recherche ne quitte jamais le téléphone ; D-103, les préférences d''interface (E-17) restent sur le téléphone, vont dans sa sauvegarde (D-227) et sont effacées avec les données (F-063, D-226) ; D-114, créer son profil (F-070) crée le minuteur de couleur (E-14), arrêté et sans cycle écoulé ; D-126, sur les téléphones de référence (iPhone 12, Samsung Galaxy A52), le fil montre son premier post au plus 2 s après le toucher de l''icône, les posts suivants au plus 0,5 s après l''arrivée en bas du fil, et le défilement reste à 60 images par seconde, art généré compris ; D-130 et D-132, en entier ; D-135, le brouillon d''un post ou d''une story reste en mémoire et se perd si l''appli est fermée de force ; D-143, Maestro, sur un simulateur iPhone et un émulateur Android, sans test à deux téléphones ; D-148, une story finie (D-234) efface ses notifications, et P-04 ne montre jamais une notification qui mène à un contenu effacé ; D-157, le lieu est tapé librement, 60 caractères au plus, et reste lisible ; D-158, les suggestions et les tendances sont composées par le téléphone à l''ouverture de P-14, à partir des posts qu''il garde ; D-160, la couleur d''une collection est choisie à sa création et gardée ; D-165, une vidéo de la galerie peut être choisie, et sa graine et sa durée restent sur le téléphone (D-232) ; D-169, une vidéo de plus de 60 s ne peut pas être choisie ; D-186, retirer un ami et bloquer un compte restent ; D-191, un tap sur « Demandé » annule la demande tout de suite (D-239) ; D-193, pour les contrats de pages à venir ; D-197, un seul design mobile, et les fenêtres du système non dessinées sont la feuille de partage (F-019.c), l''accès aux photos (F-044, D-210) et le déverrouillage du téléphone (F-063, D-176) ; D-200, le retour d''Android, sauf sur P-29 ; D-202, P-12.b pour l''iPhone et P-12.c pour Android. Leurs renvois aux exigences et aux diagrammes d''états d''avant (NFR-X, SM-E) ne valent plus : la nouvelle conception système donne les siens. Les autres décisions de D-001 à D-219 s''appliquent ; un « compte » y est le joueur ou un compte fictif (D-221). Cela clôt la question de F-009 sur le post d''un lien partagé (D-054).'
    raison: 'Choix du propriétaire, le 2026-12-07 : une seule liste, vérifiée par lui, pour que la suite ne cite que des décisions en vigueur.'
    impacte: [D-220, F-009, D-005, D-009, D-019, D-022, D-023, D-024, D-027, D-036, D-042, D-053, D-054, D-064, D-065, D-077, D-087, D-095, D-096, D-103, D-104, D-107, D-108, D-109, D-112, D-113, D-114, D-115, D-116, D-121, D-122, D-124, D-125, D-126, D-127, D-128, D-130, D-131, D-132, D-135, D-136, D-137, D-138, D-140, D-141, D-142, D-143, D-144, D-148, D-149, D-150, D-151, D-152, D-154, D-157, D-158, D-160, D-164, D-165, D-166, D-169, D-171, D-172, D-173, D-174, D-175, D-177, D-178, D-179, D-180, D-181, D-182, D-183, D-184, D-185, D-186, D-188, D-189, D-191, D-193, D-197, D-198, D-200, D-201, D-202, D-203, D-204, D-205, D-206, D-207, D-208, D-209, D-211, D-212, D-213, D-214, D-215, D-216, D-217]

  - id: D-244
    sujet: 'Prompt 9 : le panneau Partager sans « Copier le lien »'
    choix: 'Le design montre D-242 : le panneau Partager (P-07), ouvert depuis le fil (P-03, Main.dc.html) et depuis un résultat de recherche (P-16, Search.dc.html), n''a plus « Copier le lien » ni le message « Lien copié. ». Il garde la rangée « Envoyer à » (F-019.a) et « Partager ailleurs » (F-019.c), dont le message reste « Partagé. » ; la feuille de partage du téléphone n''est pas dessinée (D-197, D-243). Aucun nouvel ID. F-019 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-019, F-019.c, P-07]

  - id: D-245
    sujet: 'Partager un post « Amis proches »'
    choix: 'Règle la question de F-019. Un post « Amis proches » se partage comme tout autre post : la flèche, l''envoi à un ami (F-019.a) et « Partager ailleurs » (F-019.c) restent. Tout reste sur le téléphone (D-220) : il n''y a pas d''audience à protéger.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [F-019, F-019.a, F-019.c]

  - id: D-246
    sujet: 'Qui figure dans « Envoyer à »'
    choix: 'Règle la question de F-019. La rangée « Envoyer à » du panneau Partager (P-07, F-019.a) ne montre que les amis du joueur, les comptes dont l''invitation est acceptée (E-09). Un compte à qui le joueur a seulement demandé d''être ami n''y figure pas.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [F-019, F-019.a, P-07, E-09]

  - id: D-247
    sujet: 'Les réactions des bots sont imprévisibles'
    choix: 'Règle la question de F-019 sur un post envoyé à un ami, et précise D-222 et D-223 pour toutes les réactions des bots. Un bot réagit ou non, sans qu''on puisse le prévoir : à un post envoyé (F-019.a), à un message, à un post ou à une story du joueur. Quand il réagit, sa réaction varie : un like ou non, un texte en charabia court ou long, avec ou sans emoji, avec ou sans point d''exclamation. Les délais et les fréquences sont donnés par le flux « La vie des bots ».'
    raison: 'Choix du propriétaire, le 2026-12-07 : un réseau vivant ne réagit jamais deux fois de la même façon.'
    impacte: [F-019, F-019.a, F-038, F-041, D-222, D-223]

  - id: D-248
    sujet: 'Premier lancement : le fil déjà plein'
    choix: 'Précise D-223 pour le premier lancement (FL-18). Juste après « Commencer » (F-070), le fil (F-009) montre déjà des posts de comptes fictifs que le joueur ne connaît pas encore, comme un vrai réseau le premier jour ; le téléphone les invente (D-221, D-224). Le joueur n''a aucun ami au départ : il en ajoute sur P-11 (D-221). P-03 n''a pas d''état vide. Quels posts le fil montre ensuite, et dans quel ordre, reste la question de F-009. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le jeu paraît vivant dès la première seconde, sans écran de plus.'
    impacte: [F-009, F-070, P-03, E-03, D-223]

  - id: D-249
    sujet: 'Le pseudo du premier écran devient du charabia'
    choix: 'Précise D-098 pour F-070. Le pseudo tapé sur P-27 devient du charabia, émojis gardés, dès « Commencer », comme quand on le modifie (F-056) : E-01 ne garde que le charabia, et le joueur voit son pseudo en charabia partout. L''identifiant (@) reste en clair (D-236). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : une seule règle pour le pseudo, du premier écran au profil.'
    impacte: [F-070, F-056, E-01, P-27, D-098]

  - id: D-250
    sujet: 'Geste retour d''Android sur P-27'
    choix: 'Précise D-200. Sur P-27, qui n''a pas de flèche retour (D-225), le geste ou le bouton retour d''Android quitte l''appli, comme sur le fil. Aucun profil n''est créé : à la prochaine ouverture, P-27 revient. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le geste fait ce qu''on attend sur Android, sans ouvrir de chemin que l''appli n''a pas.'
    impacte: [F-005, F-070, P-27, D-200]

  - id: D-251
    sujet: 'Pas d''icône sur P-27'
    choix: 'Règle la question de F-002. P-27 reste tel qu''il est dessiné : titre, deux champs et « Commencer », sans l''icône de l''appli. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le joueur a déjà vu l''icône sur l''écran d''accueil du téléphone, et le chemin jusqu''au fil reste le plus court (D-063).'
    impacte: [F-002, P-27]

  - id: D-252
    sujet: 'P-27 : ce qui est tapé avant « Commencer »'
    choix: 'Précise D-135 pour P-27. Le pseudo et l''identifiant tapés sur P-27 restent en mémoire tant que l''appli est seulement en arrière-plan, et se perdent si elle est fermée : rien n''est gardé sur le téléphone avant « Commencer » (F-070), et P-27 revient alors vide. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : la même règle que le brouillon d''un post.'
    impacte: [F-070, P-27, D-135]

  - id: D-253
    sujet: 'Gratuit au téléchargement, un achat pour tout débloquer'
    choix: 'Remplace D-229, précise D-228 et D-220. L''appli se télécharge gratuitement. Le joueur joue 30 min sans payer, comptées comme le minuteur de couleur : seul le temps où l''appli est ouverte et au premier plan compte (D-075). Ensuite, la nouvelle page P-36 « Débloquer le jeu » couvre l''appli : rien n''est perdu, et le jeu reprend dès l''achat. L''achat est unique, à 2,99 € (le palier équivalent dans les autres pays), sur l''App Store et Google Play, et débloque tout le jeu pour toujours ; rien d''autre n''est à acheter (F-083). Avant la fin du temps gratuit, la ligne « Débloquer le jeu complet » du panneau Options (P-20) ouvre P-36 ; aucun temps restant n''est affiché. « Restaurer l''achat » sur P-36 rend un déblocage déjà payé (F-084). Le temps gratuit passé et le déblocage (E-19) sont gardés à part des données du jeu : « Effacer mes données » (F-063) ne rend pas de temps gratuit et ne retire pas le déblocage. Sur iPhone, le temps passé survit à une réinstallation ; sur Android, une réinstallation rend les 30 min. L''achat et sa restauration passent par le store du téléphone, qui utilise le réseau : c''est la seule exception à D-220, et l''appli n''a toujours aucun serveur. Règle Q-03. À dessiner : P-36 et ses états, et la ligne de P-20.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le joueur essaie avant de payer, ce qui lève le frein du prix d''une appli payante (Q-02).'
    impacte: [D-220, D-228, D-229, F-055, F-063, F-083, F-084, P-20, P-36, E-19]

  - id: D-254
    sujet: 'Choisir les photos d''un post : la galerie du téléphone'
    choix: 'Règle la question de F-044. La grille de P-12 montre les photos et les vidéos de la galerie du téléphone. Le téléphone demande une fois l''accès aux photos, par sa propre fenêtre (D-197) ; une galerie vide montre P-12.a, un accès refusé P-12.b, ou P-12.c sur Android (D-199). Les photos de démo du design ne sont qu''un exemple. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [F-044, P-12, P-12.a, P-12.b, P-12.c]

  - id: D-255
    sujet: 'Le délai d''un bot court aussi appli fermée'
    choix: 'Précise D-221. Le délai avant qu''un bot accepte une invitation du joueur (F-034) court aussi quand l''appli est fermée ou en arrière-plan. À la prochaine ouverture, la notification (F-022, D-238) et la nouvelle conversation (D-071) sont déjà là, datées du moment où le bot a accepté. Rien ne s''affiche sur le téléphone hors de l''appli : aucune notification du système. Le minuteur de couleur, lui, ne compte toujours que le temps où l''appli est ouverte (D-075). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [D-221, F-022, F-034, F-037, E-08, E-10, P-04, P-08]

  - id: D-256
    sujet: 'Demander à nouveau après une annulation'
    choix: 'Précise D-191 et D-221. Annuler une demande (F-034.a) l''oublie pour de bon : le bot ne l''accepte jamais, même si son délai n''était pas écoulé. Un nouvel « Ajouter » sur le même compte envoie une nouvelle demande, avec un nouveau délai tiré au hasard, de quelques secondes à quelques minutes. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [D-191, D-221, F-034, F-034.a, E-09, P-11]

  - id: D-257
    sujet: 'La conversation vide d''un nouvel ami dans Messages'
    choix: 'Précise D-071 et D-085. Quand un bot accepte une invitation du joueur, la conversation vide (E-10) apparaît en haut de la liste des discussions (P-08, F-037), en caractères normaux, sans point bleu : elle n''a encore aucun message à lire, et la cloche (F-022) a déjà prévenu le joueur.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [D-071, D-085, F-037, E-10, P-08]

  - id: D-258
    sujet: 'La même saisie donne les mêmes comptes fictifs'
    choix: 'Règle la première question de F-043 et précise D-221. Sur « Ajouter un ami » (P-11), les mêmes lettres donnent toujours les mêmes comptes fictifs. Ceux à qui le joueur a demandé d''être ami s''affichent « Demandé », ceux qui ont accepté « Ami » : un ami revient donc dans les résultats. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07.'
    impacte: [D-221, F-043, E-01, E-09, P-11]

  - id: D-259
    sujet: 'P-36 : fin du temps gratuit, grisage, partage familial et geste retour'
    choix: 'Règle les questions de F-083 et précise D-253 et D-200. Quand P-36 couvre l''appli à la fin du temps gratuit, « Tes 30 minutes gratuites sont passées. » s''affiche au-dessus du titre ; ouverte depuis P-20, P-36 n''a pas cette phrase. P-36 ne se grise jamais (F-024), comme P-27. Un déblocage acheté sur l''App Store vaut pour tout le partage familial : rien à dessiner, « Restaurer l''achat » (F-084) le retrouve. Sur Android, quand P-36 couvre l''appli, le geste ou le bouton retour quitte l''appli, comme sur le fil, et P-36 revient à la prochaine ouverture ; ouverte depuis P-20, il fait comme la croix.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le joueur sait pourquoi la page s''ouvre, le bouton d''achat reste lisible, une famille ne paie qu''une fois, et le geste retour n''ouvre aucun chemin autour de l''achat.'
    impacte: [F-083, F-084, F-024, P-36, D-200, D-253]

  - id: D-260
    sujet: 'Prompt 9 : P-36 et la ligne de P-20 dessinées'
    choix: 'Le design montre D-253 et D-259. Le panneau Options (P-20, Profile.dc.html) a une troisième ligne, « Débloquer le jeu complet », qui ouvre P-36 avec sa croix. P-36 « Débloquer le jeu » est l''artboard Debloquer.dc.html, à droite du Profil : icône de l''appli, titre « Débloque le jeu complet », trois points cochés, bouton vert « Débloquer pour 2,99 € » et lien « Restaurer l''achat ». Ses états P-36.a à P-36.d sont dessinés à part (Etat-P36-*.dc.html), dans le cas où P-36 couvre l''appli. Aucun nouvel ID. F-083 et F-084 ne portent plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-083, F-084, P-20, P-36, P-36.a, P-36.b, P-36.c, P-36.d]

  - id: D-261
    sujet: 'Le temps gratuit et P-27'
    choix: 'Précise D-253 et D-259. P-27 n''est jamais couverte par P-36, et le temps passé sur P-27 ne compte pas dans les 30 min gratuites (E-19), comme elle n''est pas grisée (F-024) : F-083 reste pour le Joueur (R-02). Un joueur dont le temps gratuit est déjà passé sans achat peut arriver sur P-27, par exemple après une réinstallation sur iPhone (D-253) : il crée son profil, et au toucher de « Commencer » P-36 couvre P-03 aussitôt, avec « Tes 30 minutes gratuites sont passées. » (D-259). Après « Effacer mes données » (F-063), le temps gratuit qui restait reprend à P-03. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : P-27 reste le chemin le plus court vers le jeu (D-063), et le joueur garde sa nouvelle partie.'
    impacte: [D-253, D-259, F-063, F-070, F-083, E-19, P-27, P-36, FL-18]

  - id: D-262
    sujet: 'F-010 : vrais médias ou art généré'
    choix: 'Règle la question de F-010 par D-086 et D-224 : un post montre toujours l''art généré à partir de sa photo ou de sa vidéo, jamais le vrai média. La question est retirée. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : D-086 et D-224 avaient déjà tranché.'
    impacte: [F-010, P-03, D-086, D-224]

  - id: D-263
    sujet: 'La ligne d''un nouvel ami dans Messages'
    choix: 'Règle la question 11 du contrôle (constat #66) et précise D-257. Tant que la conversation d''un nouvel ami (E-10) n''a aucun message, sa ligne de P-08 montre « Nouvel ami » à la place du dernier message, puis l''heure où le bot a accepté (D-255) : « Nouvel ami · 14:32 ». Dès le premier message, envoyé ou reçu, la ligne montre ce message (D-085). « Nouvel ami » est un texte de l''appli, dans la langue du téléphone (D-233), pas du charabia. À dessiner : une ligne « Nouvel ami » dans la liste de P-08 ; F-037 porte design_a_mettre_a_jour: true jusque-là.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le joueur reconnaît tout de suite l''ami qui vient d''accepter.'
    impacte: [F-037, E-10, P-08, D-257, FL-19]

  - id: D-264
    sujet: 'Le délai avant qu''un bot accepte une invitation'
    choix: 'Précise D-221, D-255 et D-256. À chaque « Ajouter » (F-034), le téléphone tire au hasard un délai entre 5 secondes et 5 minutes. Le bot accepte quand il est écoulé, que l''appli soit ouverte, en arrière-plan ou fermée (D-255). Une demande annulée (F-034.a) perd son délai ; un nouvel « Ajouter » en tire un autre (D-256). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : souvent assez vite pour que le joueur le voie en jouant, parfois plus tard, comme une vraie personne.'
    impacte: [F-034, F-034.a, FL-19]

  - id: D-265
    sujet: 'Un bot qui accepte pendant que l''appli est ouverte'
    choix: 'Précise D-221 et D-257. Si l''appli est ouverte quand un bot accepte, tout change aussitôt, sans geste du joueur : sur P-11, son bouton passe de « Demandé » à « Ami » (F-043) ; la pastille de la cloche s''allume ou augmente, et la ligne « … a accepté ton invitation » s''ajoute à P-04 s''il est ouvert (F-022, D-238) ; la conversation vide apparaît en haut de P-08 (F-037, D-263). Un tap sur « Demandé » ne vise donc jamais une demande déjà acceptée. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : comme sur un vrai réseau, le nouvel ami arrive sous les yeux du joueur.'
    impacte: [F-022, F-034, F-037, F-043, P-04, P-08, P-11, FL-19]

  - id: D-266
    sujet: 'Les résultats de « Ajouter un ami »'
    choix: 'Règle les deux questions de F-043 et précise D-236 et D-258. Le compte du joueur n''apparaît jamais dans les résultats de P-11 : on ne peut pas s''ajouter soi-même. « Aucun compte trouvé. » ne s''affiche que si la saisie ne peut pas être le début d''un identifiant : un caractère qu''un identifiant n''a jamais (D-236), par exemple une espace, un accent ou un émoji, ou plus de 20 caractères ; une majuscule compte comme sa minuscule (D-145). Sinon, l''appli invente toujours des comptes dont le @ commence par la saisie (D-221). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-07 : le message déjà dessiné garde un sens, et le joueur ne tombe jamais sur son propre compte.'
    impacte: [F-043, P-11, FL-19]

  - id: D-267
    sujet: 'Le temps de la ligne « Nouvel ami »'
    choix: 'Précise D-263. La ligne d''un nouvel ami dans P-08 montre le temps écoulé depuis que le bot a accepté, comme les autres lignes montrent celui de leur dernier message : « Nouvel ami · 1 min », puis « 5 min », « 1 h », « hier ». Le reste de D-263 ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : toutes les lignes de la liste se lisent de la même façon.'
    impacte: [D-263, F-037, P-08, FL-19]

  - id: D-268
    sujet: 'Prompt 9 : la ligne « Nouvel ami » de P-08 dessinée'
    choix: 'Le design montre D-257, D-263 et D-267. Dans Chat.dc.html, la liste de P-08 commence par la conversation vide d''un nouvel ami : caractères normaux, sans point bleu, « Nouvel ami · 1 min » à la place du dernier message. Un tap l''ouvre sur « Aucun message » · « Écris le premier message à … » (P-09.b, D-071) ; dès le premier message, la ligne montre ce message (D-085). Aucun nouvel ID. F-037 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-037, P-08, P-09.b]

  - id: D-269
    sujet: 'Le fil : quels posts, dans quel ordre'
    choix: 'Règle la question de F-009 et précise D-223 et D-248. Le fil (P-03) mêle les posts des amis du joueur, les siens et ceux de comptes fictifs qu''il ne connaît pas encore, du plus récent au plus ancien. Il ne finit jamais : près de la fin, le téléphone invente les 8 posts suivants, plus anciens, de comptes fictifs (D-221, D-224, D-275). Les carrousels de pause et les posts Inspire / Expire gardent leur rythme. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : comme sur un vrai réseau, le neuf est en haut et le fil ne s''arrête jamais.'
    impacte: [F-009, P-03, P-03.a, P-03.b, FL-20]

  - id: D-270
    sujet: 'Les réponses d''un ami'
    choix: 'Précise D-222 et D-247. Quand le joueur envoie à un ami un message (F-041), une photo (F-042) ou un post (F-019.a), le bot répond environ 3 fois sur 4, de 5 s à 2 min plus tard ; sinon il ne répond pas. « En train d''écrire » s''affiche quelques secondes avant sa réponse (F-038). La réponse change à chaque fois : un message en charabia court ou long, avec ou sans émoji (D-247). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : l''ami répond vite, mais pas toujours, comme une vraie personne.'
    impacte: [F-019, F-038, F-041, F-042, P-09, FL-20]

  - id: D-271
    sujet: 'Les réactions à ce que publie le joueur'
    choix: 'Précise D-223 et D-247. Un post du joueur (F-051) reçoit en tout de 5 à 20 likes et de 0 à 3 commentaires en charabia, un like au plus par compte, la plupart dans la première heure, puis de moins en moins jusqu''au lendemain. Seuls les comptes qui peuvent le voir réagissent (D-088) : les comptes fictifs pour « Tout le monde », ses amis pour « Amis », ses amis proches pour « Amis proches ». Chaque like ou commentaire ajoute une notification (F-022) et compte dans le post (E-03) et dans les likes reçus du profil (E-01). Une story du joueur est regardée par les amis qui peuvent la voir (D-080) ; environ 1 sur 5 lui envoie un court message en charabia dans leur conversation. Un commentaire du joueur sur le post d''un compte fictif reçoit le like de son auteur environ 1 fois sur 3, sans notification. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : un post attire quelques réactions, puis le calme revient.'
    impacte: [F-016, F-022, F-030, F-036, F-051, E-01, E-03, E-05, E-06, E-08, E-12, FL-20]

  - id: D-272
    sujet: 'Les bots vivent aussi appli fermée'
    choix: 'Étend D-255 à toute la vie des bots. Leurs réponses, likes, commentaires, invitations, messages, posts et stories arrivent à l''heure réelle, que l''appli soit ouverte, en arrière-plan, fermée ou couverte par P-36 (D-253). Appli ouverte, ils s''affichent aussitôt, comme une invitation acceptée (D-265). Au retour au premier plan ou à la prochaine ouverture, tout ce qui devait arriver est là, chacun daté de son propre moment. Aucune notification du système. Le minuteur de couleur et le temps gratuit ne comptent toujours que le temps où l''appli est ouverte et au premier plan (D-075, D-253). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : la vie continue quand on pose le téléphone, comme sur un vrai réseau.'
    impacte: [D-255, F-009, F-022, F-036, F-037, F-038, FL-20]

  - id: D-273
    sujet: 'Ce que les bots font d''eux-mêmes'
    choix: 'Précise D-223. Environ une ou deux fois par jour, un compte fictif que le joueur ne connaît pas lui envoie une invitation (E-09 « en attente »), qui attend dans P-04 (F-028) ; jamais plus de 3 n''attendent à la fois. Environ 1 fois sur 2, un nouvel ami envoie un court premier message dans les 10 min qui suivent l''amitié (D-071) ; ensuite, environ une fois par jour en tout, un ami commence une discussion. Chaque ami publie environ un post et une story par jour, à des heures au hasard ; les posts des comptes fictifs qui ne sont pas ses amis remplissent le reste du fil (D-269). Environ une fois par semaine, un ami identifie le joueur dans un de ses posts (D-061). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : le réseau paraît vivant sans jamais déborder le joueur.'
    impacte: [F-009, F-022, F-028, F-036, F-037, F-038, P-04, P-08, FL-20]

  - id: D-274
    sujet: 'La miniature d''une notification'
    choix: 'Règle la question de F-022. Dans P-04, un tap sur la miniature du post d''un like, d''un commentaire ou d''une identification ne fait rien, comme sur le reste de la ligne (D-238). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : rien de plus à dessiner.'
    impacte: [F-022, P-04]

  - id: D-275
    sujet: 'La vie des bots : un travail de fond, avec les features du joueur'
    choix: 'Règle le manque de FL-18 : aucune feature n''écrivait les posts que le fil montre. La vie des bots (FL-20) n''a ni page ni feature à elle. Chaque geste d''un bot est celui d''un joueur, fait par le téléphone avec la même feature : publier un post ou une story (F-051), liker (F-016), commenter (F-030), identifier (F-048), inviter (F-034), écrire un message (F-041) ; les features qui le montrent le lisent (F-009, F-022, F-036, F-037, F-038). Un bot qui accepte une invitation reste décrit par F-034 (FL-19). Les comptes fictifs se déduisent de leur @, les mêmes pour les mêmes lettres (D-258) : rien ne les écrit. La forme du travail de fond (rattrapage au retour, D-272) revient à la conception système.'
    raison: 'Choix du propriétaire, le 2026-12-08 : le joueur ne voit les bots qu''à travers ces features ; une feature sans page ne se dessinerait ni ne se testerait.'
    impacte: [F-009, F-016, F-022, F-030, F-034, F-036, F-041, F-048, F-051, FL-18, FL-20]

  - id: D-276
    sujet: 'Les posts d''un compte bloqué'
    choix: 'Règle la question de F-009 et complète D-190 pour le joueur. Dès que le joueur bloque un compte (F-078), ses posts et ses stories n''apparaissent plus chez lui : ni dans le fil (F-009), ni dans la recherche de posts (F-052), ni dans la rangée de stories (F-036). Sur « Ajouter un ami » (P-11), le compte reste visible avec « Bloqué », gris et désactivé (D-190). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : un compte bloqué disparaît, comme s''il n''existait plus.'
    impacte: [F-009, F-036, F-052, F-078, FL-20]

  - id: D-277
    sujet: 'Plusieurs messages de suite'
    choix: 'Règle la question de F-038 et précise D-270. Un message, une photo ou un post envoyé à un ami avant qu''il ait répondu repousse sa réponse : le bot attend le dernier envoi, puis répond une seule fois, ou pas du tout, comme le dit D-270 ; son délai part de ce dernier envoi. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : l''ami répond comme une personne, une fois qu''on a fini d''écrire.'
    impacte: [F-019, F-038, F-041, F-042, FL-20]

  - id: D-278
    sujet: 'Le minuteur de couleur sur P-36'
    choix: 'Précise D-075 et D-259. Tant que P-36 est ouverte, qu''elle couvre l''appli à la fin du temps gratuit ou que le joueur l''ait ouverte depuis P-20, le minuteur de couleur (E-14) s''arrête, comme sur P-27 : ses cycles n''avancent pas. Après l''achat, l''appli est aussi grise qu''au moment où P-36 s''est ouverte. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : le joueur ne fait pas défiler, il n''y a rien à griser ; il lit une offre, que P-36 se soit ouverte d''elle-même ou depuis P-20.'
    impacte: [F-024, F-083, E-14, P-20, P-36, FL-21]

  - id: D-279
    sujet: 'Fin du temps gratuit pendant que P-36 est ouverte depuis P-20'
    choix: 'Précise D-259. Le temps passé sur P-36 ouverte depuis P-20 compte dans le temps gratuit (D-253). S''il finit pendant qu''elle est ouverte, P-36 ne se ferme pas et devient celle de la fin du temps gratuit : la croix disparaît, « Tes 30 minutes gratuites sont passées. » s''affiche au-dessus du titre, et sur Android le geste retour quitte l''appli. Il ne reste qu''à acheter ou à restaurer l''achat. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : la page reste la même, et la fin du temps gratuit n''ouvre aucun chemin autour de l''achat.'
    impacte: [F-083, P-20, P-36, D-259, FL-21]

  - id: D-280
    sujet: 'Le déblocage suit le store, à chaque ouverture'
    choix: 'Précise D-253 et D-259. À chaque ouverture, l''appli demande au store, sans rien afficher, si le jeu est acheté avec le compte App Store ou Google Play du téléphone, partage familial compris. Un achat trouvé débloque le jeu sans P-36 ni geste du joueur, par exemple sur un nouveau téléphone ou après une réinstallation ; un paiement en attente (P-36.c) que le store a confirmé depuis aussi. Un achat remboursé reverrouille le jeu : si le temps gratuit est passé, P-36 couvre l''appli comme à sa fin, rien du jeu n''est perdu, et un nouvel achat le débloque. Sans réponse du store, par exemple sans réseau, le téléphone garde le dernier état connu (E-19) : le jeu reste jouable hors ligne (D-220). « Restaurer l''achat » (F-084) reste pour demander tout de suite. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : un joueur qui a payé n''a rien à refaire, et le jeu ne reste pas débloqué pour qui s''est fait rembourser.'
    impacte: [F-083, F-084, E-19, P-36, P-36.c, D-253, FL-21]

  - id: D-281
    sujet: 'Fin d''une story pendant que l''appli est ouverte'
    choix: 'Précise D-079 et D-234, et remplace la dernière phrase de D-079 (« Ouverte juste après sa fin, elle montre P-10.b ; son cercle disparaît au chargement suivant »). Quand une story atteint sa fin, 24 h après sa publication, elle disparaît aussitôt, sans geste du joueur, même si P-08 ou P-09 est ouverte. Si c''était la dernière story en cours de son auteur, son rond quitte la rangée de P-08, et le cercle autour de sa photo disparaît dans la liste de P-08 et en haut de P-09 ; sinon son rond reste, vert tant qu''une des stories qui restent n''est pas vue (D-081). Un rond touché mène donc toujours à une story en cours. Seule exception, celle de D-234 : la story en cours de lecture sur P-10 est lue jusqu''au bout, puis n''est plus proposée. Appli en arrière-plan ou fermée, les stories finies sont parties au retour (D-272). La règle vaut aussi pour les stories du joueur (D-282). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : le reste de la vie des bots se voit aussitôt (D-265, D-272), et le joueur ne touche jamais un rond qui ne mène à rien.'
    impacte: [F-036, E-12, P-08, P-09, P-10, D-079, D-234, FL-22]

  - id: D-282
    sujet: 'Revoir sa story, et qui l''a vue'
    choix: 'Règle la question de F-036. Tant que le joueur a une story en cours, le rond « Ta story » de P-08 porte un cercle. Un tap sur sa photo lit ses stories en cours sur P-10, de la plus ancienne à la plus récente, comme celles d''un ami (D-081), avec en bas « Vue par » et le nombre d''amis qui les ont vues ; un tap dessus montre ces amis, avec leur photo et leur pseudo. Le nombre grandit à mesure que ses amis les regardent (D-271), aussitôt si l''appli est ouverte (D-272). Le joueur qui revoit sa story ne compte pas dans « Vue par ». Le petit + ouvre toujours la création avec Story présélectionnée (F-026.a) ; sans story en cours, le rond entier l''ouvre, comme aujourd''hui. À sa fin, sa story disparaît avec sa liste « Vue par » (D-234, D-281). À dessiner : le cercle de « Ta story », la lecture de sa story avec « Vue par », et la liste des amis qui l''ont vue. F-026 et F-036 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-08 : les bots regardent déjà ses stories (D-271) ; le joueur le voit enfin, et la fin de sa story se voit.'
    impacte: [F-026, F-026.a, F-036, E-12, P-08, P-10, FL-22]

  - id: D-283
    sujet: 'Ordre des ronds de la rangée des stories'
    choix: 'Règle la question de F-036. Dans la rangée de P-08, après « Ta story », viennent d''abord les amis qui ont une story pas encore vue (cercle vert), puis ceux dont toutes les stories sont vues (cercle gris) ; dans chaque groupe, l''ami qui a publié le plus récemment vient d''abord. L''ordre est refait à chaque arrivée sur P-08, jamais sous les yeux du joueur : un rond qui passe au gris reste à sa place jusque-là, et un rond qui reçoit une nouvelle story repasse au vert sans bouger. Pendant que P-08 est ouverte, un ami qui n''avait pas de rond et publie une story prend la première place (D-272). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-08 : les stories pas encore vues sont celles que le joueur cherche, et rien ne bouge sous son doigt.'
    impacte: [F-036, P-08, FL-22]

  - id: D-284
    sujet: 'Sa propre story : cercle revu, aucune vue, plusieurs stories, ami retiré'
    choix: 'Précise D-282. Une fois que le joueur a revu sa story, le cercle de « Ta story » passe au gris, comme celui d''un ami (D-078) ; une nouvelle story le remet au vert. Tant qu''aucun ami ne l''a vue, P-10 montre en bas « Pas encore vue », sans rien à toucher, à la place de « Vue par » ; au premier ami qui la voit, il devient « Vue par 1 ». « Vue par » compte chaque story à part : pendant la lecture d''une story, le nombre et la liste (P-37) sont ceux des amis qui ont vu celle-ci. Un ami retiré (F-077) ou bloqué (F-078) quitte aussitôt la liste, et le nombre baisse d''un.'
    raison: 'Choix du propriétaire, le 2026-12-08 : sa story se lit comme celle d''un ami, et la liste ne montre que ses amis du moment.'
    impacte: [D-282, F-036, P-08, P-10, P-37, FL-22]

  - id: D-285
    sujet: 'Prompt 9 : sa propre story dessinée'
    choix: 'Le design montre D-282 et D-284. Dans Chat.dc.html, tant que le joueur a une story en cours, le rond « Ta story » de P-08 porte un cercle, vert puis gris une fois revue, et garde le petit + qui ouvre la création avec Story présélectionnée (F-026.a) ; sans story en cours, le rond entier l''ouvre. Un tap sur la photo lit sa story sur P-10, avec « Ta story » et son ancienneté en haut, et en bas « Vue par » et le nombre d''amis, ou « Pas encore vue ». Un tap sur « Vue par » met la story en pause et ouvre le nouveau panneau P-37 « Vue par » : le nombre en titre, puis la photo et le pseudo de chaque ami, le dernier venu en haut ; la croix ou un tap sur le fond le ferme, et l''image en cours repart. La maquette montre une story publiée il y a 1 h et vue par 5 amis ; une story partagée depuis la création part de « Pas encore vue », et ses vues arrivent une à une. P-08.b montre aussi le petit + de « Ta story ». Nouvel ID : P-37. F-026 et F-036 ne portent plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-026, F-036, P-08, P-08.b, P-10, P-37]
```

```yaml
  - id: D-286
    sujet: 'Changer la durée du cycle en cours de cycle'
    choix: 'Précise D-076. Le temps déjà passé dans le cycle en cours (E-14, D-075) est gardé, et la nouvelle durée vaut pour ce cycle : il reste la nouvelle durée moins ce temps. S''il a déjà atteint la nouvelle durée, le cycle se termine aussitôt et l''appli perd un cran de couleur (10 %, F-024) ; le cycle suivant dure la nouvelle durée. Par exemple, à 1 min 30 dans un cycle de 2 min, passer à 1 min termine le cycle tout de suite ; passer à 30 min laisse 28 min 30. Le gris ne monte jamais de plus d''un cran d''un coup. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : le temps passé dans l''appli compte toujours, quelle que soit la durée choisie.'
    impacte: [D-076, F-024, F-060, E-14, P-17, FL-23]

  - id: D-287
    sujet: 'Les fenêtres du téléphone comptent comme le jeu'
    choix: 'Précise D-075 et D-253. Quand l''appli ouvre une fenêtre du système (la feuille de partage, F-019.c ; la fenêtre photo du téléphone, F-042 et F-058, D-210, D-369 ; le déverrouillage, F-063, D-176 ; la fenêtre du store, P-36.a), le minuteur de couleur (E-14) et le temps gratuit (E-19) continuent de compter, comme sur les pages de l''appli, sauf là où ils sont déjà arrêtés (P-27, D-261 ; P-36 pour le minuteur, D-278). Seuls l''arrière-plan et la fermeture de l''appli les arrêtent. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : le joueur est toujours occupé par le jeu ; seul le fait de poser le téléphone arrête le compte.'
    impacte: [D-075, D-253, F-024, F-083, E-14, E-19, FL-21, FL-23]

  - id: D-288
    sujet: 'Les couleurs reviennent après 4 h sans jouer'
    choix: 'Précise D-075 et D-278. Quand l''appli revient au premier plan ou s''ouvre après au moins 4 h d''affilée sans être ouverte au premier plan (en arrière-plan, fermée, téléphone éteint), le minuteur de couleur (E-14) repart de zéro, quel que soit le gris : cycle 1, 0 % de gris, couleurs partout, comme après « Réinitialiser » (F-061). La durée du cycle choisie reste. Cela se fait avant que la première page se montre, sans message. Les 4 h se mesurent à l''heure du téléphone, depuis le moment où l''appli a quitté le premier plan, que E-14 garde. Cela vaut aussi quand P-36 couvrait l''appli : après l''achat, l''appli est alors en couleur. Sur P-17, une ligne grise toujours visible sous le minuteur dit « Les couleurs reviennent après 4 h sans jouer. » (F-059). À dessiner : cette ligne. F-059 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-09 : une vraie pause est récompensée, et chaque retour après une pause commence en couleur.'
    impacte: [D-075, D-278, F-024, F-059, F-061, E-14, P-17, FL-23]

  - id: D-289
    sujet: 'Prompt 9 : la ligne des 4 h dessinée'
    choix: 'Le design montre D-288. Dans Profile.dc.html, la carte « Minuteur » de P-17 se termine, sous les segments, la durée du cycle et « Réinitialiser », par un trait fin puis une ligne grise qui dit « Les couleurs reviennent après 4 h sans jouer. » Elle est toujours visible, à tous les niveaux de gris, noir et blanc compris, et aussi sur les états P-17.a, P-17.b et P-17.c. Aucun nouvel ID. F-059 ne porte plus design_a_mettre_a_jour.'
    raison: 'Choix du propriétaire, le 2026-12-09 : la ligne fait partie du minuteur, et la carte reste la même quoi qu''il arrive à ses posts. Le design correspond au registre (prompt 9).'
    impacte: [F-059, P-17, P-17.a, P-17.b, P-17.c]

  - id: D-290
    sujet: 'États de chargement et d''erreur du panneau Vue par'
    choix: 'La liste « Vue par » de P-37 (F-036) suit D-043 et D-067, comme les listes d''amis de P-24 et P-28 : un anneau centré dans la liste pendant que les photos des amis se dessinent (D-224), puis un message sur place avec « Réessayer » si elle échoue (D-239). Pas de nouvel artboard.'
    raison: 'Choix du propriétaire, le 2026-12-09 : P-37 est une liste d''amis comme les autres ; seul l''emplacement change, comme pour D-036.'
    impacte: [F-036, P-37]

  - id: D-291
    sujet: 'Publier : le post part tout de suite, même si l''art n''est pas prêt'
    choix: 'Précise D-120 et D-239. Le toucher de « Partager dans le fil » ou « Partager en story » (F-051) enregistre le post ou la story tout de suite sur le téléphone, sans attente ni échec. Sur P-13.c, la vraie photo se change en art généré dès qu''il est prêt (D-224), puis l''Accueil affiche « Post publié. » ou Messages « Story publiée. » (D-031). Si le dessin de l''art échoue, pas de fondu : l''Accueil ou Messages s''ouvre avec son toast, et le post est dessiné par le fil comme les autres (P-03.a, P-03.b), la story par P-10 (P-10.a, P-10.b). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : rien n''échoue sans réseau ; seul l''affichage de l''art peut attendre ou rater, et il se rattrape là où le post se montre.'
    impacte: [D-120, D-239, F-051, P-13.c, P-03.d, P-08.b, FL-24]

  - id: D-292
    sujet: 'Amis proches : choix grisé tant que la liste est vide'
    choix: 'Règle la question de F-072. Sur P-26, tant que la liste d''amis proches (E-09 « ami proche », D-060) est vide, la ligne « Amis proches » est grisée et ne se coche pas ; « Modifier la liste » reste actif et ouvre P-28. Si le joueur décoche tous ses amis proches sur P-28 alors que « Amis proches » est choisi, l''audience repasse à « Amis » quand P-28 se ferme, et « Amis proches » est grisé. Pareil pour un post et une story (D-059). À dessiner : la ligne « Amis proches » grisée sur P-26. F-050 et F-072 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-09 : un post « Amis proches » sans ami proche ne serait vu par personne ; le choix ne s''offre que quand il a un sens.'
    impacte: [F-050, F-072, P-26, P-28, E-09, FL-24]

  - id: D-293
    sujet: 'Identifier des personnes : tous ses amis, et rien de plus pour eux'
    choix: 'Règle les questions de F-048. La liste de P-24 montre tous les amis du joueur (E-09 « ami »), et seulement eux, quel que soit leur nombre ; la recherche filtre parmi eux. Sans ami, elle dit « Aucun ami trouvé. ». Les 8 amis du design ne sont qu''un exemple. Un ami identifié est un compte fictif : aucune notification n''est écrite pour lui, car seul le joueur en a ; D-061 ne vaut que quand un bot identifie le joueur (D-273). L''ami identifié réagit au post comme les autres amis qui peuvent le voir (D-271), ni plus ni moins. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : comme dans un vrai réseau, on identifie ses amis ; être identifié ne change pas ce que fait un bot.'
    impacte: [F-048, F-051, P-24, E-08, E-09, D-061, FL-24]

  - id: D-294
    sujet: 'Légende : 500 caractères au plus'
    choix: 'Règle la question de F-047. La légende d''un post ou d''une story fait 500 caractères au plus : la saisie s''arrête à 500, sans compteur ni message, comme le lieu à 60 (D-157). Elle part en charabia à la publication (D-118). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : une légende courte, qui tient sur l''écran du fil.'
    impacte: [F-047, P-13, FL-24]

  - id: D-295
    sujet: 'Choisir un album : les albums du téléphone'
    choix: 'Règle la question de F-045. Un tap sur « Récents » de P-12 ouvre la liste des albums de la galerie du téléphone (Récents, Favoris, Captures d''écran… : ceux que le téléphone donne, D-254). En choisir un ne montre plus que ses photos et ses vidéos dans la grille, et son nom remplace « Récents » ; la sélection en cours reste. À dessiner : la liste des albums. F-045 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-09 : retrouver une photo dans une grande galerie, comme dans les vrais réseaux.'
    impacte: [F-045, P-12, FL-24]

  - id: D-296
    sujet: 'Prendre une photo : l''appareil photo du téléphone'
    choix: 'Règle les questions de F-046. Le bouton appareil photo de P-12 et « Ouvrir l''appareil photo » de P-12.a (F-046.a) ouvrent l''appareil photo du téléphone, une fenêtre du système non dessinée (D-197), qui ne prend que des photos (D-165). La photo prise devient la photo du post ou de la story, et son art se prépare aussitôt (D-224, D-232) ; annuler ramène à P-12 sans rien changer. Le téléphone demande une fois l''accès à l''appareil photo, par sa propre fenêtre. S''il est refusé, P-12 montre, comme P-12.b, « Accès à l''appareil photo refusé » avec un bouton qui ouvre les réglages du téléphone (« paramètres » sur Android, D-199). Le temps passé dans l''appareil photo compte comme le jeu (D-287). À dessiner : l''état accès à l''appareil photo refusé, pour l''iPhone et pour Android. F-046 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-09 : l''appareil photo du téléphone est celui que le joueur connaît, et l''appli n''a rien à dessiner pour la prise de vue.'
    impacte: [F-046, F-046.a, P-12, P-12.a, D-197, FL-24]

  - id: D-297
    sujet: '« Vue par » : un ami décoché des amis proches y reste'
    choix: 'Précise D-146 et D-284. Quand le joueur décoche un ami de sa liste d''amis proches (F-072) pendant qu''une de ses stories « Amis proches » est en cours, cet ami ne la voit plus (D-146) ; s''il l''avait déjà vue, il reste dans « Vue par » (P-37) et le nombre ne baisse pas. Seuls un ami retiré (F-077) ou bloqué (F-078) quittent la liste (D-284). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : « Vue par » dit qui a vu la story ; cet ami l''a vue et reste un ami.'
    impacte: [F-036, F-072, E-12, P-37, D-146, D-284, FL-22]

  - id: D-298
    sujet: 'Prompt 9 : albums, appareil photo refusé et « Amis proches » grisé dessinés'
    choix: 'Le design montre D-292, D-295 et D-296. Dans Compose.dc.html, un tap sur « Récents » de P-12 ouvre le nouveau panneau P-38 « Albums », qui monte du bas comme les panneaux de P-13 : chaque album du téléphone avec sa vignette, son nom et son nombre de photos et vidéos, l''album choisi coché en vert ; un tap en choisit un et ferme le panneau ; son nom remplace « Récents », la grille ne montre que ses photos et ses vidéos, et la sélection reste. La maquette montre 4 albums : Récents, Favoris, Vidéos et Captures d''écran. Accès à l''appareil photo refusé : P-12 garde l''aperçu, les boutons et la grille ; entre les boutons et la grille, un bandeau gris « Accès à l''appareil photo refusé » · « Pour prendre une photo, autorise fake scrolling à utiliser l''appareil photo dans les réglages du téléphone. » avec le bouton vert « Ouvrir les réglages ». Les photos restent choisissables, et le bandeau reste tant que le joueur est sur P-12. États P-12.d (iPhone) et P-12.e (Android : « paramètres » et « Ouvrir les paramètres », D-199). Sur P-26, tant que la liste d''amis proches est vide, « Amis proches » et sa phrase sont gris, sa case est grisée et ne se coche pas ; la phrase ne change pas. État P-26.a, avec « Amis » choisi et « Aucun ami proche » à droite de « Modifier la liste ». Dans la maquette, fermer P-28 avec une liste vide alors que « Amis proches » est choisi repasse l''audience à « Amis ». Nouveaux IDs : P-12.d, P-12.e, P-26.a et P-38. F-045, F-046, F-050 et F-072 ne portent plus design_a_mettre_a_jour.'
    raison: 'Choix du propriétaire, le 2026-12-09 : le bandeau laisse la galerie utilisable, le panneau suit les autres panneaux de la création, et « Aucun ami proche » dit déjà pourquoi le choix est grisé. Le design correspond au registre (prompt 9).'
    impacte: [F-045, F-046, F-050, F-072, P-12, P-12.d, P-12.e, P-26, P-26.a, P-38, FL-24]

  - id: D-299
    sujet: 'Fin du temps gratuit pendant une fenêtre du téléphone'
    choix: 'Précise D-259 et D-287. Quand les 30 min gratuites finissent pendant qu''une fenêtre du système est ouverte par-dessus l''appli (l''appareil photo, D-296 ; la fenêtre photo du téléphone, D-210 ; la feuille de partage, F-019.c ; le déverrouillage, D-176), l''appli ne la ferme pas : le joueur la finit, et ce qu''il y fait reste, par exemple la photo prise devient celle du post (D-296). À son retour dans l''appli, P-36 couvre déjà la page en cours ; après l''achat, la page revient telle qu''elle était, avec ce qu''il a fait dans la fenêtre (D-259). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : le joueur garde ce qu''il était en train de faire, et rien n''est perdu.'
    impacte: [F-083, F-019, F-044, F-046, F-058, F-063, P-36, D-259, D-287, FL-21]

  - id: D-300
    sujet: 'Albums : seulement ceux qui ont des photos, et aussitôt'
    choix: 'Précise D-295 et D-298. Le panneau P-38 ne liste que les albums du téléphone qui ont au moins une photo ou une vidéo, comme la galerie du téléphone : le joueur ne choisit jamais un album vide, et P-12 n''a pas d''état « album vide ». P-38 n''a ni état de chargement ni état d''erreur : comme la grille de P-12, il s''affiche aussitôt, car le téléphone donne ses albums sans attendre (D-254). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : comme sur le téléphone, et rien de plus à dessiner.'
    impacte: [F-045, P-38, P-12, FL-24]

  - id: D-301
    sujet: 'Le chinois s''écrit dans la police du téléphone'
    choix: 'Précise D-233. Quand le téléphone est en chinois simplifié, les textes de l''interface prennent la police chinoise du téléphone (PingFang SC sur iPhone, Noto Sans CJK SC sur Android) : l''appli n''embarque pas de police chinoise. Les chiffres et les identifiants gardent la police de l''appli (TK-23). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-09 : l''appli reste légère, et chaque téléphone montre le chinois qu''il sait déjà bien afficher.'
    impacte: [D-233]

  - id: D-302
    sujet: 'Texte d''aide lisible, éléments éteints pâles'
    choix: 'Précise D-130. Le texte d''aide d''un champ vide (« Écris une légende… », « Rechercher », « Ajouter un commentaire… ») prend le gris des textes secondaires (TK-03, 6,5:1 sur blanc). Un bouton ou une option qu''on ne peut pas toucher (« Publier » d''un commentaire vide, « Suivant » sans photo choisie, « Amis proches » grisé, « Restaurer l''achat » pendant un achat) reste gris pâle (TK-11, 3,5:1) pour se voir éteint : le contraste de D-130 ne compte pas un élément éteint. F-047 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design montre l''aide de la légende en TK-03.'
    raison: 'Choix du propriétaire, le 2026-12-09 : ce qu''on doit lire se lit bien, et ce qui est éteint se voit éteint.'
    impacte: [D-130, F-047]

  - id: D-303
    sujet: 'Les petits écarts du design ne sont pas redessinés'
    choix: 'Les écarts du design que liste docs/design-system.yaml (une valeur vue une seule fois, ou presque égale à un token, comme un titre de 30 px à côté de 28 px) ne sont pas redessinés : l''appli prend le token le plus proche que donne la liste. Le prompt 15 refait la liste quand le design change.'
    raison: 'Choix du propriétaire, le 2026-12-09 : des différences que personne ne voit ne valent pas une passe de dessin.'
    impacte: [D-130]

  - id: D-304
    sujet: 'Un dégradé sombre sous le texte blanc posé sur l''art'
    choix: 'Précise D-130 et D-086. Un dégradé sombre monte du bas de chaque post plein écran (P-03, P-16, P-30) et de chaque story (P-10), derrière le pseudo, la légende, les compteurs et le texte écrits en blanc : ce texte reste lisible sur tout art généré, même clair. Le reste de l''image n''est pas assombri. F-020 et F-036 portent design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design le montre ; le prompt 15 lui donne alors son token.'
    raison: 'Choix du propriétaire, le 2026-12-09 : le texte de l''appli garde son contraste (D-130) quel que soit l''art.'
    impacte: [D-130, D-086, F-020, F-036, P-03, P-16, P-30, P-10]

  - id: D-305
    sujet: 'Le texte blanc d''une story : dégradé en haut, mots en bas'
    choix: 'Précise D-304 pour la story (P-10). Le pseudo, l''heure et la croix sont en haut : un dégradé sombre descend du haut derrière eux, aussi sombre que celui du bas. Les mots d''une story quittent le milieu de l''image et descendent en bas, sur le dégradé du bas, comme la légende d''un post ; sur sa propre story, « Vue par » ou « Pas encore vue » est dessous. Le milieu de l''image n''est pas assombri.'
    raison: 'Choix du propriétaire, le 2026-12-10 : le texte blanc de la story se lit sur tout art (D-130), et la story suit la même règle que le post.'
    impacte: [D-304, D-130, F-036, P-10]

  - id: D-306
    sujet: 'Prompt 9 : dégradé sous le texte blanc et texte d''aide redessinés'
    choix: 'Le design montre D-302, D-304 et D-305. Un dégradé sombre (TK-94) monte du bas de chaque post plein écran, derrière les compteurs, le pseudo et la légende : P-03 (Main.dc.html et les planches Etat-P03-fil-chargement, Etat-P03-fil-erreur, Etat-P13-publication-succes), P-16 (Search.dc.html), P-30 (Chat.dc.html). Sur la story P-10 (Chat.dc.html, Etat-P10-story-chargement, Etat-P10-story-erreur), un dégradé descend du haut derrière le pseudo et l''heure, et celui du bas porte les mots de la story et « Vue par ». Le texte d''aide d''un champ vide est en TK-03 sur tous les écrans, dont « Écris une légende… » (planche Etat-P26-amis-proches-vide) ; celui d''un champ désactivé reste en TK-11. F-020, F-036 et F-047 ne portent plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-020, F-036, F-047, P-03, P-10, P-16, P-30, D-302, D-304, D-305]

  - id: D-307
    sujet: 'Recherche : un point sur une ligne, toujours 18 posts'
    choix: 'Règle la question de F-052 et précise D-139. Le téléphone ramène le texte saisi à sa forme simple, sans majuscules, sans accents, sans espaces au début ni à la fin : « Vralo », « vralo » et « vralo » suivi d''un espace donnent les mêmes résultats. Il en tire une graine, qui place un point sur une ligne où chaque post a aussi sa place, d''après la graine de ses médias (E-04). Un post proche est un post proche de ce point sur la ligne. Les résultats sont toujours 18 posts, du plus proche au plus loin : d''abord les posts du jeu assez proches que le joueur peut voir (D-088), les siens compris (D-223), jamais ceux d''un compte bloqué (D-276) ; puis, pour arriver à 18, des posts de comptes fictifs inconnus que le téléphone invente pour ce mot (D-221, D-224). Le même mot donne toujours les mêmes posts. P-15.b « Aucun résultat » ne peut plus arriver : il est retiré (ids_retires), et son artboard Etat-P15-recherche-vide est à retirer du design. F-052 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond. Ce qui range les posts sur la ligne, et la distance au-delà de laquelle un post du jeu est trop loin, restent ouverts dans F-052. Brancher le jeu sur une réserve de vidéos en ligne est la question Q-07.'
    raison: 'Choix du propriétaire, le 2026-12-10 : une recherche montre toujours des posts, comme un vrai réseau ; le mot est un point sur une ligne, et les posts proches de ce point sortent.'
    impacte: [F-052, E-13, P-15, P-15.b, D-087, D-139]

  - id: D-308
    sujet: 'Tendances : 6 mots par jour, un nombre de posts inventé'
    choix: 'Règle la question de F-053 et précise D-089 et D-158. Les 6 tendances de P-14 (F-053.a) changent une fois par jour, à minuit à l''heure du téléphone : 6 mots tirés des posts que garde le téléphone, les mêmes toute la journée. Le nombre de posts de chacune est inventé : un grand nombre qui fait vrai (« 24,1 k posts »), toujours le même pour le même mot, et qui classe les tendances. Ses 3 bandes de couleur sont les couleurs principales de l''art des premiers résultats de ce mot (D-307). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-10 : des tendances qui font vrai, comme sur un vrai réseau.'
    impacte: [F-053, F-053.a, E-13, P-14, D-089, D-158]

  - id: D-309
    sujet: 'Recherche : rien n''est gardé quand on la quitte'
    choix: 'Précise D-089. Quitter la Recherche par le menu du bas (F-025) puis y revenir rouvre P-14 avec un champ vide : rien de la dernière recherche n''est gardé. Vider le champ ramène sur P-14 les mêmes 8 suggestions qu''avant ; de nouvelles ne sont tirées qu''à la prochaine ouverture de la Recherche. Le texte saisi (E-13) reste en mémoire et n''est jamais écrit. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-10.'
    impacte: [F-052, F-053, E-13, P-14, P-15, D-089]

  - id: D-310
    sujet: 'Recherche : la couleur du mot range les posts, surtout des comptes inconnus'
    choix: 'Règle la question de F-052 et précise D-307. La ligne de D-307 est celle des couleurs : la graine du mot lui donne une couleur, et chaque post a sa place sur la ligne d''après la couleur principale de son art, tirée de la graine de ses médias (E-04). Les posts dont l''art est surtout de la couleur du mot viennent d''abord : une recherche de « vralo » montre une grille d''images aux couleurs proches. Un post du jeu n''entre dans les résultats que si sa couleur principale est très proche de celle du mot, souvent quelques-uns seulement ; des posts de comptes fictifs inconnus, inventés pour ce mot (D-307), complètent les 18. Chercher, c''est surtout découvrir de nouveaux comptes, comme sur un vrai réseau. L''écart de couleur exact se règle à la construction. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-10 : des résultats qui vont ensemble, et une recherche qui fait découvrir des comptes. Tous ces comptes sont des bots et le téléphone dessine tout l''art (D-220, D-224).'
    impacte: [F-052, E-04, P-15, D-307, D-308]

  - id: D-311
    sujet: 'Pas de vidéos en ligne dans la première version'
    choix: 'Règle la question Q-07. La première version ne télécharge ni vidéo ni photo d''internet : le jeu reste hors ligne (D-220) et le téléphone dessine tout l''art (D-224). La recherche suit D-307 et D-310 sur les posts que le jeu dessine. Brancher le jeu sur une réserve de vidéos en ligne pourra être revu après la sortie.'
    raison: 'Choix du propriétaire, le 2026-12-10 : une réserve en ligne changerait tout le jeu (réseau, serveur, droits sur les vidéos, données qui quittent le téléphone).'
    impacte: [D-220, D-224, D-307, F-052]

  - id: D-312
    sujet: 'Prompt 9 : la recherche sans état « Aucun résultat »'
    choix: 'Le design montre D-307. La planche Etat-P15-recherche-vide (P-15.b, retiré) est retirée du design, et les planches suivantes du canevas remontent d''une place. Sur la planche Recherche (Search.dc.html), le mot saisi est ramené à sa forme simple avant de choisir les résultats : « Vralo », « vralo » et « vrâlo » donnent les mêmes 18 posts. Les 3 bandes de chaque tendance de P-14 suivent la même forme simple, et ont donc les couleurs de ses résultats (D-308). P-15 garde son chargement (P-15.a) et son erreur (P-15.c). F-052 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9).'
    impacte: [F-052, F-053, P-14, P-15, D-307, D-308]
  - id: D-313
    sujet: 'FL-26 : un champ du profil non modifié garde son charabia'
    choix: 'Précise D-098. Sur P-19, « Enregistrer » ne change en un nouveau charabia que le pseudo ou la description que le joueur a modifiés ; un champ laissé tel qu''il était prérempli garde son charabia. Par exemple, le joueur change seulement sa description : son pseudo reste « Vralo mizé ». Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5, FL-26) : le pseudo ne change pas sans que le joueur y touche.'
    impacte: [F-056, P-19, E-01, D-098]
  - id: D-314
    sujet: 'FL-26 : la photo de profil de départ'
    choix: 'À la création du profil (F-070), le téléphone tire une graine au hasard et dessine la photo de profil du joueur en art généré (E-04, D-224), unique, comme celles des comptes fictifs. Le rond de sa photo n''est donc jamais vide, sur P-17 comme sur ses posts, ses commentaires et ses messages. Le joueur la change quand il veut sur P-18 (F-058). Le design ne change pas : il montre déjà une image au départ.'
    raison: 'Choix du propriétaire (prompt 5, FL-26) : chaque joueur a une photo unique dès le début, sans rien de neuf à dessiner.'
    impacte: [F-070, F-058, E-01, E-04, P-17, FL-18]
  - id: D-315
    sujet: 'FL-26 : la nouvelle photo de profil attend son art'
    choix: 'Précise D-091 et D-232. Après le choix d''une photo dans la fenêtre photo du téléphone (F-058, D-210), P-18 se ferme et P-17 montre la vraie photo nette environ 1 s, et plus longtemps tant que son art n''est pas prêt ; puis l''art la remplace, comme sur P-13.c (D-291). Si le dessin de l''art échoue, l''ancienne photo de profil revient et P-18 se rouvre sur P-18.a, « Cette image n’a pas pu être utilisée. Choisis-en une autre. » ; rien n''est gardé de la photo choisie. Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5, FL-26) : le rond n''est jamais vide, et l''échec réutilise l''état déjà dessiné.'
    impacte: [F-058, P-17, P-18, P-18.a, E-01, E-04, D-091]
  - id: D-316
    sujet: 'FL-26 : ouvrir un de ses posts depuis le Profil'
    choix: 'Règle la question de F-062. Toucher un post de la grille « Tes posts » de P-17 l''ouvre en plein écran, comme un résultat de recherche sur P-16 (D-049) : like, commentaires, enregistrement et partage comme dans le fil, et glisser vers le haut ou le bas passe à ses autres posts, du plus récent au plus ancien, les suivants chargés par lots (D-155). La flèche retour, ou le geste retour d''Android, ramène à P-17, la grille telle quelle. Les tuiles ne sont plus « non cliquables ». À dessiner : la page du post ouvert depuis le Profil ; sa page et sa feature ou sa variante viennent avec le dessin (prompt 9). F-062 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire (prompt 5, FL-26) : le joueur peut revoir ses posts, leurs likes et les commentaires des bots.'
    impacte: [F-062, P-17, P-16, F-009, D-049, D-155]
  - id: D-317
    sujet: 'Prompt 9 : les posts suivants du post ouvert depuis le Profil'
    choix: 'Précise D-316. Sur P-39, quand le joueur glisse au-delà du dernier de ses posts déjà chargés, les suivants se chargent comme dans le fil (F-009) : anneau et « Chargement des posts suivants… » en bas, puis ses posts suivants ; s''ils ne peuvent pas être lus, « Les posts suivants n’ont pas pu être chargés. » avec « Réessayer » (D-032). Ce sont les mots et les états du fil : rien de neuf à dessiner.'
    raison: 'Choix du propriétaire (prompt 9) : le même comportement et les mêmes mots que le fil.'
    impacte: [F-009, F-009.b, F-062, P-39, D-155]
  - id: D-318
    sujet: 'Prompt 9 : le post ouvert depuis le Profil'
    choix: 'Le design montre D-316. Sur la planche Profil (Profile.dc.html), un tap sur une tuile de « Tes posts » ouvre ce post en plein écran par-dessus P-17, le menu du bas restant visible : l''image du post, la photo et le pseudo du joueur, la légende, le like (et le double tap), les commentaires, l''enregistrement et le partage, avec les panneaux P-05, P-06 et P-07, comme sur P-16. Glisser, la molette ou les flèches du clavier passent à ses autres posts, avec une résistance au premier et au dernier ; la flèche retour ou la touche Échap ramènent à P-17, la grille telle quelle. Choix du propriétaire : c''est une page à part, P-39 « Profil — post ouvert », et non P-16 ouverte depuis le Profil. Nouvelles variantes F-009.b (ses posts, à partir de celui qu''on a touché, D-317) et F-010.b (par-dessus la grille, retour vers P-17). Dans la maquette, l''image du post est floutée comme sa tuile, à la place de son art (D-224). F-062 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9). Une page à part garde son retour vers P-17 et peut changer sans toucher la Recherche.'
    impacte: [F-062, F-009, F-010, P-17, P-39, D-316]
  - id: D-319
    sujet: 'FL-27 : revoir ses collections dans le Profil'
    choix: 'Le Profil (P-17) gagne une partie « Enregistrés » : les collections du joueur (E-07), et dans chacune les posts qu''il y a enregistrés (F-018). À dessiner : la partie « Enregistrés » ; sa page et sa feature ou sa variante viennent avec le dessin (prompt 9). F-018 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire (prompt 5, FL-27) : un post enregistré doit pouvoir se revoir.'
    impacte: [F-018, P-17, E-07]
  - id: D-320
    sujet: 'FL-27 : le nom d''une nouvelle collection'
    choix: 'Règle la question de F-031. « Nouvelle collection » (P-06) ouvre un champ pour le nom de la collection. Le nom tapé devient du charabia à la création, émojis gardés, comme tout texte tapé dans le jeu (D-098, D-118) ; le message « Enregistré dans … » dit ce charabia. Le bouton pour créer reste gris tant que le nom est vide ou fait seulement d''espaces, comme « Publier » d''un commentaire (F-030). À la création, le post y est enregistré aussitôt, ou y est déplacé s''il était dans une autre collection (D-057). Remplace le nom automatique « Collection N ». À dessiner : le champ du nom dans P-06. F-031 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire (prompt 5, FL-27) : le joueur nomme ses collections, et le nom suit la règle du charabia.'
    impacte: [F-031, F-018, P-06, E-07, D-118]
  - id: D-321
    sujet: 'FL-27 : la rangée « Envoyer à » du panneau Partager'
    choix: 'Précise D-246. Tant que le joueur n''a aucun ami, la rangée « Envoyer à » de P-07 (F-019.a) est cachée : le panneau ne montre que « Partager ailleurs » (F-019.c). Avec des amis, la rangée les range par derniers échanges, le plus récent d''abord, dans l''ordre des discussions de P-08 (F-037). À dessiner : P-07 sans la rangée. F-019 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire (prompt 5, FL-27) : un nouveau joueur n''a aucun ami (FL-18), et les amis avec qui il parle le plus viennent en premier.'
    impacte: [F-019, F-019.a, P-07, E-09, E-10, D-246]
  - id: D-322
    sujet: 'FL-27 : « Partager ailleurs » annulé'
    choix: 'Précise D-058 et D-242. Si le joueur ferme la feuille de partage du téléphone sans choisir d''appli, rien ne se passe : ni « Partagé. », ni un partage de plus dans le nombre de partages du post (E-03). Le message et le partage compté n''arrivent que quand une appli a été choisie. Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5, FL-27) : le compteur ne compte que les vrais partages.'
    impacte: [F-019, F-019.c, E-03, D-058, D-242]
  - id: D-323
    sujet: 'FL-27 : l''image partagée d''un carrousel ou d''une vidéo'
    choix: 'Précise D-242. « Partager ailleurs » (F-019.c) envoie une seule image fixe, en art généré (D-224) : celle que le joueur voit au moment du toucher, l''image en cours d''un carrousel ou l''instant d''une vidéo. Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5, FL-27) : une image fixe se prépare vite, et c''est celle qu''il regardait.'
    impacte: [F-019, F-019.c, E-04, D-242]
  - id: D-324
    sujet: 'Revoir, renommer et supprimer ses collections'
    choix: 'Précise D-319 et règle la première question de F-018. Le Profil (P-17) a deux onglets, « Tes posts » et « Enregistrés » ; « Enregistrés » montre une carte par collection, et un tap ouvre ses posts en grille (F-085). Sur une collection, « ⋯ » propose « Renommer » et « Supprimer la collection », avec une confirmation (F-086) ; ses posts ne sont alors plus enregistrés. « Favoris » se renomme mais ne se supprime jamais : P-06 a toujours au moins une collection (D-161). Un post se retire de sa collection en l''ouvrant, par son signet, comme partout (D-057). Une collection renommée garde sa couleur (D-160).'
    raison: 'Choix du propriétaire (prompt 9) : des onglets comme dans les applis connues, et des collections qu''on peut ranger.'
    impacte: [F-018, F-085, F-086, P-17, P-40, P-41, E-07, D-160, D-161]
  - id: D-325
    sujet: 'Un post enregistré dont l''auteur est bloqué'
    choix: 'Règle la deuxième question de F-018 et complète D-276. Tant que le joueur bloque un compte (F-078), les posts de ce compte qu''il avait enregistrés sont cachés de leur collection (F-085), de sa carte et de son nombre de posts ; ils restent enregistrés et reviennent s''il le débloque (F-079). Le design ne change pas.'
    raison: 'Choix du propriétaire : un compte bloqué disparaît, comme s''il n''existait plus (D-276), sans rien perdre si le joueur change d''avis.'
    impacte: [F-018, F-085, F-078, F-079, E-07, D-276]
  - id: D-326
    sujet: 'Longueur du nom d''une collection'
    choix: 'Règle la question de F-031. Le nom tapé d''une collection fait 24 caractères au plus, à la création (F-031) comme au renommage (F-086) ; un compteur « n/24 » est sous le champ, comme celui du pseudo sur P-19, et on ne peut pas taper plus.'
    raison: 'Choix du propriétaire : assez pour un nom court, qui tient sur une carte.'
    impacte: [F-031, F-086, E-07]
  - id: D-327
    sujet: 'Prompt 9 : les collections du Profil, le nom d''une collection, la rangée « Envoyer à »'
    choix: 'Le design montre D-319 à D-321, D-324 et D-326. Nouvelles pages : P-40 « Profil — collection » (ses posts en grille, avec P-40.a vide, P-40.b chargement et P-40.c erreur), P-41 « Profil — panneau Collection » (Renommer, Supprimer la collection et sa confirmation), P-42 « Profil — post enregistré ouvert », et P-07.b « Partager sans ami », la rangée « Envoyer à » cachée. Nouvelles features F-085 « Revoir ses posts enregistrés » et F-086 « Renommer ou supprimer une collection » ; nouvelles variantes F-009.c et F-010.c. Choix du propriétaire : P-42 est une page à part, et non P-39 ouverte depuis une collection ; une collection se charge comme « Tes posts » : anneau, erreur avec « Réessayer », lots au défilement. Dans la maquette, « Favoris » a déjà 5 posts enregistrés, et la rangée « Envoyer à » commence par l''ami de la discussion la plus récente de P-08. F-018, F-019 et F-031 ne portent plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9). Une page à part garde son retour vers P-40 et peut changer sans toucher les posts du joueur.'
    impacte: [F-018, F-019, F-031, F-085, F-086, F-009, F-010, P-07, P-17, P-40, P-41, P-42]
  - id: D-328
    sujet: 'Rangée « Envoyer à » figée tant que le panneau Partager est ouvert'
    choix: 'Précise D-321. Pendant que P-07 est ouvert, la rangée « Envoyer à » (F-019.a) ne change pas : un ami qui écrit au joueur (FL-20) n''y remonte pas, et un bot qui accepte une invitation (FL-19) n''y entre pas ; sur P-07.b, elle reste cachée. Le nouvel ordre et le nouvel ami se voient à la prochaine ouverture du panneau. Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5 relancé sur FL-19 et FL-20) : un tap envoie tout de suite ; rien ne bouge sous le doigt, et le joueur n''envoie jamais à un autre ami que celui qu''il visait.'
    impacte: [F-019, F-019.a, P-07, P-07.b, D-321, FL-19, FL-20]
  - id: D-329
    sujet: 'Retirer un ami : rien à prévoir de son côté'
    choix: 'Règle la question de F-077. Un ami est toujours un compte fictif joué par le téléphone (D-220, D-225) : il n''a pas d''écran, et rien n''est à prévoir pour ce qu''il verrait si sa conversation était ouverte au moment du retrait. Seul compte ce que voit le joueur (F-077, D-186). Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5 relancé sur FL-20) : la question venait de l''appli en ligne, avec de vraies personnes des deux côtés.'
    impacte: [F-077, D-186, D-220, FL-20]
  - id: D-330
    sujet: 'Accepter ou refuser : seulement les invitations reçues qui attendent'
    choix: 'Règle la question de F-022 et de F-028. Dans « Activité » (P-04), « Accepter » et « Refuser » ne sont que sur les invitations que le joueur a reçues et qui attendent encore (E-09 « en attente »). Une invitation déjà acceptée ou refusée n''a plus ces boutons, et une demande que le joueur a envoyée (E-09 « demandé ») ne les a jamais. Le design ne change pas.'
    raison: 'Choix du propriétaire (prompt 5 relancé sur FL-19 et FL-20) : c''est déjà ce que fait l''appli, qui n''a qu''un joueur (D-225).'
    impacte: [F-022, F-028, E-09, P-04, FL-19, FL-20]
  - id: D-331
    sujet: 'Onglet « Enregistrés » : les cartes tout de suite, leurs tuiles attendent l''art'
    choix: 'Règle le constat #80 du contrôle. Sur l''onglet « Enregistrés » de P-17 (F-085), les cartes des collections s''affichent tout de suite : leur couleur (D-160), leur nom et leur nombre de posts sont sur le téléphone (D-239). Seules leurs 4 tuiles attendent l''art de leurs posts (D-224) : chacune reste à la couleur de la collection tant que son art n''est pas prêt, et la garde si son dessin échoue. L''onglet n''a ni anneau ni message d''erreur ; P-17.b et P-17.c restent les états de « Tes posts » (F-062). Le design ne change pas.'
    raison: 'Choix du propriétaire : ce qui est déjà sur le téléphone s''affiche sans attendre ; seule l''image peut tarder ou échouer.'
    impacte: [F-085, P-17]
  - id: D-332
    sujet: 'Les onglets du Profil sont le sélecteur de Publier'
    choix: 'Règle le constat #81 du contrôle et précise D-303 et D-324. Les deux onglets de P-17, « Tes posts » et « Enregistrés », sont le même sélecteur que « Fil d''actualité / Story » de Publier (UI-14) : son fond gris clair (TK-09), ses mots de 15 px (TK-28), sa hauteur d''au moins 44 pt (TK-67), avec en plus une petite icône devant chaque mot (variante « avec-icone » d''UI-14). Le gris un peu plus foncé, les mots de 14 px et la hauteur de 40 px du dessin sont des écarts (docs/design-system.yaml) : ils ne sont pas redessinés. Le design ne change pas.'
    raison: 'Choix du propriétaire : un seul sélecteur dans toute l''appli, et la différence ne se voit pas.'
    impacte: [P-17, F-062, F-085, D-303, D-324]
  - id: D-333
    sujet: 'Google Play : le jeu suit le programme Play Games Level Up'
    choix: 'Règle la question Q-08. Le jeu s''inscrit au programme Play Games Level Up de Google Play, s''il en suit les règles sans changer ce qu''il est (D-220). Sur Google Play, l''achat qui débloque le jeu (F-083) paie alors 15 % de commission plus 5 % de frais de facturation, au lieu de 20 % plus 5 %. Une règle de Level Up qui demanderait de changer le jeu revient au propriétaire comme une nouvelle question. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-11 : une vente à 2,99 € en France rapporte alors environ 1,99 € sur Google Play au lieu de 1,87 €.'
    impacte: [D-253, F-083]
  - id: D-334
    sujet: 'Rien n''est mesuré dans la première version'
    choix: 'Règle la question Q-09 et précise D-220. La première version n''envoie aucune mesure : ni combien de joueurs atteignent la fin des 30 min gratuites (D-253), ni ce qu''ils font sur P-36. Le jeu est jugé sur les chiffres de l''App Store et de Google Play : téléchargements, ventes, remboursements, notes et rétention. Le taux d''achat est le nombre de ventes divisé par le nombre de téléchargements. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-11 : rien ne quitte le téléphone (D-220).'
    impacte: [D-220, D-253, F-083, P-36]
  - id: D-335
    sujet: 'Pas de vente en Chine continentale ; le chinois simplifié reste'
    choix: 'Règle la question Q-10 et précise D-233. Le jeu n''est pas proposé sur l''App Store de Chine continentale, où un jeu payant ou avec un achat intégré demande un numéro d''approbation du gouvernement ; Google Play n''y est pas disponible. Le chinois simplifié reste l''une des cinq langues (D-233), pour les joueurs sinophones des autres pays. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-11 : le numéro d''approbation demande un éditeur chinois, hors de portée d''un fondateur seul.'
    impacte: [D-233, D-253]
  - id: D-336
    sujet: 'FL-27 : « Partager ailleurs » attend l''art du post'
    choix: 'Règle la question de F-019 et le constat #85 du contrôle ; précise D-242 et D-323. Sur le panneau Partager (P-07, P-07.b), tant que l''art de l''image à l''écran n''est pas prêt (D-224), la ligne « Partager ailleurs » (F-019.c) est grisée et ne fait rien au toucher ; elle s''active dès qu''il est prêt, panneau ouvert. Si son dessin échoue, elle reste grisée jusqu''à la fermeture du panneau, sans message ; une nouvelle ouverture du panneau le redessine. « Envoyer à » (F-019.a) reste actif : l''ami reçoit le post, que sa conversation dessine elle-même (P-09). À dessiner : la ligne « Partager ailleurs » grisée sur P-07. F-019 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Recommandé sur pilote automatique : la feuille de partage du téléphone ne s''ouvre jamais sans image à envoyer, et le joueur voit tout de suite que le partage n''est pas encore possible, comme « Amis proches » grisé (D-292).'
    impacte: [F-019, F-019.c, P-07, P-07.b, D-242, D-323, FL-27]
    auto:
      statut: a_revoir
      question: 'Quand l''image d''un post n''est pas encore prête, ou n''a pas pu être dessinée, que se passe-t-il si le joueur veut l''envoyer vers une autre appli ?'
      options: ['Ligne grisée : « Partager ailleurs » reste gris et ne fait rien tant que l''image n''est pas prête, puis s''allume tout seul ; si l''image n''a pas pu être dessinée, il reste gris jusqu''à la prochaine ouverture du panneau', 'Attente puis message : le joueur touche « Partager ailleurs », un petit rond tourne jusqu''à ce que l''image soit prête ; si elle n''a pas pu être dessinée, un message lui propose de réessayer']
  - id: D-337
    sujet: 'Prompt 9 : « Partager ailleurs » grisé sur le panneau Partager'
    choix: 'Le design montre D-336. Nouvel état P-07.c « « Partager ailleurs » grisé » (planche Etat-P07-partager-image-en-attente) : le panneau Partager avec la rangée « Envoyer à » active, et la ligne « Partager ailleurs » en gris pâle (texte et icône TK-11, bord TK-08), sans effet au toucher. Un seul dessin pour l''art pas encore prêt et pour le dessin échoué, que le joueur voit de la même façon (D-336). Sur P-07.b, la ligne grisée est la même, seule sous le titre : pas de planche à part. F-019 ne porte plus design_a_mettre_a_jour.'
    raison: 'Le design correspond au registre (prompt 9). Recommandé sur pilote automatique : le joueur voit la même ligne grise avec ou sans amis, et elle reprend le gris des éléments éteints, comme « Amis proches » grisé (P-26.a, D-292, D-302).'
    impacte: [F-019, F-019.a, F-019.c, P-07, P-07.b, P-07.c, D-336, FL-27]
    auto:
      statut: a_revoir
      question: 'Pour montrer « Partager ailleurs » en gris quand l''image du post n''est pas encore prête, faut-il un dessin du panneau avec des amis, et un autre sans amis ?'
      options: ['Un seul dessin : le panneau avec la rangée d''amis et la ligne grise ; sans amis, le joueur voit la même ligne grise, seule sous le titre', 'Deux dessins : un avec la rangée d''amis, un autre sans amis, pour voir les deux panneaux tels quels']
  - id: D-338
    sujet: 'FL-28 : le thème change vraiment l''icône du téléphone'
    choix: 'Règle la question de F-066 et précise D-004 et D-103. Toucher un thème sur P-23 (F-066) change tout de suite l''aperçu de P-23 (F-002.b) et l''icône de l''appli sur l''écran d''accueil du téléphone, sur iPhone comme sur Android, sans bouton « Enregistrer ». Sur iPhone, le téléphone montre alors sa propre fenêtre, qui dit que l''icône a changé, avec « OK » : une fenêtre du système, non dessinée (D-197). Toucher le thème déjà choisi ne fait rien. « Effacer mes données » (F-063) remet le thème Noir, sur l''écran d''accueil aussi (D-243). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : P-23 annonce une « Nouvelle icône de l''appli » ; le joueur s''attend à la voir sur son écran d''accueil, comme dans les applis qui proposent plusieurs icônes.'
    impacte: [F-066, F-002, F-002.b, F-063, P-23, E-17, D-004, D-103, D-197, FL-28]
    auto:
      statut: a_revoir
      question: 'Quand le joueur choisit une couleur d''icône dans « Interface de l''appli », l''icône du jeu change-t-elle aussi sur l''écran d''accueil de son téléphone ?'
      options: ['Oui, sur l''écran d''accueil : l''icône du jeu prend la couleur choisie ; sur iPhone, le téléphone affiche un petit message pour le dire', 'Seulement dans le jeu : la couleur choisie se voit dans le jeu, mais l''icône de l''écran d''accueil reste noire']
  - id: D-339
    sujet: 'FL-28 : l''icône de P-36 suit le thème choisi'
    choix: 'Précise D-338. L''icône de l''appli en haut de P-36 (F-083) prend le thème choisi sur P-23 (F-002), comme celle de l''écran d''accueil. Le design ne change pas : P-36 y est dessinée avec le thème Noir, celui de départ.'
    raison: 'Recommandé sur pilote automatique : le joueur voit partout la même icône que sur son écran d''accueil.'
    impacte: [F-002, F-083, P-36, E-17, D-338, FL-28]
    auto:
      statut: a_revoir
      question: 'Sur la page qui débloque le jeu, l''icône du jeu prend-elle la couleur choisie par le joueur ?'
      options: ['Oui : la page montre l''icône de la couleur choisie, la même que sur l''écran d''accueil', 'Non : la page montre toujours l''icône noire']
  - id: D-340
    sujet: 'FL-28 : un compte débloqué redevient un compte inconnu'
    choix: 'Précise D-190, D-276 et D-325. Après « Débloquer » sur P-32 (F-079), le compte redevient un compte fictif que le joueur ne connaît pas : ses posts reviennent dans le fil et dans la recherche de posts, ceux que le joueur avait enregistrés reviennent dans leur collection (D-325), et un de ses posts envoyé dans une conversation se montre de nouveau à la place de « Ce post n’est plus disponible. » (D-153). Sur « Ajouter un ami » (P-11), il retrouve « Ajouter » (F-034), et il peut de nouveau inviter le joueur, comme tout compte inconnu (D-273). Ce que le blocage a effacé ne revient pas : l''amitié, la conversation, les likes, les commentaires, les identifications et les invitations (D-190). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : débloquer annule le blocage sans rendre l''amitié (D-190), et le compte vit ensuite comme les autres comptes fictifs.'
    impacte: [F-079, F-009, F-052, F-085, F-019, F-034, E-09, P-32, P-11, D-153, D-190, D-273, D-276, D-325, FL-20, FL-28]
    auto:
      statut: a_revoir
      question: 'Quand le joueur débloque un compte, que devient ce compte ?'
      options: ['Un compte comme les autres : ses posts reviennent dans le fil et la recherche, le joueur peut l''ajouter de nouveau, et ce compte peut de nouveau l''inviter ; l''amitié et la conversation effacées ne reviennent pas', 'Visible mais muet : ses posts reviennent et le joueur peut l''ajouter, mais ce compte n''invite plus jamais le joueur de lui-même']
  - id: D-341
    sujet: 'FL-29 : une vidéo tourne en boucle, sans pause ni son'
    choix: 'Règle la question de F-011. Une vidéo (F-011), seule ou dans un carrousel (F-012), tourne en boucle tant qu''elle est à l''écran, sans son. Rien ne l''arrête ni ne la déplace : un tap ne fait rien, deux taps likent le post (F-016.a), et sa ligne de progression ne se fait pas glisser. Aucun bouton de son ni de pause n''est dessiné ; l''art généré (D-224) n''a pas de son, comme l''aperçu de P-12 (D-168). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : c''est ce que le design dessine (« aucune pause dessinée », ligne qu''on ne fait pas glisser), et une vidéo courte qui tourne seule va avec un fil qu''on fait défiler ; le tap reste au double tap qui like.'
    impacte: [F-011, F-012, F-016.a, P-03, FL-29]
    auto:
      statut: a_revoir
      question: 'Sur une vidéo du fil, le joueur peut-il la mettre en pause, avancer dedans, ou entendre un son ?'
      options: ['Comme dessiné : la vidéo tourne en boucle, sans son, et rien ne l''arrête ; deux taps likent le post', 'Pause au toucher : un tap arrête la vidéo, un autre la relance, toujours sans son (à dessiner)', 'Avec un son : la vidéo a un son inventé par le jeu, avec un bouton pour le couper (à dessiner)']
  - id: D-342
    sujet: 'FL-29 : une vidéo qui revient à l''écran repart du début'
    choix: 'Précise D-170. Une vidéo ne joue que quand son post est à l''écran. Quand le joueur passe au post suivant, elle s''arrête ; quand il revient sur son post, ou que l''appli revient du fond ou que P-36 se ferme, elle repart du début, sa ligne de progression vide (F-011). Un carrousel (F-012) revu reste sur l''image où le joueur l''a laissé, comme le dessine la maquette ; si c''est une vidéo, elle repart du début (D-170). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : la même règle que dans un carrousel (D-170), et le joueur voit toujours une vidéo entière.'
    impacte: [F-011, F-012, F-009, D-170, P-03, FL-29]
    auto:
      statut: a_revoir
      question: 'Quand le joueur revient sur une vidéo qu''il a déjà commencé à regarder, où reprend-elle ?'
      options: ['Au début : la vidéo repart de zéro, comme une vidéo d''un carrousel', 'Là où il l''a laissée : la vidéo reprend où elle en était']
  - id: D-343
    sujet: 'FL-29 : les posts de @fakescrolling sont des posts comme les autres'
    choix: 'Précise D-021 et D-022. Un carrousel de pause (F-012.a) ou un post Inspire / Expire (F-014), signé @fakescrolling, a les mêmes actions qu''un autre post, comme le dessine le fil : like et double tap (F-016), commentaires (F-017), enregistrement (F-018) et partage (F-019). Enregistré, il est dans sa collection et s''ouvre sur P-42 ; envoyé à un ami, il s''ouvre sur P-30 ; il y garde ses phrases ou son cercle animé. L''interrupteur de P-23 (F-067) ne cache que les carrousels de pause du fil, pas ceux déjà enregistrés ou envoyés. Ces posts ne sortent jamais dans la recherche (D-307), qui range les posts par la graine de leurs médias (E-04). F-012.a et F-014 sont aussi sur P-30 et P-42. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le design dessine la colonne d''actions et ses compteurs sur ces posts, et le joueur n''a pas à apprendre une exception.'
    impacte: [F-012.a, F-014, F-016, F-017, F-018, F-019, F-067, F-052, P-30, P-42, D-021, D-022, D-307, FL-27, FL-29]
    auto:
      statut: a_revoir
      question: 'Les posts du jeu lui-même (les carrousels de pause et les posts Inspire / Expire) peuvent-ils être likés, commentés, enregistrés et partagés ?'
      options: ['Oui, comme tout post : le joueur peut les liker, les commenter, les ranger dans une collection et les envoyer à un ami', 'Non : ces posts n''ont ni cœur, ni bulle, ni signet, ni flèche ; on ne peut que les regarder (à redessiner)']
  - id: D-344
    sujet: 'FL-29 : la tuile d''une vidéo ou d''un carrousel montre sa première image'
    choix: 'Dans les grilles et les cartes qui montrent un post en petit (résultats de P-15, « Tes posts » et « Enregistrés » de P-17, P-40, la carte d''un post reçu sur P-09, D-162), un post vidéo ou carrousel montre sa première image, immobile, sans marque de vidéo ni de carrousel, comme une photo. Un carrousel de pause montre sa première phrase sur son fond pastel, un post Inspire / Expire son cercle immobile. Le design ne change pas : ses tuiles sont des images floutées, à la place de leur art (D-224).'
    raison: 'Recommandé sur pilote automatique : le design dessine toutes les tuiles de la même façon, et une grille immobile reste calme ; le post s''ouvre en entier au toucher.'
    impacte: [F-011, F-012, F-012.a, F-014, F-054, F-062, F-075, F-085, P-09, P-15, P-17, P-40, D-162, FL-29]
    auto:
      statut: a_revoir
      question: 'Dans une grille de petits carrés (recherche, Profil, collection), comment se montre un post vidéo ou un post à plusieurs images ?'
      options: ['Sa première image, immobile, sans signe : comme une photo, il s''ouvre en entier au toucher', 'Avec un petit signe : un triangle pour une vidéo, des carrés empilés pour plusieurs images (à dessiner)']
  - id: D-345
    sujet: 'FL-29 : vidéos et carrousels sur toutes les pages d''un post'
    choix: 'Corrige le registre (prompt 5, FL-29). Un post ouvert depuis la recherche (P-16), une conversation (P-30), le Profil (P-39) ou une collection (P-42) se comporte comme un post du fil (D-049, D-163, D-318, D-327) : une vidéo y tourne comme dans le fil (F-011, D-341, D-342), un carrousel s''y fait défiler (F-012, D-167, D-170). F-011 et F-012 sont aussi sur P-16, P-30, P-39 et P-42. Dans la maquette, ces pages montrent une image floutée à la place de l''art (D-224). Le design ne change pas.'
    raison: 'Erreur du registre : F-011 et F-012 ne listaient que P-03, alors que D-049, D-163, D-318 et D-327 disent que ces pages se comportent comme le fil.'
    impacte: [F-011, F-012, P-16, P-30, P-39, P-42, FL-29]
  - id: D-346
    sujet: 'FL-30 : un ami envoie parfois un post'
    choix: 'Précise D-273 et D-275. Environ 1 fois sur 4, la discussion qu''un ami commence de lui-même (D-273) s''ouvre par un post qu''il envoie au joueur au lieu d''un message (F-019.a, fait par le bot comme le dit D-275) : un post récent du fil, d''un compte fictif ou d''un autre ami, que le joueur peut voir (D-088), jamais un des siens. Il arrive comme un message (D-085, D-272) : une carte à gauche dans P-09 (D-162), qui s''ouvre sur P-30 (F-075, D-163). Le design ne change pas : la conversation de la maquette en montre une.'
    raison: 'Recommandé sur pilote automatique : la maquette dessine des posts envoyés par l''ami, F-075 ouvre un post reçu, et le réseau paraît plus vivant (D-223) sans écrire plus souvent au joueur.'
    impacte: [F-019, F-075, F-037, F-038, P-09, D-273, D-275, FL-20, FL-30]
    auto:
      statut: a_revoir
      question: 'Un ami peut-il, de lui-même, envoyer un post au joueur dans leur conversation ?'
      options: ['Oui, de temps en temps : environ une fois sur quatre, un ami qui écrit le premier envoie un post du fil au lieu d''un message, que le joueur ouvre en grand', 'Non : seuls les posts que le joueur envoie apparaissent dans les conversations ; le post envoyé par l''ami, dans la maquette, n''est qu''un exemple']
  - id: D-347
    sujet: 'FL-30 : commentaires, enregistrement et partage d''un post ouvert depuis une conversation'
    choix: 'Règle la question de F-075 et précise D-163. Sur P-30, la bulle, le signet et la flèche ouvrent P-05, P-06 et P-07 par-dessus le post, comme sur P-16 ; à leur fermeture, P-30 revient telle quelle, et « Enregistré dans … », « Envoyé à … » ou « Partagé. » s''affiche en bas du post pendant 2 s, comme sur les autres pages d''un post (FL-27). Ces panneaux sont déjà dessinés : la maquette de Messages ne les relie pas, et le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : D-163 dit déjà ce que font ces boutons et les panneaux sont dessinés ; les relier dans la maquette de Messages ne montrerait rien de nouveau.'
    impacte: [F-075, F-017, F-018, F-019, P-30, P-05, P-06, P-07, D-163, FL-27, FL-30]
    auto:
      statut: a_revoir
      question: 'Quand le joueur ouvre en grand un post reçu dans une conversation, faut-il dessiner aussi les commentaires, l''enregistrement et le partage qui s''ouvrent par-dessus ?'
      options: ['Non, pas besoin : ces boutons marchent comme partout ailleurs, et leurs panneaux sont déjà dessinés', 'Oui : la maquette de Messages ouvre aussi ces panneaux par-dessus le post (à dessiner)']
  - id: D-348
    sujet: 'Prompt 5 : le carrousel du joueur garde tous ses médias'
    choix: 'Règle la question de F-012 et précise D-167. Un post du joueur à plusieurs médias est un carrousel (F-012) de toutes les photos et vidéos qu''il a choisies sur P-12, de 2 à 10, dans l''ordre de leurs numéros (F-044), avec un point par média. « 3 à 5 » ne vaut que pour les carrousels que le téléphone invente pour les amis et les comptes fictifs (F-051 joué par le téléphone, D-269, D-273). Le design ne change pas : la maquette dessine un carrousel inventé, et ses points suivent le nombre de médias.'
    raison: 'Recommandé sur pilote automatique : le joueur a choisi et numéroté ses médias, il s''attend à tous les retrouver, dans cet ordre ; en couper trahirait son choix.'
    impacte: [F-012, F-044, F-051, D-167, FL-24, FL-29]
    auto:
      statut: a_revoir
      question: 'Quand le joueur publie un post avec plusieurs photos ou vidéos, le post les montre-t-il toutes quand on le fait défiler ?'
      options: ['Toutes, dans l''ordre choisi : de 2 à 10, exactement celles qu''il a choisies', 'Seulement les 5 premières : comme les posts des amis, qui en ont 3 à 5']
  - id: D-349
    sujet: 'Prompt 5 : la story du joueur passe tous ses médias, une vidéo dure son temps'
    choix: 'Règle la question de F-036 et précise D-167. Une story du joueur passe sur P-10 toutes les photos et vidéos qu''il a choisies sur P-12, de 1 à 10, dans l''ordre de leurs numéros (F-044), avec une barre de progression par média. Une photo dure 5 s, comme une image de la story d''un ami. Une vidéo dure sa propre longueur, 1 min au plus (D-169), une seule fois et sans son (D-341), puis la story passe au média suivant ; si le téléphone demande moins d''animations, elle reste immobile le même temps (D-130). Un tap à droite ou à gauche passe au média suivant ou précédent, comme pour une photo. La story d''un ami garde 2 ou 3 images de 5 s. Le design ne change pas : P-10 dessine une barre par image.'
    raison: 'Recommandé sur pilote automatique : le joueur retrouve dans sa story tout ce qu''il a choisi, dans l''ordre, et voit chaque vidéo en entier, comme dans le fil (D-170, D-342).'
    impacte: [F-036, F-044, F-051, P-10, D-167, FL-22, FL-24]
    auto:
      statut: a_revoir
      question: 'Quand le joueur publie une story avec plusieurs photos ou vidéos, que voit-on en la regardant, et combien de temps dure une vidéo ?'
      options: ['Tout, dans l''ordre, et une vidéo dure son vrai temps : chaque photo 5 s, chaque vidéo jusqu''à sa fin (1 min au plus)', 'Tout, dans l''ordre, et une vidéo dure 5 s comme une photo : la story reste rapide, mais on ne voit que le début des vidéos', 'Seulement 3 images de 5 s : comme les stories des amis, le reste n''est pas montré']
  - id: D-350
    sujet: 'L5-02 (#93) : deux taps likent aussi un post ouvert depuis une conversation'
    choix: 'Précise D-163. Sur P-30 « Messages — post ouvert », deux taps sur l''image likent le post (F-016.a), comme sur P-03, P-16, P-39 et P-42 : grand cœur animé, sans animation si le téléphone demande moins d''animations (D-130), et jamais de like retiré. F-016.a a P-30 dans ses pages et P-30 liste F-016.a ; FL-29 et FL-30 le disaient déjà. Le design ne change pas : le cœur animé est celui du fil, déjà dessiné.'
    raison: 'Recommandé sur pilote automatique : D-163 dit que le like marche sur P-30 « comme sur P-16 », et D-343 compte déjà le double tap parmi les actions d''un post envoyé ; un geste qui marche sur tous les posts sauf celui-ci surprendrait le joueur.'
    impacte: [F-016, F-016.a, P-30, D-163, FL-29, FL-30]
    auto:
      statut: a_revoir
      question: 'Quand le joueur ouvre un post qu''un ami lui a envoyé dans une conversation, peut-il le liker en tapant deux fois sur l''image, comme dans le fil ?'
      options: ['Oui, comme partout : deux taps likent le post, avec le grand cœur animé', 'Non, seulement avec le bouton cœur : deux taps ne font rien sur ce post', 'Oui, et la maquette des messages est redessinée pour le montrer : un dessin de plus à faire']
```

```yaml
  - id: D-351
    sujet: 'Étape 6 : quand un post inventé est gardé'
    choix: 'Précise D-269, D-307 et D-343. Un post que le téléphone invente (celui d''un compte fictif inconnu dans le fil, D-269, ou pour un mot de recherche, D-307, et le carrousel de pause ou le post Inspire / Expire de @fakescrolling, D-343) n''est pas gardé tant que le joueur n''y touche pas : la recherche le recompose à l''identique à partir du mot, et le fil en invente d''autres à la prochaine ouverture. Il est gardé sur le téléphone, en entier (auteur, médias, légende, compteurs, phrases et fonds d''un carrousel de pause, couleur d''un Inspire / Expire), dès que le joueur le like (F-016), le commente (F-030), l''enregistre (F-018) ou le partage (F-019), ou qu''un ami le lui envoie (D-346). Il le reste jusqu''à « Effacer mes données » (F-063), même si le joueur retire ensuite son like ou son enregistrement. Les posts du joueur et ceux de ses amis sont gardés dès leur publication (F-051). Le même mot redonne donc les mêmes posts, avec ce que le joueur y a fait (D-307). États : SM-E-03. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : ce que le joueur a liké, enregistré ou envoyé ne doit jamais changer ni disparaître, et garder chaque post montré remplirait le téléphone à mesure que le fil défile sans fin (D-269).'
    impacte: [E-03, F-009, F-016, F-018, F-019, F-030, F-052, D-269, D-307, D-343, D-346, FL-20, FL-25, FL-27, FL-29, FL-30]
    auto:
      statut: a_revoir
      question: 'Le jeu invente des posts de comptes inconnus, dans le fil et dans la recherche. Quand le téléphone les garde-t-il pour de bon ?'
      options: ['Dès que le joueur y touche (like, commentaire, enregistrement, envoi) : ces posts-là ne changent plus jamais ; les autres sont oubliés, et le fil en invente de nouveaux à la prochaine ouverture', 'Toujours : chaque post montré est gardé et le fil se retrouve tel quel, mais le téléphone se remplit à mesure que le joueur fait défiler', 'Jamais en entier : le téléphone refait le post à partir de son hasard à chaque fois et ne garde que ce que le joueur y a fait ; une mise à jour du jeu pourrait changer un post enregistré']

  - id: D-352
    sujet: 'Étape 6 : les gestes attendus des bots'
    choix: 'Précise D-255, D-264 et D-270 à D-273. Chaque geste qu''un bot doit faire plus tard est noté à l''avance sur le téléphone, avec son moment tiré au hasard, dans la nouvelle entité E-20 « Geste attendu » : accepter une demande d''ami (D-264), répondre (D-270), liker ou commenter un post du joueur, regarder sa story ou y répondre, liker son commentaire (D-271), l''inviter, lui écrire le premier, publier un post ou une story, l''identifier, lui envoyer un post (D-273, D-346). À son moment, appli ouverte, le geste est joué aussitôt (D-265) ; appli en arrière-plan, fermée ou couverte par P-36, il l''est au retour, daté de son moment (D-255, D-272). Il est alors effacé. Un geste est annulé, jamais joué, quand ce qui l''appelait n''est plus : demande annulée (F-034.a, D-256), compte bloqué (F-078), ami retiré pour ses gestes d''ami (F-077), réponse remplacée par celle d''un envoi plus récent (D-277), « Effacer mes données » (F-063). Le moment où le bot accepte, que FL-19 demandait dans E-09, est ce geste. États : SM-E-20. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : un geste noté avec son heure ne se perd pas appli fermée, arrive à la même heure quoi qu''il arrive, et une demande annulée ou un compte bloqué ne peut plus rien faire (D-190, D-256).'
    impacte: [E-09, E-20, F-016, F-019, F-028, F-030, F-034, F-036, F-041, F-042, F-051, F-063, F-077, F-078, FL-19, FL-20, FL-22, FL-28]
    auto:
      statut: a_revoir
      question: 'Quand un ami du jeu doit faire quelque chose plus tard (accepter une invitation, répondre, liker un post), le téléphone note-t-il chaque geste à l''avance avec son heure ?'
      options: ['Oui, chaque geste est noté avec son heure : rien ne se perd appli fermée, et un geste annulé (demande annulée, compte bloqué) n''arrive jamais', 'Non, le téléphone recalcule les gestes à chaque ouverture à partir du hasard : moins de choses gardées, mais une mise à jour du jeu pourrait changer l''heure d''un geste déjà prévu']

  - id: D-353
    sujet: 'Étape 6 : ce que gardent les entités'
    choix: 'Accompagne les diagrammes d''états de la Conception système (SM-E-03 à SM-E-20). Rien ne change pour le joueur. (1) Les nombres de posts, d''amis et de likes reçus du profil (E-01) se comptent à partir de E-03, E-09 et E-06 (D-159) : F-016, F-034 et F-051 n''écrivent pas E-01. (2) Les nombres de likes, de commentaires, d''enregistrements et de partages d''un post sont gardés dans E-03 et changés par F-016, F-030, F-018, F-031, F-086 et F-019, « Partager ailleurs » compris (D-322). (3) Un post, une story, une relation et une conversation renvoient au @ de leur compte au lieu d''en copier le pseudo et la photo, comme un commentaire et un message : le pseudo et la photo du moment se voient partout (D-249, D-258). (4) Le brouillon d''un post ou d''une story est l''état Brouillon de E-03 et E-12, et ses médias celui de E-04, en mémoire seulement (D-135) : F-044 à F-050 et F-068 l''écrivent, F-051 le publie. (5) E-03 garde le moment de sa publication ; E-12, si le joueur a revu sa story (D-284). (6) Le téléphone ne garde qu''une photo de profil : l''ancienne graine est effacée quand l''art de la nouvelle est prêt, et reste si son dessin échoue (D-315). (7) Le message cité d''un message (E-11) est un renvoi au message de la même conversation, effacé seulement avec elle. (8) Les 6 tendances du jour sont gardées dans E-13 avec leur date, jusqu''au premier passage sur P-14 d''un autre jour (D-308) ; le texte saisi et les suggestions restent en mémoire (D-309). (9) Débloquer (F-079) efface la relation (E-09) : le compte redevient inconnu (D-340). (10) Un paiement en attente n''est pas gardé dans E-19 : le store le redit à chaque ouverture (D-280). (11) « Arrêté » n''est pas un champ de E-14 : le minuteur compte quand l''appli est au premier plan sur une page de F-024 et que P-36 n''est pas ouverte (D-075, D-278). (12) Supprimer une collection (F-086) retire l''enregistrement de ses posts et baisse leur nombre d''enregistrements ; un post enregistré d''un compte bloqué se cache par l''état de sa relation (SM-E-09), sans rien changer à E-07 (D-325). Opérations corrigées : F-031 lit E-07 et écrit E-03 ; F-040 lit E-11 ; F-052 et F-053 écrivent E-13 ; F-058 lit E-01 et E-04 ; F-066 et F-067 lisent E-17. Règle les manques laissés à l''étape 6 par FL-19 à FL-30.'
    raison: 'Conception système de l''étape 6 : une seule place pour chaque fait (un nombre compté plutôt que recopié, un renvoi plutôt qu''une copie), sans effet sur ce que voit le joueur ; les choix qui en ont un sont D-351 et D-352.'
    impacte: [E-01, E-03, E-04, E-07, E-09, E-10, E-11, E-12, E-13, E-14, E-19, F-031, F-040, F-052, F-053, F-058, F-066, F-067, F-079, FL-19, FL-20, FL-21, FL-22, FL-23, FL-24, FL-25, FL-26, FL-27, FL-28, FL-30]

  - id: D-354
    sujet: 'Étape 6 : les IDs des diagrammes d''états'
    choix: 'Règle le constat #95 du contrôle. Chaque diagramme d''états écrit à l''étape 6 porte l''ID que la méthode donne au diagramme de son entité (SM-E-xx) et remplace le diagramme de la même entité retiré par D-220 : SM-E-03, SM-E-04, SM-E-08, SM-E-09, SM-E-10, SM-E-12 et SM-E-14 quittent ids_retires. Ces seuls IDs sont repris, parce que la forme SM-<entité> n''en laisse pas d''autre à un nouveau diagramme d''une entité restée. Les renvois de D-107, D-114, D-115, D-124, D-186 et D-192 à ces diagrammes visent ceux d''avant, qui ne valent plus (D-220, D-243). SM-E-02 et SM-E-16 restent retirés : leurs entités le sont. Rien ne change pour le joueur ; le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : la méthode donne à un diagramme l''ID de son entité, et ces entités existent toujours ; un autre ID sortirait de la forme que la méthode et ses contrôles connaissent. D-243 dit déjà que les renvois d''avant aux diagrammes ne valent plus : aucun renvoi en vigueur ne change de sens.'
    impacte: [D-107, D-114, D-115, D-124, D-186, D-192, D-220, D-243]
    auto:
      statut: a_revoir
      question: 'Les schémas qui disent comment un post, une story, une amitié ou une conversation change d''état ont été réécrits pour le jeu hors ligne. Reprennent-ils les numéros des anciens schémas de l''appli en ligne ?'
      options: ['Oui, chaque nouveau schéma reprend le numéro de l''ancien de la même chose : un numéro reste lié au post, à la story, à l''amitié ; les vieilles décisions qui le citent parlent de l''ancien schéma, qui ne vaut plus', 'Non, les nouveaux schémas prennent d''autres numéros : aucun numéro ne sert deux fois, mais ils ne suivent plus la règle de la méthode qui numérote un schéma comme la chose qu''il décrit']

  - id: D-355
    sujet: 'Étape 6 : l''invitation prévue d''un compte qui n''est plus inconnu'
    choix: 'Précise D-273 et D-352 ; trouvé par le modèle TLA+ de SM-E-09. Un geste « inviter » (E-20) ne vise qu''un compte fictif que le joueur ne connaît pas. Il est annulé, jamais joué, dès que ce compte n''est plus inconnu : le joueur lui demande d''être ami (F-034), et la demande suit son cours habituel (D-264) ; ou une autre invitation du même compte arrive avant lui. Le blocage l''annulait déjà (F-078). Sans cela, l''invitation d''un compte déjà « Demandé », « Ami » ou « En attente » n''avait aucun passage dans SM-E-09. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : SM-E-09 ne fait naître une invitation que d''un compte inconnu ; annuler le geste suit la règle de tous les gestes (D-352 : annulé quand ce qui l''appelait n''est plus), et le joueur qui a demandé reçoit l''acceptation prévue, sans rien perdre.'
    impacte: [E-20, F-034, FL-19, FL-20, SM-E-09, SM-E-20]
    auto:
      statut: a_revoir
      question: 'Un compte inconnu du jeu allait bientôt inviter le joueur, mais le joueur lui demande d''être ami avant. Que se passe-t-il ?'
      options: ['L''invitation prévue est oubliée : le compte accepte la demande du joueur après son délai habituel, comme tout autre', 'L''invitation arrive quand même : ils deviennent amis tout de suite, sans attendre le délai', 'L''invitation arrive quand même et remplace la demande : le joueur doit l''accepter dans Activité']

  - id: D-356
    sujet: 'Étape 7 : rapidité du jeu hors ligne'
    choix: 'Précise D-126 tel que D-243 le garde, pour un jeu sans réseau (D-220). Sur les téléphones de référence (iPhone 12 sous iOS, Samsung Galaxy A52 sous Android), en mode avion comme en ligne : le fil montre son premier post au plus 2 s après le toucher de l''icône, sans attendre la réponse du store (D-280) ; les 8 posts suivants, que le téléphone invente (D-269), s''affichent au plus 0,5 s après l''arrivée en bas du fil ; le défilement reste à 60 images par seconde, art généré compris. En plus : l''art généré d''une photo ou d''une vidéo choisie ou prise (F-042, F-044, F-046, F-058) est prêt au plus 2 s après le choix, si bien que P-13.c (D-291) n''attend presque jamais ; les 18 résultats d''une recherche (F-052) s''affichent au plus 1 s après la validation du mot. Ce sont NFR-X-42 à NFR-X-46 de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le dessin est prêt avant que le joueur ait fini d''écrire sa légende, et une recherche répond aussi vite qu''un tap, sans demander plus qu''un téléphone de 5 ans ne sait faire pour un art dessiné à partir d''une graine.'
    impacte: [D-126, D-243, D-291, F-042, F-044, F-046, F-052, F-058, P-13.c]
    auto:
      statut: a_revoir
      question: 'Après avoir choisi une photo pour un post, combien de temps au plus le joueur attend-il que son dessin soit prêt ? Et combien pour les résultats d''une recherche ?'
      options: ['2 s pour le dessin, 1 s pour la recherche : le dessin est prêt avant que le joueur ait fini sa légende, et la recherche répond tout de suite', '5 s pour le dessin, 2 s pour la recherche : plus facile à tenir sur un vieux téléphone, mais le joueur peut attendre en publiant', 'Pas de limite : le dessin et les résultats arrivent quand ils arrivent, et rien ne dit qu''un téléphone lent reste agréable']

  - id: D-357
    sujet: 'Étape 7 : charge, disponibilité, pertes et lieu des données sans serveur'
    choix: 'Précise D-220 et D-227. Le jeu n''a pas de serveur : aucune charge à tenir chez nous (charge = 0 req/s), chaque téléphone ne sert qu''un joueur. Tout le jeu marche en mode avion, sauf l''achat et sa restauration, qui demandent le store ; sans réponse du store, le dernier état connu du déblocage reste (D-280). Un geste validé (publier, envoyer un message, liker, régler) est écrit sur le téléphone avant que l''appli ne le montre fait : une fermeture forcée, un plantage ou une batterie vide ne perd rien de ce que le joueur a validé (rpo = 0) ; seuls se perdent le brouillon d''un post ou d''une story (D-243) et les saisies de P-27 avant « Commencer » (D-252). Rouverte, l''appli montre le fil avec toutes ses données en 2 s au plus (rto ≤ 2 s). Sur un nouveau téléphone, le jeu revient tel que l''a gardé la dernière sauvegarde du téléphone (D-227) ; l''appli ne choisit pas quand elle se fait. Les données ne sont gardées que sur le téléphone et dans sa sauvegarde (iCloud ou Google), jamais chez nous. Ce sont NFR-X-30 et NFR-X-32 à NFR-X-35 de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : un jeu où l''on publie et l''on écrit ne doit rien oublier de ce que le joueur a validé ; l''écrire avant de le montrer coûte peu sur un téléphone, et le reste découle de D-220 et D-227.'
    impacte: [D-220, D-227, D-243, D-252, D-280, D-291]
    auto:
      statut: a_revoir
      question: 'Si le jeu plante ou est fermé de force juste après un geste (un post publié, un message envoyé, un like), le joueur peut-il le perdre ?'
      options: ['Non : chaque geste est gardé avant d''apparaître comme fait ; seul un brouillon en cours se perd', 'Oui, les toutes dernières secondes : le téléphone garde tout par moments, un peu plus simple, mais un like ou un message tout juste envoyé peut disparaître']

  - id: D-358
    sujet: 'Étape 7 : la place du jeu sur le téléphone'
    choix: 'Les données et les caches du jeu prennent au plus 50 Mo sur le téléphone après un an de jeu, l''appli elle-même non comptée, soit 5 Mo de plus par mois au plus : le profil, les posts du joueur et de ses amis, les posts inventés qu''il a gardés (D-351), les messages, les gestes attendus des bots, avec pour chaque média sa graine et son algorithme, jamais une image (D-232). C''est NFR-X-31 de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le jeu ne garde que des textes courts et des graines, et 50 Mo, moins qu''une appli de réseau social, ne remplit jamais un téléphone ni sa sauvegarde.'
    impacte: [D-232, D-351, E-03, E-04, E-11]
    auto:
      statut: a_revoir
      question: 'Combien de place le jeu peut-il prendre sur le téléphone après un an de jeu ?'
      options: ['50 Mo au plus : moins qu''une appli de réseau social, le jeu ne remplit jamais le téléphone ni sa sauvegarde', '200 Mo au plus : plus de marge, par exemple pour garder des dessins tout prêts, au prix de plus de place', 'Pas de limite : le jeu grandit avec ce que le joueur fait']

  - id: D-359
    sujet: 'Étape 8 : où le téléphone garde le jeu'
    choix: 'Remplace ce que D-135 disait du stockage du téléphone, sauf le brouillon en mémoire que D-243 garde. Le jeu a deux lieux de stockage, tous deux sur le téléphone. (1) Une base SQLite (expo-sqlite), dans le dossier privé de l''appli, garde toutes les données du jeu : profil (E-01), posts (E-03), médias avec leur graine et leur algorithme (E-04), commentaires (E-05), likes (E-06), collections (E-07), notifications (E-08), relations (E-09), conversations (E-10), messages (E-11), stories (E-12), graine et tendances de la recherche (E-13), minuteur de couleur (E-14), préférences d''interface (E-17) et gestes attendus (E-20). Chaque geste validé y est écrit en une seule transaction, terminée avant que l''appli ne le montre fait (NFR-X-33). La sauvegarde du téléphone emporte cette base (D-227) ; « Effacer mes données » (F-063) la vide. (2) Le coffre du téléphone (Trousseau sur iPhone, Keystore sur Android), par expo-secure-store, garde le déblocage et le temps gratuit passé (E-19), à part des données du jeu (D-253) : « Effacer mes données » n''y touche pas ; sur iPhone, il survit à une réinstallation ; sur Android, une réinstallation l''efface et rend les 30 min. Le temps compté (E-14, E-19) est écrit toutes les 5 s et au passage en arrière-plan : un plantage en perd 5 s au plus. Rien d''autre n''est gardé : le brouillon reste en mémoire (D-243, D-353) ; l''art est redessiné à partir de sa graine (D-132), sans fichier d''image ; la photo choisie ou prise et l''image partagée (F-019.c) ne passent que par un fichier temporaire, effacé dès que sa graine est tirée ou le partage fait (NFR-X-39). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : une seule base garde ensemble ce qui doit rester d''accord (un compte bloqué disparaît partout d''un coup, un compteur suit ses likes), et une transaction terminée avant l''affichage tient rpo = 0 (D-357) ; seul le coffre du téléphone garde le temps gratuit hors des données effacées et, sur iPhone, après une réinstallation, comme le veut D-253.'
    impacte: [D-135, D-227, D-243, D-253, D-357, E-01, E-03, E-04, E-05, E-06, E-07, E-08, E-09, E-10, E-11, E-12, E-13, E-14, E-17, E-19, E-20, F-063]
    auto:
      statut: a_revoir
      question: 'Où le jeu garde-t-il ce que fait le joueur, et le temps gratuit qu''il a déjà joué ?'
      options: ['Tout le jeu dans une seule base du téléphone, écrite à chaque geste avant de l''afficher, et le temps gratuit à part, dans le coffre du téléphone : un plantage ne perd rien, et ni « Effacer mes données » ni, sur iPhone, une réinstallation ne rendent les 30 min gratuites', 'Tout dans la même base, temps gratuit compris : un peu plus simple, mais une réinstallation rendrait les 30 min gratuites, sur iPhone aussi', 'Plusieurs petits fichiers, un par sorte de chose : après un plantage, un compteur de likes pourrait ne plus correspondre aux likes']

  - id: D-360
    sujet: 'Étape 8 : la partie dans la sauvegarde du téléphone'
    choix: 'Précise D-358 et D-227. Sur Android, la sauvegarde Google ne garde pas plus de 25 Mo par appli : au-delà, elle cesse de sauvegarder le jeu. La base du jeu (D-359), que la sauvegarde emporte, reste donc sous 20 Mo après un an de jeu, dans les 50 Mo de D-358 ; les caches, que la sauvegarde n''emporte pas, prennent le reste. C''est NFR-X-31 de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : la partie revient toujours sur un nouveau téléphone Android (D-227), et 20 Mo suffisent à un an de textes courts et de graines (D-232), sans rien changer à ce que voit le joueur.'
    impacte: [D-227, D-358, D-359]
    auto:
      statut: a_revoir
      question: 'Sur Android, la sauvegarde Google ne garde pas un jeu qui prend plus de 25 Mo. La partie doit-elle rester en dessous ?'
      options: ['Oui, 20 Mo au plus après un an : la partie revient toujours sur un nouveau téléphone, et rien ne change à l''écran', 'Non, 50 Mo comme prévu : sur Android, un joueur qui joue beaucoup peut perdre sa partie en changeant de téléphone']

  - id: D-361
    sujet: 'Étape 8 : l''achat sans serveur'
    choix: 'Précise D-253 et D-280. L''appli parle directement au store du téléphone, par react-native-iap : StoreKit 2 sur iPhone, Google Play Billing sur Android. Aucun service d''achat d''une autre entreprise, aucun serveur à nous (D-220, NFR-X-36). Le téléphone croit la réponse du store (sur iPhone, il en vérifie la signature d''Apple ; sur Android, il lit l''état de l''achat que donne Google Play), puis garde le déblocage dans E-19 (D-359). Un téléphone trafiqué peut donc débloquer le jeu sans payer : c''est accepté. Dans les preuves automatiques (Maestro, D-143), un faux store remplace le vrai dans la version de test : rien n''est payé, et aucun compte de store n''est nécessaire pour les faire tourner. Le vrai achat est vérifié à la main sur de vrais téléphones, avec les comptes de test des stores, avant chaque version. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : vérifier chaque achat demanderait un serveur, ou de faire passer les achats du joueur par une autre entreprise, contre D-220 ; pour un achat de 2,99 €, la triche de quelques téléphones trafiqués coûte moins qu''un serveur. Le faux store garde les preuves en local et gratuites, comme la phase « tout en local » du plan d''affaires.'
    impacte: [D-143, D-220, D-253, D-280, E-19, F-083, F-084]
    auto:
      statut: a_revoir
      question: 'Sans serveur, seul le téléphone vérifie qu''un achat a bien été payé. Accepte-t-on qu''un tricheur qui trafique son téléphone débloque le jeu sans payer ?'
      options: ['Oui : l''achat ne passe que par le téléphone et le store, personne d''autre ne voit les achats du joueur ; quelques tricheurs peuvent jouer sans payer', 'Non : un service d''achat en ligne d''une autre entreprise vérifie chaque achat ; la triche devient très difficile, mais les achats du joueur passent par cette entreprise et le jeu n''est plus tout à fait hors ligne']

  - id: D-362
    sujet: 'Étape 8 : les briques de l''appli'
    choix: 'Précise D-132 et D-143, que D-243 garde, pour le jeu hors ligne. L''appli est une seule appli Expo (React Native, TypeScript), lancée en version de développement et non dans Expo Go, parce que l''achat et l''icône demandent du code propre au téléphone. Elle n''a ni serveur ni paquet partagé avec un serveur (D-133 ne s''applique plus, D-220). Ses briques : Skia (react-native-skia) dessine l''art des photos et des vidéos et fait l''image fixe de « Partager ailleurs » (D-323) ; expo-sqlite et expo-secure-store gardent les données (D-359) ; react-native-iap parle au store (D-361) ; expo-image-picker ouvre la fenêtre photo (D-210, D-369) et l''appareil photo (D-296) ; expo-media-library montre dans l''appli la galerie et les albums du téléphone, et donne la durée d''une vidéo (D-169, D-254, D-295, D-368) ; expo-sharing ouvre la feuille de partage (F-019.c) ; expo-local-authentication demande le déverrouillage du téléphone (D-176) ; expo-localization donne la langue du téléphone (D-233) ; expo-alternate-app-icons change l''icône de l''écran d''accueil (D-338). Aucune bibliothèque réseau, de notifications ni de tâche de fond : rien ne tourne appli fermée (D-272). Les permissions que ces briques ajoutent d''elles-mêmes sont retirées de la configuration, sauf l''appareil photo et les photos (NFR-X-41, D-368). Maestro pilote l''appli sur un simulateur iPhone et un émulateur Android (D-143). Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : chaque brique est celle qu''Expo propose, ou qui marche avec Expo, pour une fenêtre du système déjà décidée ; la liste sert de liste blanche au lint des dépendances de NFR-X-36.'
    impacte: [D-132, D-133, D-143, D-169, D-176, D-210, D-233, D-254, D-272, D-295, D-296, D-323, D-338, D-368, D-369]

  - id: D-363
    sujet: 'Étape 8 : les commentaires d''un post inventé'
    choix: 'Précise D-351. Un post que le téléphone invente (D-269, D-307, D-343) a un nombre de commentaires inventé avec lui. Ouvrir ses commentaires (P-05, F-017) en montre autant, que le téléphone invente à partir de la graine du post : des comptes fictifs, des textes en charabia, les mêmes à chaque ouverture. Un commentaire inventé est gardé, avec son post, dès que le joueur le like (F-016) ; les autres sont recomposés à chaque fois et ne prennent aucune place. Un commentaire du joueur (F-030) s''ajoute à eux et au nombre. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : un post qui affiche « 12 commentaires » et n''en montre aucun trahirait le faux réseau ; les recomposer à partir de la graine ne prend aucune place, et garder celui que le joueur a liké le fige, comme un post gardé (D-351).'
    impacte: [D-351, E-03, E-05, F-016, F-017, F-030]
    auto:
      statut: a_revoir
      question: 'Un post d''un compte inventé par le jeu affiche par exemple « 12 commentaires ». Quand le joueur ouvre ses commentaires, que voit-il ?'
      options: ['Les 12 commentaires, inventés par le jeu en charabia, les mêmes à chaque fois ; celui que le joueur like est gardé pour toujours', 'Aucun commentaire inventé, seulement ceux écrits dans le jeu : le nombre affiché ne compte que ceux-là, souvent zéro', 'Quelques commentaires inventés seulement : moins à inventer, mais la liste ne correspond pas au nombre affiché']

  - id: D-364
    sujet: 'Étape 8 : le modèle de données'
    choix: 'Le modèle de données est dans la Conception système, section « Modèle de données » : 20 tables, TB-40 à TB-59, dans la base SQLite du jeu (N-16) et le coffre du téléphone (N-17), les deux stockages de D-359. TB-01 à TB-39 et N-01 à N-15 restent retirés (D-220). Règles : un compte fictif n''a pas de ligne, et chaque table renvoie à un compte par son @, celui du joueur compris (D-258, D-275, D-353) ; un post ou un commentaire inventé a pour clé une valeur tirée de sa graine, si bien que le hasard qui le recompose retombe sur la ligne gardée (D-351, D-363) ; un geste validé et tout ce qu''il change (nombres, notifications, gestes attendus) s''écrivent en une seule transaction (D-359) ; ce qui dépend d''un post, d''une story, d''une conversation ou d''une relation est effacé avec lui, et ce qui vient d''un compte bloqué dans la transaction du blocage (D-190, D-352) ; les heures sont des millisecondes de l''horloge du téléphone ; le profil, le minuteur et les préférences n''ont qu''une ligne. Le registre suit : E-03 perd son champ « lien », qui ne sert plus depuis D-242 ; le « lu / non lu » de E-10 n''est gardé que pour le joueur, celui de l''ami ne changeant rien pour lui (D-329). Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : une table par fait, sans copie, avec ce que gardent les entités (D-353) ; le graphe des flux de données et les contrats de pages partent de ces tables.'
    impacte: [D-242, D-329, D-353, D-359, E-03, E-10, N-16, N-17]

  - id: D-365
    sujet: 'Étape 8 : le graphe des flux de données'
    choix: 'Le graphe des flux de données est dans la Conception système, section « Flux de données » : 13 nœuds, N-16 à N-28, et 30 flux, DF-89 à DF-118. N-01 à N-15 et DF-01 à DF-88 restent retirés (D-220). Une appli par téléphone (iOS, Android), même si leur code est commun (D-362), parce que chacune parle à son store et à sa sauvegarde. Les deux rôles ne parlent qu''à l''appli. Sont des nœuds tiers les services hors de l''appli qui reçoivent ou donnent des données d''entité : l''App Store et Google Play (D-361) ; la galerie et l''appareil photo du téléphone (F-042, F-044 à F-046, F-058) ; la feuille de partage (F-019.c) ; l''écran d''accueil, pour l''icône (F-066, D-338) ; la sauvegarde iCloud et la sauvegarde Google, qui emportent la base du jeu (D-227). Le déverrouillage du téléphone (D-176), la langue du téléphone (D-233) et la réponse de la feuille de partage (D-322) ne portent aucune donnée d''entité : ni nœud ni flux. Un flux est sensible dès qu''il porte une donnée du joueur (profil, posts, lieu, personnes identifiées, amis, messages, temps de jeu), une vraie photo, un achat, ou une copie qui quitte le téléphone ; seuls ne le sont pas les deux flux de l''icône (E-17). Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : le graphe suit les deux stockages de D-359, les briques de D-362 et le modèle de données (D-364), et donne au modèle de menaces chaque chemin par lequel une donnée du jeu entre dans l''appli ou en sort.'
    impacte: [D-220, D-227, D-359, D-361, D-362, D-364, N-16, N-17]

  - id: D-366
    sujet: 'Étape 8 : le temps gratuit ne suit pas la sauvegarde'
    choix: 'Précise D-253 et D-359. Le coffre du téléphone (N-17), qui garde le temps gratuit passé et le déblocage (E-19), n''entre pas dans la sauvegarde du téléphone : sur iPhone, ses clés ne valent que pour ce téléphone ; sur Android, l''appli l''exclut de la sauvegarde Google. Sur un nouveau téléphone, le jeu revient avec la sauvegarde (D-227), le déblocage revient par le store à la première ouverture (D-280), et un joueur qui n''a pas acheté retrouve 30 min gratuites. Sur le même iPhone, le temps passé survit toujours à une réinstallation (D-253). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : l''iPhone et Android se comportent pareil (sur Android, le coffre ne peut de toute façon pas revenir d''une sauvegarde, sa clé restant sur l''ancien téléphone) ; un joueur qui a payé ne perd rien, puisque le store rend l''achat ; seul qui change de téléphone sans avoir payé regagne 30 min de jeu.'
    impacte: [D-227, D-253, D-280, D-359, E-19, FL-21, N-17]
    auto:
      statut: a_revoir
      question: 'Un joueur qui n''a pas encore acheté le jeu change de téléphone. Les minutes gratuites qu''il a déjà jouées le suivent-elles ?'
      options: ['Non, sur iPhone comme sur Android : sur le nouveau téléphone, il a de nouveau 30 minutes gratuites ; un joueur qui a payé retrouve son achat', 'Oui, sur iPhone seulement : le temps déjà joué suit la sauvegarde iCloud ; sur Android, il ne peut pas suivre, et les 30 minutes reviennent']

  - id: D-367
    sujet: 'Étape 8 : les contrats de pages'
    choix: 'Les contrats des 35 pages sont dans le dépôt, un fichier par page, docs/pages/P-NN.yaml (prompts 13 et 14) : 409 composants, chacun avec sa feature, la primitive qui le dessine, les colonnes qu''il lit ou écrit et les flux qui les portent. Leurs IDs reprennent après ceux que D-220 a retirés : C-03-31 pour P-03, C-36-01 pour P-36 à P-42, qui n''en avaient pas. Le grisage de toute l''interface (F-024) est un composant de chaque page du jeu, sauf P-27 et P-36 (D-052, D-259), dessiné par une nouvelle primitive, UI-33 « filtre-gris », qui prend TK-88 (docs/design-system.yaml). Ce qui ne vit qu''à l''écran (chargement, art pas encore prêt, texte tapé) est dans les états d''un composant, jamais dans ses conditions, qui ne testent qu''un rôle, un état d''un SM-E ou une colonne. Le modèle de données suit : TB-48 gagne commentaire_id, le commentaire que cite une notification « commentaire » sur P-04, et perd story_id, qu''aucune notification n''emploie (FL-22) ; TB-53 gagne vue_le, qui range « Vue par » sur P-37, le dernier venu en haut ; TB-57.id dit sa raison. Le registre suit : F-009 lit E-01, E-07 et E-09 (ses posts, ceux d''une collection, les comptes bloqués cachés, D-276) ; F-016, F-018 et F-031 écrivent E-04 (les médias d''un post inventé qui devient gardé, D-351) ; F-016, F-026 et F-062 lisent E-01 (l''@ du joueur) ; F-026 lit E-12 (« Ta story », D-282) ; F-038 lit E-20 (« en train d''écrire », D-270) ; F-075 lit E-09 (un post d''un compte bloqué n''est plus disponible, D-153, D-325). Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : chaque élément dessiné devient un composant avec ses données exactes, et les manques trouvés en écrivant les contrats sont réglés dans le modèle de données et le registre plutôt que laissés en MANQUANT.'
    impacte: [D-220, D-364, D-365, E-01, E-04, E-07, E-09, E-12, E-20, F-009, F-016, F-018, F-024, F-026, F-031, F-038, F-062, F-075]

  - id: D-368
    sujet: 'Choisir les photos d''un post : l''accès aux photos du téléphone'
    choix: 'Règle Q-16 (docs/questions.md) ; précise D-254, D-295 et D-362. La grille de P-12 et la liste des albums de P-38 restent dans l''appli, comme elles sont dessinées (D-254, D-295) : l''appli lit la galerie et les albums du téléphone par expo-media-library, qui rejoint les briques de D-362. Le téléphone demande une fois l''accès aux photos, par sa propre fenêtre (D-197) : c''est la seconde permission de l''appli, avec l''appareil photo (NFR-X-41). Si le joueur ne partage que certaines photos (l''accès limité que proposent l''iPhone et Android 14 et plus), la grille et les albums ne montrent que celles-là, sans bandeau ni bouton de plus : il en change dans les réglages du téléphone. Un accès refusé montre P-12.b, ou P-12.c sur Android (D-199). Sur Google Play, la fiche du jeu déclare pourquoi il lit les photos : pour choisir celles d''un post. Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-15 : le joueur choisit ses photos et ses albums dans le jeu, comme dans les vrais réseaux, tel que c''est dessiné.'
    impacte: [D-254, D-295, D-362, F-044, F-045, P-12, P-38]

  - id: D-369
    sujet: 'Envoyer une photo dans une conversation : la fenêtre photo du téléphone'
    choix: 'Règle la question de F-042. L''icône image de P-09 ouvre la fenêtre photo du téléphone, comme pour la photo de profil (D-210) : une fenêtre du système non dessinée, qui ne demande pas l''accès aux photos, où le joueur choisit une photo. Annuler ramène à la conversation sans rien envoyer. La photo choisie devient un art généré sur le téléphone (D-086, D-224). Le design ne change pas.'
    raison: 'Choix du propriétaire, le 2026-12-15 : pour une seule photo, la fenêtre du téléphone suffit, sans écran à dessiner.'
    impacte: [D-210, F-042, P-09]

  - id: D-370
    sujet: 'Étape 7 : la galerie lue sans réseau, et rien d''elle gardé'
    choix: 'Précise D-232, D-362 et D-368. (1) L''appli lit la galerie et les albums du téléphone (expo-media-library) sans jamais demander le réseau : une photo ou une vidéo que l''iPhone ne garde en entier que dans iCloud n''est pas téléchargée. L''appli prend ce que le téléphone en garde : sa vignette pour la grille, l''aperçu de P-12 et la graine (D-232), et la durée d''une vidéo que donne le téléphone (D-169). Une telle vidéo ne joue pas dans l''aperçu (D-168) : il montre son image fixe. Le jeu fait ainsi la même chose en ligne et en mode avion (NFR-X-32). Sur Android, la galerie ne montre que les photos gardées sur le téléphone. (2) Ce que la grille et la liste des albums lisent (vignettes, noms et nombres des albums, identifiants des photos) ne reste qu''en mémoire, tant que P-12 ou P-38 est ouverte : aucun fichier de l''appli ne le garde, cache d''images compris ; seules la graine et la durée d''un média choisi le sont (D-232). (3) L''accès aux photos est en lecture seule : ni écriture dans la galerie (NFR-X-40), ni lieu des photos, ni son. Ce sont NFR-X-36, NFR-X-39 et NFR-X-41 de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le jeu est hors ligne (D-220) et doit marcher en mode avion (NFR-X-32), où une photo restée dans iCloud ne se télécharge de toute façon pas ; ne rien télécharger ni garder de la galerie tient la promesse que rien d''une vraie photo ne reste dans le jeu, et le dessin naît d''une graine, que la vignette suffit à donner.'
    impacte: [D-168, D-169, D-232, D-362, D-368, F-044, F-045, P-12, P-38]
    auto:
      statut: a_revoir
      question: 'Sur iPhone, beaucoup de photos ne sont gardées en entier que dans iCloud. Quand le joueur en choisit une pour un post, le jeu la télécharge-t-il ?'
      options: ['Jamais : le jeu prend ce que le téléphone garde de la photo ; tout marche pareil en mode avion, et une vidéo restée dans iCloud ne joue pas dans l''aperçu, son image reste fixe', 'Quand le téléphone est en ligne : l''aperçu est net et la vidéo joue, mais le choix attend le téléchargement, le jeu se sert du réseau, et en mode avion il fait comme dans le premier choix']

  - id: D-371
    sujet: 'Étape 8 : le jeu se fie au verrou du téléphone'
    choix: 'Le modèle de menaces (Conception système, onglet « Modèle de menaces ») ne demande au jeu aucune protection à lui contre qui tient le téléphone. Le jeu n''a pas de verrou propre (ni code, ni Face ID, ni empreinte à l''ouverture), ne cache pas son contenu dans la liste des applis ouvertes et ne chiffre pas sa base lui-même : le verrou et le chiffrement du téléphone suffisent (D-359). Qui tient le téléphone déverrouillé ouvre le jeu comme le joueur ; seul « Effacer mes données » redemande le déverrouillage (D-176). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : ce que garde le jeu est déjà en charabia et en art généré (NFR-X-38, NFR-X-39), seuls le @ et les lieux restent lisibles ; un verrou de plus gênerait chaque ouverture d''un jeu qu''on ouvre souvent, pour protéger peu, et le chiffrement du téléphone protège déjà la base d''un téléphone volé et verrouillé.'
    impacte: [D-176, D-359, F-063]
    auto:
      statut: a_revoir
      question: 'Si quelqu''un d''autre prend le téléphone déverrouillé du joueur, le jeu doit-il se protéger lui-même ?'
      options: ['Non, le verrou du téléphone suffit : qui a le téléphone ouvert peut ouvrir le jeu, comme le joueur ; ce qu''il y lit est déjà en charabia et en dessins', 'Oui, un verrou à l''ouverture du jeu : Face ID, empreinte ou code du téléphone à chaque ouverture, et le jeu caché dans la liste des applis ouvertes ; un écran de plus à dessiner, et un geste de plus à chaque ouverture']

  - id: D-372
    sujet: 'Étape 8 : le clavier du téléphone'
    choix: 'Précise D-118. Le jeu laisse au joueur le clavier qu''il a choisi, avec sa correction automatique et ses suggestions, dans chaque champ où il tape (légende, commentaire, message, pseudo, description, recherche, lieu, identifiant). Ce que le clavier retient ou envoie dépend du clavier et de ses réglages, comme dans toute appli : « le vrai texte ne quitte jamais le téléphone » (D-118) et NFR-X-38 valent pour ce que l''appli garde ou envoie. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : couper la correction ou refuser les claviers d''autres entreprises gênerait chaque saisie, alors que le texte devient du charabia dès qu''il est validé (D-118) ; le jeu ne promet que ce qu''il fait lui-même.'
    impacte: [D-118, D-249]
    auto:
      statut: a_revoir
      question: 'Quand le joueur écrit dans le jeu, son clavier (avec sa correction automatique, ou un clavier comme Gboard ou SwiftKey) peut retenir ce qu''il tape. Le jeu doit-il l''en empêcher ?'
      options: ['Non : le joueur garde son clavier, sa correction automatique et ses suggestions, comme dans toute appli', 'Couper la correction automatique et les suggestions dans les champs du jeu : le clavier retient moins, mais écrire est moins confortable', 'Sur iPhone, n''ouvrir que le clavier d''Apple dans le jeu : les claviers d''autres entreprises ne s''ouvrent pas']

  - id: D-373
    sujet: 'Étape 8 : l''infrastructure d''un jeu sans serveur'
    choix: 'Précise D-220, D-357 et D-359 : ce que le prompt 16 garde pour un jeu sans serveur. L''infrastructure est dans la Conception système, onglet « Infrastructure ». (1) Aucun hébergeur ni aucune région à choisir : la région principale est le téléphone du joueur, celle de secours sa sauvegarde iCloud ou Google, là où son compte la garde (NFR-X-35, D-227). (2) Chaque appli (N-20, N-21) tient le rôle du serveur pour un seul joueur : une instance par téléphone, sans répartiteur de charge ni mise à l''échelle (NFR-X-30). (3) La base du jeu (N-16) et le coffre (N-17) ont chacun un seul primaire, sans replica ni bascule : l''appli rouverte relit le même stockage dans les 2 s de NFR-X-34. (4) Leur sauvegarde est continue : chaque écriture est terminée sur le téléphone avant que l''appli ne la montre faite, la base en journal WAL avec synchronous = FULL, pour qu''une batterie vide ne perde pas le dernier geste (NFR-X-33). La copie hors du téléphone est la sauvegarde du téléphone, au moment qu''il choisit (D-227), et ne porte que la base (D-366) ; NFR-X-33 ne la compte pas dans son rpo. (5) Aucune file ni aucun worker : les travaux de fond (FL-19, FL-20, FL-21, FL-22, FL-23) tournent dans l''appli, au premier plan ou au retour (D-272, D-362) ; les gestes à venir des bots sont les lignes de E-20 dans la base (D-352), chacun joué et effacé dans la même transaction, donc une fois au plus (BR-X-1, SM-E-20). La sauvegarde du téléphone, que portent FL-18 et FL-28, est faite par le téléphone, pas par l''appli. (6) Aucun dossier infra/ : rien n''est déployé hors des deux stores. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le jeu n''a pas de serveur (D-220) et ses six mesures d''infrastructure se tiennent sur le téléphone seul (D-357) ; louer quoi que ce soit, ou garder une copie de la partie chez nous, contredirait le jeu hors ligne et la promesse que les données restent sur le téléphone (NFR-X-35).'
    impacte: [D-220, D-227, D-272, D-352, D-357, D-359, D-362, D-366, N-16, N-17, N-20, N-21, FL-18, FL-19, FL-20, FL-21, FL-22, FL-23, FL-28]
    auto:
      statut: a_revoir
      question: 'Le jeu n''a pas de serveur : tout se passe sur le téléphone du joueur. Faut-il quand même louer quelque chose en ligne, par exemple pour garder une copie de sa partie ?'
      options: ['Rien à louer : la partie reste sur le téléphone et dans sa sauvegarde iCloud ou Google ; sur un nouveau téléphone, le joueur la retrouve telle que la dernière sauvegarde du téléphone l''a gardée, souvent celle de la veille', 'Un service en ligne garde une copie de chaque partie : le joueur la retrouve à la minute près sur un nouveau téléphone, mais le jeu a besoin du réseau, ses données quittent le téléphone, et le service coûte chaque mois']

  - id: D-374
    sujet: 'Un fil continu de vidéos téléchargées'
    choix: 'Remplace D-311 et précise D-220 et D-224. Les vidéos des posts et des stories des comptes fictifs, amis compris (D-221), viennent d''internet : un catalogue de vidéos d''art génératif que nous faisons nous-mêmes, rendues sur ordinateur, sans aucune vraie vidéo ni vidéo d''une autre source. Le catalogue est posé en fichiers statiques chez un hébergeur : ni serveur d''application, ni compte en ligne, ni donnée du joueur envoyée. Le téléphone ne fait que télécharger le catalogue et ses vidéos ; l''hébergeur ne voit que ces demandes et l''adresse IP du téléphone. Les posts, les stories et les messages du joueur restent l''art que le téléphone dessine à partir de leur graine (D-224), qui ne quitte jamais le téléphone. Le téléphone garde en cache quelques centaines de Mo de vidéos du catalogue, hors des 50 Mo de D-358 et hors de la sauvegarde du téléphone (D-227) ; le téléphone peut vider ce cache. Il télécharge à l''avance sur Wi-Fi seulement, sauf si le joueur permet les données mobiles dans un réglage. Sans réseau et le cache épuisé, le fil reprend l''art que le téléphone dessine : il ne s''arrête jamais et ne montre aucune erreur. C''est dans la première version. Ce qui reste à régler (taille du cache, place du réglage, hébergeur, catalogue, photos, recherche, posts gardés) est la question Q-18 (docs/questions.md). La conception système faite pour un jeu sans réseau est à revoir, notamment D-357, D-358, D-362, D-365, D-373 et le modèle de menaces. Le design ne change pas, sauf le réglage des données mobiles, à dessiner quand Q-18 aura fixé sa place.'
    raison: 'Choix du propriétaire, le 2026-12-16 : un fil continu, plus riche que ce que le téléphone dessine seul, sans qu''aucune donnée du joueur ne quitte le téléphone ; des fichiers statiques faits par nous coûtent presque rien et ne demandent aucun droit sur des vidéos.'
    impacte: [D-220, D-221, D-224, D-227, D-311, D-351, D-357, D-358, D-362, D-365, D-373, E-04, F-009, F-011, F-012, F-036]

  - id: D-375
    sujet: 'Le fil de vidéos téléchargées : cache, réglage, hébergeur, catalogue'
    choix: 'Règle la question Q-18 (docs/questions.md) et précise D-374. (1) Le cache des vidéos du catalogue prend au plus 100 Mo ; plein, il efface d''abord la vidéo vue il y a le plus longtemps. (2) Un interrupteur « Télécharger les vidéos avec les données mobiles », éteint au départ, est sur P-23 Interface de l''appli (F-087), gardé avec les préférences d''interface (E-17). (3) L''hébergeur est Cloudflare R2, derrière un nom de domaine à nous, payé au plus tard à la bêta ; avant, un faux hébergeur sur l''ordinateur sert aux tests. (4) Le catalogue de lancement compte 1 000 à 2 000 boucles de 5 à 15 s, en 720 × 1280, d''environ 1 Mo chacune. Le téléphone relit la liste du catalogue à chaque ouverture : une vidéo ajoutée ne demande pas de mise à jour de l''appli. (5) Les photos des posts des comptes fictifs restent dessinées par le téléphone ; seules les vidéos viennent du catalogue. (6) Chaque vidéo du catalogue a sa graine, donc sa place sur la ligne de la recherche (D-307). Un post inventé qui a une vidéo du catalogue garde cette graine (E-04) ; sans le fichier, le téléphone dessine l''art de la même graine : le post reste le même, seule son image change. (7) Le cache garde en priorité les vidéos des posts gardés (D-351), dans ses 100 Mo ; une vidéo effacée est retéléchargée au besoin, et hors ligne le téléphone dessine l''art de sa graine. P-23 est à redessiner avec l''interrupteur : F-087 porte design_a_mettre_a_jour: true jusqu''à ce que le prompt 9 constate que le design correspond.'
    raison: 'Choix du propriétaire, le 2026-12-16 : 100 Mo ménagent les petits téléphones ; le reste suit les recommandations de Q-18. Dessiner une photo simple prend quelques millisecondes au téléphone, dans le budget de D-356, sans données ni place.'
    impacte: [D-307, D-351, D-356, D-374, E-04, E-17, F-052, F-087, P-23]

  - id: D-376
    sujet: 'Étape 5 : quand le téléphone télécharge les vidéos du catalogue, et ce que le fil en prend'
    choix: 'Précise D-374 et D-375 ; c''est le flow FL-31 de la Conception système. (1) Le téléphone ne télécharge qu''appli ouverte, au premier plan : à chaque ouverture et à chaque retour, il relit la liste du catalogue, puis remplit le cache. Appli en arrière-plan ou fermée, rien ne tourne (D-272). (2) Il remplit le cache jusqu''à 100 Mo, d''abord avec les vidéos des posts gardés qui y manquent (D-375 (7)), puis avec des vidéos pas encore vues, prises au hasard dans la liste. (3) Le fil et les stories ne prennent qu''une vidéo entière, déjà dans le cache et pas encore vue : ils n''attendent jamais un téléchargement. Un fichier interrompu ou qui ne se lit pas est jeté. Sans vidéo pas encore vue, le post vidéo d''un compte fictif est l''art que dessine le téléphone (D-374) ; à la première ouverture, les premiers posts vidéo sont donc de l''art dessiné, et les vidéos arrivent dans les lots suivants. (4) Un post gardé dont la vidéo a quitté le cache la retélécharge quand le lot qui le montre se prépare, si le réseau le permet ; sinon, l''art de sa graine (D-375 (6), (7)). (5) Une vidéo retirée du catalogue n''est plus prise pour un nouveau post ; un post gardé qui l''a garde son fichier tant qu''il est dans le cache. (6) « Effacer mes données » (F-063) oublie quelles vidéos ont été vues ; les fichiers du cache restent, car ils ne disent rien du joueur. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : télécharger appli ouverte seulement ne demande ni tâche de fond ni permission de plus, et suit D-272 ; ne montrer que des vidéos entières déjà sur le téléphone garde le fil sans attente ni erreur (D-374, D-356).'
    impacte: [D-272, D-351, D-356, D-374, D-375, E-04, E-17, F-009, F-011, F-012, F-036, F-063, F-087, FL-18, FL-20, FL-22, FL-27, FL-28, FL-29, FL-31, SM-E-04]
    auto:
      statut: a_revoir
      question: 'Le jeu télécharge à l''avance les vidéos des comptes inventés. Quand le fait-il ?'
      options: ['Seulement quand le jeu est ouvert : rien ne tourne jeu fermé ; le joueur qui ouvre le jeu sans réseau retrouve les vidéos téléchargées pendant sa dernière partie, puis les dessins du téléphone', 'Aussi jeu fermé, de temps en temps : plus de vidéos prêtes au retour, mais le jeu demande une permission de plus et use de la batterie en fond']

  - id: D-377
    sujet: 'Étape 5 : une recherche qui tombe sur une vidéo du catalogue'
    choix: 'Précise D-307 et D-375 (6) ; c''est le flow FL-25 de la Conception système. Une recherche place sur sa ligne les posts du jeu et toutes les vidéos de la liste du catalogue, chacune à sa graine, et pas seulement celles du cache : le même mot redonne les mêmes posts. Si la vidéo d''un résultat n''est pas dans le cache, le téléphone la télécharge pendant l''anneau de P-15.a, sur Wi-Fi, ou avec les données mobiles si le joueur l''a permis (F-087) ; elle entre ensuite dans le cache comme les autres (D-376). Sans réseau, sans la permission, ou si le téléchargement échoue, la tuile et P-16 montrent l''art que le téléphone dessine à partir de la même graine, sans erreur. Le mot tapé ne quitte jamais le téléphone : l''hébergeur ne voit que les vidéos demandées (D-087, D-374). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : chercher dans tout le catalogue garde la règle « même mot, mêmes posts » (D-307), et une recherche attend déjà son anneau le temps de dessiner ses tuiles ; hors ligne, l''art de la même graine garde le même post (D-375 (6)).'
    impacte: [D-087, D-307, D-356, D-374, D-375, D-376, E-04, E-13, F-052, F-054, F-087, FL-25, FL-31, P-15, P-15.a, P-16]
    auto:
      statut: a_revoir
      question: 'Le joueur cherche un mot, et un résultat est une vidéo du jeu pas encore sur son téléphone. Que voit-il ?'
      options: ['La vraie vidéo, téléchargée pendant le petit anneau de chargement si le Wi-Fi ou le réglage des données mobiles le permet ; sinon le dessin du téléphone, pour le même post', 'Seulement les vidéos déjà sur le téléphone : jamais d''attente, mais le même mot ne redonne plus toujours les mêmes posts', 'Toujours le dessin du téléphone dans la recherche : ni attente ni données, mais la recherche ne montre jamais les vraies vidéos']

  - id: D-378
    sujet: 'Étape 7 : les exigences avec le catalogue de vidéos'
    choix: 'Précise D-357 et D-358 pour D-374, D-375, D-376 et D-377. (1) Le jeu n''a toujours pas de serveur d''application : sa seule partie en ligne est l''hébergeur du catalogue, qui ne sert que des fichiers statiques (la liste à chaque ouverture, des vidéos d''environ 1 Mo) et ne reçoit ni ne garde aucune donnée du joueur (NFR-X-30, NFR-X-35, NFR-X-36, NFR-X-37). (2) Les 50 Mo de D-358 ne comptent pas le cache des vidéos, qui a sa propre limite de 100 Mo, hors de la sauvegarde du téléphone (NFR-X-31, NFR-X-57). (3) Tout le jeu marche toujours en mode avion : les vidéos viennent alors du cache, puis de l''art dessiné par le téléphone, sans erreur (NFR-X-32). (4) Sans Wi-Fi et l''interrupteur de F-087 désactivé, rien du catalogue ne passe par les données mobiles (NFR-X-58). (5) Le lancement n''attend pas la liste du catalogue, et les posts suivants du fil n''attendent aucun téléchargement : les temps de NFR-X-42 et NFR-X-43 valent cache vide, réseau lent ou absent. (6) Une recherche attend ses téléchargements (D-377) 3 s au plus : passé ce délai, les résultats dont la vidéo n''est pas arrivée montrent l''art de leur graine (NFR-X-46). Ce sont les exigences de la page transverse (docs/cross-cutting.md). Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : les points 1 à 5 écrivent en nombres et en tests ce que D-374 à D-377 ont réglé ; 3 s laissent le temps de télécharger quelques vidéos d''1 Mo sur un Wi-Fi ordinaire sans qu''une recherche paraisse bloquée, et l''art de la même graine garde le même post (D-375 (6)).'
    impacte: [D-357, D-358, D-374, D-375, D-376, D-377, F-052, F-087, NFR-X-30, NFR-X-31, NFR-X-32, NFR-X-35, NFR-X-36, NFR-X-37, NFR-X-42, NFR-X-43, NFR-X-46, NFR-X-57, NFR-X-58]
    auto:
      statut: a_revoir
      question: 'Une recherche télécharge les vidéos de ses résultats qui ne sont pas encore sur le téléphone. Combien de temps le joueur attend-il au plus ?'
      options: ['3 secondes au plus : passé ce délai, les résultats pas encore arrivés montrent le dessin du téléphone', '1 seconde, comme une recherche hors ligne : plus rapide, mais sur un réseau moyen la plupart des résultats seront des dessins', 'Jusqu''à ce que tout soit arrivé : toujours les vraies vidéos, mais une attente sans limite sur un réseau lent']

  - id: D-379
    sujet: 'Étape 8 : les briques de l''appli, avec le catalogue de vidéos'
    choix: 'Remplace D-362, dont il garde toutes les briques, pour D-374 à D-378 ; c''est la liste blanche du lint des dépendances de NFR-X-36. L''appli est une seule appli Expo (React Native, TypeScript), lancée en version de développement et non dans Expo Go, parce que l''achat et l''icône demandent du code propre au téléphone. Elle n''a ni serveur d''application ni paquet partagé avec un serveur (D-133 ne s''applique plus, D-220, D-378). Ses briques : Skia (react-native-skia) dessine l''art des photos et des vidéos et fait l''image fixe de « Partager ailleurs » (D-323) ; expo-sqlite et expo-secure-store gardent les données (D-359) ; react-native-iap parle au store (D-361) ; expo-image-picker ouvre la fenêtre photo (D-210, D-369) et l''appareil photo (D-296) ; expo-media-library montre dans l''appli la galerie et les albums du téléphone, et donne la durée d''une vidéo (D-169, D-254, D-295, D-368) ; expo-sharing ouvre la feuille de partage (F-019.c) ; expo-local-authentication demande le déverrouillage du téléphone (D-176) ; expo-localization donne la langue du téléphone (D-233) ; expo-alternate-app-icons change l''icône de l''écran d''accueil (D-338). Pour le catalogue (FL-31) : (1) le fetch de React Native lit la liste du catalogue en HTTPS sur notre seul domaine (D-375), sans cookie ni en-tête propre à l''appareil (NFR-X-36) ; (2) expo-file-system télécharge chaque vidéo dans un fichier à part, ne la range dans le cache qu''entière, et l''en efface (D-376) ; le cache est dans le dossier de caches du téléphone (Library/Caches sur iOS, le cacheDir de l''appli sur Android), que la sauvegarde du téléphone n''emporte pas et que le téléphone peut vider (D-374, NFR-X-57) ; (3) expo-network dit si le téléphone est sur Wi-Fi, sur les données mobiles ou sans réseau, et prévient quand cela change : l''appli le relit avant chaque téléchargement, et arrête celui en cours que F-087 n''autorise plus (NFR-X-58) ; (4) expo-video joue, en boucle et sans son (D-341), la vidéo du catalogue lue dans le cache, et la vidéo de la galerie dans le grand carré de P-12 (D-168) ; elle ne coupe pas la musique ou le son que le téléphone joue déjà. Une vidéo que expo-video ne lit pas est jetée, et l''art de sa graine prend sa place (D-375, D-376). Aucune autre bibliothèque réseau (ni client HTTP, ni cache de vidéos tout fait, ni lecture en streaming), ni de notifications, ni de tâche de fond : les téléchargements ne tournent qu''appli ouverte, au premier plan, et rien ne tourne appli fermée (D-272, D-376). Les permissions que ces briques ajoutent d''elles-mêmes sont retirées de la configuration, sauf l''appareil photo et les photos (D-368) et, sur Android, l''accès à internet et à l''état du réseau (INTERNET, ACCESS_NETWORK_STATE), que le téléphone accorde à l''installation sans rien demander au joueur (NFR-X-41). Où le cache note la liste du catalogue et les vidéos vues est au modèle de données (D-376). Maestro pilote l''appli sur un simulateur iPhone et un émulateur Android (D-143). Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : chaque brique ajoutée est celle qu''Expo fournit pour ce besoin ; un cache tenu par l''appli elle-même, plutôt que celui d''un lecteur vidéo tout fait, garde les règles de D-375 et D-376 (100 Mo, vidéos entières seulement, posts gardés en dernier, rien sur les données mobiles sans F-087).'
    impacte: [D-143, D-168, D-169, D-176, D-210, D-233, D-254, D-272, D-295, D-296, D-323, D-338, D-341, D-359, D-361, D-362, D-368, D-369, D-374, D-375, D-376, D-378, F-087, FL-31, NFR-X-36, NFR-X-41, NFR-X-57, NFR-X-58]

  - id: D-380
    sujet: 'Étape 8 : où le téléphone note le catalogue de vidéos et les vidéos vues'
    choix: 'Précise D-359, D-364 et D-376 pour D-374 et D-375 ; c''est le modèle de données de la Conception système (prompt 11). (1) Le média d''un post ou d''une story d''un compte fictif, ami compris, garde l''id de sa vidéo du catalogue (TB-43.video_catalogue), avec la graine et la durée que donne la liste du catalogue : un post gardé retrouve ainsi sa vidéo, ou dessine l''art de la même graine (D-375 (6), (7)). (2) Un troisième stockage s''ajoute aux deux de D-359 : le cache des vidéos du catalogue (N-29), des fichiers dans le dossier de caches du téléphone (D-379), hors de la sauvegarde, que le téléphone peut vider. Il garde la liste du catalogue telle que l''hébergeur la sert (TB-61 : pour chaque vidéo, son id, sa graine, sa durée et sa taille), remplacée entière quand une nouvelle arrive, et un fichier par vidéo entière, nommé par son id ; les fichiers présents se lisent dans le dossier, sans index à tenir. Rien du joueur n''y est : la liste et les fichiers sont les mêmes pour tous (D-374). (3) Les vidéos que le joueur a déjà vues, avec l''heure, sont dans la base du jeu (TB-60), pas dans le cache : elles disent ce que le joueur a regardé, si bien qu''elles suivent sa partie dans la sauvegarde du téléphone (D-227) et se vident avec « Effacer mes données » (F-063, D-376 (6)) ; quelques milliers de lignes courtes tiennent dans les 20 Mo de D-360. Le cache plein efface d''abord le fichier de la vidéo vue il y a le plus longtemps, d''après TB-60, ceux des posts gardés en dernier, d''après TB-43 (D-375 (1), (7)). (4) Le téléphone qui vide le dossier de caches emporte la liste et les fichiers ensemble : c''est la première ouverture de FL-31, sans rien perdre de la partie. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : ce que le joueur a vu fait partie de sa partie, comme ses likes, et la sauvegarde du téléphone l''emporte avec le reste ; la liste et les vidéos, elles, se retéléchargent et restent hors de la sauvegarde (NFR-X-57). Les garder ensemble dans le dossier de caches évite qu''un index désigne des fichiers que le téléphone a vidés.'
    impacte: [D-227, D-359, D-360, D-364, D-374, D-375, D-376, D-379, E-04, F-063, FL-31, NFR-X-31, NFR-X-57, N-16, N-29, TB-43, TB-60, TB-61]
    auto:
      statut: a_revoir
      question: 'Le jeu retient quelles vidéos le joueur a déjà vues, pour ne pas les lui remontrer. Ce souvenir suit-il sa partie sur un nouveau téléphone ?'
      options: ['Oui, avec la partie : sur un nouveau téléphone, ou après que le téléphone a fait de la place, le fil ne remontre pas les vidéos déjà vues ; « Effacer mes données » l''oublie', 'Non, seulement avec les vidéos téléchargées : sur un nouveau téléphone, ou quand le téléphone fait de la place, le fil peut remontrer des vidéos déjà vues']

  - id: D-381
    sujet: 'Étape 8 : le graphe des flux de données, avec l''hébergeur du catalogue'
    choix: 'Remplace D-365, dont il garde tous les nœuds et les flux, pour D-374 à D-380 ; c''est la section « Flux de données » de la Conception système (prompt 12). (1) 15 nœuds, N-16 à N-30, et 38 flux, DF-89 à DF-126 ; N-01 à N-15 et DF-01 à DF-88 restent retirés (D-220). (2) Une appli par téléphone (iOS, Android), même si leur code est commun (D-379), parce que chacune parle à son store et à sa sauvegarde ; les deux rôles ne parlent qu''à l''appli. (3) Sont des nœuds tiers les services hors de l''appli qui reçoivent ou donnent des données d''entité : l''App Store et Google Play (D-361) ; la galerie et l''appareil photo du téléphone ; la feuille de partage (F-019.c) ; l''écran d''accueil, pour l''icône (D-338) ; la sauvegarde iCloud et la sauvegarde Google, qui emportent la base du jeu (D-227), jamais le coffre (D-366) ni le cache des vidéos (D-380) ; et Cloudflare R2, l''hébergeur du catalogue (N-30, D-375). L''hébergeur est un tiers et non un serveur : il ne sert que des fichiers statiques, les mêmes pour tous, et ne reçoit rien du joueur (D-374, D-378). (4) Chaque appli lui demande la liste du catalogue et les vidéos (DF-123, DF-125), et il les lui rend (DF-124, DF-126), en HTTPS sur notre seul domaine (D-379) ; ces flux citent FL-31, le travail de fond, et F-052, la recherche qui attend ses vidéos (D-377). Le fil et les stories (F-009, F-011, F-012, F-036) ne lisent que le cache (DF-120, DF-122) : aucun n''attend un téléchargement (D-376). Les vidéos vues (TB-60) passent par les flux de la base du jeu, qui citent aussi FL-31, et la sauvegarde du téléphone les emporte avec elle (D-380). (5) Le déverrouillage du téléphone (D-176), la langue du téléphone (D-233), la réponse de la feuille de partage (D-322) et l''état du réseau que lit expo-network (D-379) ne portent aucune donnée d''entité : ni nœud ni flux. (6) Un flux est sensible dès qu''il porte une donnée du joueur (profil, posts, lieu, personnes identifiées, amis, messages, temps de jeu), une vraie photo, un achat, une copie qui quitte le téléphone, ou ce qui désigne le téléphone hors de lui : la demande à l''hébergeur l''est, car l''hébergeur y voit l''adresse IP du téléphone, l''heure et les vidéos demandées (D-374). Ne le sont pas les flux de l''icône (E-17), ceux du cache des vidéos (DF-119 à DF-122) et les réponses de l''hébergeur (DF-124, DF-126), qui ne portent que le catalogue, le même pour tous. 30 flux sur 38 sont sensibles. Le design ne change pas.'
    raison: 'Choix technique, sans effet pour le joueur : le graphe suit les trois stockages de D-380, les briques de D-379 et le modèle de données, et donne au modèle de menaces chaque chemin par lequel une donnée entre dans l''appli ou en sort, la demande à l''hébergeur comprise. La marquer sensible fait passer par le modèle de menaces l''adresse IP que voit l''hébergeur, même si aucune donnée du jeu ne la suit.'
    impacte: [D-220, D-227, D-361, D-365, D-366, D-374, D-375, D-376, D-377, D-378, D-379, D-380, F-052, FL-31, N-16, N-29, N-30]
```

```yaml
  - id: D-382
    sujet: 'Étape 8 : les contrats de pages avec le catalogue de vidéos'
    choix: 'Précise D-367 pour D-374 à D-381 ; ce sont les contrats de docs/pages (prompts 13 et 14 refaits). (1) Les composants qui montrent la vidéo d''un post ou d''une story d''un compte fictif, ami compris, sur P-03, P-10, P-16, P-30 et P-42, lisent TB-43.video_catalogue et le fichier dans le cache (DF-120, DF-122), et notent la vidéo vue dans TB-60 (DF-97, DF-99) ; sans le fichier, l''art de la même graine (D-375, D-376). Le fil de P-03 prend ses vidéos dans la liste du catalogue (TB-61) et le cache, jamais dans un téléchargement ; les résultats de P-15 placent toute la liste et téléchargent ce qui manque pendant P-15.a, 3 s au plus (D-377, D-378). P-39 ne montre que les posts du joueur, dessinés par le téléphone : ses composants ne changent pas. (2) Chaque composant qui rend gardé un post inventé (like, commentaire, enregistrement, envoi, partage, D-351) écrit aussi TB-43.duree_video_ms et TB-43.video_catalogue (D-380) ; « Tout effacer » sur P-21 vide TB-60 et remet éteint l''interrupteur des données mobiles (TB-57.videos_donnees_mobiles), et les fichiers du cache restent (D-376) ; la barre de progression d''une story lit la durée d''une vidéo (F-036). (3) La story d''un ami peut avoir une vidéo du catalogue, qui dure sa propre durée (D-374) : la description de F-036 le dit. (4) « Partager ailleurs » (F-019.c) d''un post vidéo d''un compte fictif partage une image de sa vidéo du catalogue, prise par expo-video (D-379) si le fichier est dans le cache, sinon l''art de sa graine ; l''image reste sans métadonnée (NFR-X-53). (5) Les flux DF-120 et DF-122 citent aussi F-009, le fil qui lit la liste et le cache, et F-019, le partage qui lit une image de la vidéo. Les autres composants qui passent par DF-97 à DF-100, E-04 ou E-17 gardent leur sens : ces flux ne gagnent que F-087 et FL-31. Aucun MANQUANT. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : l''image partagée est celle que le joueur voit sur le post ; l''art de la graine ne sert que quand la vidéo n''est pas sur le téléphone, comme dans le fil (D-375 (6)). Le reste suit le modèle de données (D-380) et le graphe des flux (D-381), sans effet pour le joueur.'
    impacte: [D-351, D-367, D-374, D-375, D-376, D-377, D-378, D-379, D-380, D-381, DF-120, DF-122, E-04, E-17, F-009, F-019, F-036, F-063, P-03, P-07, P-10, P-15, P-16, P-21, P-30, P-42, TB-43, TB-60, TB-61]
    auto:
      statut: a_revoir
      question: 'Le joueur partage hors du jeu un post vidéo d''un compte inventé. Quelle image part ?'
      options: ['Une image de la vidéo telle que le joueur la voit, quand elle est sur le téléphone ; sinon le dessin du téléphone pour le même post', 'Toujours le dessin du téléphone pour le même post : la même image avec ou sans réseau, mais pas celle que le joueur regardait']
  - id: D-383
    sujet: 'Étape 8 : le modèle de menaces avec l''hébergeur du catalogue'
    choix: 'Précise D-371 et D-372 pour D-374 à D-382 ; c''est l''onglet « Modèle de menaces » de la Conception système. (1) L''hébergeur (N-30) voit l''adresse IP du téléphone, l''heure et les vidéos demandées (DF-123, DF-125) : accepté, car la demande ne porte que le nom du fichier (NFR-X-36), et nous n''activons ni journal des accès ni mesure d''audience sur le domaine ni sur le bucket (NFR-X-60, D-334). Ce que les fiches des stores en disent est la question Q-19. (2) Un catalogue truqué (notre compte chez l''hébergeur ou notre domaine pris, un fichier changé en route) pourrait montrer à tous les joueurs une vidéo qui n''est pas à nous, ou un fichier fait pour attaquer le lecteur vidéo du téléphone : HTTPS seul sur notre domaine, une liste et des fichiers vérifiés avant d''entrer dans le cache et lus par expo-video seule (NFR-X-59), et seule l''équipe écrit dans le catalogue, avec la double authentification (NFR-X-60). Le reste du risque est accepté : la liste n''est pas signée. (3) Un hébergeur en panne, lent ou injoignable ne bloque rien : la dernière liste sert, puis l''art que dessine le téléphone, sans erreur (FL-31, NFR-X-32, NFR-X-42, NFR-X-43). (4) Un téléchargement sur les données mobiles contre le choix du joueur : NFR-X-58. (5) Le cache des vidéos (N-29) est dans l''espace privé de l''appli (NFR-X-40) et ne porte que le catalogue, le même pour tous ; après « Effacer mes données », ses fichiers restent (D-376) : qu''une vidéo y soit encore dit au plus qu''elle a été téléchargée, au hasard ou pour un post gardé, et c''est accepté. (6) Les vidéos vues (TB-60) partent dans la sauvegarde du téléphone avec la base du jeu, comme le reste de la partie (D-380). (7) Ce que les vidéos demandées par une recherche disent du mot tapé : D-384. Le modèle de menaces ajoute NFR-X-59 et NFR-X-60 à la page transverse. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : vérifier ce qui arrive et protéger nos comptes coupe les attaques les plus probables sans brique de plus ; signer la liste demanderait une bibliothèque de signature et une clé gardée hors ligne, contre un risque, la prise de nos comptes, que la double authentification rend déjà faible.'
    impacte: [D-334, D-371, D-372, D-374, D-375, D-376, D-379, D-380, D-381, N-29, N-30, NFR-X-32, NFR-X-36, NFR-X-40, NFR-X-58, NFR-X-59, NFR-X-60]
    auto:
      statut: a_revoir
      question: 'Si quelqu''un volait nos comptes chez l''hébergeur des vidéos, il pourrait montrer ses propres vidéos à tous les joueurs. Faut-il une protection de plus ?'
      options: ['Non : des comptes protégés par un second code et des fichiers vérifiés à l''arrivée suffisent ; le risque restant est accepté', 'Oui : le jeu vérifie une signature que seule l''équipe peut faire ; même avec nos comptes volés, aucune autre vidéo ne s''affiche, mais un peu plus de travail à la construction et une clé à garder en lieu sûr']
  - id: D-384
    sujet: 'Étape 8 : ce que les vidéos d''une recherche disent du mot tapé'
    choix: 'Précise D-377 et D-383. Le même mot donne toujours les mêmes résultats (D-307), et les vidéos du catalogue sont placées sur la ligne par leur graine : les vidéos qu''une recherche télécharge (DF-123, DF-125) désignent donc l''endroit de la ligne où tombe le mot. Qui verrait ces demandes et connaîtrait le calcul du jeu, lisible dans l''appli, pourrait retrouver un mot courant en essayant un dictionnaire. Accepté : la demande ne porte ni le mot ni un identifiant du joueur (NFR-X-36), nous ne gardons aucun journal des accès (NFR-X-60), et seules les vidéos qui manquent au cache sont demandées, mêlées aux téléchargements de fond de FL-31. D-377 garde donc le téléchargement des résultats pendant l''anneau de P-15.a. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : le risque suppose que quelqu''un garde et analyse ces demandes, ce que NFR-X-60 exclut de notre côté ; ne montrer que le cache dans la recherche retirerait les vraies vidéos de la plupart des résultats.'
    impacte: [D-087, D-307, D-377, D-383, F-052, FL-25, NFR-X-36, NFR-X-60]
    auto:
      statut: a_revoir
      question: 'Quand le joueur cherche un mot, le jeu télécharge les vidéos des résultats qui lui manquent. L''hébergeur ne reçoit jamais le mot, mais quelqu''un qui analyserait ces téléchargements pourrait le deviner. Que fait-on ?'
      options: ['On l''accepte : personne ne garde ces téléchargements chez nous, et la recherche montre les vraies vidéos', 'La recherche ne montre que les vidéos déjà sur le téléphone, les autres en dessin : rien à deviner, mais moins de vraies vidéos dans les résultats']
  - id: D-385
    sujet: 'Étape 8 : l''infrastructure avec l''hébergeur du catalogue'
    choix: 'Précise D-373 et D-375 (3) pour D-374 à D-384 ; c''est l''onglet « Infrastructure » de la Conception système (prompt 16 refait). D-373 vaut toujours pour le téléphone ; son point (1) ne vaut plus que pour les données du jeu, et son point (6) est remplacé par le point (6) ci-dessous. (1) Le jeu ne loue qu''une chose : le catalogue de vidéos, un bucket Cloudflare R2 (N-30) derrière notre nom de domaine, avec le cache de Cloudflare devant lui (IR-01). Ni serveur d''application, ni base, ni file, ni worker chez nous (D-378) ; le téléchargement du catalogue (FL-31) tourne dans l''appli, sans file (D-376, D-379). Le bucket ne garde que le catalogue, le même pour tous ; les données du jeu restent sur le téléphone et dans sa sauvegarde (NFR-X-35). (2) Le bucket est en Europe de l''Ouest (indication de lieu WEUR de R2), sans juridiction imposée, puisqu''il ne garde aucune donnée du joueur ; c''est près de l''équipe qui y publie. Le téléphone le lit par le centre de Cloudflare le plus proche de lui. (3) Le domaine est pris chez Cloudflare Registrar, sur le même compte, et se renouvelle tout seul (NFR-X-60) : un domaine servi par R2 a de toute façon ses DNS chez Cloudflare. Son nom et le compte sont la question Q-20. (4) Le cache de Cloudflare devant le domaine garde une vidéo un an, car son nom est son id et elle ne change jamais, et la liste du catalogue 5 minutes : une vidéo ajoutée arrive sur les téléphones dans les 5 minutes, sans mise à jour de l''appli (D-375 (4)). (5) Taille : 1 000 à 2 000 vidéos d''environ 1 Mo, 5 Mo au plus, soit 1 à 2 Go, et une liste de moins de 1 Mo (NFR-X-59) ; de l''ordre de 100 lectures par joueur et par jour de jeu (NFR-X-30), presque toutes servies par le cache. Aucune sauvegarde ni aucun secours du bucket : l''équipe garde l''original de chaque vidéo et la liste, et l''outil qui publie les remet en entier ; hébergeur en panne, le téléphone garde sa dernière liste et son cache, puis l''art qu''il dessine (NFR-X-32, D-383). (6) Seul l''outil de publication de l''équipe, sur son ordinateur, écrit dans le bucket, avec un jeton limité à ce bucket (NFR-X-60). Il envoie d''abord les vidéos nouvelles, puis la liste, qui ne nomme ainsi jamais un fichier absent ; une vidéo retirée sort d''abord de la liste, puis du bucket et du cache. Le bucket, le domaine, le cache et le jeton sont décrits dans le dossier infra/ (IR-01), créé à la bêta avec eux. (7) Avant la bêta, un faux hébergeur sur l''ordinateur de l''équipe sert la même liste et les mêmes fichiers, sous les mêmes règles (HTTPS, tailles, durées du cache) ; les tests de NFR-X-30, NFR-X-57, NFR-X-58 et NFR-X-59 tournent contre lui. C''est un outil de test, hors de infra/. (8) L''hébergeur voit l''adresse IP du téléphone dans les demandes (DF-123, DF-125), mais nous n''en gardons rien, sans journal des accès (NFR-X-60) : aucune donnée d''un flux sensible n''est gardée hors du téléphone et de sa sauvegarde. Ce que Cloudflare garde de lui-même est la question Q-19. Le design ne change pas.'
    raison: 'Recommandé sur pilote automatique : D-375 a choisi l''hébergeur ; un bucket près de l''équipe, derrière le cache de Cloudflare, sert vite les joueurs partout sans rien garder d''eux. Une copie de secours du bucket coûterait sans rien protéger : les originaux sont chez l''équipe, et le jeu marche sans hébergeur (NFR-X-32). Le bucket et le domaine ne se paient qu''à la bêta (D-375 (3)).'
    impacte: [D-373, D-375, D-378, D-379, D-381, D-383, FL-25, FL-31, N-29, N-30, NFR-X-30, NFR-X-35, NFR-X-59, NFR-X-60]
    auto:
      statut: a_revoir
      question: 'Les vidéos du jeu sont rangées en ligne chez Cloudflare, qui les envoie aux téléphones. Où les ranger, et faut-il en garder une copie de secours ?'
      options: ['En Europe de l''Ouest, près de l''équipe, sans copie de secours : l''équipe garde les originaux et peut tout republier ; si Cloudflare tombe en panne, le joueur voit les vidéos déjà sur son téléphone, puis le dessin du téléphone', 'Dans la zone Europe que Cloudflare garantit, avec une copie de secours : rien ne change pour le joueur, mais c''est un peu plus cher et plus long à mettre en place, pour des vidéos que l''équipe a déjà', 'Où Cloudflare veut, sans copie de secours : rien ne change pour le joueur ; l''équipe publie peut-être un peu plus lentement']
  - id: D-386
    sujet: 'Étape 8 : la petite image d''un post vidéo d''un compte fictif'
    choix: 'Précise D-344 et D-382 pour D-375 et D-380 ; ce sont les contrats de docs/pages (prompt 13 refait sur les composants que D-382 n''avait pas repris, puis prompt 14). Là où un post gardé d''un compte fictif se montre en petite image fixe, et non en vidéo qui joue (la carte d''un post reçu dans une conversation sur P-09, F-075 ; les 4 tuiles floutées d''une collection sur P-17 et la grille d''une collection sur P-40, F-085), la première image immobile d''un post vidéo (D-344) est celle de sa vidéo du catalogue, prise par expo-video (D-379) dans le fichier du cache et gardée en mémoire seulement, comme pour « Partager ailleurs » (D-382 (4)) ; sans le fichier, celle de l''art de sa graine (D-375 (6)). Une petite image ne note pas la vidéo vue (TB-60). Ces composants lisent TB-43.video_catalogue et le cache (DF-120, DF-122), qui citent aussi F-075 et F-085. La miniature d''une notification sur P-04 et la grille de ses posts sur P-17 ne montrent que des posts du joueur, dessinés par le téléphone : elles ne changent pas. Les autres composants que touchent E-04, F-009, F-036, TB-43, DF-97 à DF-100, DF-111, DF-112, N-20 et N-21 depuis D-367 gardent leur sens. Aucun MANQUANT. Le design ne change pas.'
    raison: 'Suit D-344 (une tuile montre la première image de son post) et D-375 (6) (sans le fichier, l''art de la même graine) : depuis D-374, la vidéo d''un post de compte fictif est celle du catalogue. Le même post a ainsi la même image dans le fil, en petit et dans le partage (D-382 (4)), sans choix nouveau pour le joueur.'
    impacte: [D-344, D-375, D-379, D-380, D-382, DF-120, DF-122, F-075, F-085, P-09, P-17, P-40, TB-43]
  - id: D-387
    sujet: 'L''interrupteur des données mobiles dessiné sur P-23'
    choix: 'Précise D-375 (2) pour F-087. Sur P-23 Interface de l''appli, l''interrupteur « Télécharger les vidéos avec les données mobiles » est dessiné sous « Carrousels de pause », gris au départ. Sous son nom, une ligne grise dit « Sinon, seulement en Wi-Fi. », comme « Toutes les 5 à 8 publications. » sous « Carrousels de pause » (F-067). Le prompt 9 constate que le design correspond : F-087 ne porte plus design_a_mettre_a_jour.'
    raison: 'Recommandé sur pilote automatique : la ligne dit ce que fait l''interrupteur éteint, ce que son nom ne dit pas, en quatre mots.'
    impacte: [D-375, F-067, F-087, P-23]
    auto:
      statut: a_revoir
      question: 'Dans « Interface de l''appli », un nouvel interrupteur « Télécharger les vidéos avec les données mobiles » est éteint au départ. Que dit la petite ligne grise sous son nom ?'
      options: ['« Sinon, seulement en Wi-Fi. » : le joueur comprend qu''éteint, les vidéos arrivent quand même, en Wi-Fi', 'Pas de ligne : la ligne est plus courte, mais le joueur doit deviner ce qui se passe quand c''est éteint', '« Environ 1 Mo par vidéo. » : le joueur voit ce que ça coûte en données, mais pas ce qui se passe quand c''est éteint']
```

```yaml
ids_retires:
  - {id: F-013, decision: D-002}
  - {id: F-023, decision: D-017}
  - {id: F-029, decision: D-015}
  - {id: F-032, decision: D-018}
  - {id: F-035, decision: D-001}
  - {id: F-058.a, decision: D-020}
  - {id: F-064, decision: D-020}
  - {id: F-067.a, decision: D-021}
  - {id: F-069, decision: D-047}
  - {id: F-020.a, decision: D-049}
  - {id: DF-62, decision: D-202}
  - {id: DF-63, decision: D-202}
  - {id: E-02, decision: D-225}
  - {id: E-15, decision: D-228}
  - {id: E-16, decision: D-228}
  - {id: E-18, decision: D-225}
  - {id: F-001, decision: D-225}
  - {id: F-001.a, decision: D-225}
  - {id: F-002.a, decision: D-228}
  - {id: F-003, decision: D-225}
  - {id: F-004, decision: D-225}
  - {id: F-006, decision: D-225}
  - {id: F-007, decision: D-225}
  - {id: F-008, decision: D-225}
  - {id: F-015, decision: D-228}
  - {id: F-015.a, decision: D-228}
  - {id: F-039, decision: D-231}
  - {id: F-065, decision: D-228}
  - {id: F-071, decision: D-225}
  - {id: F-073, decision: D-228}
  - {id: F-074, decision: D-220}
  - {id: F-076, decision: D-225}
  - {id: F-080, decision: D-225}
  - {id: F-081, decision: D-225}
  - {id: F-082, decision: D-225}
  - {id: P-01, decision: D-225}
  - {id: P-01.a, decision: D-225}
  - {id: P-01.b, decision: D-225}
  - {id: P-01.c, decision: D-225}
  - {id: P-01.d, decision: D-225}
  - {id: P-01.e, decision: D-225}
  - {id: P-01.f, decision: D-225}
  - {id: P-02, decision: D-225}
  - {id: P-02.a, decision: D-225}
  - {id: P-02.b, decision: D-225}
  - {id: P-02.c, decision: D-225}
  - {id: P-03.c, decision: D-228}
  - {id: P-03.e, decision: D-239}
  - {id: P-03.f, decision: D-239}
  - {id: P-04.d, decision: D-239}
  - {id: P-04.e, decision: D-239}
  - {id: P-05.c, decision: D-239}
  - {id: P-06.a, decision: D-239}
  - {id: P-06.b, decision: D-239}
  - {id: P-07.a, decision: D-239}
  - {id: P-09.c, decision: D-239}
  - {id: P-09.e, decision: D-239}
  - {id: P-11.c, decision: D-239}
  - {id: P-11.d, decision: D-239}
  - {id: P-11.e, decision: D-239}
  - {id: P-13.a, decision: D-239}
  - {id: P-13.b, decision: D-239}
  - {id: P-19.a, decision: D-239}
  - {id: P-19.b, decision: D-239}
  - {id: P-03.g, decision: D-225}
  - {id: P-21.b, decision: D-225}
  - {id: P-22, decision: D-228}
  - {id: P-22.a, decision: D-228}
  - {id: P-22.b, decision: D-228}
  - {id: P-27.a, decision: D-239}
  - {id: P-27.b, decision: D-239}
  - {id: P-27.c, decision: D-225}
  - {id: P-29, decision: D-220}
  - {id: P-31.a, decision: D-239}
  - {id: P-32.d, decision: D-239}
  - {id: P-33, decision: D-225}
  - {id: P-33.a, decision: D-225}
  - {id: P-33.b, decision: D-225}
  - {id: P-33.c, decision: D-225}
  - {id: P-33.d, decision: D-225}
  - {id: P-33.e, decision: D-225}
  - {id: P-33.f, decision: D-225}
  - {id: P-34, decision: D-225}
  - {id: P-34.a, decision: D-225}
  - {id: P-34.b, decision: D-225}
  - {id: P-35, decision: D-225}
  - {id: P-35.a, decision: D-225}
  - {id: P-35.b, decision: D-225}
  - {id: P-35.c, decision: D-225}
  - {id: P-35.d, decision: D-225}
  - {id: P-35.e, decision: D-225}
  - {id: P-35.f, decision: D-225}
  - {id: C-01-01, decision: D-220}
  - {id: C-01-02, decision: D-220}
  - {id: C-01-03, decision: D-220}
  - {id: C-01-04, decision: D-220}
  - {id: C-01-05, decision: D-220}
  - {id: C-01-06, decision: D-220}
  - {id: C-01-07, decision: D-220}
  - {id: C-02-01, decision: D-220}
  - {id: C-02-02, decision: D-220}
  - {id: C-02-03, decision: D-220}
  - {id: C-02-04, decision: D-220}
  - {id: C-02-05, decision: D-220}
  - {id: C-02-06, decision: D-220}
  - {id: C-02-07, decision: D-220}
  - {id: C-03-01, decision: D-220}
  - {id: C-03-02, decision: D-220}
  - {id: C-03-03, decision: D-220}
  - {id: C-03-04, decision: D-220}
  - {id: C-03-05, decision: D-220}
  - {id: C-03-06, decision: D-220}
  - {id: C-03-07, decision: D-220}
  - {id: C-03-08, decision: D-220}
  - {id: C-03-09, decision: D-220}
  - {id: C-03-10, decision: D-220}
  - {id: C-03-11, decision: D-220}
  - {id: C-03-12, decision: D-220}
  - {id: C-03-13, decision: D-220}
  - {id: C-03-14, decision: D-220}
  - {id: C-03-15, decision: D-220}
  - {id: C-03-16, decision: D-220}
  - {id: C-03-17, decision: D-220}
  - {id: C-03-18, decision: D-220}
  - {id: C-03-19, decision: D-220}
  - {id: C-03-20, decision: D-220}
  - {id: C-03-21, decision: D-220}
  - {id: C-03-22, decision: D-220}
  - {id: C-03-23, decision: D-220}
  - {id: C-03-24, decision: D-220}
  - {id: C-03-25, decision: D-220}
  - {id: C-03-26, decision: D-220}
  - {id: C-03-27, decision: D-220}
  - {id: C-03-28, decision: D-220}
  - {id: C-03-29, decision: D-220}
  - {id: C-03-30, decision: D-220}
  - {id: C-04-01, decision: D-220}
  - {id: C-04-02, decision: D-220}
  - {id: C-04-03, decision: D-220}
  - {id: C-04-04, decision: D-220}
  - {id: C-04-05, decision: D-220}
  - {id: C-04-06, decision: D-220}
  - {id: C-04-07, decision: D-220}
  - {id: C-04-08, decision: D-220}
  - {id: C-05-01, decision: D-220}
  - {id: C-05-02, decision: D-220}
  - {id: C-05-03, decision: D-220}
  - {id: C-05-04, decision: D-220}
  - {id: C-05-05, decision: D-220}
  - {id: C-05-06, decision: D-220}
  - {id: C-05-07, decision: D-220}
  - {id: C-06-01, decision: D-220}
  - {id: C-06-02, decision: D-220}
  - {id: C-06-03, decision: D-220}
  - {id: C-06-04, decision: D-220}
  - {id: C-06-05, decision: D-220}
  - {id: C-06-06, decision: D-220}
  - {id: C-07-01, decision: D-220}
  - {id: C-07-02, decision: D-220}
  - {id: C-07-03, decision: D-220}
  - {id: C-07-04, decision: D-220}
  - {id: C-07-05, decision: D-220}
  - {id: C-07-06, decision: D-220}
  - {id: C-08-01, decision: D-220}
  - {id: C-08-02, decision: D-220}
  - {id: C-08-03, decision: D-220}
  - {id: C-08-04, decision: D-220}
  - {id: C-08-05, decision: D-220}
  - {id: C-08-06, decision: D-220}
  - {id: C-08-07, decision: D-220}
  - {id: C-08-08, decision: D-220}
  - {id: C-08-09, decision: D-220}
  - {id: C-08-10, decision: D-220}
  - {id: C-08-11, decision: D-220}
  - {id: C-08-12, decision: D-220}
  - {id: C-08-13, decision: D-220}
  - {id: C-08-14, decision: D-220}
  - {id: C-08-15, decision: D-220}
  - {id: C-08-16, decision: D-220}
  - {id: C-08-17, decision: D-220}
  - {id: C-08-18, decision: D-220}
  - {id: C-09-01, decision: D-220}
  - {id: C-09-02, decision: D-220}
  - {id: C-09-03, decision: D-220}
  - {id: C-09-04, decision: D-220}
  - {id: C-09-05, decision: D-220}
  - {id: C-09-06, decision: D-220}
  - {id: C-09-07, decision: D-220}
  - {id: C-09-08, decision: D-220}
  - {id: C-09-09, decision: D-220}
  - {id: C-09-10, decision: D-220}
  - {id: C-09-11, decision: D-220}
  - {id: C-09-12, decision: D-220}
  - {id: C-09-13, decision: D-220}
  - {id: C-09-14, decision: D-220}
  - {id: C-09-15, decision: D-220}
  - {id: C-09-16, decision: D-220}
  - {id: C-09-17, decision: D-220}
  - {id: C-10-01, decision: D-220}
  - {id: C-10-02, decision: D-220}
  - {id: C-10-03, decision: D-220}
  - {id: C-10-04, decision: D-220}
  - {id: C-10-05, decision: D-220}
  - {id: C-10-06, decision: D-220}
  - {id: C-10-07, decision: D-220}
  - {id: C-10-08, decision: D-220}
  - {id: C-11-01, decision: D-220}
  - {id: C-11-02, decision: D-220}
  - {id: C-11-03, decision: D-220}
  - {id: C-11-04, decision: D-220}
  - {id: C-11-05, decision: D-220}
  - {id: C-11-06, decision: D-220}
  - {id: C-11-07, decision: D-220}
  - {id: C-11-08, decision: D-220}
  - {id: C-11-09, decision: D-220}
  - {id: C-11-10, decision: D-220}
  - {id: C-11-11, decision: D-220}
  - {id: C-12-01, decision: D-220}
  - {id: C-12-02, decision: D-220}
  - {id: C-12-03, decision: D-220}
  - {id: C-12-04, decision: D-220}
  - {id: C-12-05, decision: D-220}
  - {id: C-12-06, decision: D-220}
  - {id: C-12-07, decision: D-220}
  - {id: C-12-08, decision: D-220}
  - {id: C-12-09, decision: D-220}
  - {id: C-12-10, decision: D-220}
  - {id: C-12-11, decision: D-220}
  - {id: C-12-12, decision: D-220}
  - {id: C-12-13, decision: D-220}
  - {id: C-13-01, decision: D-220}
  - {id: C-13-02, decision: D-220}
  - {id: C-13-03, decision: D-220}
  - {id: C-13-04, decision: D-220}
  - {id: C-13-05, decision: D-220}
  - {id: C-13-06, decision: D-220}
  - {id: C-13-07, decision: D-220}
  - {id: C-13-08, decision: D-220}
  - {id: C-13-09, decision: D-220}
  - {id: C-13-10, decision: D-220}
  - {id: C-13-11, decision: D-220}
  - {id: C-13-12, decision: D-220}
  - {id: C-14-01, decision: D-220}
  - {id: C-14-02, decision: D-220}
  - {id: C-14-03, decision: D-220}
  - {id: C-14-04, decision: D-220}
  - {id: C-14-05, decision: D-220}
  - {id: C-14-06, decision: D-220}
  - {id: C-14-07, decision: D-220}
  - {id: C-14-08, decision: D-220}
  - {id: C-14-09, decision: D-220}
  - {id: C-14-10, decision: D-220}
  - {id: C-15-01, decision: D-220}
  - {id: C-15-02, decision: D-220}
  - {id: C-15-03, decision: D-220}
  - {id: C-15-04, decision: D-220}
  - {id: C-15-05, decision: D-220}
  - {id: C-15-06, decision: D-220}
  - {id: C-15-07, decision: D-220}
  - {id: C-15-08, decision: D-220}
  - {id: C-15-09, decision: D-220}
  - {id: C-15-10, decision: D-220}
  - {id: C-16-01, decision: D-220}
  - {id: C-16-02, decision: D-220}
  - {id: C-16-03, decision: D-220}
  - {id: C-16-04, decision: D-220}
  - {id: C-16-05, decision: D-220}
  - {id: C-16-06, decision: D-220}
  - {id: C-16-07, decision: D-220}
  - {id: C-16-08, decision: D-220}
  - {id: C-16-09, decision: D-220}
  - {id: C-16-10, decision: D-220}
  - {id: C-16-11, decision: D-220}
  - {id: C-16-12, decision: D-220}
  - {id: C-16-13, decision: D-220}
  - {id: C-16-14, decision: D-220}
  - {id: C-16-15, decision: D-220}
  - {id: C-16-16, decision: D-220}
  - {id: C-16-17, decision: D-220}
  - {id: C-16-18, decision: D-220}
  - {id: C-16-19, decision: D-220}
  - {id: C-16-20, decision: D-220}
  - {id: C-17-01, decision: D-220}
  - {id: C-17-02, decision: D-220}
  - {id: C-17-03, decision: D-220}
  - {id: C-17-04, decision: D-220}
  - {id: C-17-05, decision: D-220}
  - {id: C-17-06, decision: D-220}
  - {id: C-17-07, decision: D-220}
  - {id: C-17-08, decision: D-220}
  - {id: C-17-09, decision: D-220}
  - {id: C-17-10, decision: D-220}
  - {id: C-17-11, decision: D-220}
  - {id: C-17-12, decision: D-220}
  - {id: C-17-13, decision: D-220}
  - {id: C-17-14, decision: D-220}
  - {id: C-17-15, decision: D-220}
  - {id: C-17-16, decision: D-220}
  - {id: C-17-17, decision: D-220}
  - {id: C-17-18, decision: D-220}
  - {id: C-17-19, decision: D-220}
  - {id: C-17-20, decision: D-220}
  - {id: C-17-21, decision: D-220}
  - {id: C-17-22, decision: D-220}
  - {id: C-18-01, decision: D-220}
  - {id: C-18-02, decision: D-220}
  - {id: C-18-03, decision: D-220}
  - {id: C-18-04, decision: D-220}
  - {id: C-19-01, decision: D-220}
  - {id: C-19-02, decision: D-220}
  - {id: C-19-03, decision: D-220}
  - {id: C-19-04, decision: D-220}
  - {id: C-19-05, decision: D-220}
  - {id: C-19-06, decision: D-220}
  - {id: C-19-07, decision: D-220}
  - {id: C-20-01, decision: D-220}
  - {id: C-20-02, decision: D-220}
  - {id: C-20-03, decision: D-220}
  - {id: C-20-04, decision: D-220}
  - {id: C-20-05, decision: D-220}
  - {id: C-20-06, decision: D-220}
  - {id: C-20-07, decision: D-220}
  - {id: C-21-01, decision: D-220}
  - {id: C-21-02, decision: D-220}
  - {id: C-21-03, decision: D-220}
  - {id: C-21-04, decision: D-220}
  - {id: C-21-05, decision: D-220}
  - {id: C-21-06, decision: D-220}
  - {id: C-21-07, decision: D-220}
  - {id: C-21-08, decision: D-220}
  - {id: C-21-09, decision: D-220}
  - {id: C-21-10, decision: D-220}
  - {id: C-21-11, decision: D-220}
  - {id: C-22-01, decision: D-220}
  - {id: C-22-02, decision: D-220}
  - {id: C-22-03, decision: D-220}
  - {id: C-22-04, decision: D-220}
  - {id: C-22-05, decision: D-220}
  - {id: C-22-06, decision: D-220}
  - {id: C-22-07, decision: D-220}
  - {id: C-22-08, decision: D-220}
  - {id: C-23-01, decision: D-220}
  - {id: C-23-02, decision: D-220}
  - {id: C-23-03, decision: D-220}
  - {id: C-23-04, decision: D-220}
  - {id: C-23-05, decision: D-220}
  - {id: C-23-06, decision: D-220}
  - {id: C-24-01, decision: D-220}
  - {id: C-24-02, decision: D-220}
  - {id: C-24-03, decision: D-220}
  - {id: C-24-04, decision: D-220}
  - {id: C-24-05, decision: D-220}
  - {id: C-24-06, decision: D-220}
  - {id: C-25-01, decision: D-220}
  - {id: C-25-02, decision: D-220}
  - {id: C-25-04, decision: D-220}
  - {id: C-25-06, decision: D-220}
  - {id: C-25-07, decision: D-220}
  - {id: C-26-01, decision: D-220}
  - {id: C-26-02, decision: D-220}
  - {id: C-26-03, decision: D-220}
  - {id: C-26-04, decision: D-220}
  - {id: C-26-05, decision: D-220}
  - {id: C-27-01, decision: D-220}
  - {id: C-27-02, decision: D-220}
  - {id: C-27-03, decision: D-220}
  - {id: C-27-04, decision: D-220}
  - {id: C-27-05, decision: D-220}
  - {id: C-27-06, decision: D-220}
  - {id: C-27-07, decision: D-220}
  - {id: C-28-01, decision: D-220}
  - {id: C-28-02, decision: D-220}
  - {id: C-28-03, decision: D-220}
  - {id: C-28-04, decision: D-220}
  - {id: C-28-05, decision: D-220}
  - {id: C-28-06, decision: D-220}
  - {id: C-28-07, decision: D-220}
  - {id: C-29-01, decision: D-220}
  - {id: C-29-02, decision: D-220}
  - {id: C-29-03, decision: D-220}
  - {id: C-30-01, decision: D-220}
  - {id: C-30-02, decision: D-220}
  - {id: C-30-03, decision: D-220}
  - {id: C-30-04, decision: D-220}
  - {id: C-30-05, decision: D-220}
  - {id: C-30-06, decision: D-220}
  - {id: C-30-07, decision: D-220}
  - {id: C-30-08, decision: D-220}
  - {id: C-30-09, decision: D-220}
  - {id: C-30-10, decision: D-220}
  - {id: C-30-11, decision: D-220}
  - {id: C-31-01, decision: D-220}
  - {id: C-31-02, decision: D-220}
  - {id: C-31-03, decision: D-220}
  - {id: C-31-04, decision: D-220}
  - {id: C-31-05, decision: D-220}
  - {id: C-31-06, decision: D-220}
  - {id: C-31-07, decision: D-220}
  - {id: C-31-08, decision: D-220}
  - {id: C-31-09, decision: D-220}
  - {id: C-32-01, decision: D-220}
  - {id: C-32-02, decision: D-220}
  - {id: C-32-03, decision: D-220}
  - {id: C-32-04, decision: D-220}
  - {id: C-32-05, decision: D-220}
  - {id: C-32-06, decision: D-220}
  - {id: C-33-01, decision: D-220}
  - {id: C-33-02, decision: D-220}
  - {id: C-33-03, decision: D-220}
  - {id: C-33-04, decision: D-220}
  - {id: C-33-05, decision: D-220}
  - {id: C-33-06, decision: D-220}
  - {id: C-34-01, decision: D-220}
  - {id: C-34-02, decision: D-220}
  - {id: C-34-03, decision: D-220}
  - {id: C-34-04, decision: D-220}
  - {id: C-34-05, decision: D-220}
  - {id: C-35-01, decision: D-220}
  - {id: C-35-02, decision: D-220}
  - {id: C-35-03, decision: D-220}
  - {id: C-35-04, decision: D-220}
  - {id: C-35-05, decision: D-220}
  - {id: C-35-06, decision: D-220}
  - {id: C-35-07, decision: D-220}
  - {id: C-35-08, decision: D-220}
  - {id: C-35-09, decision: D-220}
  - {id: DF-01, decision: D-220}
  - {id: DF-02, decision: D-220}
  - {id: DF-03, decision: D-220}
  - {id: DF-04, decision: D-220}
  - {id: DF-05, decision: D-220}
  - {id: DF-06, decision: D-220}
  - {id: DF-07, decision: D-220}
  - {id: DF-08, decision: D-220}
  - {id: DF-09, decision: D-220}
  - {id: DF-10, decision: D-220}
  - {id: DF-11, decision: D-220}
  - {id: DF-12, decision: D-220}
  - {id: DF-13, decision: D-220}
  - {id: DF-14, decision: D-220}
  - {id: DF-15, decision: D-220}
  - {id: DF-16, decision: D-220}
  - {id: DF-17, decision: D-220}
  - {id: DF-18, decision: D-220}
  - {id: DF-19, decision: D-220}
  - {id: DF-20, decision: D-220}
  - {id: DF-21, decision: D-220}
  - {id: DF-22, decision: D-220}
  - {id: DF-23, decision: D-220}
  - {id: DF-24, decision: D-220}
  - {id: DF-25, decision: D-220}
  - {id: DF-26, decision: D-220}
  - {id: DF-27, decision: D-220}
  - {id: DF-28, decision: D-220}
  - {id: DF-29, decision: D-220}
  - {id: DF-30, decision: D-220}
  - {id: DF-31, decision: D-220}
  - {id: DF-32, decision: D-220}
  - {id: DF-33, decision: D-220}
  - {id: DF-34, decision: D-220}
  - {id: DF-35, decision: D-220}
  - {id: DF-36, decision: D-220}
  - {id: DF-37, decision: D-220}
  - {id: DF-38, decision: D-220}
  - {id: DF-39, decision: D-220}
  - {id: DF-40, decision: D-220}
  - {id: DF-41, decision: D-220}
  - {id: DF-42, decision: D-220}
  - {id: DF-43, decision: D-220}
  - {id: DF-44, decision: D-220}
  - {id: DF-45, decision: D-220}
  - {id: DF-46, decision: D-220}
  - {id: DF-47, decision: D-220}
  - {id: DF-48, decision: D-220}
  - {id: DF-49, decision: D-220}
  - {id: DF-50, decision: D-220}
  - {id: DF-51, decision: D-220}
  - {id: DF-52, decision: D-220}
  - {id: DF-53, decision: D-220}
  - {id: DF-54, decision: D-220}
  - {id: DF-55, decision: D-220}
  - {id: DF-56, decision: D-220}
  - {id: DF-57, decision: D-220}
  - {id: DF-58, decision: D-220}
  - {id: DF-59, decision: D-220}
  - {id: DF-60, decision: D-220}
  - {id: DF-61, decision: D-220}
  - {id: DF-64, decision: D-220}
  - {id: DF-65, decision: D-220}
  - {id: DF-66, decision: D-220}
  - {id: DF-67, decision: D-220}
  - {id: DF-68, decision: D-220}
  - {id: DF-69, decision: D-220}
  - {id: DF-70, decision: D-220}
  - {id: DF-71, decision: D-220}
  - {id: DF-72, decision: D-220}
  - {id: DF-73, decision: D-220}
  - {id: DF-74, decision: D-220}
  - {id: DF-75, decision: D-220}
  - {id: DF-76, decision: D-220}
  - {id: DF-77, decision: D-220}
  - {id: DF-78, decision: D-220}
  - {id: DF-79, decision: D-220}
  - {id: DF-80, decision: D-220}
  - {id: DF-81, decision: D-220}
  - {id: DF-82, decision: D-220}
  - {id: DF-83, decision: D-220}
  - {id: DF-84, decision: D-220}
  - {id: DF-85, decision: D-220}
  - {id: DF-86, decision: D-220}
  - {id: DF-87, decision: D-220}
  - {id: DF-88, decision: D-220}
  - {id: FL-01, decision: D-220}
  - {id: FL-02, decision: D-220}
  - {id: FL-03, decision: D-220}
  - {id: FL-04, decision: D-220}
  - {id: FL-05, decision: D-220}
  - {id: FL-06, decision: D-220}
  - {id: FL-07, decision: D-220}
  - {id: FL-08, decision: D-220}
  - {id: FL-09, decision: D-220}
  - {id: FL-11, decision: D-220}
  - {id: FL-12, decision: D-220}
  - {id: FL-13, decision: D-220}
  - {id: FL-14, decision: D-220}
  - {id: FL-15, decision: D-220}
  - {id: FL-16, decision: D-220}
  - {id: FL-17, decision: D-220}
  - {id: N-01, decision: D-220}
  - {id: N-02, decision: D-220}
  - {id: N-03, decision: D-220}
  - {id: N-04, decision: D-220}
  - {id: N-05, decision: D-220}
  - {id: N-06, decision: D-220}
  - {id: N-07, decision: D-220}
  - {id: N-08, decision: D-220}
  - {id: N-09, decision: D-220}
  - {id: N-10, decision: D-220}
  - {id: N-11, decision: D-220}
  - {id: N-12, decision: D-220}
  - {id: N-13, decision: D-220}
  - {id: N-14, decision: D-220}
  - {id: N-15, decision: D-220}
  - {id: TB-01, decision: D-220}
  - {id: TB-02, decision: D-220}
  - {id: TB-03, decision: D-220}
  - {id: TB-04, decision: D-220}
  - {id: TB-05, decision: D-220}
  - {id: TB-06, decision: D-220}
  - {id: TB-07, decision: D-220}
  - {id: TB-08, decision: D-220}
  - {id: TB-09, decision: D-220}
  - {id: TB-10, decision: D-220}
  - {id: TB-11, decision: D-220}
  - {id: TB-12, decision: D-220}
  - {id: TB-13, decision: D-220}
  - {id: TB-14, decision: D-220}
  - {id: TB-15, decision: D-220}
  - {id: TB-16, decision: D-220}
  - {id: TB-17, decision: D-220}
  - {id: TB-18, decision: D-220}
  - {id: TB-19, decision: D-220}
  - {id: TB-20, decision: D-220}
  - {id: TB-21, decision: D-220}
  - {id: TB-22, decision: D-220}
  - {id: TB-23, decision: D-220}
  - {id: TB-24, decision: D-220}
  - {id: TB-25, decision: D-220}
  - {id: TB-26, decision: D-220}
  - {id: TB-27, decision: D-220}
  - {id: TB-28, decision: D-220}
  - {id: TB-29, decision: D-220}
  - {id: TB-30, decision: D-220}
  - {id: TB-31, decision: D-220}
  - {id: TB-32, decision: D-220}
  - {id: TB-33, decision: D-220}
  - {id: TB-34, decision: D-220}
  - {id: TB-35, decision: D-220}
  - {id: TB-36, decision: D-220}
  - {id: TB-37, decision: D-220}
  - {id: TB-38, decision: D-220}
  - {id: TB-39, decision: D-220}
  - {id: NFR-X-1, decision: D-220}
  - {id: NFR-X-2, decision: D-220}
  - {id: NFR-X-3, decision: D-220}
  - {id: NFR-X-4, decision: D-220}
  - {id: NFR-X-5, decision: D-220}
  - {id: NFR-X-6, decision: D-220}
  - {id: NFR-X-7, decision: D-220}
  - {id: NFR-X-8, decision: D-220}
  - {id: NFR-X-9, decision: D-220}
  - {id: NFR-X-10, decision: D-220}
  - {id: NFR-X-11, decision: D-220}
  - {id: NFR-X-12, decision: D-220}
  - {id: NFR-X-13, decision: D-220}
  - {id: NFR-X-14, decision: D-220}
  - {id: NFR-X-15, decision: D-220}
  - {id: NFR-X-16, decision: D-220}
  - {id: NFR-X-17, decision: D-220}
  - {id: NFR-X-18, decision: D-220}
  - {id: NFR-X-19, decision: D-220}
  - {id: NFR-X-20, decision: D-220}
  - {id: NFR-X-21, decision: D-220}
  - {id: NFR-X-22, decision: D-220}
  - {id: NFR-X-23, decision: D-220}
  - {id: NFR-X-24, decision: D-220}
  - {id: NFR-X-25, decision: D-220}
  - {id: NFR-X-26, decision: D-220}
  - {id: NFR-X-27, decision: D-220}
  - {id: NFR-X-28, decision: D-220}
  - {id: NFR-X-29, decision: D-220}
  - {id: SM-E-02, decision: D-220}
  - {id: SM-E-16, decision: D-220}
  - {id: F-019.b, decision: D-242}
  - {id: P-15.b, decision: D-307}
```

## Regroupements effectués

| Feature | Justification |
| --- | --- |
| F-002 | Icône de l'appli sur P-01, P-22, P-23, P-29 : même donnée (thème), simple affichage ; taille et contexte en variantes. Le changement en direct relève de F-066. |
| F-005 | Flèches retour sur 8 pages : même geste sans donnée ; « Fermer » (P-12) et « Annuler » (P-19) en variantes car ils abandonnent une saisie. |
| F-010 | Voir un post sur P-03 et P-16 : même image ; P-16 sans actions en variante. |
| F-012 | Carrousel de photos et carrousel de pause : même geste de défilement ; la pause (ex-F-013) en variante F-012.a (décision D-002). |
| F-015 | Post Premium (P-03) et page Premium (P-22) : même achat à 1,99 €, statut partagé ; l'apparition 1 post sur 20 en variante. Le temps restant relève de F-065. |
| F-016 | Bouton cœur, double tap et like de commentaire : même intention ; double tap (ne retire pas) et commentaire (autre donnée) en variantes. |
| F-017 | Bulle de P-03 et liste de P-05 : un seul parcours. |
| F-018 | Signet de P-03 et choix ou retrait sur P-06 : une seule bascule. |
| F-019 | Flèche de P-03 en base ; les 3 options de P-07 en variantes (envoi à un ami depuis le panneau, copie du lien, autres apps). Les messages de confirmation sont des états (décision D-017). |
| F-020 | Photo, pseudo et légende : un seul bloc d'auteur ; P-16 (sans photo, sans troncature) en variante, retirée par D-049. |
| F-022 | Cloche et pastille (P-03) avec le panneau P-04 (défilement, likes, miniature). |
| F-024 | Grisage identique sur toutes les pages sauf la connexion (P-01, P-02). |
| F-025 | Les 4 icônes du menu sur 6 pages ; le bouton + reste à part dans F-026 car il ouvre un parcours de création. |
| F-026 | Bouton + du menu et rond « Ta story » : même écran de création ; « Ta story » (ex-F-035) en variante F-026.a car elle présélectionne Story (décision D-001). |
| F-027 | Croix, OK ou tap sur le fond sur 9 panneaux ; P-04 (pas de croix) et P-20 (animation) en variantes. |
| F-028 | Accepter et Refuser une invitation : même invitation, même panneau ; Refuser (ex-F-029) en variante F-028.a (décision D-015). |
| F-034 | Bouton + de P-08 et « Ajouter » sur P-11 ; l'affichage des statuts relève de F-043. |
| F-036 | 3 entrées (rangée P-08, photo de la liste P-08, photo P-09) et le lecteur P-10. |
| F-046 | Bouton appareil photo au-dessus de la grille (P-12) et « Ouvrir l'appareil photo » de la galerie vide (P-12.a) : même photo pour le post ; la galerie vide (ex-F-069) en variante F-046.a (décision D-047). |
| F-048 à F-050 | Chaque ligne de la légende (P-13) et son panneau (P-24, P-25, P-26) forment une seule feature. |
| F-052 | Saisir sur P-14, puis modifier, parcourir et revenir sur P-15. |
| F-055 | Engrenage de P-17 et panneau P-20 avec ses 3 entrées. |
| F-056 | Lien de P-17 et formulaire de P-19. |
| F-057 | Identité sur P-17 ; l'identifiant affiché sur P-21 en variante. |
| F-058 | Photo de P-17 et galerie de P-18 (les images de démo sont hors registre, décision D-020). |
| Même page | Champ + bouton : F-003, F-007, F-030, F-041, F-047. Attente + renvoi : F-008. Vidéo + progression : F-011. Carrousel + points : F-012. Glisser + citation + annuler : F-040. Saisie + résultats + aucun résultat : F-043. Aperçu + position + multiple + Suivant : F-044. Suggestion + tendance : F-053. État + segments : F-059. Allonger + raccourcir : F-060. Supprimer + confirmer + annuler : F-063. Temps passé + restant : F-065. |

## Cas ambigus

Aucun cas en attente : les 11 cas ont été tranchés le 15 novembre 2026 (décisions D-013 à D-023).
