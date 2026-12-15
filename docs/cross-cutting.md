# Page transverse – Fake scrolling

Les règles (`BR-X-n`) et les exigences non fonctionnelles (`NFR-X-n`) de toute l'appli (méthode, étape 7), chacune avec un nombre ou un test, et sa source. Une règle ou une exigence propre à une seule feature va dans la spec de cette feature (`docs/features/`).

Plateformes : iOS et Android, un seul design mobile ; une exigence qui diffère selon la plateforme le dit. Téléphones de référence (D-126, D-243) : iPhone 12 sous iOS, Samsung Galaxy A52 sous Android. NFR-X-1 à NFR-X-29 étaient ceux de l'appli en ligne, retirés par D-220 : les numéros repartent à NFR-X-30.

Les longueurs de saisie (le lieu, D-157 ; la légende, D-294 ; le nom d'une collection, D-326) sont des règles de leurs features (F-049, F-047, F-031 et F-086), écrites dans leur spec à l'étape 10.

## Mesures de l'infrastructure

Le jeu n'a pas de serveur (D-220) : ces six mesures disent ce que tient le téléphone seul (D-357, D-358).

- NFR-X-30 : charge = 0 req/s ; aucun serveur ne reçoit de requête (D-220), et chaque téléphone ne sert qu'un joueur : sa charge est celle que tiennent les exigences de rapidité (NFR-X-42 à NFR-X-46). Test : la capture du trafic de NFR-X-36 ne trouve aucune requête vers un serveur à nous. Source : D-220, D-357.
- NFR-X-31 : volume ≤ 50 Mo ; les données et les caches de l'appli sur le téléphone après un an de jeu, l'appli elle-même non comptée, soit 5 Mo de plus par mois au plus. Dans ces 50 Mo, la base du jeu (D-359), que la sauvegarde du téléphone emporte, reste sous 20 Mo : la sauvegarde Google cesse de sauvegarder une appli au-delà de 25 Mo. Test : une année de jeu simulée en accéléré (publications, messages, gestes des bots, posts gardés de D-351), la taille du dossier de l'appli et celle de la base mesurées à chaque mois simulé. Source : D-358, D-360.
- NFR-X-32 : disponibilite = 100 % hors ligne ; tout le jeu marche en mode avion, sauf l'achat (F-083) et sa restauration (F-084), qui demandent le store ; sans réponse du store, le téléphone garde le dernier état connu du déblocage (D-280). Test : le parcours de bout en bout en mode avion, de la création du profil à chaque page du jeu, sur iOS et Android. Source : D-220, D-253, D-280, D-357.
- NFR-X-33 : rpo = 0 ; un geste validé (publier, envoyer un message, liker, régler) est écrit sur le téléphone avant que l'appli ne le montre fait : une fermeture forcée, un plantage ou une batterie vide ne le perd pas. Ne sont pas gardés : le brouillon d'un post ou d'une story, en mémoire seulement (D-243), et les saisies de P-27 avant « Commencer » (D-252). Sur un nouveau téléphone, le jeu revient tel que l'a gardé la dernière sauvegarde du téléphone (D-227), dont l'appli ne choisit pas le moment. Test : après chaque geste validé du parcours de bout en bout, l'appli est fermée de force ; rouverte, le geste est là. Source : D-227, D-243, D-252, D-291, D-357.
- NFR-X-34 : rto ≤ 2 s ; après un plantage ou une fermeture forcée, l'appli rouverte montre le fil avec toutes ses données dans le temps de lancement de NFR-X-42. Sur un nouveau téléphone, la sauvegarde du téléphone rend les données (D-227), et le déblocage revient à la première ouverture, sans geste du joueur (D-280). Test : le test de NFR-X-33, chronométré du toucher de l'icône au premier post. Source : D-227, D-280, D-357.
- NFR-X-35 : residence = téléphone du joueur ; les données du jeu ne sont gardées que sur le téléphone et dans sa sauvegarde (iCloud sur iOS, Google sur Android, D-227), là où le joueur l'a réglée ; aucune copie chez nous. Test : la capture du trafic de NFR-X-36. Source : D-220, D-227, D-357.

## Confidentialité

- NFR-X-36 : L'appli n'ouvre aucune connexion réseau, sauf celles du store pour l'achat, sa restauration et la demande faite à chaque ouverture (F-083, F-084, D-253, D-280). Elle n'embarque aucune bibliothèque de mesure d'audience, de publicité ni de rapports de plantage (D-220, D-334). Test : capture du trafic pendant le parcours de bout en bout, sur iOS et Android : aucune requête hors de celles du store ; lint des dépendances : aucune bibliothèque de mesure, de publicité ou de rapports de plantage. Source : D-220, D-253, D-280, D-334.
- NFR-X-37 : Rien du jeu ne quitte le téléphone sans un geste du joueur dans une fenêtre du système : la feuille de partage ne reçoit que l'image générée d'un post (F-019.c, D-242, D-323), jamais la vraie photo, un texte tapé ni une graine ; la sauvegarde du téléphone emporte les données du jeu, comme le joueur l'a réglée (D-227). Test : de bout en bout, « Partager ailleurs » sur un post du joueur : la feuille de partage reçoit une seule image, dont les octets ne sont pas ceux de la photo choisie. Source : D-220, D-227, D-242, D-323.
- NFR-X-38 : Le vrai texte tapé par le joueur n'est jamais écrit sur le téléphone : la légende, le commentaire, le message, le pseudo et la description du profil ne sont gardés qu'en charabia (D-118, D-249) ; le brouillon reste en mémoire (D-243) ; le texte d'une recherche n'est pas gardé, seule sa graine l'est (D-089, D-232, D-353). Restent lisibles l'identifiant (@, D-236) et le lieu (D-157). Test : un texte repère tapé puis validé dans chacun de ces champs, puis cherché dans tous les fichiers de l'appli (base, préférences, caches, dossier temporaire) : 0 trouvé. Source : D-089, D-118, D-157, D-232, D-236, D-243, D-249.
- NFR-X-39 : Aucune vraie photo ni vidéo n'est gardée par l'appli : d'une photo ou d'une vidéo choisie ou prise (F-044, F-046, F-042, F-058), le téléphone ne garde que sa graine, son algorithme (E-04) et, pour une vidéo, sa durée (D-232). Test : après la publication, l'empreinte des octets de la photo choisie n'est trouvée dans aucun fichier de l'appli, dossier temporaire compris. Source : D-086, D-224, D-232.

## Sécurité

- NFR-X-40 : Les données du jeu restent dans l'espace privé de l'appli, que les autres applis ne lisent pas : l'appli n'écrit rien dans la galerie ni dans un dossier partagé du téléphone. Test : avant et après le parcours de bout en bout, la galerie et les dossiers partagés du téléphone sont comparés : rien n'a changé. Source : D-220, D-227.
- NFR-X-41 : L'appli ne demande que deux permissions, chacune la première fois qu'elle sert : l'appareil photo (F-046, D-296) et les photos, pour la grille et les albums de P-12 et P-38 (F-044, F-045, D-368), où un accès limité suffit. La photo de profil et la photo d'une conversation passent par la fenêtre photo du téléphone, sans permission (D-210, D-369). Test : lint de la configuration des deux applis (Info.plist sur iOS, AndroidManifest sur Android) : aucune autre permission déclarée, sauf celles qu'impose l'achat par le store (F-083). Source : D-210, D-253, D-296, D-368, D-369.

## Rapidité

Mesurée sur les téléphones de référence, en mode avion comme en ligne (D-126 tel que D-243 le garde, D-356).

- NFR-X-42 : Lancement : du toucher de l'icône au premier post du fil affiché, appli fermée, profil sur le téléphone ; la demande au store de D-280 n'est pas attendue. Test : 2 s au plus au 90e centile, sur iOS et Android ; 20 lancements mesurés sur chaque téléphone de référence. Source : D-126, D-243, D-280, D-356.
- NFR-X-43 : Posts suivants du fil : les 8 posts que le téléphone invente (D-269), affichés après l'arrivée en bas du fil. Test : 0,5 s au plus au 95e centile ; banc de mesure de la génération du fil à chaque pull request qui la touche. Source : D-126, D-243, D-269.
- NFR-X-44 : Défilement du fil, des résultats de recherche et des conversations, art généré compris. Test : 60 images par seconde, moins de 1 % d'images manquées sur 30 s de défilement ; dessiner l'art d'un média prend 16 ms au plus (une image). Source : D-126, D-224, D-243.
- NFR-X-45 : L'art généré d'une photo ou d'une vidéo choisie ou prise (F-042, F-044, F-046, F-058) est prêt peu après le choix : P-13.c (D-291) et la nouvelle photo de profil (D-315) n'attendent presque jamais. Test : 2 s au plus après le choix, au 90e centile ; banc de mesure sur 20 photos et 5 vidéos de test, sur chaque téléphone de référence. Source : D-232, D-291, D-356.
- NFR-X-46 : Recherche : les 18 résultats d'un mot (F-052, D-307) affichés après sa validation. Test : 1 s au plus au 95e centile ; banc de mesure sur 50 mots, sur chaque téléphone de référence. Source : D-307, D-356.

## Accessibilité

Sur iOS et Android (D-130, que D-243 garde en entier). Le gris (F-024), le charabia (D-118) et l'art généré (D-086) restent tels quels.

- NFR-X-47 : Chaque bouton, champ et lien a un nom accessible, fixé dans le contrat de sa page (`nom_accessible`), lu par VoiceOver sur iOS et TalkBack sur Android. Test : audit d'accessibilité automatique de chaque page : 0 élément sans nom ; la commande `app` des tests (Maestro, D-143) trouve chaque élément par ce nom. Source : D-130, D-143.
- NFR-X-48 : Zones à toucher assez grandes. Test : 44 × 44 pt au moins sur iOS, 48 × 48 dp au moins sur Android ; audit automatique de chaque page. Source : D-130.
- NFR-X-49 : Les textes de l'appli elle-même suivent la taille de texte du téléphone et restent lisibles à chaque niveau de gris, dans chacune des cinq langues (NFR-X-51). Le texte d'aide d'un champ vide prend le gris des textes secondaires (TK-03) ; un élément éteint (TK-11) ne compte pas (D-302). Test : jusqu'à 200 % sans texte coupé ni chevauché ; contraste d'au moins 4,5:1 (3:1 en grand texte) ; audit à 100 % et 200 %, en français et en allemand, à 0 et à 10 cycles de gris. Source : D-130, D-233, D-302.
- NFR-X-50 : Si le téléphone demande moins d'animations, rien ne bouge seul : sur P-13.c, la vraie photo laisse place à l'art d'un coup, sans fondu (D-291), et l'art généré des vidéos reste immobile, comme Inspire / Expire (F-014). Test : de bout en bout, le réglage du téléphone activé : aucune animation pendant une publication ni sur un post vidéo. Source : D-130, D-291.

## Langues

- NFR-X-51 : Tout le texte de l'interface existe en français, anglais, allemand, espagnol et chinois simplifié ; l'appli prend la langue du téléphone, et l'anglais pour toute autre langue ; elle n'a pas de réglage de langue. Le charabia (D-118, D-222) et les identifiants ne se traduisent pas. Test : lint des fichiers de traduction : chaque clé du français existe, non vide, dans les quatre autres ; de bout en bout, le téléphone dans chacune des cinq langues, puis en italien : chaque page montre ses textes dans la langue attendue (l'anglais pour l'italien). Source : D-233.
- NFR-X-52 : Téléphone en chinois simplifié : les textes de l'interface prennent la police chinoise du téléphone (PingFang SC sur iOS, Noto Sans CJK SC sur Android) ; les chiffres et les identifiants gardent la police de l'appli (TK-23). Test : aucun fichier de police chinoise dans le paquet de l'appli ; capture de chaque page en chinois, sur iOS et Android. Source : D-301.

## Règles

- BR-X-1 : Un geste attendu (E-20) est joué une fois au plus, et jamais après son annulation (SM-E-20). Vérifiée par `BR_X_1` dans `docs/system-design/SM_E_09.tla`. Source : D-352.
