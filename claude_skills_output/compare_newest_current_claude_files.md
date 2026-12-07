# Design and docs: newest vs current

Compared on 2026-12-07. The photo grid of a new post now reads the phone's own gallery (D-254), and the screen inventory no longer sends a chosen photo to a server.

## Docs

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 213 -> 215)
- P-12 « Choisir une photo ou une vidéo »: the input is now « Les photos et vidéos de la galerie du téléphone (D-254 …) ; l'art de la photo se prépare en arrière-plan sur le téléphone dès le choix (D-224, D-232) », instead of 24 demo photos whose seed « part au serveur dès le choix (D-120) ». The second tap only removes the photo: « et le serveur efface sa graine (D-121) » is gone. Fixes finding #58.

### Registre canonique – Fake scrolling (`registry.md`, rev 918 -> 920)
- D-254 added: the grid of P-12 shows the photos and videos of the phone's gallery; the phone asks once for access in its own window (D-197); empty gallery P-12.a, access refused P-12.b, or P-12.c on Android. The design does not change.
- F-044: its open question « Vraie galerie » is settled by D-254 and removed.

## Unchanged

Design canvas `fake-scrolling-app` (44 files); Conception système (`conception-systeme.md`, rev 481).
