# Design and docs: newest vs current

Compared on 2026-12-07. On a post opened from a search (P-16), the screen inventory no longer says that a like or a save can fail: they happen at once on the phone (D-239).

## Docs

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 215 -> 217)
- P-16 « Liker ou retirer son like »: the states are now « Vide blanc ; plein rose quand liké », without « échec : comme P-03.e, non dessiné ici (D-046) ».
- P-16 « Enregistrer un post »: the states are now « Vide ; plein quand enregistré », without « échec : comme P-03.f, non dessiné ici (D-046) ». Both rows now read as on P-03. Fixes finding #59.

## Unchanged

Design canvas `fake-scrolling-app` (44 files); Registre canonique (`registry.md`, rev 920); Conception système (`conception-systeme.md`, rev 481).
