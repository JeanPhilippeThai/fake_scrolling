# Top to bottom check · Fake scrolling · 2026-11-30

Documents: commit 42607c2 (branch `redraw-f034-block`, base 3d04aba on `main`) · Mode: B (database built from the docs at 7063846, fingerprint 95bfa415e630b047, which matches the docs as they are at 42607c2, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile (iOS and Android share the one mobile design) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Not ready: 1 blocking findings (#1)

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the inputs of step 8 exist, now with the 32 page contracts and the threat model; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-02: the new screens and states are drawn: P-11.e, P-31.a, P-32.a to P-32.d; L1-04 passed by query: F-034 no longer flagged) | 0 | 0 | 0 |
| L2 Raw extraction | passed (the inventory has rows for the new elements of P-09, P-11, P-21 and sections for P-31 and P-32; no new « à confirmer ») | 0 | 0 | 0 |
| L3 Registry | passed (every query passed; L3-11: D-190, D-191, D-192 read against D-070, D-073, D-080, D-088, D-153, D-186: no contradiction; L3-12: the five questions of F-034 are settled by D-190 and D-191, the new ones are in F-077 and F-078) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included) | 0 | 0 | 0 |
| L5 Flows | passed (L5-01, L5-06, L5-07 by query; L5-02, L5-03 read on FL-04 steps 3'', 7, 7', 8 and FL-07 step 8') | 0 | 0 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed; L6-02: SM-E-09 and SM-E-10 carry the new moves, SM-E-08 does not, 1 Major; SM-E-02 unchanged, 1 Minor; L6-04 not reached: rules are still named after decisions; L6-05: `SM_E_09.tla` changed in 28a4be0 and has no CI run, 1 Blocking) | 1 | 1 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed, NFR-X-18 to NFR-X-27 included; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-05: TB-15.statut holds `demandee`, `amis`, `bloquee`, the absence of a row is « Aucune », exactly SM-E-09's four states) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query; L9-06 passed: by script, every one of the 82 `sensible: true` flows is covered by a row of « Menaces sur les flux » or « Menaces sur les stockages »; L9-07 passed; L9-08: 1 finding, unchanged; L9-09 passed) | 0 | 0 | 1 |
| L10 Page contracts | findings (L10-01, L10-03, L10-06, L10-07, L10-12 passed by query, L10-10's uniqueness half too; L10-02, L10-09, L10-11 read on P-09, P-11, P-21, P-31, P-32: passed, the rings in buttons follow D-028; L10-04, L10-05 not run, one platform; L10-10's design half: 1 finding) | 0 | 1 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01, B10-03, B10-04 read on the new components: each is drawn in `Chat.dc.html` or `Profile.dc.html`, P-31's entry parameter comes from C-09-17 or C-11-11, rings justified by D-028) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-01, B9-02 passed; B9-03 by query; B9-04: every threat row names existing flows and nodes) | 0 | 0 | 0 |
| B8 Data model | passed (B8-02: TB-15's new value comes from D-190; B8-03 by query) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed; B7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (B6-01: « Bloquée » shows as « Bloqué » in P-11; B6-02: each new move has its feature; B6-03: `blocked` maps to E-09's status, `Cancel`, `Unfriend`, `Block`, `Unblock` to F-034.a, F-077, F-078, F-079) | 0 | 0 | 0 |
| B5 Flows | passed (B5-01: P-09 → P-31, P-11 → P-31, P-21 → P-32 are buttons in the design; B5-02: every new error case is drawn) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (F-077, F-078, F-079, F-034.a come from drawn elements; E-09's new status is visible) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since 3d04aba`: no ID disappeared; G-04: 3 findings; G-05: the queries above) | 0 | 0 | 3 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: 18 findings, 2 of them Major) | 0 | 2 | 16 |
| U Traces from the bottom up | passed (U-01: TB-15.statut `bloquee` reaches C-11-10, C-32-03, C-32-04; U-02 passed; U-03: Bloquée is entered by C-31-06, left by C-32-04) | 0 | 0 | 0 |

Totals: 1 blocking, 4 major, 24 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since 3d04aba`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`; read instead, each is defined once.
- L9-06 has no query in `checks.sql`; it was checked by a script over the ranges of the threat model.

Since the last report (2026-11-27, at 6d380a1): its 24 findings are all still open (now #3, #4, #5, #7 to #11, #14 to #29); #24 is partly fixed (F-036 now reads E-04) and #10 has grown (FL-07 added to the « Amis et notifications » group). New: #1, #2, #6, #12, #13.

Leads for the next layers, not findings yet:
- The « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt; the app may widen the touch area without changing the drawing.
- D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day, which bounds the invitations this can push. The spec of F-034.a should say whether a cancelled request counts.
- C-09-17 is named after the pseudo (« Plus d'options pour <pseudo> »), C-11-11 after the @ (« … <identifiant> »), as in the design.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | L6-05 | Blocking | A | SM-E-09, D-190, D-191 | `docs/system-design/SM_E_09.tla` and `SM_E_09.cfg` changed in 28a4be0 (new variable `blocked`, actions `Cancel`, `Unfriend`, `Block`, `Unblock`, invariants `D190_NothingBetweenBlocked`, `D190_OneWayBlock`). The branch is not pushed and has no pull request: `gh run list --workflow tla-models.yml` shows the last run on 9e7bd31 (2026-11-25, success), before this change. | — | Push the branch and open the pull request: `tla-models.yml` runs TLC on it because it touches `docs/system-design/`. The finding closes when that run is green. |
| 2 | L6-02 | Major | A | SM-E-08, F-034.a, F-078, D-190, D-191 | SM-E-08's way out lists « like retiré, invitation répondue, post ou story effacé, F-063 » (`conception-systeme.md` lines 1043-1044) and its row « Non vue ou Vue → (supprimée) » (line 1051) names F-016, F-028, F-028.a, F-034, F-063 and FL-13. Neither names F-034.a, which erases the invitation (D-191, FL-04 step 3''), nor F-078, which erases the invitations between the two accounts and the likes and comments that made notifications (D-190, FL-04 step 7). | — | In the flows Claude Doc, add « annulation de la demande (F-034.a, D-191), blocage (F-078, D-190) » to both arrows to `[*]` and to the row's trigger. Then import and promote. |
| 3 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged (last report's #1). The diagram has the two moves to « Déconnecté » by FL-16, the table still has no row for them: FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 961) and « Inscription → Déconnecté \| F-005 » (line 968). | — | As in the last report: one row per move, and remove those sentences from the F-008 and F-005 rows. |
| 4 | L7-02 | Minor | A | NFR-X-1 to NFR-X-27 | Unchanged. « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1234), with no decision saying so; the database reads none of them. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 5 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged. `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 1970-1971); no DF reaches N-14. D-151 and the threat model (« Les deux pointillés vers N-14 restent hors des flux DF (D-151, D-182) ») keep them on purpose. | — | See question 1. |
| 6 | L10-10 | Major | A | NFR-X-14, C-32-01, C-11-09, and 90 other components | The contracts' names do not match the design's labels on 92 of 311 components (script: the name, up to its first `<`, is in no `.dc.html`). New on this branch: C-32-01 « Revenir à Mon compte » where `Profile.dc.html` has `aria-label="Retour"`; C-11-09 « Demandé » where `Chat.dc.html` has `aria-label="Demandé, toucher pour annuler la demande"`. Older, for example: C-03-12 « Liker le post » / `aria-label="J’aime"` (`Main.dc.html`), C-09-01 « Revenir aux discussions » / « Retour aux discussions », C-09-04 « Appeler » / « Appel ». It goes back to prompt 13 (#103): the contracts took the inventory's verb + object names. | — | NFR-X-14 fixes the name in the contract (« fixé dans le contrat de sa page »), so align the design's `aria-label`s on the contracts in the next redraw, then `publish-claude-design`; or record a decision that the contract's name wins and the design's labels are drafts, so L10-10 reads only the visible text. |
| 7 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged. D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2521), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1271-1274). | — | See question 2. |
| 8 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319 `<sc-if value="{{storyOn}}"`, line 958) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 570) and `usageHint` (line 664), never shown. | — | See question 3. |
| 9 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged. « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 10 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged, and wider. D-137 (`registry.md` line 2587) says « amis et notifications (FL-04) »; the table it points to now says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1319), and still differs for connexion, médias and minuteur. The table is the detail, so it is probably right. | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 11 | G-04 | Minor | A | D-040, D-041 | Same as the last report's #8, with new numbers. « plus 70 états de page dessinés à part » (`inventaire-des-ecrans.md` line 6); the design has 71 `Etat-*.dc.html` artboards and the registry 71 page states (query: 103 pages, 71 with a dot). | — | In the inventory Claude Doc, « 71 états de page » (or drop the number). Then import and promote. |
| 12 | T-04 | Major | A | D-186, D-190, F-010, F-052, FL-02, FL-08, D-088 | D-190 (`registry.md` line 2907): the blocked account sees the person's posts « absents de son fil, de sa recherche de posts (F-052) », and names F-052 in `impacte`; D-186 says the same for every post. No document that serves posts says it: F-052 « jusqu'à 18 posts visibles … (D-088, D-139) » (line 1276), F-010, FL-02 and FL-08 never cite D-186 or D-190 (search: they appear only in FL-04, FL-07 and the state, data and threat sections), and the threat row « Voir un post ou une story hors de son audience » (`conception-systeme.md` line 2200) cites only the audience. D-088 alone lets a blocked account see the person's « Tout le monde » posts. Stories are covered: D-080 limits them to friends, and a block ends the friendship. | — | In the registry Claude Doc, add « ; ni les posts d'un compte qui l'a bloqué (D-190) » to F-052's and F-010's descriptions; in the flows Claude Doc, the same exclusion in FL-02 and FL-08 with D-190 in their decisions, and D-190 in the threat row of line 2200. Then import and promote. |
| 13 | T-04 | Major | A | D-186, D-190, NFR-X-7 | D-186: « Le serveur le vérifie à chaque requête (NFR-X-7) ». NFR-X-7 (`conception-systeme.md` line 1251) covers « hors de son audience ou de ses amitiés », its test uses « un compte non ami, un ami hors « Amis proches », une session fermée et un compte supprimé », and its sources are « D-024, D-080, D-082, D-088, D-101 »: no blocked account, no D-186 or D-190. A test written from NFR-X-7 would not check the block. | — | In the flows Claude Doc, add to NFR-X-7 « ni rien d'un compte qui l'a bloqué (D-186, D-190) », « un compte bloqué » to its test, and D-186, D-190 to its sources. Then import and promote. |
| 14 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged. F-073 « deux téléphones ouverts en même temps ne comptent qu'une fois (D-105) » (`registry.md` line 1572) and FL-09 « Le temps ne compte qu'une fois (D-105) » (`conception-systeme.md` line 580), without D-147's exception. | — | As in the last report. |
| 15 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged. « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 50, 52), settled by D-131. | — | As in the last report. |
| 16 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged. F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1304), FL-08 « les tendances comptent les posts visibles de leur palette » (`conception-systeme.md` line 532), NFR-X-1's sources (line 1240). | — | As in the last report. |
| 17 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged. E-16 « renvoyé à chaque ouverture tant que le serveur ne l'a pas enregistré (D-095) » (`registry.md` line 1843), SM-E-16 « Renvoyé sans message à chaque ouverture » (`conception-systeme.md` line 1212). | — | As in the last report. |
| 18 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged. « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 435, 619). | — | As in the last report. |
| 19 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 355). | — | As in the last report. |
| 20 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2054), against the canvas order of P-03.b and P-03.c. | — | As in the last report. |
| 21 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 919); the inventory's « Refuser une invitation » row (`inventaire-des-ecrans.md` line 117). | — | As in the last report. |
| 22 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 2942). | — | As in the last report. |
| 23 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 2182) does not say it replaces D-056's text (line 2132). | — | As in the last report. |
| 24 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 119), « Ouvrir le post liké » (`registry.md` line 838). | — | As in the last report. |
| 25 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged. « Un lien de post ouvert sans connexion mène à la connexion (P-01) » in F-019's questions (`registry.md` line 793). | — | As in the last report. |
| 26 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged. « F-050 : règle de l'audience » (`conception-systeme.md` line 222) and « F-050 : agir sur un post suit-il aussi son audience ? » (line 538) still listed as open. | — | As in the last report. |
| 27 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 792), FL-02 « rangée limitée aux amis » (`conception-systeme.md` line 143); D-082's `impacte` does not name F-019. | — | As in the last report. |
| 28 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged. F-010 « Vrais médias à la place des formes générées » (`registry.md` line 632), « vrais médias : à confirmer » (`inventaire-des-ecrans.md` line 69). | — | As in the last report. |
| 29 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Partly fixed: F-036 now reads E-04. E-12 still has a plain « images » field (`registry.md` line 1800), D-086's `impacte` names neither E-12 nor F-036 (line 2286), FL-06 « E-12 (images, … » (`conception-systeme.md` line 374), FL-13 « avec ses images » (line 747). | — | As in the last report, without the F-036 part. |

## Questions for the owner

1. **The edges to the crash-report service (finding 5, class B).**
   - a. Keep the dotted edges: D-151 and D-182 record why no DF reaches N-14. Recommended.
   - b. Add one DF from each app to N-14, with no entity and `sensible: true`.
2. **Numbers the speed NFRs add to D-126 (finding 7, class B).**
   - a. Record them in D-126 or a new decision. Recommended: « au plus » cannot be tested as an absolute.
   - b. One percentile for all four, recorded.
   - c. Keep D-126 absolute and drop the percentiles.
3. **Leftover code in the design (finding 8, class C).**
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
4. **Wording of the support offer (finding 9, class C).**
   - a. « Une heure passée ici. » everywhere. Recommended.
   - b. « Plus d’une heure passée ici. » everywhere.
   - c. Keep both on purpose, noted on F-015.a.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 32 pages and 71 page states, 72 features, 22 variants, 17 entities, 192 decisions, 16 flows, 37 tables, 14 nodes, 84 data flows, 32 contracts with 311 components); the 9 state diagrams and the 27 NFRs are read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from 3d04aba to 42607c2 of `claude_docs/`, `docs/pages/`, `docs/system-design/` and `claude_design/` (`Chat.dc.html`, `Profile.dc.html`, `canvas.json`, the six new artboards), and around it: F-034, F-043, F-052, F-077 to F-079, E-09, D-080, D-088, D-153, D-186, D-190 to D-192, FL-04, FL-07, SM-E-08, SM-E-09, SM-E-10, TB-08 to TB-18, NFR-X-7, NFR-X-14, NFR-X-15, NFR-X-18 to NFR-X-27, the threat model.
- By script: L9-06 (the 82 sensitive flows against the ranges of the threat model: none left out); L10-10's design half (each contract name, up to its first `<`, searched in every `.dc.html`).
- The page contracts written before this branch (P-01 to P-30) were read only through the queries and the L10-10 script; prompt 14 checked them in #105.
- Every finding of the last report was checked again at its lines.
- L6-05: read with `gh run list`; nothing was run.

## Hand-off to the code check
Commit checked: 42607c2. Verdict: not ready. Do not trust `docs/system-design/SM_E_09.tla` until its TLC run in CI is green (#1).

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
| A test for every model-checker failure trace | One trace, settled by D-116. SM_E_09 waits for its CI run (#1) |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 37 tables, TB-01 to TB-37; TB-15.statut now has `bloquee` (D-190) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133) |
