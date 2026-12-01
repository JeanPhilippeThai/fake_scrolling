# Design and docs: newest vs current

Compared on 2026-12-01. One new decision, D-194: the name a screen reader says holds the element's fixed words in every state, not the content it shows; NFR-X-14 now cites it.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 622 -> 623)
- New decision **D-194**, « Mots que contient le nom lu par le lecteur d'écran »: the words D-193 asks for are the element's fixed words, in each of its states; an element whose words change with its state has one name per state, written in its `etats` (« plus » then « moins », « Envoi du code… », « Lien copié. »). Content shown (pseudo, @, légende, description, a conversation's preview, an album or collection name, a number, a chosen value next to a label) is not required: the album button stays « Choisir un album », without « Récents ». A text that shows fixed words with numbers says them all, numbers written `<n>` (« <n> posts, <n> amis, <n> likes », « encore <n> min »). Cites D-143 and D-193.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 355 -> 356)
- NFR-X-14 (every button, field and link has an accessible name): its sources now include D-194.

## Unchanged

Design canvas « Fake scrolling — app » (81 files); Fake scrolling — inventaire des écrans.
