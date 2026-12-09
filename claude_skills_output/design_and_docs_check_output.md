# Top to bottom check · Fake scrolling · 2026-12-09

Documents: commit e673e1c (`main` = `origin/main` after #161, clean): the registry at rev 1010 (D-290, and F-036's new state), the inventory at rev 238 (P-37's « Voir qui a vu sa story » row), « Conception système » at rev 509, unchanged; `docs/backlog.md` (T-001 to T-005) and `docs/questions.md` (Q-01 to Q-06), both unchanged since the last report; no `docs/pages/` and no `docs/system-design/` (D-220); `claude_design/` unchanged since #157 (`.claude-ai.json` synced 2026-12-09T10:10:49) · Mode: B (database built from the docs at e673e1c, fingerprint 796438dfbe9be35c, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-12-09 (method revision 99; check instruction revision 61, 2026-12-09)
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is at step 5, and its inputs (design, inventory, registry, six flows) exist; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01 passed, D-197; L1-02 passed: P-37's loading and error states are now settled by D-290, like P-28's by D-067, and listed in F-036 and the inventory (`registry.md` line 727, `inventaire-des-ecrans.md` line 598), so #68 is fixed; L1-03 passed: the 49 files `.claude-ai.json` lists all match their hash; L1-04 passed by query: no feature carries the flag) | 0 | 0 | 0 |
| L2 Raw extraction | passed (L2-01: 30 screens and 41 states, as many as the registry's 30 pages and 41 page states; D-290 adds no artboard; L2-03: the settled « à confirmer » left are #16, #65) | 0 | 0 | 0 |
| L3 Registry | passed (L3-01 to L3-04, L3-08, L3-10 by query; L3-11 passed: D-290 follows D-043 and D-067 and contradicts no decision; the copies D-288 left behind are #72, see why there; L3-12 passed: « Aucun cas en attente » (`registry.md` line 3811); L3-13 passed; L3-14 passed: nothing was drawn since the last report) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | findings (FL-18 to FL-23, unchanged; step 5 is in progress. L5-01 and L5-06 passed by query; L5-02: #69, #70 in FL-22, every other step's entities are in its features' `entites`; L5-03 passed; L5-04 passed; L5-05 passed; L5-07 not reached by query) | 0 | 2 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model, and no push to `main` touched `docs/system-design/` since (last: a0670ac, #125) | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since D-220 (D-126, D-130 and D-233 will need theirs, see the leads) | 0 | 0 | 0 |
| L8 Data model | not reached (D-220) | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220); L9-10, new in check revision 61 (who owns each entity's records), is not reached either: no threat model | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached (L11-10, new in check revision 61, too) | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03: #71, F-078's question is answered by D-276 and still open; Q-01 to Q-06 unchanged; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: `CLAUDE.md` unchanged, every path it gives exists, except `docs/system-design/` and `docs/pages/`, which it says are empty since D-220; markers and the app command are not reached, no code) | 0 | 2 | 0 |
| B12 Planning and agent documents | passed (B12-01: #51, counted under L12; B12-02: Q-01 to Q-06 cite existing IDs; B12-03: `CLAUDE.md` unchanged, still matches D-220 and D-253) | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | passed (unchanged since the last report: every move between pages of FL-18 to FL-23 is drawn, every case is drawn or has a decision, each background job comes from a decision) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-03: D-290 answers question 12 of the last report, option b) | 0 | 0 | 0 |
| B2 Raw extraction | passed (the only new text of the inventory, P-37's loading and error states, says « non dessinés » and comes from D-290) | 0 | 0 | 0 |
| B1 Design | passed (no retired screen is left in `claude_design/`) | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed by query with `--since 0489831` (the last report): D-290 added, no ID gone; G-04: #63, #72; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes: R-01 reaches F-070 and P-27 only, R-02 reaches P-37 through F-024, F-027 and F-036; T-04: D-290 passed, F-036 and P-37, its `impacte`, both say it; #64, #65, #73, #74, and 7 older findings unchanged) | 0 | 0 | 11 |
| U Traces from the bottom up | not reached: no column, flow between nodes or state diagram | 0 | 0 | 0 |

Totals: 0 blocking, 4 major, 13 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, G-01 and G-02 passed with no rows; G-03 passed with `--since 0489831`. L5-07 is "not reached: step 5 is in progress". Every L4 and B4 query is "not reached" (one platform); every L8 to L10, B8 to B10 query is "not reached" (no data model, data flows or page contracts since D-220). The CODE checks (now CODE-01 to CODE-10) were left out: they belong to `test-code-conformity`.

Tooling notes:
- `$TMPDIR` was unset. It was set to the session's scratchpad for the query results.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- The database reads the inventory's IDs but not its prose, and a flow's decision list only as citations, so #73 and #74 were found by reading.

Since the last report (2026-12-09, at 0489831): #158 the next docs prompts list; e0b6e60 and cfee585 the sync of `workflow_docs/` and the shared skills (method revision 99, check instruction revision 61: L9-10, L11-10 and CODE-10 added, none reached here); #161 the « Vue par » panel's loading and error states (D-290).
- Fixed: #68 (D-290: P-37's list follows D-043 and D-067, an anneau centré while the photos are drawn, then a message on the spot with « Réessayer »; no new artboard).
- Still open, unchanged: #16, #17, #19, #20, #21, #26, #51, #53, #63, #64, #65, #69 to #74. Their text is unchanged; their `registry.md` line numbers after line 724 moved by one (F-036's new state), and after line 3142 by seven (D-290), as given below.
- New: none.
- The owner answered question 12 (D-290, option b). No question is open.

Leads for the next layers, not findings yet:
- Unchanged: step 5 goes on. Six flows are written; 33 features and 15 pages are in none of them yet: F-002, F-005, F-011, F-012, F-014, F-017, F-018, F-021, F-025, F-027, F-031, F-033, F-040, F-044 to F-047, F-049, F-050, F-052 to F-058, F-062, F-066 to F-068, F-072, F-075, F-079; P-06, P-07, P-12, P-14, P-15, P-16, P-18, P-19, P-23 to P-26, P-28, P-30, P-32. For example: publishing a post (P-12, P-13, P-24 to P-26, P-28), searching posts (P-14 to P-16), editing the profile (P-18, P-19), collections, sharing, blocked accounts. L5-07 will check it once the data model exists.
- Unchanged, for step 6: the fields the flows leave to the state diagrams: E-09 has no field for when the bot accepts (FL-19, D-264); E-01's numbers of friends and of likes received grow with E-09 and E-06, but F-034 and F-016 do not list E-01 (FL-19, FL-20); the moment drawn for each awaited bot gesture has no field (FL-20); E-19 has no field for a pending payment (FL-21); E-14 has no field for « arrêté » (FL-18 step 3, D-114, D-278); E-12 has no state (en cours, finie) (FL-22), nor where « revue par le joueur » is kept (#70).
- New, for step 10 and the page contracts: P-37's loading and error states (D-290) are listed, not drawn, like P-24's and P-28's (D-043, D-067). L10-11 and B10-04 will accept them through D-290 once P-37 has a contract.
- Unchanged: D-275 says each bot gesture is played by the phone with the player's feature (F-016, F-030, F-034, F-041, F-048, F-051), but none of those features says it, and their `acces` lists R-02 alone. FL-20 says it (`conception-systeme.md` line 170). One fact in one place, so not a finding; a spec of each will need to say it.
- Unchanged: F-084 still gives « sur un nouveau téléphone ou après une réinstallation » as its use (`registry.md` line 1326), which D-280 now does by itself at each opening; « Restaurer l'achat » stays for asking at once. Wording only.
- Unchanged: D-263 still gives « Nouvel ami · 14:32 » (line 2984); D-267 « précise » it with the elapsed time and keeps « le reste de D-263 ». History, like D-253 and D-200 below.
- Unchanged: D-126, kept by D-243, gives numbers (2 s to the first post, 0.5 s for the next ones, 60 images per second on an iPhone 12 and a Samsung Galaxy A52); D-130 gives the accessibility rules FL-23 cites; D-233 puts the app in five languages. All will need their NFR in the new system design (L7). The price « 2,99 € » drawn in P-36's button comes from the store (D-253), not from the translation files.
- Unchanged: E-12 keeps « vue par (comptes qui l'ont vue, D-078 ; … D-282) » (`registry.md` line 1446) and E-01 is still named « Compte utilisateur » (line 1346); D-243 says a « compte » is the player or a fake account, so this is wording only.
- Unchanged: the « Regroupements effectués » notes still name retired IDs (from `registry.md` line 3778). They record past merges, and G-02 accepts them because the IDs are retired.
- Unchanged: E-09's status « bloqué par l'un des deux » and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » and its question « L'autre ami a la conversation ouverte (P-09) au moment du retrait : que voit-il ? » (line 1264) too. FL-20 now says what a removed or blocked bot does (`conception-systeme.md` lines 159, 160); a spec of F-077 and F-078 will need to say the same.
- Unchanged: P-11's « ⋯ », « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since D-220.
- Unchanged: D-191 still describes « en cas d'échec, P-11.e »; D-239 retires P-11.e. G-02 accepts it.
- Unchanged: D-253 still ends « À dessiner : P-36 et ses états, et la ligne de P-20 » (line 2924), done by D-260; D-200 still says « sur le fil, il quitte l'appli » with no word of P-36, which D-259 « précise ». History, not a contradiction.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, F-003, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | Unchanged. T-002 serves F-003 on P-01, through DF-10, DF-12 and TB-03 (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve the retired NFR-X-5, NFR-X-25, NFR-X-14; D-137 no longer applies (D-243). The backlog marks all five « Blocked ». | — | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. |
| 69 | L5-02 | Major | A | FL-22, F-036, E-08, E-12, D-148, D-234 | Unchanged. FL-22 step 4 « Fin atteinte », feature F-036, writes « E-12 (effacée : images, texte et « vue par », D-234) ; E-08 (les notifications qui mènent à elle, effacées, D-148) » (`conception-systeme.md` line 251), and the flow says « F-051 et F-036 lisent et écrivent » (line 254). F-036's `entites` are [E-12, E-09, E-01, E-04], without E-08, and its `operations` are [lecture, écriture], without « suppression » (`registry.md` lines 712, 713), while F-034 and F-016, which delete, list it. | — | In the registry Claude Doc, add E-08 to F-036's `entites` and « suppression » to its `operations`; in « Conception système », FL-22's prose « F-036 lit, écrit et supprime ». Then import and promote. |
| 70 | L5-02 | Major | A | FL-22, F-036, E-12, D-282, D-284 | Unchanged. FL-22 step 3 « Sa propre story, et qui l'a vue » writes nothing: « — (D-282) » (`conception-systeme.md` line 250). But D-284 (written after FL-22) makes the circle of « Ta story » turn grey « une fois que le joueur a revu sa story » (`registry.md` line 3110), and the design does it (`Chat.dc.html`, `myRing`). So something is written when the player rewatches, while « Le joueur qui revoit sa story ne compte pas dans « Vue par » » (D-282). | — | In « Conception système », FL-22 step 3 writes « E-12 (revue par le joueur, à la fermeture de P-10, D-284) », and D-284 joins FL-22's decision list. Where E-12 keeps it is for its state diagram (step 6, see the leads). Then import and promote. |
| 71 | L12-03, T-04 | Major | A | F-078, D-276, F-052, F-036 | Unchanged. F-078 still asks « Celle qui bloque voit-elle encore les posts « Tout le monde » du compte bloqué dans sa recherche (F-052) ? » (`registry.md` line 1279). D-276 answers it: « ses posts et ses stories n'apparaissent plus chez lui : ni dans le fil (F-009), ni dans la recherche de posts (F-052), ni dans la rangée de stories (F-036) » (line 3062), with F-052 and F-078 in its `impacte` (line 3064). F-009 says it (line 350); F-078's description says only what the blocked account no longer sees (line 1268), and F-052 says nothing (line 969). | — | In the registry Claude Doc: remove F-078's question; F-078's description adds « ; ses posts et ses stories n'apparaissent plus chez la personne (D-276) »; F-052 « … jamais ceux d'un compte bloqué (D-276) ». Then import and promote. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | Unchanged. D-253 « Remplace D-229, précise D-228 » (`registry.md` line 2924), but D-228 still says « Rien n'est à acheter dans l'appli » (line 2774), which D-253 replaces with one purchase. Q-01 still says « l'appli se vend au téléchargement (D-229) » (`docs/questions.md` line 12). | — | In the registry Claude Doc, D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » ». In `docs/questions.md`, Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». Then import and promote. |
| 72 | G-04, T-04 | Minor | A | D-288, D-278, F-083, FL-21, FL-23 | Unchanged. D-288 « Précise D-075 et D-278 » and says « Cela vaut aussi quand P-36 couvrait l'appli : après l'achat, l'appli est alors en couleur » after 4 h without playing (`registry.md` line 3136); FL-23 says it (`conception-systeme.md` line 332). But F-083's state still says « après l'achat, l'appli est aussi grise qu'avant (D-278) » (`registry.md` line 1314), and FL-21 « après l'achat, l'appli est aussi grise qu'à l'ouverture de P-36 (D-278) » (`conception-systeme.md` line 217), with no exception; F-083 is not in D-288's `impacte` (line 3138). Not L3-11: D-288 declares itself a precision of D-278 and FL-23 carries it, so the two copies are incomplete, not a second rule. The decision wins. | — | In the registry Claude Doc, F-083's state « … aussi grise qu'avant (D-278), sauf après 4 h sans jouer, où elle est en couleur (D-288) », and F-083 in D-288's `impacte`; in « Conception système », the same words in FL-21's row and D-288 in its decision list. Then import and promote. |
| 73 | T-04 | Minor | A | D-287, FL-21, E-19, F-083 | Unchanged. D-287 has FL-21, F-083 and E-19 in its `impacte` (`registry.md` line 3132): the free time (E-19) keeps counting in the phone's windows (share sheet, photo picker, unlock, the store's window P-36.a) (line 3130). FL-21 never cites D-287 (decision list `conception-systeme.md` line 177), and its step 1 and its background work say only « appli ouverte et au premier plan » (lines 191, 201); FL-23 says it for the timer (lines 303, 326). | — | In « Conception système », FL-21 adds D-287 to its decisions and to step 1: « appli ouverte et au premier plan, fenêtres du téléphone comprises (D-287) ». Then import and promote. |
| 74 | T-04 | Minor | A | FL-18, FL-19, FL-22, D-275, D-267, D-284 | Unchanged. A decision that names a flow in its `impacte` is missing from that flow's « Décisions : » list: D-275 (`impacte` includes FL-18, `registry.md` line 3058) from FL-18's list (`conception-systeme.md` line 10), though cited at line 50; D-267 (FL-19, line 3010) from FL-19's list (line 58), though cited at line 98; D-284 (FL-22, line 3112) from FL-22's list (line 236), though cited at line 269. | — | In « Conception système », add D-275 to FL-18's list, D-267 to FL-19's, D-284 to FL-22's (with #70). Then import and promote. |
| 64 | T-04 | Minor | A | D-250, F-005, P-27, D-252, F-070 | Unchanged. D-250 has F-005 in its `impacte` (`registry.md` line 2908); F-005 still says « sur toute page (D-200) » (line 330). D-252 has F-070 in its `impacte` (line 2920); F-070 does not say that what is typed is lost if the app is closed (lines 1198 to 1211). | — | In the registry Claude Doc: F-005 « sur toute page (D-200) ; sur P-27, il quitte l'appli (D-250) »; F-070 a state « appli fermée avant « Commencer » : rien n'est gardé (D-252) ». Then import and promote. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, F-024, P-13, D-119, D-224, F-042, P-25, D-157, P-11, D-221 | Unchanged. P-27 « Jamais grisée (D-052) » (`inventaire-des-ecrans.md` line 495; D-225 replaces D-052); P-13 « photos en art généré (D-086, D-119) » (line 268) and F-042's question « Art généré (D-086, D-119) » (`registry.md` line 810; D-224 replaces D-119); P-25 « envoyé lisible (D-157) » (line 478; D-243 keeps D-157 as « reste lisible »); P-11 « vrai annuaire : à confirmer » (line 216; D-221, D-258). | — | In the inventory Claude Doc: « Jamais grisée : hors des pages de F-024 (D-225) », « (D-086, D-224) », « gardé lisible (D-157) », « comptes fictifs inventés par l'appli, les mêmes pour la même saisie (D-221, D-258) ». In the registry Claude Doc, F-042 « (D-086, D-224) ». Then import and promote. |
| 16 | T-04 | Minor | A | D-089, D-158, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 284). D-243 keeps D-158: « composées par le téléphone à l'ouverture de P-14 ». | — | « tirées au hasard par le téléphone à chaque ouverture (D-089, D-158) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1691); P-03.b is out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3784). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1821) does not say it replaces D-056's text (line 1771). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, D-274, P-04 | Unchanged. The inventory's « Voir le post liké » · « Miniature carrée à droite de chaque like » (`inventaire-des-ecrans.md` line 70), while the miniature also shows on comments and identifications, as D-274 says. | — | « Voir le post concerné » · « Miniature carrée à droite de chaque like, commentaire ou identification ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1443); D-086's `impacte` (line 1923) names neither E-12 nor F-036. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged. F-037 « mis à jour en direct (D-084, D-085) » (`registry.md` line 734): D-222 replaces D-084. F-028 « sans notifier l'expéditeur (D-072) » (line 625): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222, D-265) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |

## Questions for the owner

None: no class B or C finding is open. Question 12 (does P-37 have a loading and an error state?) was answered by D-290, option b.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 30 pages and 41 page states, 61 features, 18 variants, 15 entities, 290 decisions, the retired IDs, six flows). There are no tables, nodes, data flows or contracts. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read: the whole diff of the docs since 0489831 (D-290, F-036's new state, P-37's inventory row); D-036, D-043, D-067 and D-239, which D-290 cites; the diff of `workflow_docs/` (check instruction revisions 58 to 61, method revision 97 to 99) for new checks; the rest of the docs as the last report read them, since « Conception système », `docs/questions.md` and `docs/backlog.md` are unchanged.
- Every open finding of the last report was looked up again at its quoted text, with its line number updated.
- Design: unchanged since #157. The SHA-256 of every file `.claude-ai.json` lists was recomputed: 49 files, all match.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.

## Hand-off to the code check
Commit checked: e673e1c on `origin/main`. Verdict: ready for the code check: no document has an open Blocking finding. Where the inventory and the registry disagree (#65, #16, #21), the registry is right; where FL-21 or F-083 and D-288 disagree (#72), the decision is right.

There is nothing for the code checker to verify yet: there is no code, no feature is at step 10, and the system design has six flows (FL-18 to FL-23).

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 30 pages, P-27 first (D-225), all drawn, P-37 last (D-285) |
| A test identifier for every component of such a feature | None: no page contract since D-220 |
| A contract file for every data flow between an app and the server | None: no server (D-220). The only network use is the store's purchase, its restore and the question at each opening (D-253, D-280) |
| A boundary test for every such contract file | None: no contract file |
| A job folder for every background flow that is built | None built. FL-19 (a bot accepts, D-255, D-264), FL-20 (the bots' life, D-272, D-273), FL-21 (the free time and the store's question, D-253, D-280), FL-22 (the end of a story, D-079, D-281) and FL-23 (the colour timer and its 4 h reset, D-075, D-288) will be phone jobs under `src/platform/`, each caught up on return to the foreground (D-255, D-272) |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: no model |
| A hidden test for every rule and criterion, and the guards against gamed tests | None |
| Every table and column of the data model | None: no data model since D-220; everything is stored on the phone (D-220, D-224, D-227), and E-19 apart from the game's data (D-253) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet. D-130 and D-132 (React Native with Expo, Skia) still apply in full (D-243). The translation files of D-233 will be the only place the four other languages live |
