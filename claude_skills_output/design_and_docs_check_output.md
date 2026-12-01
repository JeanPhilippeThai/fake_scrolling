# Top to bottom check · Fake scrolling · 2026-12-01

Documents: commit 9c9e1ea (branch `redraw-f034-block`, PR #110, base 3d04aba on `main`) · Mode: B (database fingerprint 8e944dfeb40c4beb, which matches the docs as they are at 9c9e1ea, so L0-03 passes; the script stamps the build with 42607c2, the commit checked out when it was rebuilt from the docs of 7e5864e)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile (iOS and Android share the one mobile design) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the inputs of step 8 exist, with the 32 page contracts and the threat model; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (no design change since the last report; L1-02: P-11.e, P-31.a, P-32.a to P-32.d are drawn; L1-04 passed by query) | 0 | 0 | 0 |
| L2 Raw extraction | passed (the inventory now counts « 71 états de page », as the design and the registry) | 0 | 0 | 0 |
| L3 Registry | passed (every query passed; L3-11: F-052's new sentence read against D-088, D-139, D-190: no contradiction) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included) | 0 | 0 | 0 |
| L5 Flows | passed (L5-01, L5-06, L5-07 by query; no flow changed since the last report) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed; L6-02: SM-E-08 now names F-078 and the cancelled request (F-034.a, D-191) in its diagram and table, passed; SM-E-02 unchanged, 1 Minor; L6-04 not reached: rules are still named after decisions; L6-05 passed: `tla-models.yml` run 46373922430 on the PR head 9c9e1ea concluded « success », every model of `docs/system-design/` « Model checking completed. No error has been found. », SM_E_09 included) | 0 | 0 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed, NFR-X-7's new clause and test included; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-05 unchanged since the last report) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query; L9-06, L9-07, L9-09 passed, no change since the last report; L9-08: 1 finding, unchanged) | 0 | 0 | 1 |
| L10 Page contracts | findings (L10-01, L10-03, L10-06, L10-07, L10-12 passed by query, L10-10's uniqueness half too; C-11-09 and C-32-01 now carry the design's labels; L10-04, L10-05 not run, one platform; L10-10's design half: 1 finding) | 0 | 1 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01, B10-03, B10-04 unchanged since the last report) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-03 by query; B9-01, B9-02, B9-04 unchanged) | 0 | 0 | 0 |
| B8 Data model | passed (B8-03 by query; B8-01, B8-02 unchanged) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed, NFR-X-7's new sources are D-186 and D-190; B7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (B6-02: SM-E-08's new exits are triggered by F-034.a and F-078) | 0 | 0 | 0 |
| B5 Flows | passed | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since 3d04aba`: no ID disappeared; G-04: 2 findings; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: 17 findings) | 0 | 0 | 17 |
| U Traces from the bottom up | passed (U-01, U-02, U-03 unchanged since the last report) | 0 | 0 | 0 |

Totals: 0 blocking, 1 major, 24 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since 3d04aba`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`; read instead, each is defined once.
- L9-06 has no query in `checks.sql`.
- The database's build stamp names 42607c2 while the docs it read are those of 7e5864e; the fingerprint matches the docs, so only the stamp is off.

Since the last report (2026-11-30, at 42607c2): #1 (L6-05, the blocking one) is closed by CI run 46373922430; #2 (SM-E-08), #11 (71 états) and #13 (NFR-X-7) are fixed; #12 is fixed for F-052 and NFR-X-7, and what is left is now Minor (#9); #6 is fixed for C-11-09 and C-32-01, the rest stays (#4). Every other finding is still open at the same lines (now #1 to #3, #5 to #8, #10 to #25). Nothing new.

Leads for the next layers, not findings yet (unchanged):
- The « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt; the app may widen the touch area without changing the drawing.
- D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day. The spec of F-034.a should say whether a cancelled request counts.
- C-09-17 is named after the pseudo (« Plus d'options pour <pseudo> »), C-11-11 after the @ (« … <identifiant> »), as in the design.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged (last report's #3). The diagram has the two moves to « Déconnecté » by FL-16, the table still has no row for them: FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 961) and « Inscription → Déconnecté \| F-005 » (line 968). | — | In the flows Claude Doc, one row per move by FL-16 in SM-E-02's table, and remove those sentences from the F-008 and F-005 rows. Then import and promote. |
| 2 | L7-02 | Minor | A | NFR-X-1 to NFR-X-27 | Unchanged (last report's #4). « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1234), with no decision saying so; the database reads none of them. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 3 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged (last report's #5). `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 1970-1971); no DF reaches N-14. « Les deux pointillés vers N-14 restent hors des flux DF (D-151, D-182) » (line 2220) keeps them on purpose. | — | See question 1. |
| 4 | L10-10 | Major | A | NFR-X-14, C-03-12, C-09-01, C-09-04, C-11-01, C-32-02, and the other components below | The contracts' names do not match the design's labels on 122 of 311 components (this run's script: the name up to its first `<`, entities decoded and apostrophes normalised, searched in every `.dc.html`; the last report's script counted 92). 39 of them are the app-wide « Grisage de l'appli » (24) and « Temps d'utilisation » (15), which the design draws with no label. The rest, for example: C-03-12 « Liker le post » / `aria-label="J’aime"` (`Main.dc.html`), C-09-01 « Revenir aux discussions » / `aria-label="Retour aux discussions"` (`Chat.dc.html`), C-09-04 « Appeler » / « Appel », C-11-01 « Revenir à la liste », C-32-02 « Ce que fait un blocage ». Fixed on this branch: C-11-09 and C-32-01 now match. It goes back to prompt 13 (#103): the contracts took the inventory's verb + object names. | — | NFR-X-14 fixes the name in the contract (« fixé dans le contrat de sa page »), so align the design's `aria-label`s on the contracts in the next redraw, then `publish-claude-design`; or record a decision that the contract's name wins and the design's labels are drafts, so L10-10 reads only the visible text. |
| 5 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged (last report's #7). D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2523), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1271-1274). | — | See question 2. |
| 6 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged (last report's #8). `Main.dc.html` still holds a story player nothing opens (line 319 `<sc-if value="{{storyOn}}"`) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 570) and `usageHint` (line 664), never shown. | — | See question 3. |
| 7 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged (last report's #9). « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 8 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged (last report's #10). D-137 (`registry.md` line 2589) says « amis et notifications (FL-04) »; the table it points to says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1319), and differs too for connexion, médias and minuteur. The table is the detail, so it is probably right. | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 9 | T-04 | Minor | A | D-186, D-190, FL-02, FL-08, F-009 | What is left of the last report's #12, now Minor: F-052 (`registry.md` line 1276) and NFR-X-7 (`conception-systeme.md` line 1251, with « un compte bloqué » in its test) now carry the block, so the rule has a tested home. The flows that serve posts still do not cite it: FL-02's decisions (line 78) and FL-08's (line 483) name neither D-186 nor D-190; FL-08's edge case « Post hors de son audience … (D-088, D-089) » (line 517) and the API rows « Recherche » (line 1297) and « Fil … Compose les posts selon l'audience » (line 1299) name only the audience; F-009 « Faire défiler le fil » (`registry.md` line 595) says nothing. | — | In the flows Claude Doc, add « ni ceux d'un compte qui l'a bloqué (D-190) » to FL-08's line 517 and to the « Fil » and « Recherche » rows of the API table, and D-190 to FL-02's and FL-08's decisions. Then import and promote. |
| 10 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged (last report's #14). F-073 « deux téléphones ouverts en même temps ne comptent qu'une fois (D-105) » (`registry.md` line 1572) and FL-09 « Le temps ne compte qu'une fois (D-105) » (`conception-systeme.md` line 580), without D-147's exception. | — | In the registry Claude Doc, end F-073's description « …(D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) »; in the flows Claude Doc, the same in FL-09 line 580. Then import and promote. |
| 11 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged (last report's #15). « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 50, 52), settled by D-131. | — | In the inventory Claude Doc, « vérifié par le serveur (D-131) » and « Nouvel envoi du code, qui remplace le précédent (D-131) ». Then import and promote. |
| 12 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged (last report's #16). F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1304), FL-08 « les tendances comptent les posts visibles de leur palette » (`conception-systeme.md` line 532), NFR-X-1's sources (line 1240). | — | In the registry Claude Doc, F-053.a « … et 3 bandes de couleur (ce qu'elles montrent est ouvert dans F-053, D-139) »; in the flows Claude Doc, end line 532 with « ; depuis D-139, ce que compte ce nombre est ouvert dans F-053 », and add D-139 and D-151 to NFR-X-1's sources; in the inventory, note on P-15 « la maquette classe par palette ; l'appli cherche par graine (D-139) ». Then import and promote. |
| 13 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged (last report's #17). E-16 « renvoyé à chaque ouverture tant que le serveur ne l'a pas enregistré (D-095) » (`registry.md` line 1843), SM-E-16 « Renvoyé sans message à chaque ouverture » (`conception-systeme.md` line 1212). | — | In the registry Claude Doc, E-16 « … renvoyé par FL-12 tant que le serveur ne l'a pas enregistré (D-095, D-112) » and E-16 in D-112's `impacte`; in the flows Claude Doc, SM-E-16 « Renvoyé sans message par FL-12 jusque-là (D-095, D-112) ». Then import and promote. |
| 14 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged (last report's #18). « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 435, 619). | — | In the flows Claude Doc, both cells « E-04 (graine ; algorithme choisi par le serveur, D-086, D-119) », « ; graine de l'ancienne photo effacée (D-125) » in FL-11's, and D-122, D-125 in its decisions. Then import and promote. |
| 15 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged (last report's #19). « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 355). | — | In the inventory Claude Doc, « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 16 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged (last report's #20). D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2054), against the canvas order of P-03.b and P-03.c. | — | Reword D-040 in the registry Claude Doc: « lettrés dans l'ordre du canvas, sauf P-03.b et P-03.c, groupés par feature », or drop the order clause. Then import and promote. |
| 17 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged (last report's #21). F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 919); the inventory's « Refuser une invitation » row (`inventaire-des-ecrans.md` line 117). | — | In the registry Claude Doc, add to F-028 `etats_ui` « mêmes états pour Refuser (F-028.a), par analogie (D-042) », and the same note in the inventory. Then import and promote. |
| 18 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged (last report's #22). « P-16 sans actions en variante » (`registry.md` line 2942). | — | In the registry Claude Doc, end the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 19 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged (last report's #23). D-066 (`registry.md` line 2182) does not say it replaces D-056's text (line 2132). | — | In the registry Claude Doc, add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged (last report's #24). « Voir le post liké » (`inventaire-des-ecrans.md` line 119), « Ouvrir le post liké » (`registry.md` line 838). | — | « Voir le post concerné \| Miniature carrée à droite de chaque notification » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 21 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged (last report's #25). « Un lien de post ouvert sans connexion mène à la connexion (P-01) » in F-019's questions (`registry.md` line 793). | — | Remove that line from F-019's questions in the registry Claude Doc. Then import and promote. |
| 22 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged (last report's #26). « F-050 : règle de l'audience » (`conception-systeme.md` line 222) and « F-050 : agir sur un post suit-il aussi son audience ? » (line 538) still listed as open. | — | In the flows Claude Doc, end both lines « ; réglé depuis : qui le voit (D-088), agir dessus (D-138) ». Then import and promote. |
| 23 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged (last report's #27). F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 792), FL-02 « rangée limitée aux amis » (`conception-systeme.md` line 143); D-082's `impacte` does not name F-019. | — | Remove F-019's question or turn it into « amis seulement (D-082) », add F-019 to D-082's `impacte`, drop « rangée limitée aux amis » from FL-02's list. Then import and promote. |
| 24 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged (last report's #28). F-010 « Vrais médias à la place des formes générées » (`registry.md` line 632), « vrais médias : à confirmer » (`inventaire-des-ecrans.md` line 69). | — | Reword F-010's question « Art généré à partir de la graine de chaque photo (D-086, D-119) : voir F-042 », or remove it; in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Unchanged since the last report (its #29), which found it partly fixed: F-036 now reads E-04. E-12 still has a plain « images » field (`registry.md` line 1800), D-086's `impacte` names neither E-12 nor F-036 (line 2286), FL-06 « E-12 (images, … » (`conception-systeme.md` line 374), FL-13 « avec ses images » (line 747). | — | In the registry Claude Doc, E-12 « images (médias E-04 : graine, algorithme choisi par le serveur, D-086, D-119) », and E-12, F-036 in D-086's `impacte`; in the flows Claude Doc, FL-06 step 2 « E-12 (médias E-04, … » and FL-13 step 2 « … avec ses médias (E-04) et sa liste « vue par » ». Then import and promote. |

## Questions for the owner

1. **The edges to the crash-report service (finding 3, class B).**
   - a. Keep the dotted edges: D-151 and D-182 record why no DF reaches N-14. Recommended.
   - b. Add one DF from each app to N-14, with no entity and `sensible: true`.
2. **Numbers the speed NFRs add to D-126 (finding 5, class B).**
   - a. Record them in D-126 or a new decision. Recommended: « au plus » cannot be tested as an absolute.
   - b. One percentile for all four, recorded.
   - c. Keep D-126 absolute and drop the percentiles.
3. **Leftover code in the design (finding 6, class C).**
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
4. **Wording of the support offer (finding 7, class C).**
   - a. « Une heure passée ici. » everywhere. Recommended.
   - b. « Plus d’une heure passée ici. » everywhere.
   - c. Keep both on purpose, noted on F-015.a.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 32 pages and 71 page states, 72 features, 22 variants, 17 entities, 192 decisions, 16 flows, 37 tables, 14 nodes, 84 data flows, 32 contracts with 311 components); the 9 state diagrams and the 27 NFRs are read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from 42607c2 (the last report) to 9c9e1ea of `claude_docs/`, `docs/pages/`, `docs/system-design/` and `.github/workflows/tla-models.yml` (the design did not change), and around it: SM-E-08, NFR-X-7, F-052, F-009, D-186, D-190, D-191, FL-02, FL-08, the API table, the threat row « Voir un post ou une story hors de son audience ».
- Every finding of the last report was checked again at its lines.
- By script: L10-10's design half (each contract name, up to its first `<`, searched in every `.dc.html`).
- L6-05: read with `gh run view 46373922430` and its job log (6 models, each « No error has been found »); nothing was run locally.
- The layers the branch did not touch since the last report keep its reading (L8-05, L9-06, B10, B9, B8, U); their queries were run again.

## Hand-off to the code check
Commit checked: 9c9e1ea. Verdict: ready for the code check. No document has an open Blocking finding.

There is little for the code checker to verify yet: no feature is at step 10, and there is no code.

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 32 pages |
| A test identifier for every component of such a feature | None yet; the 32 contracts hold 311 components |
| A contract file for every data flow between an app and the server | None yet: no feature at step 10. 44 such flows exist, DF-10 to DF-53 |
| A job folder for every background flow that is built | Five server jobs: FL-13 to FL-17; one phone job: FL-12 |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec. NFR-X-1 to NFR-X-27 each name a test |
| A screenshot for every visible criterion per platform | None: no proof block. The `app` command is Maestro (D-143) |
| A test for every model-checker failure trace | One trace, settled by D-116. The last CI run (46373922430) found none |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 37 tables, TB-01 to TB-37; TB-15.statut has `bloquee` (D-190) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133) |
