# Design and docs: newest vs current

Compared on 2026-11-29. Videos in the "Nouveau post" gallery: photos and videos mix in one post (D-167), the preview plays a video with its length (D-168), and a video over 1 minute can't be picked (D-169). The feed's carousel is now flagged for a redraw with a video.

## Design

No change: claude.ai holds the repo's design, published from this branch (the P-12 gallery redraw).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 553 -> 560)
- **D-167** added: in multiple selection, photos and videos mix, numbered 1 to 10; in the feed, the carousel (F-012) swipes through photos and videos, and a video plays in a loop when shown.
- **D-168** added: in the big square of P-12, a video plays in a loop, silent, with its length (« 0:12 ») bottom left and a thin progress line; it stays still when the phone asks for less motion.
- **D-169** added: a video longer than 60 s can't be picked; its thumbnail keeps its length but is veiled white, and a tap shows « Vidéo trop longue (1 min max). » for 2.5 s. The server refuses a seed whose length is over 60,000 ms (TB-07.duree_video_ms).
- **F-044**: description and states say the above; `design_a_mettre_a_jour` removed (the P-12 drawing now matches).
- **F-012**: « 3 à 5 photos ou vidéos », new state « vidéo affichée : elle joue en boucle (D-167) », and `design_a_mettre_a_jour: true`.
- **F-047**: new state « une seule vidéo : sa durée sur la miniature (D-165) », as P-13 now draws it.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 162 -> 168)
- P-12: the preview row and the gallery row name videos, their length, mixing and the 1-minute limit (D-165, D-167 to D-169).

## Unchanged

Conception système – Fake scrolling (`conception-systeme.md`, rev 256).
