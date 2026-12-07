# Design and docs: newest vs current

Compared on 2026-12-07. The registry and the screen inventory now describe the offline game as the repo drew it: P-27 « Crée ton profil » is the first screen, P-21 erases the data on the phone, every send-failure state is gone (D-239), and the login, keys, Premium and update screens are out of the inventory.

## Design

### fake-scrolling-app
- No change: claude.ai holds the 44 files the repo published in this round.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 821 -> 892)
- New decisions:
  - D-235: the first screen reads « Crée ton profil » and its button « Commencer ».
  - D-236: the identifier is 3 to 20 characters of a-z, 0-9, `.` and `_`, and a bot never gets the player's identifier.
  - D-237: the wipe labels « Effacer mes données », « Tout effacer ? », « Tout effacer » and the failure text, plus the « Identifiant » label.
  - D-238: a bot's accepted invitation shows in « Activité » as « X a accepté ton invitation ».
  - D-239: no send failures any more (this settles Q-04).
  - D-240: the leftovers are removed from the design.
  - D-241: the prompt 9 record.
- 21 page states removed and listed in `ids_retires` with D-239: P-03.e, P-03.f, P-04.d, P-04.e, P-05.c, P-06.a, P-06.b, P-07.a, P-09.c, P-09.e, P-11.c, P-11.d, P-11.e, P-13.a, P-13.b, P-19.a, P-19.b, P-27.a, P-27.b, P-31.a, P-32.d.
- F-016, F-018, F-019 (and F-019.a), F-028, F-030, F-031, F-034 (and F-034.a), F-041, F-042, F-051, F-056, F-077, F-078 and F-079: their pages and `etats_ui` no longer include those states. F-079's unblock now reads « la ligne disparaît ».
- `design_a_mettre_a_jour` is cleared on F-022, F-038, F-055, F-063 and F-070.
  - F-022 adds the acceptance line.
  - F-063 takes the new wipe labels.
  - F-070 lives on P-27, gets new `etats_ui`, and its open questions are closed by D-236.
- P-27 is renamed « Création du profil »; P-21.a is renamed « Effacement échoué ».
- E-03 drops « premium »; E-08 adds « invitation acceptée ».
- D-228's « À dessiner » now also lists the feed (P-03) without the Premium post.

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 209 -> 210)
- Header: 28 screens (P-03 to P-32) and 37 states. P-01, P-02, P-22, P-29, P-33, P-34 and P-35 are removed, and so are their sections.
- P-27 « Création du profil » is rewritten for the first launch.
- P-21 is rewritten for erasing the data on the phone.
- P-04 gains the line « X a accepté ton invitation ».
- P-20 drops the Premium row; P-09 drops the call button.
- Every send-failure mention and state row is gone.

## Unchanged

Conception système – Fake scrolling (rev 475).
