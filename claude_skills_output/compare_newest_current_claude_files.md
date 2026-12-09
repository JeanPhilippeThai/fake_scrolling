# Design and docs: newest vs current

Compared on 2026-12-09. Docs only: a new decision, D-299, says what happens when the 30 free minutes end while a phone window is open, and the flows FL-21 and FL-23 now name the phone windows where time keeps counting. The design was not imported this time (no `newest_claude_design/`), so it stays as it is.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1041 -> 1043)
- **D-299** (new): when the 30 free minutes end while a phone window is open over the app (camera, D-296; photo picker, D-210; share sheet, F-019.c; unlock, D-176), the app does not close it; what the player does there is kept (the photo taken becomes the post's photo), and P-36 already covers the current page when they come back; after the purchase the page comes back as it was.
- **F-083**: new `etats_ui` line for that case (D-299).

### Conception système – Fake scrolling (`conception-systeme.md`, rev 533 -> 539)
- **FL-21**: free time counts in phone windows too (step 1 and the background-work paragraph, D-287); a new decision row for the free time ending during a phone window (D-299); D-287 and D-299 added to its decisions.
- **FL-23**: the phone-window row now names the camera (D-296); D-296 added to its decisions.

## Unchanged

Fake scrolling — inventaire des écrans (rev 247).
