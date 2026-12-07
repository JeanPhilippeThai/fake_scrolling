# Questions ouvertes – Fake scrolling

Les questions sur toute l'appli. Une question sur une seule feature va dans ses `questions_ouvertes`. Une question réglée devient une décision (`D`) et renvoie vers elle.

## Q-01 : comptes des stores, à son nom ou au nom d'une entreprise

Ouverte le 2026-12-05. Le propriétaire y reviendra plus tard.

Pour mettre des versions de test sur de vrais téléphones, il faut un compte Apple Developer (99 $ par an) et un compte Google Play (25 $ une fois). Un compte à son propre nom suffit pour les versions de test. Avant la première version publique, il reste à décider :

- Compte personnel ou compte d'entreprise. Un compte d'entreprise demande une société et un numéro D-U-N-S.
- Statut de « vendeur » au sens du règlement européen sur les services numériques : l'appli se vend au téléchargement (D-229). Apple et Google affichent alors probablement le nom, l'adresse, le téléphone et l'e-mail du vendeur sur la fiche de l'appli. À faire vérifier.
- Un nouveau compte Google Play personnel doit faire tester l'appli par au moins 12 personnes pendant 14 jours avant de la publier pour tous. Le test interne marche sans cela.

## Q-02 : la vente de l'appli peut-elle payer un salaire ?

Ouverte le 2026-12-06. Revue le 2026-12-07 après le passage au jeu hors ligne (D-220, D-228, D-229). À trancher par le propriétaire avant de payer un salaire avec l'appli.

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

## Q-03 : le prix de l'appli

Ouverte le 2026-12-07. À trancher par le propriétaire avant la première version publique.

L'appli se paie une fois, au téléchargement (D-229). Son prix n'est pas fixé. Les stores imposent des paliers de prix (par exemple 0,99 €, 1,99 €, 2,99 €, 3,99 € ou 4,99 €). Une appli payante se télécharge bien moins qu'une appli gratuite. Q-02 donne ce qu'il reste par vente. Le prix ne change pas le design.

## Q-04 : les états de chargement et d'erreur, sans réseau

Ouverte le 2026-12-07. Réglée le 2026-12-07 par D-239 : les états d'envoi et d'échec d'envoi sont retirés, les états de chargement et d'erreur des listes et des images restent, et l'échec de l'effacement des données (P-21.a) aussi.

Les états de chargement, d'échec d'envoi et d'erreur de la plupart des pages (par exemple P-04 notifications, P-05 commentaires, P-08 discussions, P-09 conversation, P-11 ajout, P-13 publication, P-15 recherche, P-17 posts, P-19 profil, P-31, P-32) supposaient un serveur. Sans réseau (D-220), un envoi ne peut plus échouer, mais une génération d'image ou de vidéo dans l'appli (D-224) prend du temps et peut échouer, et une lecture sur le téléphone peut aussi échouer. Recommandation : garder les états de chargement et d'erreur des pages qui génèrent ou lisent des images, retirer les états d'échec d'envoi, puis le dire par une décision et retirer leurs IDs.

## Q-05 : l'allure du charabia en chinois

Ouverte le 2026-12-07. À trancher par le propriétaire avant de construire le charabia.

Le charabia reste du charabia dans toutes les langues (D-233). Il est fait de syllabes en lettres latines (« vralo mizé »). Pour un joueur dont le téléphone est en chinois, la question est de savoir s'il reste en lettres latines ou s'il prend des caractères chinois. Recommandation : le même charabia en lettres latines partout, comme le reste du jeu, qui est le même pour tous.
