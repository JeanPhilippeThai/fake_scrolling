# Design and docs: newest vs current

Compared on 2026-11-29. In a carousel of the feed, a video now plays only while it is the slide on screen, and starts over each time it comes back (new decision D-170). F-012 no longer waits for a redraw.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 560 -> 563)
- **D-170** added, « Vidéo d'un carrousel : elle repart du début »: in a carousel (F-012), a video plays only while it is shown; swiping to another photo or video stops it, and coming back starts it over, with its progress line empty (F-011). The design shows it on P-03.
- **F-012**: new UI state « vidéo de nouveau affichée : elle repart du début (D-170) »; `design_a_mettre_a_jour` removed, since the P-03 carousel now draws videos (D-167).

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 168 -> 170)
- **P-03, « Faire défiler un carrousel »**: now "3 à 5 photos ou vidéos mêlées (D-167)"; visible state now « Une photo ou une vidéo à la fois ; une vidéo ne joue, en boucle avec sa ligne de progression, que quand elle est affichée, et repart du début quand on revient sur elle (D-170) ».

## Unchanged

Canvas `fake-scrolling-app` (claude.ai holds the repo's redraw of `Main.dc.html`, published in this round); `conception-systeme.md`.
