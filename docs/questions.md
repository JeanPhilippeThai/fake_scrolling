# Questions ouvertes – Fake scrolling

Les questions sur toute l'appli. Une question sur une seule feature va dans ses `questions_ouvertes`. Une question réglée devient une décision (`D`) et renvoie vers elle.

## Q-01 : comptes des stores, à son nom ou au nom d'une entreprise

Ouverte le 2026-12-05. Le propriétaire y reviendra plus tard.

Pour mettre des versions de test sur de vrais téléphones, il faut un compte Apple Developer (99 $ par an) et un compte Google Play (25 $ une fois). Un compte à son propre nom suffit pour les versions de test. Avant la première version publique, il reste à décider :

- Compte personnel ou compte d'entreprise. Un compte d'entreprise demande une société et un numéro D-U-N-S.
- Statut de « vendeur » au sens du règlement européen sur les services numériques : l'appli se vend au téléchargement (D-229). Apple et Google affichent alors probablement le nom, l'adresse, le téléphone et l'e-mail du vendeur sur la fiche de l'appli. À faire vérifier.
- Un nouveau compte Google Play personnel doit faire tester l'appli par au moins 12 personnes pendant 14 jours avant de la publier pour tous. Le test interne marche sans cela.

Le 2026-12-11, pour écrire le plan d'affaires, le propriétaire a supposé une SASU dont il est le seul associé et le président non rémunéré. Ce n'est pas encore une décision : le plan propose de revoir ce choix en juillet 2028, selon les ventes.

## Q-02 : la vente de l'appli peut-elle payer un salaire ?

Ouverte le 2026-12-06. Revue le 2026-12-07 après le passage au jeu hors ligne (D-220, D-228, D-229). À trancher par le propriétaire avant de payer un salaire avec l'appli.

Mise à jour le 2026-12-07 : D-253 remplace D-229. L'appli se télécharge gratuitement, et le seul revenu est un achat unique à 2,99 € pour débloquer le jeu après 30 min de jeu gratuit. Les calculs ci-dessous à 2,99 € restent valables par achat ; la piste « téléchargement gratuit, puis un seul achat » est prise.

Mise à jour le 2026-12-16 : D-374 ajoute un hébergeur de fichiers statiques pour le catalogue de vidéos du fil. Il n'y a toujours pas de serveur d'application, mais l'hébergement n'est plus à zéro. Ordres de grandeur, à vérifier : un catalogue de 2 000 vidéos d'environ 1 Mo pèse environ 2 Go ; chez un hébergeur qui ne fait pas payer les téléchargements (Cloudflare R2), il tient dans l'offre gratuite (10 Go stockés, 10 millions de lectures par mois), et 1 000 joueurs par jour qui voient chacun 100 vidéos font environ 3 millions de lectures et 3 To téléchargés par mois, sans frais. Chez un CDN qui fait payer les téléchargements, ces 3 To coûteraient environ 30 € par mois. Il faut en plus un nom de domaine à nous, environ 10 à 15 € par an. Le plus gros coût nouveau est le temps de faire l'outil qui rend les vidéos et de produire le catalogue, à compter en heures dans le plan d'affaires. Le total sans salaire ci-dessous ne change presque pas. Ce qui reste à régler est Q-18.

Le soutien à 1,99 € a disparu (D-228). Le seul revenu est désormais l'achat de l'appli au téléchargement, une fois par personne (D-229), à un prix encore à fixer (Q-03). Sans serveur (D-220), il n'y a plus de coût d'hébergement : l'estimation d'avant (environ 130 € par mois pour Google Cloud) tombe, et celle des e-mails des codes et de Sentry aussi.

Coûts restants estimés (ordres de grandeur, décembre 2026, à vérifier) :

- Stores, Expo, GitHub, abonnement Claude : environ 120 € par mois.
- Société (comptable, banque, assurance, CFE, CGU et RGPD) : environ 2 900 € par an.
- Total sans salaire : environ 4 300 € par an. Avec un salaire au SMIC : environ 30 000 € par an. Avec un salaire de développeur : environ 69 000 € par an.

Ce qu'il reste par vente, après la TVA (20 %) et la part du store (15 %), est d'environ 70 % du prix : environ 1,40 € pour 1,99 €, 2,80 € pour 3,99 €. À 2,99 € (environ 2,10 € nets), il faut environ 2 000 ventes par an sans salaire, 14 000 au SMIC et 33 000 avec un salaire de développeur. Chaque personne ne paie qu'une fois.

Pistes, chacune un choix du propriétaire :

- Garder l'appli comme projet personnel.
- Choisir un prix plus haut (Q-03).
- Chercher des aides (Bourse French Tech de Bpifrance, aides régionales, fonds pour la création numérique).
- Vendre sous le statut de micro-entrepreneur plutôt que par une société, tant que l'appli ne paie pas de salaire : les frais de société (environ 2 900 € par an) tombent presque tous. À faire vérifier par un comptable. Il reste alors surtout le compte Apple Developer (99 $ par an) et le compte Google Play (25 $ une fois) : une cinquantaine de ventes par an à 2,99 € suffisent à les payer.
- Téléchargement gratuit, puis un seul achat dans l'appli pour débloquer le jeu entier : le joueur essaie avant de payer, ce qui lève le frein du prix (Q-03). Cela reviendrait sur « rien n'est à acheter » (D-228, D-229) et demanderait de dessiner l'essai et l'écran d'achat.
- Proposer le jeu à Google Play Pass et Apple Arcade, des abonnements qui paient les jeux qu'ils prennent. Apple Arcade choisit peu de jeux.

Avis de Claude, le 2026-12-07 : comme projet personnel, le modèle tient, car le jeu ne coûte presque rien à faire vivre (pas de serveur) et une vente unique va avec un jeu qui pousse à poser le téléphone. Comme salaire, il ne tient pas sans un succès qui ne se prévoit pas (mise en avant par un store, vidéo virale) : il faudrait 14 000 à 33 000 nouveaux acheteurs chaque année, alors qu'une appli payante inconnue, sans budget de promotion, en trouve le plus souvent quelques centaines.

## Q-03 : le prix de l'appli

Ouverte le 2026-12-07. Réglée le 2026-12-07 par D-253 : l'appli se télécharge gratuitement, le joueur joue 30 min sans payer, puis un seul achat à 2,99 € débloque tout le jeu.

L'appli se paie une fois, au téléchargement (D-229). Son prix n'est pas fixé. Les stores imposent des paliers de prix (par exemple 0,99 €, 1,99 €, 2,99 €, 3,99 € ou 4,99 €). Une appli payante se télécharge bien moins qu'une appli gratuite. Q-02 donne ce qu'il reste par vente. Le prix ne change pas le design.

## Q-04 : les états de chargement et d'erreur, sans réseau

Ouverte le 2026-12-07. Réglée le 2026-12-07 par D-239 : les états d'envoi et d'échec d'envoi sont retirés, les états de chargement et d'erreur des listes et des images restent, et l'échec de l'effacement des données (P-21.a) aussi.

Les états de chargement, d'échec d'envoi et d'erreur de la plupart des pages (par exemple P-04 notifications, P-05 commentaires, P-08 discussions, P-09 conversation, P-11 ajout, P-13 publication, P-15 recherche, P-17 posts, P-19 profil, P-31, P-32) supposaient un serveur. Sans réseau (D-220), un envoi ne peut plus échouer, mais une génération d'image ou de vidéo dans l'appli (D-224) prend du temps et peut échouer, et une lecture sur le téléphone peut aussi échouer. Recommandation : garder les états de chargement et d'erreur des pages qui génèrent ou lisent des images, retirer les états d'échec d'envoi, puis le dire par une décision et retirer leurs IDs.

## Q-05 : l'allure du charabia en chinois

Ouverte le 2026-12-07. À trancher par le propriétaire avant de construire le charabia.

Le charabia reste du charabia dans toutes les langues (D-233). Il est fait de syllabes en lettres latines (« vralo mizé »). Pour un joueur dont le téléphone est en chinois, la question est de savoir s'il reste en lettres latines ou s'il prend des caractères chinois. Recommandation : le même charabia en lettres latines partout, comme le reste du jeu, qui est le même pour tous.

## Q-06 : un jeu qui imite un réseau social, face aux stores et aux marques

Ouverte le 2026-12-07. À vérifier avant la première version publique.

Le jeu imite un réseau social (D-220). Apple refuse les applis qui copient une appli connue ou trompent sur ce qu'elles sont, et une marque peut se plaindre d'un nom, d'un logo, d'icônes ou d'une allure trop proches des siens. Recommandation : vérifier que le design ne reprend ni le nom, ni le logo, ni les icônes, ni l'allure reconnaissable d'un vrai réseau social, et dire clairement sur la fiche du store que c'est un jeu, sans vrais comptes ni vraies personnes.

## Q-07 : brancher le jeu sur une réserve de vidéos en ligne

Ouverte le 2026-12-10 par le propriétaire, en répondant sur la recherche (FL-25). Réglée le 2026-12-10 par D-311 : pas de vidéos en ligne dans la première version ; le jeu reste hors ligne, et la question pourra être revue après la sortie.

Rouverte et réglée autrement le 2026-12-16 par D-374, qui remplace D-311 : le fil télécharge des vidéos d'art génératif faites par nous, en fichiers statiques, pour les comptes fictifs seulement. Ce qui reste à régler est Q-18.

Le propriétaire envisage de relier le jeu à internet pour télécharger des vidéos, comme les reels de TikTok ou d'Instagram, depuis une réserve de vidéos. Chaque vidéo aurait sa place sur une ligne, pas encore choisie ; une recherche placerait un point sur cette ligne et montrerait les vidéos proches de ce point (D-307). Aujourd'hui le jeu n'utilise pas le réseau (D-220) et ne montre aucune vraie photo ni vidéo : tout est de l'art généré par le téléphone (D-086, D-224). Brancher le jeu sur une réserve en ligne changerait donc tout le jeu, pas seulement la recherche : réseau, service ou serveur de vidéos, droits sur les vidéos, données qui quittent le téléphone, hors-ligne. En attendant, la recherche suit D-307 sur les posts que le jeu dessine lui-même.

## Q-08 : la commission de Google Play dans l'Espace économique européen

Ouverte le 2026-12-11, en écrivant le plan d'affaires ([Business plan – Fake scrolling](https://claude.ai/artifact/CE5Zib9Ne6TTyFsYaZkdYX)). Réglée le 2026-12-11 par D-333 : le jeu s'inscrit au programme Play Games Level Up, s'il en suit les règles sans changer ce qu'il est.

Depuis le 30 juin 2026, Google Play prend, dans l'EEE, au Royaume-Uni et aux États-Unis, 20 % plus 5 % de frais de facturation sur un achat unique fait depuis une installation nouvelle, soit 25 %, et non plus les 15 % que Q-02 utilise ([aide de la Play Console](https://support.google.com/googleplay/android-developer/answer/112622)). Un jeu qui suit les règles du programme Play Games Level Up paie 15 % plus 5 %, soit 20 %. Apple reste à 15 % avec le Small Business Program, auquel il faut s'inscrire. À 2,99 €, une vente en France rapporte donc environ 2,12 € sur l'App Store et 1,87 € sur Google Play (1,99 € avec Level Up), au lieu des 2,10 € de Q-02. Les règles de Level Up ne sont pas encore lues. Recommandation : lire ces règles et y inscrire le jeu s'il peut les suivre sans changer ce qu'il est (D-220).

## Q-09 : mesurer quelque chose sans que rien ne quitte le téléphone

Ouverte le 2026-12-11, en écrivant le plan d'affaires. Réglée le 2026-12-11 par D-334 : rien n'est mesuré dans la première version.

Le jeu n'envoie aucune donnée (D-220). Les seuls chiffres disponibles sont donc ceux de l'App Store et de Google Play : téléchargements, ventes, remboursements, rétention des joueurs qui acceptent de partager leurs données avec Apple. On ne peut pas savoir combien de joueurs atteignent les 30 min gratuites (D-253), ni combien de ceux-là achètent : c'est pourtant ce qui dirait si l'écran de déblocage (P-36) est à revoir. Mesurer cela demanderait d'envoyer des données hors du téléphone, ce qui reviendrait sur D-220. Recommandation : ne rien mesurer dans la première version et juger sur le taux d'achat que donnent les stores (ventes ÷ téléchargements).

## Q-10 : le jeu en Chine continentale

Ouverte le 2026-12-11, en écrivant le plan d'affaires. Réglée le 2026-12-11 par D-335 : pas de vente en Chine continentale, et le chinois simplifié reste.

En Chine continentale, l'App Store exige un numéro d'approbation du gouvernement pour un jeu payant ou avec un achat intégré, et une société étrangère ne peut l'obtenir qu'avec un éditeur chinois ([PocketGamer.biz](https://www.pocketgamer.biz/complete-timeline-of-app-store-isbn-developments)). Google Play n'est pas disponible en Chine continentale. Le chinois simplifié (D-233) servirait alors surtout à Singapour, en Malaisie et aux sinophones à l'étranger. Recommandation : ne pas proposer le jeu en Chine continentale et garder le chinois simplifié.

## Q-11 : un Mac pour le simulateur iPhone

Ouverte le 2026-12-14, en ajoutant la phase « tout en local » au plan d'affaires ([Business plan – Fake scrolling](https://claude.ai/artifact/CE5Zib9Ne6TTyFsYaZkdYX), « Bloc de comparaison », §7). Le propriétaire y reviendra plus tard.

Le plan teste le jeu sur un simulateur iPhone avec Maestro (D-132, D-143) et l'achat intégré (D-253) avec un fichier StoreKit de Xcode, sans compte payant. Les deux exigent un Mac avec Xcode. Sans Mac, le travail sur iPhone passe par les compilations EAS et un vrai iPhone, ce qui demande le compte Apple Developer (99 € par an) dès le début de la construction. Mise à jour le 2026-12-14 : avec une équipe d'une à trois personnes, la construction commence aux mois −5 à −3 (« Bloc de comparaison », §9), soit jusqu'à trois mois plus tôt que le mois −2 prévu. Avec une équipe, chaque personne qui travaille sur iPhone a besoin d'un Mac. Recommandation : vérifier qu'un Mac est disponible avant le début de la construction ; sinon, compter les 99 € dès ce début.

## Q-12 : la date de la première vidéo publique, et donc du dépôt de la marque

Ouverte le 2026-12-14, en ajoutant la phase « tout en local » au plan d'affaires (même section). Le propriétaire y reviendra plus tard.

Le dépôt de la marque « Fake scrolling » (190 €, à l'INPI ; voir aussi Q-06) doit précéder toute communication publique. Le « Bloc de comparaison » le place au mois −2, mais le §7 du plan fait commencer les vidéos de construction en mars–avril 2027, soit au mois −3 pour un lancement en juin. Recommandation : ne publier la première vidéo qu'au mois −2, juste après le dépôt ; sinon, déposer la marque au mois −3. La recherche d'antériorité (bases INPI et EUIPO) est gratuite et peut se faire dès maintenant.

## Q-13 : les téléchargements du mois 7 dans le plan d'affaires

Ouverte le 2026-12-14, en ajoutant le scénario « échec » au plan d'affaires ([Business plan – Fake scrolling](https://claude.ai/artifact/CE5Zib9Ne6TTyFsYaZkdYX), « Bloc de comparaison », §3 et §8). Le propriétaire y reviendra plus tard.

Le texte du §3 donne, après le mois 3, 250 téléchargements par mois jusqu'au mois 19 (pessimiste), 1 000 (réaliste) et 5 000 (optimiste). Le CSV, lui, calcule les utilisateurs actifs du mois 7 avec 300, 1 300 et 6 000 téléchargements : un pic au mois 7 que le texte ne dit pas. Les ventes du mois 7 n'en dépendent que dans le réaliste (39 au lieu de 30) et l'optimiste (300 au lieu de 250). Le scénario « échec » (D-220, prix de D-253) suit le CSV : 30 téléchargements au mois 7. Recommandation : garder le pic, s'il est voulu (une mise à jour ou une saison), et l'écrire dans le texte du §3 ; sinon, corriger le CSV.

## Q-14 : le matériel de l'équipe dans les coûts d'avant lancement

Ouverte le 2026-12-14, en remplaçant la limite de temps du fondateur par une équipe d'une à trois personnes dans le plan d'affaires ([Business plan – Fake scrolling](https://claude.ai/artifact/CE5Zib9Ne6TTyFsYaZkdYX), « Bloc de comparaison », §10). Le propriétaire y reviendra plus tard.

L'hypothèse du fondateur exclut les salaires des coûts propres. Le §10 ajoute les outils par personne (siège Claude Team Premium et GitHub Team, 112,23 € par personne et par mois), mais ne compte pas le matériel : ordinateurs et, pour l'iPhone, un Mac (Q-11), sur la même plateforme React Native et Expo (D-132). Recommandation : traiter le matériel comme les salaires, hors des coûts propres de chaque app, et le compter une fois dans la feuille Budget SASU + 3 apps.

## Q-15 : FL-19 ne suit pas encore E-20

Ouverte le 2026-12-14, en écrivant les diagrammes d'états de l'étape 6 sur autopilot. Réglée le 2026-12-14 par un nouveau passage du prompt 5, sans choix produit, suivant D-352 : dans [Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg), l'étape 3 de FL-19 écrit le geste « accepter » dans E-20 et E-09 ne garde que « demandé », l'étape 4 le joue puis l'efface ; FL-20 note, joue et annule les gestes des bots (nouvelle étape « 1 bis ») ; FL-22 annule les gestes qui visent une story finie, comme le diagramme d'états de E-20 ; FL-28 efface E-20 avec « Effacer mes données ». F-030, F-041 et F-042 lisent maintenant E-20 (registre).

L'étape 3 de FL-19 (« Conception système ») écrit encore dans E-09 le moment de la demande et le délai tiré (D-264), et le travail de fond dit que le téléphone garde ce moment pour chaque demande. Depuis D-352, ce moment est un geste « accepter » de E-20, et E-09 ne garde que le statut. D'autres flows ne citent pas encore E-20 ni D-352. Recommandation : refaire le prompt 5 sur FL-19 et sur les flows où un bot agit plus tard (FL-20, FL-22), pour qu'ils écrivent E-20 et citent D-352.

## Q-16 : la galerie de P-12 et la permission des photos

Ouverte le 2026-12-15, en écrivant le graphe des flux de données de l'étape 8 (prompt 12, [Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg), « Flux de données », N-24). Réglée le 2026-12-15 par D-368 : la grille de P-12 et les albums de P-38 restent dans l'appli, qui lit la galerie par expo-media-library et demande l'accès aux photos, sa seconde permission avec l'appareil photo (NFR-X-41). Pour la photo d'une conversation, D-369 garde la fenêtre photo du téléphone.

Pour un post, la grille de P-12 montre les photos et les vidéos de la galerie du téléphone, avec ses albums (P-38), après une demande d'accès aux photos (D-254, D-295, FL-24 ; états P-12.b et P-12.c pour un accès refusé). Or D-362 ne prévoit que expo-image-picker, qui ouvre la fenêtre photo du système sans montrer la galerie dans l'appli, et NFR-X-41 dit que l'appli ne demande qu'une permission, l'appareil photo, « la galerie passant par la fenêtre photo du téléphone, sans permission (D-210) » : D-210 ne valait que pour la photo de profil. Les deux ne tiennent pas ensemble. Recommandation : garder la grille dessinée (D-254, choix du propriétaire), ajouter expo-media-library aux briques de D-362 et la permission des photos à NFR-X-41 ; l'autre voie serait d'ouvrir la fenêtre photo du système aussi pour un post, et de retirer la grille, P-38, P-12.b et P-12.c du design.

## Q-17 : Google Play et l'accès aux photos de D-368

Ouverte le 2026-12-15, par le contrôle des docs après D-368 (`claude_skills_output/check-docs-match-design.md`, pistes). D-368 garde la grille de P-12 et les albums de P-38 dans l'appli, qui demande l'accès aux photos du téléphone (NFR-X-41). Sur Android, la règle de Google Play sur les permissions photos et vidéos ne garde l'accès large qu'aux applis dont l'usage principal en a besoin, et renvoie les autres vers la fenêtre photo du système. Le jeu le justifie-t-il, avec la grille et les albums dessinés ? À vérifier avant la fiche du store (étape 11). Si Google Play refuse, l'Android passe par la fenêtre photo du système pour un post aussi, comme l'autre voie de Q-16, et la grille, P-38 et P-12.c sont à revoir pour Android.

## Q-18 : le fil de vidéos téléchargées, ce qui reste à régler

Ouverte le 2026-12-16 par le propriétaire, qui veut un fil continu de vidéos téléchargées d'internet. Réglée le 2026-12-16 par D-375 : cache de 100 Mo, plutôt que les 300 Mo recommandés ; pour les six autres points, la recommandation ci-dessous est prise. Dessiner une photo simple prend quelques millisecondes au téléphone, dans le budget de D-356 : les photos restent dessinées par lui. Le principe est réglé par D-374 : un catalogue de vidéos d'art génératif fait par nous, en fichiers statiques, seulement pour les comptes fictifs ; un cache pour jouer hors ligne, rempli sur Wi-Fi ; l'art du téléphone quand le cache est épuisé ; dans la première version. À trancher par le propriétaire, avec la recommandation de Claude pour chaque point :

1. Taille du cache. Recommandation : 300 Mo au plus ; quand il est plein, la vidéo vue il y a le plus longtemps part la première.
2. Le réglage des données mobiles : où il est, et ce qu'il dit. Recommandation : un interrupteur « Télécharger les vidéos avec les données mobiles », éteint au départ, sur P-23 Interface de l'appli. Il est à dessiner.
3. L'hébergeur. Recommandation : Cloudflare R2, qui ne fait pas payer les téléchargements (coûts dans Q-02), derrière un nom de domaine à nous. Payé au plus tard à la bêta ; avant, un faux hébergeur sur l'ordinateur suffit.
4. Le catalogue au lancement : combien de vidéos, quelle durée, quel format, et comment en ajouter. Recommandation : 1 000 à 2 000 boucles de 5 à 15 s, en 720 × 1280, environ 1 Mo chacune ; le téléphone relit la liste du catalogue à chaque ouverture, si bien qu'une vidéo ajoutée ne demande pas de mise à jour de l'appli. L'outil qui rend les vidéos sur ordinateur est à faire.
5. Les photos des comptes fictifs : téléchargées aussi, ou toujours dessinées par le téléphone ? Recommandation : dessinées par le téléphone dans la première version ; elles sont légères à dessiner, et seul le fil de vidéos demande un rendu plus riche.
6. La recherche (D-307, D-310) : le même mot redonne les mêmes posts. Recommandation : chaque vidéo du catalogue a sa graine, donc sa place sur la ligne de la recherche ; un post inventé qui a une vidéo du catalogue garde cette graine. Sans le fichier, le téléphone dessine l'art de la même graine : le post reste le même, seule son image change.
7. Un post inventé gardé (D-351) : son média est la vidéo du catalogue. Recommandation : le cache garde en priorité les vidéos des posts gardés, dans sa taille ; une vidéo effacée est retéléchargée au besoin, et hors ligne le téléphone dessine l'art de sa graine, comme au point 6.

À revoir par la conception système, sans choix du propriétaire : les exigences, les briques de l'appli, le graphe des flux de données, l'infrastructure et le modèle de menaces faits pour un jeu sans réseau (D-357, D-358, D-362, D-365, D-373), et ce que les fiches des stores disent du réseau et des données.

## Q-19 : ce que les fiches des stores disent de l'hébergeur du catalogue

Ouverte le 2026-12-16, en refaisant le modèle de menaces de l'étape 8 avec l'hébergeur du catalogue ([Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg), « Modèle de menaces », D-383). Depuis D-374 et D-375, le téléphone télécharge la liste du catalogue et ses vidéos chez Cloudflare R2, derrière notre domaine. Chaque demande ne porte que le nom du fichier (NFR-X-36), mais l'hébergeur voit l'adresse IP du téléphone, l'heure et les vidéos demandées ; nous n'activons ni journal des accès ni mesure d'audience (NFR-X-60). Les fiches de confidentialité de l'App Store (« App Privacy ») et de Google Play (« Data safety ») doivent-elles déclarer une donnée collectée (l'adresse IP, des données d'usage), ou « aucune donnée collectée » reste-t-il vrai ? C'est le propriétaire qui signe ces fiches : à vérifier dans les règles des deux stores et dans ce que Cloudflare garde de lui-même, avant la fiche du store (étape 11). La politique de confidentialité du jeu dira la même chose.

## Q-20 : le nom de domaine du catalogue et le compte Cloudflare

Ouverte le 2026-12-16, en refaisant l'infrastructure de l'étape 8 avec le catalogue de vidéos ([Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg), « Infrastructure », D-385). Le téléphone lit le catalogue sur notre nom de domaine, chez Cloudflare (D-375 (3), IR-01). Quel nom de domaine prendre, et sur quel compte Cloudflare : celui du propriétaire, ou un compte de l'équipe ? C'est au propriétaire de le choisir, avec la marque (Q-12), et de le payer au plus tard à la bêta ; d'ici là, le faux hébergeur sur l'ordinateur de l'équipe suffit. Recommandation de Claude : un nom court sous la marque du jeu, pris chez Cloudflare Registrar sur un compte de l'équipe, avec la double authentification (NFR-X-60).

## Q-21 : l'image de « Partager ailleurs » d'une vidéo du catalogue, ce qui reste à aligner

Ouverte le 2026-12-16, en refaisant le graphe des flux de données de l'étape 8 (prompt 12, [Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg), « Flux de données »), sans choix produit. D-382 (4) dit que « Partager ailleurs » (F-019.c) d'un post vidéo d'un compte fictif envoie une image de sa vidéo du catalogue, prise par expo-video si le fichier est dans le cache, sinon l'art de sa graine. DF-111 et DF-112, la ligne de la feuille de partage dans « Flux sensibles » et le contrat du bouton « Partager ailleurs » (C-07-09, prompt 13 refait le 2026-12-16) le disent maintenant. D'autres textes disent encore « en art généré » seulement : FL-27 (son introduction, l'étape 8, le travail de fond et la ligne P-07, P-07.b de ses erreurs), D-323 et la brique Skia de D-379 (« fait l'image fixe de « Partager ailleurs » »), NFR-X-37 (« l'image générée d'un post », docs/cross-cutting.md), la menace du partage dans « Modèle de menaces » (« Une seule image en art généré ») et la `difference` de F-019.c. Recommandation : refaire le prompt 5 sur FL-27 et reprendre ces lignes pour qu'elles citent D-382 (4) ; la règle ne change pas, seule sa rédaction.
