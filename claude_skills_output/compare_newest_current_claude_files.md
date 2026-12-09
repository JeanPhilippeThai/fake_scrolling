# Design and docs: newest vs current

Compared on 2026-12-09. Prompt 5 wrote the flow FL-23 « Les cycles du minuteur de couleur », with three owner choices: changing the cycle length keeps the time already spent (D-286), the phone's own windows count as play (D-287), and the colours come back on their own after 4 h without playing (D-288), with a line to draw under the timer of P-17.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 999 -> 1005)
- **D-286** « Changer la durée du cycle en cours de cycle »: the time already spent in the current cycle is kept; a cycle shorter than that time ends at once, one step of grey, never more. F-060's description cites it.
- **D-287** « Les fenêtres du téléphone comptent comme le jeu »: the colour timer (E-14) and the free time (E-19) keep counting while a system window is open (share sheet, photo picker, unlock, store window); only the background and closing stop them.
- **D-288** « Les couleurs reviennent après 4 h sans jouer »: after 4 h in a row out of the foreground, the timer restarts at cycle 1, 0 % grey, whatever the grey, keeping the chosen length, with no message. P-17 shows « Les couleurs reviennent après 4 h sans jouer. » under the timer, to draw.
- **F-024**: its description says the colours come back after 4 h without playing (D-288).
- **F-059**: the new line in its description and a new `etats_ui` row; `design_a_mettre_a_jour: true` until the line is drawn.
- **E-14**: new field « moment où l'appli a quitté le premier plan (D-288) ».
- The three decisions are in a new YAML block after the previous decisions block, which is near the Claude Doc's 65,536-character cap.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 507 -> 508)
- **FL-23** « Les cycles du minuteur de couleur »: 4 entries, 7 steps (counting, end of a cycle, P-17's timer, cycle length, reset, leaving the foreground, return after 4 h), the background work, 18 decision points and 4 registry gaps.

## Unchanged

The design canvas (49 files, same hashes as claude.ai) and « Fake scrolling — inventaire des écrans » (rev 236).
