<!-- Source: https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg, tab "Infrastructure", rev 7, exported 2026-12-16 -->
# Infrastructure

Étape 8 de la méthode, prompt 16, sa dernière partie. Ses choix sont dans D-373. Le jeu n'a pas de serveur (D-220) : rien n'est hébergé ni loué chez nous, et chaque téléphone fait tourner le jeu pour un seul joueur. Le prompt se réduit à ce que tient le téléphone : les deux applis (N-20, N-21), une par téléphone, et les stockages du graphe des flux (onglet « Tab 1 », section « Flux de données ») : la base du jeu (N-16), le coffre (N-17) et le cache des vidéos du catalogue (N-29). Les nombres viennent des six mesures de l'infrastructure de la page transverse (docs/cross-cutting.md, NFR-X-30 à NFR-X-35) ; les tests de ces NFR les prouvent avant la première version. Les quatre exigences du modèle de menaces (NFR-X-53 à NFR-X-56) ne changent ni une taille ni un stockage : NFR-X-53 et NFR-X-55 règlent ce que contient la version publiée ; NFR-X-54 ferme ses fichiers aux autres applis, et la base comme le coffre restent dans l'espace privé de l'appli (région telephone-du-joueur) ; seule NFR-X-56 ajoute à la base du jeu (N-16) ce que fait « Effacer mes données ».

## Ce qui ne s'applique pas

- Aucune région ni aucun hébergeur à choisir : les données restent sur le téléphone du joueur et dans sa sauvegarde, là où il l'a réglée (NFR-X-35, D-227).
- Aucun répartiteur de charge, aucune mise à l'échelle : charge = 0 req/s chez nous, un téléphone ne sert qu'un joueur (NFR-X-30).
- Aucun replica ni aucune bascule : un stockage du téléphone n'a pas de copie qui prendrait le relais ; après un plantage, l'appli rouverte relit le même stockage dans le temps de lancement (NFR-X-34, NFR-X-42).
- Aucune file ni aucun worker : les travaux de fond (FL-19, FL-20, FL-21, FL-22, FL-23) tournent dans l'appli, au premier plan ou au retour (D-272, D-362). Les gestes à venir des bots sont les lignes de E-20 dans la base du jeu (D-352) : chacun est joué une fois au plus, et jamais après son annulation (BR-X-1, SM-E-20), parce qu'il est joué et effacé dans la même transaction. La sauvegarde du téléphone (FL-18, FL-23, FL-28, DF-115 à DF-118) est faite par le téléphone, pas par l'appli.
- Aucun dossier infra/ : rien n'est déployé hors des deux stores.

## Le fichier d'infrastructure

```yaml
regions:
  - nom: telephone-du-joueur
    usage: principale        # la base et le coffre, dans l'espace privé de l'appli
    raison: [NFR-X-35, NFR-X-30, NFR-X-54, D-220, D-359]
  - nom: sauvegarde-du-telephone
    usage: secours           # iCloud ou Google, dans la région que choisit le compte du joueur ; la base seulement
    raison: [NFR-X-35, D-227, D-366]

dimensionnement:
  - noeud: N-20              # l'appli iOS : elle tient le rôle du serveur, pour un seul joueur
    instances: {min: 1, max: 1}
    mise_a_l_echelle: aucune
    zones: 1
    raison: [NFR-X-30, NFR-X-32, D-220, D-357, D-362]
  - noeud: N-21              # l'appli Android, de même
    instances: {min: 1, max: 1}
    mise_a_l_echelle: aucune
    zones: 1
    raison: [NFR-X-30, NFR-X-32, D-220, D-357, D-362]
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

ressources: []
```
