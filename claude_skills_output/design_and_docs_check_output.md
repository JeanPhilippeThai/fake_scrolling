# Top to bottom check · Fake scrolling · 2026-12-07

Documents: commit 8b04e7a (`origin/main` after #147, worktree `rebuild-next-docs-prompts-2`, clean): the registry at rev 935 (D-259 to D-262), the inventory at rev 223 (P-36 and P-20's new line), « Conception système » at rev 487 (FL-18 Premier lancement), `docs/backlog.md` (T-001 to T-005), `docs/questions.md` (Q-01 to Q-06); no `docs/pages/` and no `docs/system-design/` (D-220); `claude_design/` as published by #145 (`.claude-ai.json` synced 2026-12-07T19:52:52) · Mode: B (database built from the docs at 8b04e7a, fingerprint bdc1d615b09e1a4d, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-12-07 (method revision 97; check instruction revision 58, 2026-11-26)
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is at step 5, and its inputs (design, inventory, registry, the first flow) exist; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01 passed, D-197; L1-02 passed: P-36 has its four states drawn (`Etat-P36-*.dc.html`), and needs no loading state, its text is fixed; L1-03 passed: the 49 files `.claude-ai.json` lists all match their hash; L1-04 passed by query: F-083 and F-084 no longer carry the flag (D-260), #57 fixed) | 0 | 0 | 0 |
| L2 Raw extraction | passed (L2-01: 29 screens and 41 states, each with one ID and one artboard, as many as the registry's 29 pages and 41 page states; L2-03: the « à confirmer » items were settled by decisions or are open questions (F-045 « Liste des albums », F-046 « Écran de prise de vue »), but some settled ones still read « à confirmer », #16, #65) | 0 | 0 | 0 |
| L3 Registry | passed (L3-01 to L3-04, L3-08, L3-10 by query; L3-11 passed: D-259 to D-262 contradict no other decision nor document; D-228 against D-253 is #63; L3-12 passed: « Aucun cas en attente » (`registry.md` line 3630); L3-13 passed, the « Accès supposé » questions of F-022, F-028 and F-048 are open; L3-14 passed: every element of `Debloquer.dc.html`, its four states and P-20's new line is in the inventory (lines 421, 568 to 587) and in F-083 or F-084, with the same texts (D-260)) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | passed so far (FL-18 only; step 5 is in progress. L5-01 and L5-06 passed by query; L5-02 passed: step 4 now names F-009, F-010 and F-020 with the entities each reads (`conception-systeme.md` line 26), #61 fixed; L5-03 passed: the two new rows lead to P-27 and to P-36 (lines 43, 44, D-261), #62 fixed; L5-04 passed; L5-05 in progress: five background jobs still have no flow, see the leads; L5-07 not reached by query) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model, and no push to `main` touched `docs/system-design/` since (last: a0670ac, #125) | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since D-220 (D-233 and D-126 will need theirs, see the leads) | 0 | 0 | 0 |
| L8 Data model | not reached (D-220) | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220) | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 passed: Q-01, Q-02, Q-05, Q-06 open in `docs/questions.md`, Q-03 links to D-253 and Q-04 to D-239, the rest in `questions_ouvertes`; the questions D-259 and D-262 settled are removed from F-083 and F-010; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: every path `CLAUDE.md` gives exists, except `docs/system-design/` and `docs/pages/`, which it says are empty since D-220 and git does not keep; markers and the app command are not reached, no code) | 0 | 1 | 0 |
| B12 Planning and agent documents | passed (B12-01: #51, counted under L12; B12-02: Q-01 to Q-06 cite existing IDs; B12-03: `CLAUDE.md` says « no server » and « everything stays on the phone », which D-253 keeps: the store's purchase is its only use of the network) | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | passed (B5-01: « Commencer » of `Inscription.dc.html` links to `Main.dc.html`, and P-03.a, P-03.b are drawn; the Android back on P-27 is D-250; B5-02: every error case of FL-18 has a decision, the two new ones D-261; B5-03: FL-18 has no background job) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-01: F-083 and F-084 come from D-253 and are now drawn (D-260); B3-02: E-19 comes from D-253; B3-03: D-259 answers F-083's three questions and the lead on P-36's Android back, D-261 answers question 10 of the last report, D-262 F-010's question) | 0 | 0 | 0 |
| B2 Raw extraction | passed (every element of the inventory's P-36 section and P-20's new line is drawn in `Debloquer.dc.html`, `Etat-P36-*.dc.html` and `Profile.dc.html`) | 0 | 0 | 0 |
| B1 Design | passed (no retired screen is left in `claude_design/`) | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed by query with `--since b41c74c` (the last report): D-259 to D-262 added, no ID gone; G-04: #63; G-05: the queries above) | 0 | 0 | 1 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes: R-01 reaches F-070 and P-27 only, and D-261 keeps P-36 off P-27; T-04: #64, #65, #66, #67, and 7 older findings unchanged) | 0 | 0 | 11 |
| U Traces from the bottom up | not reached: no column, flow between nodes or state diagram | 0 | 0 | 0 |

Totals: 0 blocking, 1 major, 12 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, G-01 and G-02 passed with no rows; G-03 passed with `--since b41c74c`. L5-07 is "not reached: step 5 is in progress". Every L4 and B4 query is "not reached" (one platform); every L8 to L10, B8 to B10 query is "not reached" (no data model, data flows or page contracts since D-220). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- The database reads the inventory's IDs but not its prose, so a line of the inventory that contradicts a decision can only be found by reading.

Since the last report (2026-12-07, at b41c74c): #144 (3db8a54) the next docs prompts list, #145 (6e5b32a) P-36 and P-20's line drawn, D-259 and D-260, ce2285d the sync of `workflow_docs/` and the shared skills, #147 (8b04e7a) D-261 and D-262, FL-18's new rows.
- Fixed: #57 (P-36, its four states and P-20's line are drawn; F-083 and F-084 no longer carry `design_a_mettre_a_jour`, D-260), #61 (FL-18 step 4 names F-009, F-010 and F-020, `conception-systeme.md` line 26), #62 (D-261; FL-18 cites D-253, D-259, D-261 and has the two cases, lines 43, 44), #25 (D-262: F-010 has no open question left, `registry.md` line 381, and the inventory reads « art généré à partir de la photo, jamais le vrai média (D-086, D-224, D-262) », line 24).
- Still open, unchanged: #16, #17, #19, #20, #21, #26, #51, #53, #63, #64, #65, #66, at the line numbers given below.
- New: #67.
- The owner answered question 10 (D-261, option a). Question 11 is still open.

Leads for the next layers, not findings yet:
- Updated: five background jobs still have no flow (L5-05, step 5 in progress). FL-18 now hands the case « temps gratuit déjà passé » to a flow « Fin du temps gratuit » (`conception-systeme.md` line 44) that is not written yet. A bot accepts an invitation after a delay (D-221), which runs even with the app closed and whose notification and conversation are dated at the acceptance (D-255); a cancelled request is never accepted, and a new « Ajouter » draws a new delay (D-256). The bots' life (D-222, D-223, D-247), including who invents the fake accounts and their posts on the first launch (D-248), and the same accounts for the same letters (D-258). The end of a story after 24 h, which also removes its notifications (D-079, D-234, D-148 in D-243). The end of the 30 free minutes, counted from P-03 and never on P-27, which opens P-36 over the current page, and on Android a back that quits the app and P-36 again at the next opening (D-253, D-259, D-261, E-19, F-083). The colour timer's cycles, counted only while the app is open (F-024, E-14, D-075, D-255).
- Settled since the last report: P-36's Android back (D-259: it quits the app when P-36 covers it, it acts as the cross when opened from P-20) and the owner of P-36's cross (F-083's state « ouverte depuis P-20 : P-36 a une croix en haut à droite qui la ferme et ramène au Profil », `registry.md` line 1307).
- Unchanged: FL-18 step 3 writes E-14 « arrêté, aucun cycle écoulé (D-114, D-243) », but E-14 has no field for « arrêté » (`registry.md` line 1454). For the state diagram of E-14 (step 6).
- Unchanged: D-126, kept by D-243, gives numbers (2 s to the first post, 0.5 s for the next ones, 60 images per second on an iPhone 12 and a Samsung Galaxy A52); D-233 puts the app in five languages. Both will need their NFR in the new system design (L7). The price « 2,99 € » is drawn in P-36's button; D-253 gives « le palier équivalent dans les autres pays », so that label comes from the store, not from the translation files.
- Unchanged: E-12 keeps « vue par (comptes qui l'ont vue, D-078) » (`registry.md` line 1438) and E-01 is still named « Compte utilisateur » (line 1338); D-243 says a « compte » is the player or a fake account, so this is wording only.
- Unchanged: the « Regroupements effectués » notes still name retired IDs (from `registry.md` line 3597). They record past merges, and G-02 accepts them because the IDs are retired.
- Unchanged: E-09's status « bloqué par l'un des deux » (line 1413) and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » too. A spec of F-077 and F-078 will need to say what a bot does.
- Unchanged: P-11's « ⋯ », « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since D-220.
- Unchanged: D-191 still describes « en cas d'échec, P-11.e » (`registry.md` line 2541); D-239 retires P-11.e (`ids_retires`, line 3033). G-02 accepts it; worth saying in D-256 or D-239 when the registry is next edited.
- New: D-253 still ends « À dessiner : P-36 et ses états, et la ligne de P-20 » (line 2915), now done by D-260; D-200 still says « sur le fil, il quitte l'appli » with no word of P-36, which D-259 « précise ». Both are kept by the later decision that names them, so this is history, not a contradiction.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, F-003, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | Unchanged. T-002 serves F-003 on P-01, through DF-10, DF-12 and TB-03 (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve the retired NFR-X-5, NFR-X-25, NFR-X-14; D-137 no longer applies (D-243). The backlog marks all five « Blocked ». | — | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | Unchanged. D-253 « Remplace D-229, précise D-228 » (`registry.md` line 2915), but D-228 still says « Rien n'est à acheter dans l'appli » (line 2765), which D-253 replaces with one purchase: it is a replacement of that part, not a precision. Q-01 still says « l'appli se vend au téléchargement (D-229) » (`docs/questions.md` line 12), while Q-02 and Q-03 were updated for D-253. | — | In the registry Claude Doc, D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » ». In `docs/questions.md`, Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». Then import and promote. |
| 64 | T-04 | Minor | A | D-247, F-038, F-041, F-019.a, D-250, F-005, P-27, D-252, F-070 | Unchanged. D-247 « Un bot réagit ou non, sans qu'on puisse le prévoir : à un post envoyé (F-019.a), à un message » (line 2879), with F-038 and F-041 in its `impacte` (line 2881); F-038 still says « Le bot répond en charabia après un délai » (line 747), and neither cites D-247. D-250 has F-005 in its `impacte` (line 2899); F-005 still says « sur toute page (D-200) » (line 326). D-252 has F-070 in its `impacte` (line 2911); F-070 does not say that what is typed is lost if the app is closed (line 1196). | — | In the registry Claude Doc: F-038 « Le bot répond ou non, en charabia, après un délai (D-222, D-247) »; F-005 « sur toute page (D-200) ; sur P-27, il quitte l'appli (D-250) »; F-070 a state « appli fermée avant « Commencer » : rien n'est gardé (D-252) ». Then import and promote. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, F-024, P-13, D-119, D-224, F-042, P-25, D-157, P-09, D-222, P-11, D-221 | Unchanged. Citations of decisions that are replaced, and « à confirmer » that a decision settled: P-27 « Jamais grisée (D-052) » (`inventaire-des-ecrans.md` line 493; D-225 replaces D-052, and FL-18 says P-27 is not in F-024's pages); P-13 « photos en art généré (D-086, D-119) » (line 266) and F-042's question « Art généré (D-086, D-119) » (`registry.md` line 805; D-224 replaces D-119); P-25 « envoyé lisible (D-157) » (line 476; D-243 keeps D-157 as « reste lisible »); P-09 « vraies réponses : à confirmer » (line 174; D-222); P-11 « vrai annuaire : à confirmer » (line 214; D-221, D-258). | — | In the inventory Claude Doc: « Jamais grisée : hors des pages de F-024 (D-225) », « (D-086, D-224) », « gardé lisible (D-157) », « le bot répond (D-222) », « comptes fictifs inventés par l'appli, les mêmes pour la même saisie (D-221, D-258) ». In the registry Claude Doc, F-042 « (D-086, D-224) ». Then import and promote. |
| 66 | T-04 | Minor | B | D-257, D-071, D-255, F-037, E-10, P-08 | Unchanged. D-257 puts a new friend's empty conversation « en haut de la liste des discussions (P-08, F-037), en caractères normaux, sans point bleu » (`registry.md` line 2939), and F-037 has the state « nouvel ami : conversation vide en haut de la liste, sans gras ni point bleu (D-071, D-257) » (line 738). But a row of P-08 shows « Pseudo, dernier message (« Toi : », « Photo ») · heure » (`inventaire-des-ecrans.md` line 138; `Chat.dc.html` `{{c.preview}} · {{c.time}}`), and every drawn row has a last message. Nothing says what the row shows in place of the last message; the time is the acceptance's (D-255). D-071 said « Le design ne change pas »; D-257 does not say it, and F-037 is not flagged. | — | See question 11. Then write the text in D-257 and F-037's state, and, if the owner wants it drawn, set `design_a_mettre_a_jour: true` on F-037. |
| 67 | T-04 | Minor | A | D-261, F-083, E-19, F-070, P-27, P-36 | New. D-261 has F-083, E-19 and F-070 in its `impacte` (`registry.md` line 2965): « P-27 n'est jamais couverte par P-36, et le temps passé sur P-27 ne compte pas dans les 30 min gratuites (E-19) » (line 2963). FL-18 says it (`conception-systeme.md` lines 28, 43, 44), but none of the three registry items does: F-083 « Après 30 min de jeu gratuit, P-36 couvre l'appli » (line 1296); E-19 « temps de jeu gratuit passé, appli ouverte et au premier plan (D-075) » (line 1477); F-070 « puis ouverture de l'Accueil (D-225) » (line 1196), with no word that P-36 can cover P-03 at once. | — | In the registry Claude Doc: F-083's description « Après 30 min de jeu gratuit, jamais comptées sur P-27 (D-261), P-36 couvre l'appli » or a state « P-27 n'est jamais couverte ; temps gratuit déjà passé : P-36 couvre P-03 dès « Commencer » (D-261) »; E-19's field « … au premier plan (D-075), hors P-27 (D-261) ». Then import and promote. |
| 16 | T-04 | Minor | A | D-089, D-158, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 282). D-243 keeps D-158: « composées par le téléphone à l'ouverture de P-14 ». | — | « tirées au hasard par le téléphone à chaque ouverture (D-089, D-158) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1682); P-03.b is out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3603). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1810) does not say it replaces D-056's text (line 1760). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 70), « Ouvrir le post liké depuis sa miniature » (`registry.md` line 554), while the miniature also shows on comments and identifications. | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1435); D-086's `impacte` (line 1914) names neither E-12 nor F-036. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged. F-037 « mis à jour en direct (D-084, D-085) » (`registry.md` line 729): D-222 replaces D-084. F-028 « sans notifier l'expéditeur (D-072) » (line 622): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |

## Questions for the owner

11. **What a new friend's empty conversation shows in Messages (finding 66, class B).** Unchanged. D-257 places the row and its weight, but not its text, and no drawn row is empty.
   - a. The second line reads « Nouvel ami » (or another fixed text) · the time of acceptance, in grey. Recommended: the row says why it is there, without a message nobody sent; a short text in the translation files (D-233), with D-257 saying the design does not change.
   - b. The second line shows only the time of acceptance, with nothing before it.
   - c. Draw the row in `Chat.dc.html` first (F-037 flagged `design_a_mettre_a_jour`), then decide its text from the drawing.

Question 10 (the end of the free time on P-27) was answered by D-261, option a.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 29 pages and 41 page states, 61 features, 18 variants, 15 entities, 262 decisions, the retired IDs, one flow). There are no tables, nodes, data flows or contracts. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read: the whole diff of the docs since b41c74c (FL-18's decisions, entries, step 4, prose and two new rows; the inventory's header, P-03 row, P-20 line and P-36 section; F-010, F-083, F-084 and D-259 to D-262 in the registry); the IDs in the new decisions' `impacte` (F-005, F-024, F-027, F-063, F-070, F-083, F-084, E-19, P-20, P-27, P-36, D-200, D-253); `docs/questions.md`; `docs/backlog.md`; `CLAUDE.md`.
- Design: `Debloquer.dc.html` (its two entries, the cross to `Profile.dc.html` with « Fermer » as accessible name, the cover line, the offer, the buy, restore, busy, failed, pending and none cases), the four `Etat-P36-*.dc.html` (their texts compared with F-083, F-084 and the inventory), `Profile.dc.html`'s new line « Débloquer le jeu complet » to `Debloquer.dc.html#options`, and `canvas.json` (P-36 and its states placed). The SHA-256 of every file `.claude-ai.json` lists was recomputed: 49 files, all match.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.
- Every open finding of the last report was looked up again at its quoted text, with its line number updated.

## Hand-off to the code check
Commit checked: 8b04e7a on `origin/main`. Verdict: ready for the code check: no document has an open Blocking finding. Where the inventory and the registry disagree (#65, #16, #21), the registry is right.

There is nothing for the code checker to verify yet: there is no code, no feature is at step 10, and the system design has one flow (FL-18).

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 29 pages, P-27 first (D-225), all drawn, P-36 last (D-260) |
| A test identifier for every component of such a feature | None: no page contract since D-220 |
| A contract file for every data flow between an app and the server | None: no server (D-220). The only network use is the store's purchase and its restore (D-253) |
| A job folder for every background flow that is built | None: FL-18 has no job. The bots' delays and life (D-221 to D-223, D-247, D-248, D-255, D-256), the end of a story (D-079, D-234), the end of the free time (D-253, D-259, D-261) and the colour timer (D-075) will be phone jobs under `src/platform/` once their flows exist |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: no model |
| A hidden test for every rule and criterion, and the guards against gamed tests | None |
| Every table and column of the data model | None: no data model since D-220; everything is stored on the phone (D-220, D-224, D-227), and E-19 apart from the game's data (D-253) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet. D-130 and D-132 (React Native with Expo, Skia) still apply in full (D-243). The translation files of D-233 will be the only place the four other languages live |
