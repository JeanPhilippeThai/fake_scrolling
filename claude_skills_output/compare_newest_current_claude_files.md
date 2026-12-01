# Design and docs: newest vs current

Compared on 2026-12-01. One new decision, D-193: the screen reader says the name written in the page contract, and the design's hidden labels are drafts.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 621 -> 622)
- **D-193** added, « Nom lu par le lecteur d'écran : celui du contrat de page »: VoiceOver and TalkBack say each component's `nom_accessible` from its page contract (NFR-X-14), for example « Liker le post » for the heart under a post. The design's `aria-label`s are drafts, neither kept up to date nor redrawn. An element that shows words on screen has a name that contains them. Check L10-10 compares only the design's visible text with the contracts. Cites D-130, D-143 and NFR-X-14.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 354 -> 355)
- **NFR-X-14**: its sources now read « D-130, D-193, méthode (verification.md) ».

## Unchanged

The canvas `fake-scrolling-app` (81 files); `inventaire-des-ecrans.md` (rev 183).
