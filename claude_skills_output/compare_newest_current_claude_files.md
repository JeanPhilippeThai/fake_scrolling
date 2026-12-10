# Design and docs: newest vs current

Compared on 2026-12-10. The registry records the removal of the « Aucun résultat » search state from the design (D-312, prompt 9) and two owner choices: the word's colour orders the search results, mostly from unknown accounts (D-310), and no online videos in the first version (D-311, settles Q-07). F-052 no longer waits for a redraw.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1065 -> 1070)
- **D-310** (new): settles F-052's question. The line of D-307 is the line of colours: the word's seed gives it a colour, and each post sits on the line by the main colour of its art. Posts whose art is mostly the word's colour come first. A game post enters the results only when its main colour is very close to the word's, often only a few; posts of unknown made-up accounts fill up to 18. The exact colour gap is set at build time.
- **D-311** (new): settles Q-07. The first version downloads no video or photo from the internet: the game stays offline (D-220) and the phone draws all the art (D-224).
- **D-312** (new, prompt 9): the board Etat-P15-recherche-vide is removed and the boards after it move up one place; the Search board brings the typed word to its simple form, and the trends' colour bands follow it (D-308).
- **F-052**: cites D-310; its open question is removed (settled by D-310); `design_a_mettre_a_jour` removed.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 547 -> 550)
- **FL-25**: the case « Moins de 18 posts du jeu… » now reads « de couleur très proche de celle du mot (D-310) ». The gaps about the line and the empty-search board are removed; the « Réglé » line adds D-310, D-312 and Q-07 (D-311).

## Design

Not imported: the canvas « Fake scrolling — app » was just published from the repo (3 files: `Search.dc.html` and `canvas.json` changed, `Etat-P15-recherche-vide.dc.html` removed), and its files on claude.ai match the repo, hash for hash.

## Unchanged

« Fake scrolling — inventaire des écrans » (rev 260).
