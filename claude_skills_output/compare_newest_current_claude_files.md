# Design and docs: newest vs current

Compared on 2026-12-07. Fake scrolling becomes an offline game (D-220): no server, no login, no support offer, no time counter. The friends are bots. The registry retires 215 IDs and adds D-220 to D-231. "Conception système" is emptied, to be redone. The design is unchanged, so the screens of the retired pages are still drawn.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 701 -> 805)

- **New decisions D-220 to D-231**:
  - D-220: offline game, no server. The system design starts over.
  - D-221: fake accounts, and adding a friend from an @ search.
  - D-222: bots reply in charabia.
  - D-223: bots live on their own. They like, comment, invite, start chats, and post posts and stories.
  - D-224: images and videos are generated inside the app.
  - D-225: the first launch creates a profile, with no login.
  - D-226: "Effacer ses données" replaces deleting the account.
  - D-227: to change phones, use the phone's own backup.
  - D-228: end of the support offer and of the time counter.
  - D-229: the app is paid at download. Its price is an open question.
  - D-230: the greying stays, counted on this phone.
  - D-231: no calls.
- **Roles**: R-01 becomes "Nouveau joueur" and R-02 becomes "Joueur".
- **Retired pages** and their states:
  - P-01 and P-33: login on iPhone and on Android.
  - P-02: code.
  - P-22: support.
  - P-29: update needed.
  - P-34 and P-35: passkeys.
  - States P-03.c, P-03.g, P-21.b and P-27.c.
- **Retired features**:
  - F-001, F-003, F-004: login.
  - F-006, F-007, F-008.
  - F-015: support.
  - F-039: call.
  - F-065: 1 h ring.
  - F-071: log out.
  - F-073: time counter.
  - F-074: forced update.
  - F-076: log out of all devices.
  - F-080, F-081, F-082: passkeys.
  - Variants F-001.a, F-002.a and F-015.a.
- **Retired entities**: E-02, E-15, E-16 and E-18.
- **Changed features**:
  - F-002 and F-005 (and their variants): access and pages.
  - F-022, F-024, F-034, F-038, F-042, F-043, F-052 and F-061: their descriptions now describe bots and work offline.
  - F-063 becomes "Effacer ses données".
  - F-070 becomes "Créer son profil".
  - New open questions on F-002, F-009, F-019, F-043 and F-070.
- **Pages to redraw** (`design_a_mettre_a_jour`): F-022, F-038, F-055, F-063 and F-070.
- **`ids_retires`**: every ID above, plus the 490 IDs of the old system design (C-xx-yy, DF, FL, N, TB), all with D-220. G-03 finds nothing removed without being retired.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 474 -> 475)

- The whole document is removed and replaced by one paragraph: "À refaire pour le jeu hors ligne (D-220)". The removed parts are:
  - flows FL-01 to FL-17;
  - the data model (N, TB);
  - the data flows (DF);
  - the requirements;
  - the table of TLA+ models;
  - the page contracts.
- The old version stays readable at rev 474 of the doc.

## Unchanged

- Design canvas `fake-scrolling-app`: 99 files.
- `inventaire-des-ecrans.md` (rev 209).
