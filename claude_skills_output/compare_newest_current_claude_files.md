# Design and docs: newest vs current

Compared on 2026-12-10. The docs now describe the saved collections drawn in this round: the Profile's « Enregistrés » tab, a collection's page P-40 with its empty, loading and error states, its panel P-41 (rename, delete), the saved post opened full screen P-42, and P-07 without friends (P-07.b). New features F-085 and F-086, decisions D-324 to D-327. The design on claude.ai is the repo's, unchanged.

## Design

### fake-scrolling-app
- No change: the 55 files claude.ai holds are the ones the repo published in this round.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1109 -> 1140)
- **D-324**: the Profile (P-17) has two tabs, « Tes posts » and « Enregistrés »; a card per collection opens its posts (F-085); « ⋯ » offers « Renommer » and « Supprimer la collection », with a confirmation (F-086); « Favoris » can be renamed, never deleted; a renamed collection keeps its colour.
- **D-325**: while an account is blocked, its saved posts are hidden from their collection, its card and its count; they come back if it is unblocked.
- **D-326**: a collection's typed name is 24 characters at most, at creation and at renaming, with a « n/24 » counter.
- **D-327**: the prompt 9 record: new pages P-40 « Profil — collection » (P-40.a vide, P-40.b chargement, P-40.c erreur), P-41 « Profil — panneau Collection », P-42 « Profil — post enregistré ouvert », state P-07.b « Partager sans ami »; P-42 is its own page; a collection loads like « Tes posts ».
- **F-085** « Revoir ses posts enregistrés » (P-17, P-40, P-40.a–c, P-42; reads E-07, E-03, E-04, E-09) and **F-086** « Renommer ou supprimer une collection » (P-40, P-41; writes and deletes E-07).
- **F-009.c** and **F-010.c**: the posts of a collection opened full screen on P-42, last saved first, back arrow to P-40; a post removed from its collection stays shown until the return to P-40.
- **F-018**, **F-019**, **F-031**: `design_a_mettre_a_jour` cleared. F-018's two questions (rename or delete a collection; a saved post whose author is blocked) and F-031's (name length) are settled and removed; F-031 gains the « n/24 » state.
- Page lists: P-42 added to F-005, F-009, F-010, F-016, F-016.a, F-017, F-018, F-019, F-020, F-021, F-024, F-025, F-026; P-40 to F-005, F-024, F-025, F-026; P-41 to F-024, F-027; P-07.b to F-019, F-019.c, F-024, F-027. P-17 lists F-085. `utilisee_par` of E-03, E-04, E-07, E-09 updated.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 269 -> 282)
- Header: 35 screens from P-03 to P-42, 48 states.
- P-05, P-06, P-07 also open from P-42. P-06: « Nouvelle collection » opens the name field « Nom de la nouvelle collection » with « Créer » (grey while empty), 24 characters, « n/24 ». P-07: the « Envoyer à » row orders friends by latest exchange and is hidden without friends; new state P-07.b.
- P-17: tabs « Tes posts » / « Enregistrés »; new row « Voir ses collections ».
- New sections P-40, P-41 and P-42.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 559 -> 569)
- FL-27: decisions D-324 to D-327 listed; P-42 as an entry; steps 11 to 15 (tab, card, tile, rename, delete); 8 new decision rows (24-character name, empty collection, loading and error, blocked author, unsaving on P-42, rename, « Favoris », delete); the gaps now say how E-07 follows blocking and deletion is for step 6; settled points added.
