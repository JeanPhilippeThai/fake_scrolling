# Design and docs: newest vs current

Compared on 2026-12-07. The registry now says the seed and the drawing algorithm of a photo stay on the phone (D-224), and a new decision, D-232, replaces the 24 h cleanup of orphan seeds (D-123).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 805 -> 813)
- **E-04 Média**: the seed « ne quitte pas le téléphone (D-086, D-224) »; the algorithm is « choisi par le téléphone (D-224) »; the field « heure d'arrivée de la graine sur le serveur » (D-123) is removed.
- **E-13 Recherche**: « graine obtenue (sur le téléphone, D-139, D-224) ».
- **F-044 Choisir les photos d'un post** and **F-046 Prendre une photo**: the art is prepared in the background on the phone (D-120, D-224); nothing goes to a server.
- **F-058 Changer sa photo de profil**: state « enregistrement : appliqué tout de suite (D-224) », without the server resend.
- **D-232 (new)**: « Graines : tout reste sur le téléphone ». Replaces D-123 and the server part of D-100 and D-120; no more 24 h cleanup; the design does not change.

## Unchanged

Design canvas `fake-scrolling-app` (99 files); « Fake scrolling — inventaire des écrans »; « Conception système – Fake scrolling ».
