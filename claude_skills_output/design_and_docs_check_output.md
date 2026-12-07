# Top to bottom check · Fake scrolling · 2026-12-07

Documents: commit 716727e (branch `fix-finding-48`) with the uncommitted import of the registry at rev 821 (F-036 without the server and FL-13, D-232, D-233, D-234), the inventory at rev 209 (unchanged since 2026-12-02), « Conception système » at rev 475 (one paragraph: « À refaire pour le jeu hors ligne (D-220) »), `docs/backlog.md`, `docs/questions.md` (Q-01 to Q-04); no `docs/pages/` and no `docs/system-design/` (D-220); `claude_design/` unchanged since its publication on 2026-12-02. The branch is one commit behind `origin/main`: 3f8950d (#129, D-233 at registry rev 817, the `CLAUDE.md` line on languages, Q-05) is not in this checkout, see #56 · Mode: B (database built from the docs at 716727e plus the working tree, fingerprint 5f19c0ca708d4fe6, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197); the only pages of one phone are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is at step 4 since D-220, and its inputs, design, inventory and registry, exist; the system design is not required yet; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | findings (L1-01 passed, D-197; L1-02 passed: the loading and error states that assumed a server are open as Q-04; L1-03 passed: every one of the 99 files `.claude-ai.json` lists matches its hash; L1-04: 5 rows, #44) | 0 | 1 | 0 |
| L2 Raw extraction | passed (the inventory still matches the design, which was not redrawn; the rows of retired pages follow the design, see #55) | 0 | 0 | 0 |
| L3 Registry | findings (L3-01 to L3-04, L3-08, L3-10 by query; L3-11 passed: #46, #47 and #48 are settled, and no feature or entity says « serveur » any more; D-233 and D-234 contradict no decision and no feature; L3-12: #49; L3-13 passed, the « Accès supposé » questions of F-022, F-028 and F-048 are open; L3-14: #45) | 0 | 2 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | not reached: D-220 retired FL-01 to FL-17; the system design starts over | 0 | 0 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model, and no push to `main` touched `docs/system-design/` since | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since rev 475 (but see #50). D-233 (five languages) will need its NFR in the new system design | 0 | 0 | 0 |
| L8 Data model | not reached (D-220) | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220) | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 passed: Q-01 to Q-04 in `docs/questions.md`, the rest in `questions_ouvertes`, F-036's question closed by D-234; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: every path `CLAUDE.md` gives exists; markers and the app command are not reached, no code) | 0 | 1 | 0 |
| B12 Planning and agent documents | findings (B12-01: #51, counted under L12; B12-02 passed: Q-01 to Q-04 cite existing IDs; B12-03: #56) | 0 | 1 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | not reached | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-01: F-063 and F-070 changed by D-226 and D-225, from P-21 and P-27 drawn; B3-02: R-01 « Nouveau joueur » and R-02 « Joueur » come from D-225; B3-03: D-220 to D-234 are the owner's choices for the offline game, D-232 and D-234 answer #46 and #48, D-230 answers #47) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (#55 and #7 unchanged) | 0 | 0 | 2 |
| G Global rules | findings (G-01, G-02 passed by query; G-02 read: the citations of NFR-X and SM-E, caused by #50; G-03 passed by query with `--since a0670ac`, `--since 716727e` and `--since 9c99194`, but fails on reading: #50; G-04: #56, counted under B12, and nothing new beyond #45 and #55; G-05: the queries above) | 0 | 1 | 0 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes, by the L3-03 query: R-01 reaches F-070 and P-27 only; T-04: D-230, D-232 and D-234 are reflected in E-04, E-13, E-14, F-036, F-044, F-046, F-058 and F-060; D-233 in `CLAUDE.md` and Q-05 only on `main` (#56); #52, #53 and 9 older findings unchanged) | 0 | 0 | 11 |
| U Traces from the bottom up | not reached: no column, flow or state diagram | 0 | 0 | 0 |

Totals: 0 blocking, 6 major, 13 minor (#54 is caused by #49 and not counted).

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, G-01 and G-02 passed with no rows; L1-04 returned 5 rows (#44); G-03 passed with `--since a0670ac` (the last report), `--since 716727e` (the branch base) and `--since 9c99194` (the docs before the pivot). Every L4 and B4 query is "not reached" (one platform); every L5 to L10, B8 to B10 query is "not reached" (no flows, data model, data flows or page contracts since D-220). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- The database defines neither the state diagrams nor the NFRs, so G-02 and G-03 cannot see that `NFR-X-1` to `NFR-X-29` and the `SM-E-xx` vanished without being retired (#50). They were read instead.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.

Since the last report (2026-12-07, at a0670ac): #126 (6625dc6) D-232, #127 (2875eef) `CLAUDE.md`, #128 (716727e) D-230, and this branch (F-036, D-234, with D-233 imported again).
- Settled by D-232: #46 (E-04, E-13, F-044, F-046 and F-058 no longer send anything to a server).
- Settled by D-230: #47 (E-14 « téléphone, pas le compte (D-230) », F-060's state of D-111 removed).
- Settled by D-234: #48 (F-036 « « vue » enregistrée à la fermeture (D-078) », « la story disparaît du téléphone … (D-079, D-234) », and its question on FL-13 closed).
- #49 shrinks: D-232 and D-234 now name D-078, D-100, D-110, D-120 and D-123, and D-230 names D-074, D-105, D-111, D-117 and D-147; 86 candidates are left (93 before).
- Questions 3 and 9 are still open.
- Still open, unchanged: #7, #16 to #21, #24 to #26, #44, #45, #49 to #55, at the line numbers given below.
- New: #56.

Leads for the next layers, not findings yet:
- New: D-233 puts the app in five languages, following the phone's language, with no language setting. The NFRs of the new system design (L7) should give a test for it (every string of the interface has its four translations), and the accessible names of the page contracts (L10) stay in French, the reference language.
- New: E-12 keeps « vue par (comptes qui l'ont vue, D-078) » (`registry.md` line 1505); with bots and no account (D-225), « comptes » is a wording for the redraw round, like E-01 « Compte utilisateur » (line 1405).
- Unchanged: the error states that say « Vérifie ta connexion » (F-056 and P-19.b, F-070 and P-27.b, F-077, F-078 and P-31.a) and the failed sends (F-016, F-018, F-019.a, F-030, F-031, F-041, F-042, F-051) assume a network. Q-04 holds them; the decision it asks for will retire their IDs.
- Unchanged: E-01 is still named « Compte utilisateur », and F-070's states say « Créer mon compte », « Création du compte… », « Ton compte n’a pas été créé. », as P-27 draws them, while D-225 has no account. Wording for the redraw of F-070 (#44).
- Unchanged: F-024's pages leave out P-27 because D-052 said « Jamais grisée » (inventory, P-27). D-225 replaces D-052 without saying whether P-27 stays out.
- Unchanged: the « Regroupements effectués » notes still name retired IDs (from `registry.md` line 3428: F-002 « sur P-01, P-22, P-23, P-29 », F-015's row, F-024 « sauf la connexion (P-01, P-02) », « Même page : F-003, F-007 … F-008 »). They record past merges, and G-02 accepts them because the IDs are retired.
- Unchanged: E-09's status « bloqué par l'un des deux » and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » too. A spec of F-077 and F-078 will need to say what a bot does.
- Unchanged: P-11's « ⋯ », « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since rev 475.
- Unchanged: D-191 lets a request be sent, cancelled and sent again; with a bot that accepts after a delay (D-221), the spec of F-034.a should say what a cancelled request does to the bot's timer.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 44 | L1-04 | Major | A | F-022, F-038, F-055, F-063, F-070, D-221, D-225, D-226, D-228, D-231 | Unchanged. The L1-04 query returns F-022 (`registry.md` line 615), F-038 (832), F-055 (1109), F-063 (1234) and F-070 (1291), each `design_a_mettre_a_jour: true`. Their « À dessiner » are in D-221, D-225, D-226, D-228 and D-231. Every file of `claude_design/` still has the hash of the 2026-12-02 publication: nothing was redrawn. | — | Step 4 of the design cycle: draw them in `claude_design/`, run prompt 9 to clear the flags, then `publish-claude-design`. |
| 45 | L3-14 | Major | A | P-03, E-03, D-228, F-015, F-015.a | Unchanged. `Main.dc.html` still draws the Premium post in the feed (lines 70 to 77, `makePremium` line 714), and the inventory lists it on P-03: « Voir un post Premium », « Soutenir le projet » (`inventaire-des-ecrans.md` lines 77, 78). D-228 retired F-015 and F-015.a, so the element is in no feature of P-03 (`registry.md` line 23), and no feature of P-03 is flagged: D-228's « À dessiner » names only P-20 (line 2824). E-03 still has the type « premium » (line 1420). | — | In the registry Claude Doc: add P-03 to D-228's « À dessiner » (« et le fil (P-03) sans le post Premium »), set `design_a_mettre_a_jour: true` on F-009, and remove « premium » from E-03's types. Then import and promote, and redraw P-03 with #44. |
| 49 | L3-12 | Major | B | D-220, D-024, D-054, D-132, … | Unchanged in kind, smaller. D-220 says « Les décisions qui supposent un serveur, une connexion ou plusieurs téléphones ne s'appliquent plus » (line 2776), but names only D-129, D-133, D-134, D-218 and D-219 in its `impacte`; D-221 to D-234 name others. 86 decisions of D-001 to D-219 (93 at the last report) speak of the server, the login, the e-mail, the session, passkeys, the support offer or several phones, and none says whether it still applies. Some contradict a newer decision without being replaced: D-024 « Deux rôles : R-01 Personne non connectée (P-01, P-02) et R-02 Utilisateur connecté » (line 1661) against D-225's R-01 « Nouveau joueur » and R-02 « Joueur ». Others are half in force: D-132 (line 2244), React Native with Expo and Skia. Live features still cite them (#54). | — | See question 9. |
| 50 | G-03 | Major | A | NFR-X-1 to NFR-X-29, SM-E-02, SM-E-03, SM-E-04, SM-E-08, SM-E-09, SM-E-10, SM-E-12, SM-E-14, SM-E-16, D-220 | Unchanged. « Conception système » rev 474 defined `NFR-X-1` to `NFR-X-29` and nine state diagrams `SM-E-xx`; rev 475 removed them. D-220 does not retire the NFRs or the state diagrams, and `ids_retires` (from line 2864) lists none of them. They are still cited: F-019's question « (F-041, D-085, SM-E-10) » (line 588), T-003 and T-004 (`docs/backlog.md` lines 11, 12: NFR-X-5, NFR-X-25, NFR-X-14), and many decisions (for example lines 2092, 2210). G-02 (read) fails on each citation. | — | In the registry Claude Doc, add `NFR-X-1` to `NFR-X-29` and the nine `SM-E-xx` to `ids_retires` with D-220, and name « ses exigences (NFR) et ses diagrammes d'états (SM-E) » in D-220's list. Remove SM-E-10 from F-019's question. Then import and promote. |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, F-003, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | Unchanged. T-002 serves F-003 on P-01, through DF-10, DF-12 and TB-03 (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve NFRs that no longer exist (#50). The backlog marks all five « Blocked ». | #50, for the NFRs | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. |
| 56 | B12-03, G-04 (T-04) | Major | A | D-233, Q-05 | New. `CLAUDE.md` line 7 of this checkout: « The app's language is French. », against D-233 (`registry.md` line 2854): « l'appli est en français, anglais, allemand, espagnol et chinois simplifié ». The open question D-233 leaves (the charabia in Chinese) is not in this checkout's `docs/questions.md`, which stops at Q-04. Both are already fixed on `origin/main` by 3f8950d (#129): `CLAUDE.md` « the app launches in French, English, German, Spanish and Simplified Chinese, following the phone's language (D-233) » and Q-05. This branch was cut before it. | — | Bring `origin/main` into the branch (merge or rebase) before landing it; nothing to write. |
| 52 | T-04 | Minor | A | D-221, D-072, E-08, F-022 | Unchanged. D-221 (line 2780) replaces D-072 and adds a notification when a bot accepts; E-08 is in its `impacte`. E-08's types are still « like, commentaire, invitation, identification » (line 1469). | — | In the registry Claude Doc, E-08 « type (like, commentaire, invitation, invitation acceptée (D-221), identification) », or let prompt 9 add it when F-022 is redrawn (#44). Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged. F-037 « mis à jour en direct (D-084, D-085) » (line 817): D-222 replaces D-084 (line 1959). F-028 « sans notifier l'expéditeur (D-072) » (line 701): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |
| 54 | T-04 | Minor | A | F-009, D-054, D-225, F-019.b | Unchanged. F-009's question « Post du lien partagé supprimé ou hors de son audience après la connexion (D-054) » (line 428): there is no login since D-225, and F-019's question proposes removing « Copier le lien » (line 587). | #49 | Settle with question 9: if D-054 no longer applies, remove the question, or tie it to F-019's question on links. Then import and promote. |
| 55 | B1-01 | Minor | A | P-01, P-02, P-22, P-29, P-33, P-34, P-35, P-03.c, P-03.g, P-21.b, P-27.c, D-220, D-225, D-228 | Unchanged. The design still draws every retired screen: `Login.dc.html` (P-01), `LoginAndroid.dc.html` (P-33), `Code.dc.html` (P-02), `CleAcces.dc.html` (P-34), `MiseAJour.dc.html` (P-29), the « Clés d’accès » (P-35, `onKeys`) and Premium (P-22, `onPremium`) views of `Profile.dc.html`, and 29 `Etat-*` artboards of those pages. The inventory describes them, as it should while they are drawn. | — | In the same round as #44: remove them from `claude_design/` and `canvas.json`, then update the inventory Claude Doc (35 screens become 28), import, promote, and publish. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139, D-228 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 640) and `usageHint` (line 761), never shown. `usageHint` speaks of the support offer, gone with D-228. | — | See question 3. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 358). | — | « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1741); P-03.b is out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 714); inventory lines 118, 119. | — | Add « mêmes états pour Refuser (F-028.a), par analogie (D-042) » to F-028 and the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3434). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1871) does not say it replaces D-056's text (line 1819). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 121), « Ouvrir le post liké » (`registry.md` line 632). | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement (ami ou non, E-09) » (`registry.md` line 586); D-082's `impacte` does not name F-019 (line 1953). | — | Settle F-019's question with D-082 and add F-019 to D-082's `impacte`. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-224, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 448), inventory line 70. D-224 draws the art on the phone. | — | Reword or remove F-010's question (D-086, D-224); in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1502); D-086's `impacte` (line 1973) names neither E-12 nor F-036. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |

## Questions for the owner

3. **Leftover code in the design (finding 7, class C).** Unchanged.
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended, in the same round as #44 and #55.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
9. **Which old decisions still apply after D-220 (finding 49, class B).** Unchanged; 86 candidates now.
   - a. One new decision lists, by ID, every decision of D-001 to D-219 that no longer applies, and the part that still does for the mixed ones (D-024, D-132…); Claude drafts the list from the 86 candidates, the owner checks it. Recommended: the new system design and features such as F-009 (#54) then cite only decisions in force.
   - b. Keep D-220's general rule, and settle each old decision when the new system design meets it (prompt 6), as D-230, D-232 and D-234 did. Cheaper now, but features keep citing decisions that may not apply.
   - c. Add the old server decisions to `ids_retires` with D-220. It loses their history, and a decision that is half in force (D-132) cannot be retired whole.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 86 pages and page states, 59 features, 19 variants, 14 entities, 234 decisions, the retired IDs). There are no flows, tables, nodes, data flows or contracts. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff of the docs since a0670ac (`registry.md` rev 805 to rev 821, `CLAUDE.md`), D-230 to D-234, F-036, E-12, D-078, D-079, D-110, and what `origin/main` adds in 3f8950d.
- T-04 for D-230, D-232, D-233 and D-234: every ID in their `impacte` was read. Every feature and entity (`registry.md` lines 367 to 1545) was searched again for « serveur », « connexion », « appareil », « téléphones », « premium », « en direct » and the retired FL, TB and DF IDs: « serveur » no longer appears; the other hits are #45, #53, #54 and the error states of Q-04. Every doc was searched for what it says of the app's language.
- #49: the script of the last report (decisions of D-001 to D-219 whose `choix` speaks of the server, the login, the e-mail, the session, passkeys, the support offer or several phones, and that no decision from D-220 names) was run again on the current registry: 86 (it still gives 93 on a0670ac). Some match only through a word; the list is a lead for question 9.
- `claude_design/fake-scrolling-app/`: the SHA-256 of every file `.claude-ai.json` lists was recomputed: 99 files, all match. The design and the inventory did not change since a0670ac.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.
- Every open finding of the last report was looked up again at its quoted text, with its line number updated.

## Hand-off to the code check
Commit checked: 716727e on `fix-finding-48`, with the registry at rev 821 in the working tree. Verdict: ready for the code check; no document has an open Blocking finding. Until #56 is closed by bringing in `origin/main`, read the app's languages from D-233, not from this checkout's `CLAUDE.md`.

There is nothing for the code checker to verify: there is no code, no feature is at step 10, and the system design starts over (D-220).

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 28 pages, P-27 first (D-225) |
| A test identifier for every component of such a feature | None: no page contract since D-220 |
| A contract file for every data flow between an app and the server | None: no server (D-220) |
| A job folder for every background flow that is built | None: no flow since D-220. The bots' delays (D-221, D-222), their life of their own (D-223) and the end of a story on the phone (D-079, D-234) will need phone jobs in the new system design |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: no model |
| A hidden test for every rule and criterion, and the guards against gamed tests | None |
| Every table and column of the data model | None: no data model since D-220; everything is stored on the phone (D-220, D-224, D-227) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet. D-132 (React Native with Expo, Skia) may still hold for the app: see question 9. The translation files of D-233 will be the only place the four other languages live |
