# Top to bottom check · Fake scrolling · 2026-12-09

Documents: commit 33dadfd (`main` = `origin/main` after #167, clean): the registry at rev 1015 (#165: F-036 deletes, F-052 and F-078 say D-276), the inventory at rev 238, unchanged, « Conception système » at rev 513 (#165: FL-22 writes the rewatch, D-284 in its list); `docs/backlog.md` (T-001 to T-005; #167: T-002 names no feature) and `docs/questions.md` (Q-01 to Q-06, unchanged); no `docs/pages/` and no `docs/system-design/` (D-220); `claude_design/` drawn files unchanged since #157 (`.claude-ai.json` synced 2026-12-09T11:14:34; only the canvas runtime `dc-runtime.js` and `support.js` changed) · Mode: B (database built from the docs at 33dadfd, fingerprint 0d12508ae1cfb041, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-12-09 (method revision 99, its « Describe » tab revision 28 and « Reference » tab revision 35; check instruction revision 61, 2026-12-09)
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is at step 5, and its inputs (design, inventory, registry, six flows) exist; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01 passed, D-197; L1-02 passed, unchanged since the last report; L1-03 passed: the 49 files `.claude-ai.json` lists all match their hash; L1-04 passed by query: no feature carries the flag) | 0 | 0 | 0 |
| L2 Raw extraction | passed (L2-01: 30 screens and 41 states, as many as the registry's 30 pages and 41 page states; L2-03: the settled « à confirmer » left are #16, #65) | 0 | 0 | 0 |
| L3 Registry | passed (L3-01 to L3-04, L3-08, L3-10 by query, E-08's `utilisee_par` now lists F-036; L3-11 passed: F-036's « suppression », F-052's and F-078's new words follow D-148, D-234 and D-276 and contradict no decision; L3-12 passed: « Aucun cas en attente » (`registry.md` line 3810); L3-13 passed; L3-14 passed: nothing was drawn since the last report) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | passed (FL-18 to FL-23; step 5 is in progress. L5-01 and L5-06 passed by query; L5-02 passed: #69 and #70 are fixed by #165, FL-22's steps 3 and 4 write only what F-036's `entites` and `operations` hold; L5-03, L5-04, L5-05 passed; L5-07 not reached by query) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model, and no push to `main` touched `docs/system-design/` since (last: a0670ac, #125) | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since D-220 (D-126, D-130 and D-233 will need theirs, see the leads) | 0 | 0 | 0 |
| L8 Data model | not reached (D-220); the column `raison` the method added (describe revision 28) is not reached either | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220), L9-10 included | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached (L11-10 too) | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51, narrowed by #167; L12-02 passed; L12-03 passed: #71 is fixed, F-078's `questions_ouvertes` is empty, and Q-01 to Q-06 are unchanged; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: `CLAUDE.md` unchanged, every path it gives exists, except `docs/system-design/` and `docs/pages/`, which it says are empty since D-220; markers and the app command are not reached, no code) | 0 | 1 | 0 |
| B12 Planning and agent documents | passed (B12-01: #51, counted under L12; B12-02: Q-01 to Q-06 cite existing IDs; B12-03: `CLAUDE.md` unchanged, still matches D-220 and D-253) | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | passed (FL-22's new write at step 3 comes from D-284, drawn in `Chat.dc.html` (`myRing`); every other move and case is unchanged since the last report) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (no new decision since D-290) | 0 | 0 | 0 |
| B2 Raw extraction | passed (the inventory is unchanged) | 0 | 0 | 0 |
| B1 Design | passed (no retired screen is left in `claude_design/`) | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed by query with `--since e673e1c` (the last report): no ID added, none gone; G-04: #63, #72; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes: R-01 reaches F-070 and P-27 only, R-02 reaches P-37 through F-024, F-027 and F-036; T-04: D-276 passed, F-009, F-052, F-078 and FL-20 say it, and F-036 through D-080 and FL-22 line 276 (see the leads); D-284 passed for FL-22; #64, #65, #73, #74 (narrowed), and 7 older findings unchanged) | 0 | 0 | 11 |
| U Traces from the bottom up | not reached: no column, flow between nodes or state diagram | 0 | 0 | 0 |

Totals: 0 blocking, 1 major, 13 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L12-01, L12-03, B12-01, B12-02, G-01, G-02 and G-05 passed with no rows; G-03 passed with `--since e673e1c`. L5-07 is "not reached: step 5 is in progress". Every L4 and B4 query is "not reached" (one platform); every L6-04, L7-02, L8 to L11, B8 to B10 query is "not reached" (no data model, data flows, page contracts, feature specs or cross-cutting page since D-220). The CODE checks (CODE-01 to CODE-10) were left out: they belong to `test-code-conformity`.

Tooling notes:
- `$TMPDIR` was unset. It was set to the session's scratchpad for the query results.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens. Their change since e673e1c is the generated runtime only.
- The database reads the inventory's IDs but not its prose, and a flow's decision list only as citations, so #73 and #74 were found by reading.

Since the last report (2026-12-09, at e673e1c): 1049f46 and cc30f0e, then 3f9cda9, the syncs of `workflow_docs/` and the shared skills (method « Describe » revision 28 and « Reference » revision 35: a column no screen uses gives its `raison`; check instruction unchanged at revision 61); #165 prompt 8 on #69, #70, #71; #167 T-002 names no feature.
- Fixed: #69 (F-036's `entites` add E-08 and its `operations` « suppression », `registry.md` lines 712, 713; FL-22 « F-036 lit, écrit et supprime », `conception-systeme.md` line 254); #70 (FL-22 step 3 writes « E-12 (revue par le joueur, à la fermeture de P-10, D-284 ; il ne compte pas dans « vue par », D-282) », line 250); #71 (F-078's question removed, line 1278; F-078 « ses posts et ses stories n'apparaissent plus chez la personne (D-276) », line 1268; F-052 « jamais ceux d'un compte bloqué (D-276) », line 969).
- Narrowed: #74 (D-284 is now in FL-22's list, line 236; D-275 and D-267 are still missing); #51 (T-002 no longer serves the retired F-003, `docs/backlog.md` line 10).
- Still open, unchanged: #16, #17, #19, #20, #21, #26, #53, #63, #64, #65, #72, #73. Their text is unchanged; their `registry.md` line numbers after line 1278 moved up by one (F-078's question removed), as given below.
- New: none.
- No question is open.

Leads for the next layers, not findings yet:
- Unchanged: step 5 goes on. Six flows are written; 33 features and 15 pages are in none of them yet: F-002, F-005, F-011, F-012, F-014, F-017, F-018, F-021, F-025, F-027, F-031, F-033, F-040, F-044 to F-047, F-049, F-050, F-052 to F-058, F-062, F-066 to F-068, F-072, F-075, F-079; P-06, P-07, P-12, P-14, P-15, P-16, P-18, P-19, P-23 to P-26, P-28, P-30, P-32. For example: publishing a post (P-12, P-13, P-24 to P-26, P-28), searching posts (P-14 to P-16), editing the profile (P-18, P-19), collections, sharing, blocked accounts. L5-07 will check it once the data model exists.
- For step 6, the fields the flows leave to the state diagrams: E-09 has no field for when the bot accepts (FL-19, D-264); E-01's numbers of friends and of likes received grow with E-09 and E-06, but F-034 and F-016 do not list E-01 (FL-19, FL-20); the moment drawn for each awaited bot gesture has no field (FL-20); E-19 has no field for a pending payment (FL-21); E-14 has no field for « arrêté » (FL-18 step 3, D-114, D-278); E-12 has no state (en cours, finie), nor a field for « revue par le joueur » (FL-22, D-284), which FL-22's notes now say (`conception-systeme.md` line 285).
- New: D-276 has F-036 in its `impacte` (`registry.md` line 3063) and says a blocked account's stories leave the row; F-036 does not say it in words, but « seuls ses amis la voient (D-080) » and blocking erases the friendship (F-078), and FL-22 says it (`conception-systeme.md` line 276). One fact in one place, so not a finding; F-036's spec will need to say it.
- For step 10 and the page contracts: P-37's loading and error states (D-290) are listed, not drawn, like P-24's and P-28's (D-043, D-067). L10-11 and B10-04 will accept them through D-290 once P-37 has a contract.
- Unchanged: D-275 says each bot gesture is played by the phone with the player's feature (F-016, F-030, F-034, F-041, F-048, F-051), but none of those features says it, and their `acces` lists R-02 alone. FL-20 says it (`conception-systeme.md` line 170). One fact in one place, so not a finding; a spec of each will need to say it.
- Unchanged: F-084 still gives « sur un nouveau téléphone ou après une réinstallation » as its use (`registry.md` line 1325), which D-280 now does by itself at each opening; « Restaurer l'achat » stays for asking at once. Wording only.
- Unchanged: D-263 still gives « Nouvel ami · 14:32 » (line 2983); D-267 « précise » it with the elapsed time and keeps « le reste de D-263 ». History, like D-253 and D-200 below.
- Unchanged: D-126, kept by D-243, gives numbers (2 s to the first post, 0.5 s for the next ones, 60 images per second on an iPhone 12 and a Samsung Galaxy A52); D-130 gives the accessibility rules FL-23 cites; D-233 puts the app in five languages. All will need their NFR in the new system design (L7). The price « 2,99 € » drawn in P-36's button comes from the store (D-253), not from the translation files.
- Unchanged: E-12 keeps « vue par (comptes qui l'ont vue, D-078 ; … D-282) » (`registry.md` line 1445) and E-01 is still named « Compte utilisateur » (line 1345); D-243 says a « compte » is the player or a fake account, so this is wording only.
- Unchanged: the « Regroupements effectués » notes still name retired IDs (from `registry.md` line 3777). They record past merges, and G-02 accepts them because the IDs are retired.
- Unchanged: E-09's status « bloqué par l'un des deux » and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » and its question « L'autre ami a la conversation ouverte (P-09) au moment du retrait : que voit-il ? » too. FL-20 now says what a removed or blocked bot does (`conception-systeme.md` lines 159, 160); a spec of F-077 and F-078 will need to say the same.
- Unchanged: P-11's « ⋯ », « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since D-220.
- Unchanged: D-191 still describes « en cas d'échec, P-11.e »; D-239 retires P-11.e. G-02 accepts it.
- Unchanged: D-253 still ends « À dessiner : P-36 et ses états, et la ligne de P-20 » (line 2923), done by D-260; D-200 still says « sur le fil, il quitte l'appli » with no word of P-36, which D-259 « précise ». History, not a contradiction.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | Narrowed by #167: T-002's Feature is now « — » (`docs/backlog.md` line 10), so it no longer serves the retired F-003. But T-002 still builds P-01 through DF-10, DF-12 and TB-03 on a PostgreSQL server (line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve the retired NFR-X-5, NFR-X-25, NFR-X-14, and T-003 still names a flag `F-003`; D-137 no longer applies (D-243). The backlog marks all five « Blocked ». | — | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | Unchanged. D-253 « Remplace D-229, précise D-228 » (`registry.md` line 2923), but D-228 still says « Rien n'est à acheter dans l'appli » (line 2773), which D-253 replaces with one purchase. Q-01 still says « l'appli se vend au téléchargement (D-229) » (`docs/questions.md` line 12). | — | In the registry Claude Doc, D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » ». In `docs/questions.md`, Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». Then import and promote. |
| 72 | G-04, T-04 | Minor | A | D-288, D-278, F-083, FL-21, FL-23 | Unchanged. D-288 « Précise D-075 et D-278 » and says « Cela vaut aussi quand P-36 couvrait l'appli : après l'achat, l'appli est alors en couleur » after 4 h without playing (`registry.md` line 3135); FL-23 says it (`conception-systeme.md` line 332). But F-083's state still says « après l'achat, l'appli est aussi grise qu'avant (D-278) » (`registry.md` line 1313), and FL-21 « après l'achat, l'appli est aussi grise qu'à l'ouverture de P-36 (D-278) » (`conception-systeme.md` line 217), with no exception; F-083 is not in D-288's `impacte` (`registry.md` line 3137). Not L3-11: D-288 declares itself a precision of D-278 and FL-23 carries it, so the two copies are incomplete, not a second rule. The decision wins. | — | In the registry Claude Doc, F-083's state « … aussi grise qu'avant (D-278), sauf après 4 h sans jouer, où elle est en couleur (D-288) », and F-083 in D-288's `impacte`; in « Conception système », the same words in FL-21's row and D-288 in its decision list. Then import and promote. |
| 73 | T-04 | Minor | A | D-287, FL-21, E-19, F-083 | Unchanged. D-287 has FL-21, F-083 and E-19 in its `impacte` (`registry.md` line 3131): the free time (E-19) keeps counting in the phone's windows (share sheet, photo picker, unlock, the store's window P-36.a). FL-21 never cites D-287 (decision list `conception-systeme.md` line 177), and its step 1 and its background work say only « appli ouverte et au premier plan » (lines 191, 201); FL-23 says it for the timer (lines 303, 326). | — | In « Conception système », FL-21 adds D-287 to its decisions and to step 1: « appli ouverte et au premier plan, fenêtres du téléphone comprises (D-287) ». Then import and promote. |
| 74 | T-04 | Minor | A | FL-18, FL-19, D-275, D-267 | Narrowed: D-284 is now in FL-22's list (#165). Still, a decision that names a flow in its `impacte` is missing from that flow's « Décisions : » list: D-275 (`impacte` includes FL-18, `registry.md` line 3057) from FL-18's list (`conception-systeme.md` line 10), though cited at line 50; D-267 (FL-19, `registry.md` line 3009) from FL-19's list (line 58), though cited at line 98. | — | In « Conception système », add D-275 to FL-18's list and D-267 to FL-19's. Then import and promote. |
| 64 | T-04 | Minor | A | D-250, F-005, P-27, D-252, F-070 | Unchanged. D-250 has F-005 in its `impacte` (`registry.md` line 2907); F-005 still says « sur toute page (D-200) » (line 330). D-252 has F-070 in its `impacte` (line 2919); F-070 does not say that what is typed is lost if the app is closed (lines 1198 to 1211). | — | In the registry Claude Doc: F-005 « sur toute page (D-200) ; sur P-27, il quitte l'appli (D-250) »; F-070 a state « appli fermée avant « Commencer » : rien n'est gardé (D-252) ». Then import and promote. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, F-024, P-13, D-119, D-224, F-042, P-25, D-157, P-11, D-221 | Unchanged. P-27 « Jamais grisée (D-052) » (`inventaire-des-ecrans.md` line 495; D-225 replaces D-052); P-13 « photos en art généré (D-086, D-119) » (line 268) and F-042's question « Art généré (D-086, D-119) » (`registry.md` line 810; D-224 replaces D-119); P-25 « envoyé lisible (D-157) » (line 478; D-243 keeps D-157 as « reste lisible »); P-11 « vrai annuaire : à confirmer » (line 216; D-221, D-258). | — | In the inventory Claude Doc: « Jamais grisée : hors des pages de F-024 (D-225) », « (D-086, D-224) », « gardé lisible (D-157) », « comptes fictifs inventés par l'appli, les mêmes pour la même saisie (D-221, D-258) ». In the registry Claude Doc, F-042 « (D-086, D-224) ». Then import and promote. |
| 16 | T-04 | Minor | A | D-089, D-158, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 284). D-243 keeps D-158: « composées par le téléphone à l'ouverture de P-14 ». | — | « tirées au hasard par le téléphone à chaque ouverture (D-089, D-158) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1690); P-03.b is out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3783). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1820) does not say it replaces D-056's text (line 1770). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, D-274, P-04 | Unchanged. The inventory's « Voir le post liké » · « Miniature carrée à droite de chaque like » (`inventaire-des-ecrans.md` line 70), while the miniature also shows on comments and identifications, as D-274 says. | — | « Voir le post concerné » · « Miniature carrée à droite de chaque like, commentaire ou identification ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1442); D-086's `impacte` (line 1922) names neither E-12 nor F-036. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged. F-037 « mis à jour en direct (D-084, D-085) » (`registry.md` line 734): D-222 replaces D-084. F-028 « sans notifier l'expéditeur (D-072) » (line 625): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222, D-265) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |

## Questions for the owner

None: no class B or C finding is open.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 30 pages and 41 page states, 61 features, 18 variants, 15 entities, 290 decisions, the retired IDs, six flows). There are no tables, nodes, data flows or contracts. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read: the whole diff of the docs, the backlog and the design since e673e1c (#165, #167, the runtime files); D-276 and F-036 in full for T-04; the diff of `workflow_docs/` (method « Describe » revision 25 to 28, « Reference » revision 34 to 35; the check instruction is unchanged) for new checks; the rest of the docs as the last report read them, since the inventory and `docs/questions.md` are unchanged.
- Every open finding of the last report was looked up again at its quoted text, with its line number updated.
- Design: drawn files unchanged since #157. The SHA-256 of every file `.claude-ai.json` lists was recomputed: 49 files, all match.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.

## Hand-off to the code check
Commit checked: 33dadfd on `origin/main`. Verdict: ready for the code check: no document has an open Blocking finding. Where the inventory and the registry disagree (#65, #16, #21), the registry is right; where FL-21 or F-083 and D-288 disagree (#72), the decision is right.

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
