<!-- Source: https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg, tab "Infrastructure", rev 13, exported 2026-12-16 -->
# Infrastructure

Étape 8 de la méthode, prompt 16, sa dernière partie. Ses choix sont dans D-373 pour le téléphone, et dans D-385 pour le catalogue de vidéos. Le jeu n'a pas de serveur d'application (D-220, D-378) : chaque téléphone fait tourner le jeu pour un seul joueur, et les données du jeu ne quittent ni le téléphone ni sa sauvegarde. Une seule chose est louée chez nous, à la bêta : le catalogue de vidéos (D-374, D-375), un bucket Cloudflare R2 (N-30) derrière notre nom de domaine, avec le cache de Cloudflare devant lui (IR-01) ; avant la bêta, un faux hébergeur sur l'ordinateur de l'équipe en tient lieu. Le prompt se réduit donc à ce que tient le téléphone et au catalogue en ligne : les deux applis (N-20, N-21), une par téléphone ; les stockages du graphe des flux (onglet « Tab 1 », section « Flux de données ») : la base du jeu (N-16), le coffre (N-17) et le cache des vidéos du catalogue (N-29) ; et le catalogue en ligne (IR-01). Les nombres viennent des mesures de l'infrastructure de la page transverse (docs/cross-cutting.md) : NFR-X-30 à NFR-X-35, et NFR-X-57 pour le cache des vidéos ; les tests de ces NFR les prouvent avant la première version. Les exigences du modèle de menaces ne changent ni une taille ni un stockage du téléphone : NFR-X-53 et NFR-X-55 règlent ce que contient la version publiée ; NFR-X-54 ferme ses fichiers aux autres applis, et la base comme le coffre restent dans l'espace privé de l'appli (région telephone-du-joueur) ; NFR-X-56 ajoute à la base du jeu (N-16) ce que fait « Effacer mes données ». NFR-X-59 et NFR-X-60 règlent le catalogue en ligne (IR-01).

## Ce qui ne s'applique pas

- Aucune région ni aucun hébergeur à choisir pour les données du jeu : elles restent sur le téléphone du joueur et dans sa sauvegarde, là où il l'a réglée (NFR-X-35, D-227). Seul le catalogue, le même pour tous, est chez un hébergeur (D-385).
- Aucun répartiteur de charge, aucune mise à l'échelle : aucun serveur d'application ne reçoit de requête, et un téléphone ne sert qu'un joueur (NFR-X-30). Les lectures du catalogue vont au cache de Cloudflare (IR-01), qui tient la charge sans réglage.
- Aucun replica ni aucune bascule : un stockage du téléphone n'a pas de copie qui prendrait le relais ; après un plantage, l'appli rouverte relit le même stockage dans le temps de lancement (NFR-X-34, NFR-X-42). Le catalogue en ligne n'a pas de secours : hébergeur en panne, le téléphone garde sa dernière liste et son cache, puis montre l'art qu'il dessine, sans erreur (NFR-X-32, D-383).
- Aucune file ni aucun worker : les travaux de fond (FL-19, FL-20, FL-21, FL-22, FL-23, FL-31) tournent dans l'appli, au premier plan ou au retour (D-272, D-376, D-379). Les gestes à venir des bots sont les lignes de E-20 dans la base du jeu (D-352) : chacun est joué une fois au plus, et jamais après son annulation (BR-X-1, SM-E-20), parce qu'il est joué et effacé dans la même transaction. La sauvegarde du téléphone (FL-18, FL-23, FL-28, DF-115 à DF-118) est faite par le téléphone, pas par l'appli.
- Aucune sauvegarde du catalogue en ligne : l'équipe garde l'original de chaque vidéo et la liste, et l'outil qui publie les remet en entier (D-385).

## Le catalogue en ligne

Le seul morceau loué, à la bêta (D-375, D-385). Il ne sert que des fichiers statiques, les mêmes pour tous les joueurs, et ne garde rien du joueur (NFR-X-35, D-378).

- Où : un bucket R2 en Europe de l'Ouest (indication de lieu WEUR), sans juridiction imposée, puisqu'il ne garde aucune donnée du joueur ; il est près de l'équipe qui y publie. Le téléphone le lit par le centre de Cloudflare le plus proche de lui.
- Le domaine : notre nom de domaine (Q-20), pris chez Cloudflare Registrar sur le même compte et renouvelé tout seul (NFR-X-60) ; un domaine servi par R2 a de toute façon ses DNS chez Cloudflare. HTTPS seul, sans repli en HTTP ni redirection (NFR-X-59).
- Le cache de Cloudflare devant le domaine (IR-01) : une vidéo, nommée par son id et jamais changée, y reste un an ; la liste du catalogue, 5 minutes. Une vidéo ajoutée arrive ainsi sur les téléphones dans les 5 minutes, sans mise à jour de l'appli (D-375 (4)).
- La taille : 1 000 à 2 000 vidéos d'environ 1 Mo, 5 Mo au plus, soit 1 à 2 Go, et une liste de moins de 1 Mo (NFR-X-59). De l'ordre de 100 lectures par joueur et par jour de jeu (NFR-X-30), presque toutes servies par le cache.
- La publication : seul l'outil de l'équipe, sur son ordinateur, écrit dans le bucket, avec un jeton limité à ce bucket (NFR-X-60). Il envoie d'abord les vidéos nouvelles, puis la liste, qui ne nomme ainsi jamais un fichier absent. Une vidéo retirée sort d'abord de la liste, puis du bucket et du cache.
- Ce que voit l'hébergeur : l'adresse IP du téléphone, l'heure et les vidéos demandées (DF-123, DF-125, D-383). Nous n'en gardons rien : aucun journal des accès ni aucune mesure d'audience, sur le domaine ni sur le bucket (NFR-X-60). Aucune donnée d'un flux sensible n'est donc gardée hors du téléphone et de sa sauvegarde (NFR-X-35). Ce que Cloudflare garde de lui-même est la question Q-19.
- Avant la bêta : un faux hébergeur sur l'ordinateur de l'équipe sert la même liste et les mêmes fichiers, sous les mêmes règles (HTTPS, tailles, durées du cache). Les tests de NFR-X-30, NFR-X-57, NFR-X-58 et NFR-X-59 tournent contre lui. Le bucket et le domaine ne sont payés qu'à la bêta (D-375 (3)).
- Le dossier infra/ décrit IR-01 : le bucket, le domaine, le cache et le jeton d'écriture. Il est créé à la bêta, avec eux. Le faux hébergeur est un outil de test, hors de infra/.

## Le fichier d'infrastructure

```yaml
regions:
  - nom: telephone-du-joueur
    usage: principale        # la base et le coffre, dans l'espace privé de l'appli
    raison: [NFR-X-35, NFR-X-30, NFR-X-54, D-220, D-359]
  - nom: sauvegarde-du-telephone
    usage: secours           # iCloud ou Google, dans la région que choisit le compte du joueur ; la base seulement
    raison: [NFR-X-35, D-227, D-366]
  - nom: r2-europe-de-l-ouest
    usage: principale        # le catalogue de vidéos seul, le même pour tous : aucune donnée du joueur (D-385)
    raison: [NFR-X-35, D-375, D-385]

dimensionnement:
  - noeud: N-20              # l'appli iOS : elle tient le rôle du serveur, pour un seul joueur
    instances: {min: 1, max: 1}
    mise_a_l_echelle: aucune
    zones: 1
    raison: [NFR-X-30, NFR-X-32, D-220, D-357, D-379]
  - noeud: N-21              # l'appli Android, de même
    instances: {min: 1, max: 1}
    mise_a_l_echelle: aucune
    zones: 1
    raison: [NFR-X-30, NFR-X-32, D-220, D-357, D-379]
  - noeud: N-16              # la base SQLite du jeu
    primaires: 1
    replicas: 0
    bascule: aucune
    bascule_en: 2 s          # l'appli rouverte relit la base et montre le fil
    lecture_replica: []
    sauvegarde: {frequence: continue, retention: "la dernière sauvegarde du téléphone"}
    # continue : chaque geste validé est écrit dans une transaction terminée avant que l'appli ne le montre fait,
    # journal WAL et synchronous = FULL, pour qu'une batterie vide ne perde pas la dernière (NFR-X-33, D-359).
    # Le temps compté du minuteur (E-14) n'est pas un geste : écrit toutes les 5 s, un plantage en perd 5 s au plus (D-359).
    # La copie hors du téléphone est la sauvegarde du téléphone (N-27, N-28), au moment qu'il choisit (D-227) ;
    # NFR-X-33 ne la compte pas dans son rpo. Elle garde la base sous 20 Mo (NFR-X-31, D-360).
    # « Effacer mes données » (F-063) vide la base en une seule transaction (en cas d'échec, rien n'est effacé : P-21.a),
    # puis la récrit sans pages libres (VACUUM) et vide son journal (wal_checkpoint(TRUNCATE)) avant d'ouvrir P-27 ;
    # interrompus, l'appli les refait à sa réouverture : rien de l'ancienne partie n'y reste lisible (NFR-X-56).
    raison: [NFR-X-33, NFR-X-34, NFR-X-31, NFR-X-56, D-227, D-359, D-360]
  - noeud: N-17              # le coffre du téléphone
    primaires: 1
    replicas: 0
    bascule: aucune
    bascule_en: 2 s
    lecture_replica: []
    sauvegarde: {frequence: continue, retention: "aucune copie hors du téléphone"}
    # continue : le déblocage est écrit dès la réponse du store (D-280) ; le temps gratuit passé, toutes les 5 s
    # et au passage en arrière-plan, comme le minuteur (D-359). Hors de la sauvegarde du téléphone (D-366) :
    # sur un nouveau téléphone, le déblocage revient par le store (D-280).
    raison: [NFR-X-33, NFR-X-34, D-280, D-359, D-366]
  - noeud: N-29              # le cache des vidéos du catalogue
    primaires: 1
    replicas: 0
    bascule: aucune
    bascule_en: 2 s          # sans cache, le fil montre l'art que dessine le téléphone (FL-31)
    lecture_replica: []
    sauvegarde: {frequence: continue, retention: "aucune copie : la liste et les vidéos se retéléchargent"}
    # continue : un fichier n'entre dans le cache qu'entier (D-376). 100 Mo au plus (NFR-X-57), hors de la sauvegarde
    # du téléphone, que le téléphone peut vider ; les vidéos vues sont dans la base du jeu (N-16, D-380).
    raison: [NFR-X-57, NFR-X-34, D-374, D-375, D-376, D-380]

ressources:
  - id: IR-01
    type: cdn
    nom: "Le catalogue en ligne : notre domaine (Q-20) et le cache de Cloudflare devant le bucket R2 (N-30)"
    sert: [N-20, N-21]       # les deux applis lisent la liste et les vidéos : DF-123 à DF-126
    flows: [FL-31, FL-25]
    region: r2-europe-de-l-ouest
    contenu: "1 000 à 2 000 vidéos d'environ 1 Mo, 5 Mo au plus, soit 1 à 2 Go ; une liste de moins de 1 Mo"
    lectures: "de l'ordre de 100 par joueur et par jour de jeu, presque toutes servies par le cache"
    cache: {videos: 365 jours, liste: 5 min}
    sauvegarde: aucune       # les originaux et la liste sont chez l'équipe ; l'outil de publication remet tout
    secours: aucun           # hébergeur en panne : la dernière liste et le cache du téléphone, puis l'art dessiné (NFR-X-32)
    ecriture: "l'outil de publication de l'équipe seul, avec un jeton limité au bucket"
    journal_des_acces: aucun
    avant_la_beta: "un faux hébergeur sur l'ordinateur de l'équipe, mêmes fichiers et mêmes règles, hors de infra/"
    raison: [NFR-X-30, NFR-X-32, NFR-X-59, NFR-X-60, D-374, D-375, D-385]
```

## À prouver avant la première version

Rien ne manque au fichier. Les choix sont D-373 et D-385, pris sur pilote automatique et à revoir par le propriétaire ; restent ouvertes Q-19 (ce que les fiches des stores disent de l'hébergeur) et Q-20 (le nom de domaine et le compte Cloudflare). Les nombres à prouver, par les tests des NFR :

- La reprise : rien de perdu après une fermeture forcée (NFR-X-33), le fil montré en 2 s au plus à la réouverture, cache vide comme plein (NFR-X-34).
- Le volume : la base sous 20 Mo et le dossier de l'appli sous 50 Mo après un an de jeu simulé (NFR-X-31) ; le cache des vidéos sous 100 Mo après une semaine simulée (NFR-X-57).
- Le catalogue : contre le faux hébergeur, une lecture de la liste par ouverture et pas plus de vidéos que le cache n'en tient (NFR-X-30), rien sur les données mobiles sans l'interrupteur (NFR-X-58), rien de mal formé dans le cache (NFR-X-59). À la bêta, les mêmes tests contre notre domaine, et les réglages de NFR-X-60 vérifiés sur la console de l'hébergeur.
