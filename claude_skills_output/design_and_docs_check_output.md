# Top to bottom check · Fake scrolling · 2026-12-07

Documents: commit d3a13e4 (`origin/main` after #138, worktree `next-docs-prompts-after-d253`, clean): the registry at rev 918 (D-253, F-083, F-084, P-36, E-19), the inventory at rev 213, « Conception système » at rev 481 (FL-18 Premier lancement), `docs/backlog.md` (T-001 to T-005), `docs/questions.md` (Q-01 to Q-06); no `docs/pages/` and no `docs/system-design/` (D-220); `claude_design/` as published by #135 (`.claude-ai.json` synced 2026-12-07T15:08:40) · Mode: B (database built from the docs at d3a13e4, fingerprint 76c12a62d223dbd8, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Not ready: 3 blocking findings (#58, #59, #60)

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is at step 5, and its inputs (design, inventory, registry, the first flow) exist; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | findings (L1-01 passed, D-197; L1-02 passed: the states of P-36 are named in the registry and wait for the drawing of #57; L1-03 passed: the 44 files `.claude-ai.json` lists all match their hash; L1-04: 2 rows, #57) | 0 | 1 | 0 |
| L2 Raw extraction | passed (L2-01: 28 screens and 37 states, each with one ID; P-36 and its four states have no screen yet, caused by #57; L2-03: the « à confirmer » items were settled by decisions, but some still read « à confirmer », #16, #25, #65) | 0 | 0 | 0 |
| L3 Registry | findings (L3-01 to L3-04, L3-08, L3-10 by query; L3-11: the inventory contradicts three decisions, #58, #59, #60; no two decisions contradict each other, D-228 against D-253 is #63; L3-12 passed: « Aucun cas en attente », and the questions 3 and 9 of the last report are settled by D-240 and D-243; L3-13 passed, the « Accès supposé » questions of F-022, F-028 and F-048 are open; L3-14 passed: prompt 9 ran on the redrawn design, D-241 and D-244) | 3 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | findings (FL-18 only; step 5 is in progress. L5-01 and L5-06 passed by query; L5-02: #61; L5-03: #62; L5-04 passed: the missing writer of the fake accounts and posts (FL-18 « Manques du registre ») is settled by D-221, D-223, D-224 and D-248 as a job of the phone, whose flow comes next; L5-05 in progress: five background jobs still have no flow, see the leads; L5-07 not reached by query) | 0 | 2 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model, and no push to `main` touched `docs/system-design/` since | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since D-220 (D-233 and D-126 will need theirs, see the leads) | 0 | 0 | 0 |
| L8 Data model | not reached (D-220) | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220) | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 passed: Q-01, Q-02, Q-05, Q-06 open in `docs/questions.md`, Q-03 links to D-253 and Q-04 to D-239, the rest in `questions_ouvertes`; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: every path `CLAUDE.md` gives exists, except `docs/system-design/` and `docs/pages/`, which it says are empty since D-220 and git does not keep; markers and the app command are not reached, no code) | 0 | 1 | 0 |
| B12 Planning and agent documents | passed (B12-01: #51, counted under L12; B12-02: Q-01 to Q-06 cite existing IDs; B12-03: `CLAUDE.md` says « no server » and « everything stays on the phone », which D-253 keeps: the store's purchase is its only use of the network) | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | passed (B5-01: « Commencer » of `Inscription.dc.html` links to `Main.dc.html`, and P-03.a, P-03.b are drawn; the Android back on P-27 is D-250; B5-02: every error case of FL-18 has a decision; B5-03: FL-18 has no background job) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-01: F-083 and F-084 come from D-253, an owner's decision that the design must still draw, #57; B3-02: E-19 comes from D-253; B3-03: D-235 to D-253 answer Q-03, Q-04, the questions of F-002, F-019, F-070 and the last report's questions 3 and 9) | 0 | 0 | 0 |
| B2 Raw extraction | passed (the inventory's « lien copié » and the P-16 failure states are not drawn: counted under #59 and #60) | 0 | 0 | 0 |
| B1 Design | passed (#7 and #55 settled: D-240, D-241; no retired screen is left in `claude_design/`) | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed by query with `--since 716727e` (the last report), `--since a1f1e4d` and `--since 5e2dcef` (before FL-18 and before D-253); G-04: #63; G-05: the queries above) | 0 | 0 | 1 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes: R-01 reaches F-070 and P-27 only, but see #62; T-04: #64, #65, and 8 older findings unchanged) | 0 | 0 | 10 |
| U Traces from the bottom up | not reached: no column, flow between nodes or state diagram | 0 | 0 | 0 |

Totals: 3 blocking, 4 major, 11 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, G-01 and G-02 passed with no rows; L1-04 returned 2 rows, F-083 (`registry.md` line 1296) and F-084 (line 1320) (#57); G-03 passed with `--since 716727e`, `--since a1f1e4d` and `--since 5e2dcef`. L5-07 is "not reached: step 5 is in progress". Every L4 and B4 query is "not reached" (one platform); every L8 to L10, B8 to B10 query is "not reached" (no data model, data flows or page contracts since D-220). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- The database reads the inventory's IDs but not its prose, so a line of the inventory that contradicts a decision (#58 to #60) can only be found by reading.

Since the last report (2026-12-07, at 716727e): #129 (3f8950d) D-233, #130 (337cc9a) D-234, #132 (801e20d) the redraw and D-235 to D-241, #133 (3c3fb1f) D-242 and D-243, #134 (97f86f5) Q-02 and Q-06, #135 (a1f1e4d) D-244 to D-247, #137 (5e2dcef) FL-18 and D-248 to D-252, #138 (d3a13e4) D-253.
- Settled by D-241: #44 (F-022, F-038, F-055, F-063 and F-070 redrawn, flags cleared), #45 (P-03 without the Premium post, E-03 without « premium »), #55 (the retired screens are gone: 43 artboards).
- Settled by D-240: #7 (question 3: the story player, the search state, `leaves` and `usageHint` are removed).
- Settled by D-243: #49 (question 9: every decision of D-001 to D-219 is sorted), #54 (F-009's question on D-054 closed).
- Settled by D-220 and `ids_retires`: #50 (NFR-X-1 to NFR-X-29 and the nine SM-E are retired with D-220).
- Settled by D-238 and D-241: #52 (E-08 has the type « invitation acceptée »).
- Settled by D-239 and D-243: #18 (F-028 no longer has a « réponse en cours » state; D-042 no longer applies).
- Settled by D-246: #24 (F-019's question on who is in « Envoyer à » is closed).
- Still open, unchanged: #16, #17, #19, #20, #21, #25, #26, #51, #53, at the line numbers given below.
- New: #57 to #65. #58 and #60 were in the inventory before the last report (line 315 then); the last report searched the features and entities for « serveur », not the inventory.

Leads for the next layers, not findings yet:
- New: five background jobs still have no flow (L5-05, step 5 in progress). A bot accepts an invitation after a delay (D-221; F-034.a's cancel, D-191, must stop it). The bots' life (D-222, D-223, D-247), including who invents the fake accounts and their posts on the first launch (FL-18 « Manques du registre », D-248). The end of a story after 24 h, which also removes its notifications (D-079, D-234, D-148 in D-243). The end of the 30 free minutes, which opens P-36 over the current page (D-253, E-19, F-083). The colour timer's cycles (F-024, E-14, D-075).
- New: when P-36 covers the app at the end of the free time, it has no back arrow and no cross (F-083); D-200 gives Android's back gesture to every page, and nothing says what it does on P-36. For the flow of the free time, or for prompt 9 once P-36 is drawn.
- New: F-083 « ouverte depuis P-20 : P-36 a une croix qui la ferme »: F-027 « Fermer un panneau » does not list P-36, and no other feature owns that cross. For prompt 9 once P-36 is drawn (#57).
- New: FL-18 step 3 writes E-14 « arrêté, aucun cycle écoulé (D-114, D-243) », but E-14 has no field for « arrêté ». For the state diagram of E-14 (step 6).
- New: D-126, kept by D-243, gives numbers (2 s to the first post, 0.5 s for the next ones, 60 images per second on an iPhone 12 and a Samsung Galaxy A52); D-233 puts the app in five languages. Both will need their NFR in the new system design (L7).
- Unchanged: E-12 keeps « vue par (comptes qui l'ont vue, D-078) » (`registry.md` line 1443) and E-01 is still named « Compte utilisateur » (line 1343); D-243 says a « compte » is the player or a fake account, so this is wording only.
- Unchanged: the « Regroupements effectués » notes still name retired IDs (from `registry.md` line 3550: F-002 « sur P-01, P-22, P-23, P-29 », F-015's row, F-019 « copie du lien », F-024 « sauf la connexion (P-01, P-02) », « Même page : F-003, F-007 … F-008 … F-065 »). They record past merges, and G-02 accepts them because the IDs are retired.
- Unchanged: E-09's status « bloqué par l'un des deux » and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » too. A spec of F-077 and F-078 will need to say what a bot does.
- Unchanged: P-11's « ⋯ », « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since D-220.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 58 | L3-11 | Blocking | A | P-12, F-044, D-120, D-121, D-224, D-232, D-243 | New. The inventory, P-12 « Choisir une photo ou une vidéo » (`inventaire-des-ecrans.md` line 241): « la graine de la photo part au serveur dès le choix (D-120) » and « second tap retire, et le serveur efface sa graine (D-121) ». Against it: D-224 « Rien ne quitte le téléphone, ni graine ni photo » (`registry.md` line 2746), D-232 « Remplace … la part serveur de D-100 et D-120 … L'art d'une photo choisie ou prise (F-044, F-046) se prépare en arrière-plan sur le téléphone » (line 2794), and D-243, where D-121 « ne s'applique plus » (line 2860). F-044 already says it (line 829). | — | In the inventory Claude Doc, P-12 row: « l'art de la photo se prépare en arrière-plan sur le téléphone dès le choix (D-224, D-232) » and « second tap retire » without the server. Then import and promote. |
| 59 | L3-11 | Blocking | A | P-16, P-03.e, P-03.f, F-016, F-018, D-046, D-239 | New. The inventory, P-16 « Liker ou retirer son like »: « échec : comme P-03.e, non dessiné ici (D-046) » (`inventaire-des-ecrans.md` line 333), and « Enregistrer un post »: « échec : comme P-03.f, non dessiné ici (D-046) » (line 335). D-239 « un like, un enregistrement … se font tout de suite sur le téléphone, sans anneau d'envoi ni message d'échec. Retire P-03.e, P-03.f … » (`registry.md` line 2836); F-016 and F-018 have no failure state (lines 453, 483). | — | In the inventory Claude Doc, remove « ; échec : comme P-03.e, non dessiné ici (D-046) » and « ; échec : comme P-03.f, non dessiné ici (D-046) » from P-16. Then import and promote. |
| 60 | L3-11 | Blocking | A | P-03, P-16, F-019, F-019.b, D-242, D-244 | New. The inventory's confirmations still list « lien copié »: P-03 « Texte de l'action (enregistré, lien copié, partagé, envoyé à un ami) » (`inventaire-des-ecrans.md` line 41) and P-16 « (enregistré, retiré, lien copié, partagé, envoyé à un ami) » (line 341). D-242 « Retire F-019.b « Copier le lien » et son message « Lien copié. » » (`registry.md` line 2854); D-244 says the design no longer shows it (line 2866), and `Main.dc.html` and `Search.dc.html` hold no « copi ». | — | In the inventory Claude Doc, remove « lien copié, » from both rows. Then import and promote. |
| 57 | L1-04 | Major | A | F-083, F-084, P-36, P-36.a, P-36.b, P-36.c, P-36.d, P-20, D-253 | New. The L1-04 query returns F-083 (`registry.md` line 1318) and F-084 (line 1335), both `design_a_mettre_a_jour: true`. D-253: « À dessiner : P-36 et ses états, et la ligne de P-20 » (line 2920). No file of `claude_design/` holds « Débloquer le jeu », « Restaurer » or P-36, and the Options panel of `Profile.dc.html` still has two lines (« Gérer mon compte », « Interface de l’appli »). F-083's open questions ask for the texts of P-36 and whether it greys (line 1315). | — | Step 4 of the design cycle: draw P-36 and its four states, and P-20's line, in `claude_design/`; run prompt 9 to clear the flags; then `publish-claude-design`. |
| 61 | L5-02 | Major | A | FL-18, F-009, F-010, F-020, E-01, E-03, E-04 | New. FL-18 step 4 « Arrivée sur le fil · P-03.a → P-03 · F-009 · E-03, E-04 et E-01 des comptes fictifs (D-248) » (`conception-systeme.md` line 26), but F-009 has `entites: [E-03]` only (`registry.md` line 355). The image and the author are read by F-010 (`entites: [E-03, E-04]`, line 376) and F-020 (`[E-03, E-01, E-04]`, line 519), both on P-03. | — | In « Conception système », step 4 names F-009, F-010 and F-020 (the precedence puts the registry first). Or, if F-009 is meant to read them, add E-04 and E-01 to F-009's `entites` in the registry. Then import and promote. |
| 62 | L5-03, T-04 | Major | B | FL-18, D-253, E-19, F-083, F-063, R-01, P-27, P-36 | New. D-253 came after FL-18 and is not in it: « « Effacer mes données » (F-063) ne rend pas de temps gratuit », « Sur iPhone, le temps passé survit à une réinstallation » (`registry.md` line 2920). FL-18 reads and writes no E-19, and its entries say « Effacer mes données … → P-27, pour une nouvelle partie » and « Avec un profil sur le téléphone … l'appli s'ouvre sur P-03 » (`conception-systeme.md` lines 12, 13), with no case for free time already spent. F-083 « P-36 couvre l'appli » has `acces: [R-02]` (line 1301), so nothing says whether P-36 covers P-27 (R-01), or whether the time spent on P-27 counts. | — | See question 10. Then add the case to FL-18's « Points de décision et erreurs » and D-253 to its decisions. |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, F-003, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | Unchanged. T-002 serves F-003 on P-01, through DF-10, DF-12 and TB-03 (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve the retired NFR-X-5, NFR-X-25, NFR-X-14; D-137 no longer applies (D-243). The backlog marks all five « Blocked ». | — | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | New. D-253 « Remplace D-229, précise D-228 » (`registry.md` line 2920), but D-228 still says « Rien n'est à acheter dans l'appli » (line 2770), which D-253 replaces with one purchase: it is a replacement of that part, not a precision. Q-01 still says « l'appli se vend au téléchargement (D-229) » (`docs/questions.md` line 12), while Q-02 and Q-03 were updated for D-253. | — | In the registry Claude Doc, D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » ». In `docs/questions.md`, Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». Then import and promote. |
| 64 | T-04 | Minor | A | D-247, F-038, F-041, F-019.a, D-250, F-005, P-27, D-252, F-070 | New. D-247 « Un bot réagit ou non, sans qu'on puisse le prévoir : à un post envoyé (F-019.a), à un message » (line 2884), with F-038 and F-041 in its `impacte`; F-038 still says « Le bot répond en charabia après un délai » (line 747), and neither cites D-247. D-250 has F-005 in its `impacte` (line 2904); F-005 still says « sur toute page (D-200) » (line 326). D-252 has F-070 in its `impacte` (line 2916); F-070 does not say that what is typed is lost if the app is closed (line 1198). | — | In the registry Claude Doc: F-038 « Le bot répond ou non, en charabia, après un délai (D-222, D-247) »; F-005 « sur toute page (D-200) ; sur P-27, il quitte l'appli (D-250) »; F-070 a state « appli fermée avant « Commencer » : rien n'est gardé (D-252) ». Then import and promote. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, F-024, P-13, D-119, D-224, F-042, P-25, D-157, P-09, D-222, P-11, D-221 | New. Citations of decisions that are replaced, and « à confirmer » that a decision settled: P-27 « Jamais grisée (D-052) » (`inventaire-des-ecrans.md` line 492; D-225 replaces D-052, and FL-18 says P-27 is not in F-024's pages); P-13 « photos en art généré (D-086, D-119) » (line 266) and F-042's question « Art généré (D-086, D-119) » (`registry.md` line 805; D-224 replaces D-119); P-25 « envoyé lisible (D-157) » (line 475; D-243 keeps D-157 as « reste lisible »); P-09 « vraies réponses : à confirmer » (line 174; D-222); P-11 « vrai annuaire : à confirmer » (line 214; D-221). | — | In the inventory Claude Doc: « Jamais grisée : hors des pages de F-024 (D-225) », « (D-086, D-224) », « gardé lisible (D-157) », « le bot répond (D-222) », « comptes fictifs inventés par l'appli (D-221) ». In the registry Claude Doc, F-042 « (D-086, D-224) ». Then import and promote. |
| 16 | T-04 | Minor | A | D-089, D-158, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 282). D-243 keeps D-158: « composées par le téléphone à l'ouverture de P-14 ». | — | « tirées au hasard par le téléphone à chaque ouverture (D-089, D-158) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1687); P-03.b is out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3554). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1817) does not say it replaces D-056's text (line 1767). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 70), « Ouvrir le post liké depuis sa miniature » (`registry.md` line 555), while the miniature also shows on comments and identifications. | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-224, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 382), « vrais médias : à confirmer » (`inventaire-des-ecrans.md` line 24). D-224 draws the art on the phone. | — | Reword or remove F-010's question (D-086, D-224); in the inventory, « vrais médias : art généré, D-086, D-224 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1440); D-086's `impacte` (line 1919) names neither E-12 nor F-036. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged. F-037 « mis à jour en direct (D-084, D-085) » (`registry.md` line 730): D-222 replaces D-084. F-028 « sans notifier l'expéditeur (D-072) » (line 623): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |

## Questions for the owner

10. **The end of the free time on the first screen (finding 62, class B).** D-253 keeps the free time spent through « Effacer mes données », and on an iPhone through a reinstall. A player whose 30 minutes are spent, and who has not paid, can therefore arrive on P-27 (R-01). F-083 is for R-02 only.
   - a. P-27 is never covered, and the time spent on it does not count (like its greying, F-024). Touching « Commencer » opens P-03, and P-36 covers it at once. Recommended: P-27 stays the shortest path to the game (D-063), and the player still gets a new game.
   - b. P-36 covers P-27 too: F-083's `acces` becomes [R-01, R-02], and the player pays before creating the new profile.
   - c. The time spent on P-27 counts, but P-36 only opens from P-03 on.

Questions 3 and 9 of the last report are settled by D-240 and D-243.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 29 pages and 41 page states, 61 features, 18 variants, 15 entities, 253 decisions, the retired IDs, one flow). There are no tables, nodes, data flows or contracts. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the registry's roles, pages, features and entities (`registry.md` lines 1 to 1486), D-220 to D-253, the notes; the inventory; « Conception système » (FL-18); `docs/questions.md`; `docs/backlog.md`; `CLAUDE.md`.
- T-04 for D-235 to D-253: every ID in their `impacte` was read. A script listed every citation of a decision that a later one replaces (D-052, D-069, D-070, D-072, D-084, D-092 to D-094, D-101, D-102, D-105, D-111, D-119, D-123, D-147, D-187, D-229) or that D-243 says no longer applies, in the features, the entities, D-220 to D-253, the inventory, the flow, the questions and the backlog: the hits outside the replacing decisions are #51, #53, #58, #63 and #65.
- The inventory was searched for « serveur », « réseau », « connexion », « envoy », « lien copié », « à confirmer » and the retired page states: #58, #59, #60, #65.
- `claude_design/fake-scrolling-app/`: the SHA-256 of every file `.claude-ai.json` lists was recomputed: 44 files, all match. The design was searched for « premium », « copi », « échec », « serveur », « graine », « Débloquer le jeu », « Restaurer » and the removed leftovers (`makePremium`, `usageHint`, `leaves`, « Se déconnecter », « Clés d’accès »): only « Débloquer » on P-32's buttons. « Commencer » in `Inscription.dc.html` links to `Main.dc.html`.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.
- Every open finding of the last report was looked up again at its quoted text, with its line number updated.

## Hand-off to the code check
Commit checked: d3a13e4 on `origin/main`. Verdict: not ready. The code checker should not trust the screen inventory (`claude_docs/inventaire-des-ecrans.md`) until #58, #59 and #60 are fixed: where it disagrees with the registry, the registry is right.

There is nothing for the code checker to verify yet: there is no code, no feature is at step 10, and the system design has one flow (FL-18).

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 29 pages, P-27 first (D-225), and P-36 still to draw (#57) |
| A test identifier for every component of such a feature | None: no page contract since D-220 |
| A contract file for every data flow between an app and the server | None: no server (D-220). The only network use is the store's purchase and its restore (D-253) |
| A job folder for every background flow that is built | None: FL-18 has no job. The bots' delays and life (D-221 to D-223, D-247, D-248), the end of a story (D-079, D-234), the end of the free time (D-253) and the colour timer (D-075) will be phone jobs under `src/platform/` once their flows exist |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: no model |
| A hidden test for every rule and criterion, and the guards against gamed tests | None |
| Every table and column of the data model | None: no data model since D-220; everything is stored on the phone (D-220, D-224, D-227), and E-19 apart from the game's data (D-253) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet. D-130 and D-132 (React Native with Expo, Skia) still apply in full (D-243). The translation files of D-233 will be the only place the four other languages live |
