# Design and docs: newest vs current

Compared on 2026-12-09. Docs only: a new decision, D-300, says the albums panel P-38 lists only the albums that hold a photo or a video, and shows at once, with no loading or error state. F-050 now reads E-09 (is there a close friend?), and stale words are fixed in F-046 and the inventory. The design was not imported this time (no `newest_claude_design/`), so it stays as it is.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1043 -> 1048)
- **D-300** (new): P-38 lists only the phone's albums with at least one photo or video, like the phone's gallery, so the player never chooses an empty album and P-12 has no "empty album" state; P-38 has no loading or error state, like P-12's grid (D-254). The design does not change.
- **F-045**: new `etats_ui` line: an album with no photo or video is not in the list; the list shows at once, with no loading or error (D-300).
- **F-046**: its first state « sans effet » becomes « ouvre l'appareil photo du téléphone (D-296) ».
- **F-050**: `entites` adds E-09 and `operations` adds `lecture`: the audience panel reads whether the player has a close friend (D-292).
- **E-09**: `utilisee_par` adds F-050.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 247 -> 251)
- **P-13** « Écrire une légende »: « Légende, 500 caractères au plus, sans compteur (D-294) ».
- **P-24** « Identifier un ami »: « Personnes identifiées (tous ses amis, D-293) ».
- **P-38** « Choisir un album »: only the albums with at least one photo or video (D-254, D-300); « ni chargement ni erreur : la liste s'affiche aussitôt (D-300) ».

### Conception système – Fake scrolling (`conception-systeme.md`, rev 539 -> 542)
- **FL-24**: D-300 added to its decisions; a new decision row « P-38 · Un album du téléphone n'a ni photo ni vidéo · Il n'est pas dans la liste ; la liste s'affiche aussitôt, sans chargement ni erreur (D-300) »; F-050 moves from "écrivent" to "lisent et écrivent".
