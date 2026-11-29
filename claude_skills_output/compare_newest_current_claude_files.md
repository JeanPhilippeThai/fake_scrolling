# Design and docs: newest vs current

Compared on 2026-11-29. Two owner choices from the check of the page contracts (prompt 14): videos can be posted from the gallery (D-165, F-044 to redraw), and the four media-seed flows DF-18 to DF-21 are now sensitive (D-166).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 549 -> 553)
- **D-165 « Poster une vidéo »** (new): a video can be picked from the phone's gallery (F-044) like a photo, for a post or a story; its seed goes to the server with its length (TB-07.duree_video_ms). The camera button (F-046) still takes photos only. The P-12 gallery is to redraw with videos and their length.
- **D-166 « Graines des médias : flux sensibles »** (new): DF-18 to DF-21 are sensitive, because the server keeps each seed with its account and arrival time (TB-07.compte_id, TB-07.arrivee_le). Only DF-38 and DF-40 (search seed, not kept) stay non-sensitive: 82 sensitive flows.
- **F-044**: description adds « On peut aussi y choisir une vidéo, montrée avec sa durée (D-165). », new UI state « vidéo : sa durée sur la vignette (D-165) », and `design_a_mettre_a_jour: true`.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 249 -> 256)
- **DF-18 to DF-21**: `sensible: false` -> `true` (D-166).
- **« Flux sensibles »**: 78 -> 82 flows; only DF-38 and DF-40 are left out; new table row « Graines des médias, gardées avec leur compte et leur heure (E-04, D-166) | Appli et serveur | DF-18 à DF-21 ».

## Unchanged

Design canvas « Fake scrolling — app » (72 files); « Fake scrolling — inventaire des écrans ».
