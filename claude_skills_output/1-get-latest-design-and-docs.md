# Design and docs: incoming vs current

Compared on 2026-12-16. The registry gains D-386 (a kept video post of an invented account, shown as a still thumbnail on P-09, P-17 and P-40, uses a frame of its catalogue video, else the art of its seed), and the data flows DF-120 and DF-122 now also cite F-075 and F-085. The design did not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1287 -> 1291)
- **D-386 added** ("Étape 8 : la petite image d'un post vidéo d'un compte fictif"): where a kept post of an invented account shows as a still thumbnail rather than a playing video (the card of a post received in a conversation on P-09, F-075; the 4 blurred tiles of a collection on P-17 and a collection's grid on P-40, F-085), the first still frame of a video post (D-344) is taken from its catalogue video by expo-video (D-379), from the cached file, kept in memory only, as for "Partager ailleurs" (D-382 (4)); without the file, the art of its seed (D-375 (6)). A thumbnail does not mark the video as seen (TB-60). These components read TB-43.video_catalogue and the cache (DF-120, DF-122). The notification thumbnail on P-04 and the player's own post grid on P-17 do not change. "Aucun MANQUANT. Le design ne change pas."

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 891 -> 894)
- **DF-120 and DF-122** (cache of catalogue videos to each app): `features` gains F-075 and F-085.
- The paragraph after the data flows adds: "F-019, F-075 et F-085 y prennent une image de la vidéo d'un post (D-382, D-386)."

## Unchanged

Design canvas "Fake scrolling — app" (56 files); Fake scrolling — inventaire des écrans (rev 291); Conception système tabs "Modèle de menaces" (rev 13) and "Infrastructure" (rev 13).
