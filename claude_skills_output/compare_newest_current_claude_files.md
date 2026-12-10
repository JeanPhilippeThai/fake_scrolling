# Design and docs: newest vs current

Compared on 2026-12-10. The registry records the drawing of the player's own post opened full screen from the Profile (D-318, prompt 9): a new page P-39 « Profil — post ouvert », with the new variants F-009.b and F-010.b, and one owner choice: past the posts already loaded, the next ones load as in the feed (D-317). F-062 no longer waits for a redraw.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1083 -> 1103)
- **P-39** (new page): Profil — post ouvert, with F-005, F-009.b, F-010.b, F-016, F-016.a, F-017 to F-021, F-024 to F-026 and F-062.
- **F-009.b** (new variant): the player's own posts, newest first, from the one touched; the next ones load in batches, with the feed's loading and error (D-316, D-317).
- **F-010.b** (new variant): over the P-17 grid, back arrow to P-17; behaves like a feed post (D-316, D-318).
- **D-317** (new): owner choice, the next posts load as in the feed, with the same words; nothing new to draw.
- **D-318** (new, prompt 9): the design shows D-316; owner choice, P-39 is its own page, not P-16 opened from the Profile. F-062 loses `design_a_mettre_a_jour`.
- **F-005, F-009, F-010, F-016, F-016.a, F-017 to F-021, F-024 to F-026**: P-39 added to their pages. **F-062**: P-39 added to its pages, its « touché » state cites P-39 and D-318.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 260 -> 269)
- New section **P-39 Profil — post ouvert**; the intro counts 32 screens, P-03 to P-39.
- P-05, P-06 and P-07 also open from P-39; their confirmations show on P-39 too.
- P-17 « Voir ses posts »: a tap on a tile opens P-39; « Non cliquables » removed.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 551 -> 556)
- **FL-26**: step 10 goes P-17 → P-39 → P-17; the decision table row cites P-39 (D-318) and the next posts' loading and error (F-009.b, D-317); the entries add P-39; the decisions add D-317 and D-318; the gap « La page du post ouvert depuis le Profil… » is settled.

## Design

Not imported: the canvas « Fake scrolling — app » was just published from the repo (1 file: `Profile.dc.html` changed), and its files on claude.ai match the repo, hash for hash.
