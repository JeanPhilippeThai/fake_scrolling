# Design and docs: newest vs current

Compared on 2026-12-07. Stories no longer use a server: the phone records a story as seen and removes it 24 h after it was posted, and a story that ends while it is being watched plays to the end (D-234).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 817 -> 821)
- **F-036** « Voir une story »: « « vue » enregistrée à la fermeture (D-078) », with no more resending to a server; « fin : 24 h après la publication, la story disparaît du téléphone, images et « vue par » (D-079, D-234) », instead of a server task (D-110, FL-13); new state « fin atteinte pendant la lecture sur P-10 : la story est lue jusqu'au bout, puis n'est plus proposée (D-234) ». The open question on a story ending during playback is closed.
- **D-234 added**: « Stories : vue et fin sur le téléphone ». Replaces the server part of D-078 and D-110, following D-220; settles F-036's question.

## Unchanged

Design canvas `fake-scrolling-app` (99 files); `inventaire-des-ecrans.md` (rev 209); `conception-systeme.md` (rev 475).
