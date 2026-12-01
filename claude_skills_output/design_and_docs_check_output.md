# Top to bottom check · Fake scrolling · 2026-12-01

Documents: commit 825b952 (`main`) plus the uncommitted changes of branch `l10-10-component-names` (D-193 in `claude_docs/registry.md`, D-193 in NFR-X-14's sources in `claude_docs/conception-systeme.md`, a question on C-12-04 in `docs/pages/P-12.yaml`, the canvas's editor runtime `support.js` and `dc-runtime.js`) · Mode: B (database fingerprint aeefa768321412f6, which matches the docs as they are in the working tree, so L0-03 passes; the script stamps the build with 825b952, the commit checked out)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile (iOS and Android share the one mobile design) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01, L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (no drawing changed: of `project/`, only `support.js` changed, the editor runtime; the `.claude-ai.json` hashes of every `.dc.html` are the same; L1-04 passed by query) | 0 | 0 | 0 |
| L2 Raw extraction | passed (unchanged) | 0 | 0 | 0 |
| L3 Registry | passed (every query passed, D-193 included in L3-10; L3-11: D-193 read against NFR-X-14, D-130, D-143: no contradiction; it narrows L10-10 for this app, which rule 6's precedence lets a decision do) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included) | 0 | 0 | 0 |
| L5 Flows | passed (L5-01, L5-06, L5-07 by query; no flow changed) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed; L6-02: SM-E-02, 1 Minor, unchanged; L6-04 not reached: rules are still named after decisions; L6-05 passed: `tla-models.yml` run 46611111485, the push of 825b952 on `main`, concluded « success »; this branch does not touch `docs/system-design/`) | 0 | 0 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed, NFR-X-14 with its new source D-193; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-05 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query; L9-06, L9-07, L9-09 unchanged; L9-08: 1 finding, unchanged) | 0 | 0 | 1 |
| L10 Page contracts | findings (L10-01, L10-03, L10-06, L10-07, L10-12 passed by query, and L10-10's uniqueness half; L10-04, L10-05 not run, one platform; L10-10's design half, now read by D-193's rule: 2 findings, which replace the last report's #4) | 0 | 2 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01, B10-03, B10-04 unchanged; C-12-04's new question changes no component) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-03 by query; B9-01, B9-02, B9-04 unchanged) | 0 | 0 | 0 |
| B8 Data model | passed (B8-03 by query; B8-01, B8-02 unchanged) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed, NFR-X-14's new source is D-193; B7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (unchanged) | 0 | 0 | 0 |
| B5 Flows | passed | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-03: D-193 answers the last report's #4) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since origin/main` (825b952): no ID disappeared; G-04: 2 findings, unchanged; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: 17 findings, unchanged; D-193 reached NFR-X-14, and what it asks of the contracts is #4 and #5) | 0 | 0 | 17 |
| U Traces from the bottom up | passed (unchanged) | 0 | 0 | 0 |

Totals: 0 blocking, 2 major, 24 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since origin/main`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`; read instead, each is defined once.
- L9-06 has no query in `checks.sql`.
- The L10-10 query checks only that names are unique on each page; the design half is read.
- `$TMPDIR` was unset; the query results went to the session's scratchpad instead.

Since the last report (2026-12-01, at 7e61c5b): its #4 (L10-10, Major) is settled by D-193 as the owner chose: the design's `aria-label`s are drafts, so the 122 components the last report counted no longer fail for that reason. Read by D-193's rule (the design's visible words, contained in the contract's name), L10-10 leaves 2 findings: #4, nine names that do not contain the words their element shows, and #5, the components whose words are data or change with their state, which D-193 does not settle and which C-12-04's new question asks about for one button only. Every other finding is still open at the same lines (now #1 to #3, #6 to #26; #19's line moved from 2942 to 2948). Nothing else new.

Leads for the next layers, not findings yet (unchanged):
- The « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt; the app may widen the touch area without changing the drawing.
- D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day. The spec of F-034.a should say whether a cancelled request counts.
- C-09-17 is named after the pseudo (« Plus d'options pour <pseudo> »), C-11-11 after the @ (« … <identifiant> »), as in the design.
- Components with nothing on screen leave `nom_accessible` empty in two ways: null (C-12-12, C-13-11, C-17-22 and 7 more) and `''` (C-20-07, C-21-08, C-22-08, C-23-06). Both read as « no name »; one spelling would be simpler.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged (last report's #1). The diagram has the two moves to « Déconnecté » by FL-16, the table still has no row for them: FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 961) and « Inscription → Déconnecté \| F-005 » (line 968). | — | In the flows Claude Doc, one row per move by FL-16 in SM-E-02's table, and remove those sentences from the F-008 and F-005 rows. Then import and promote. |
| 2 | L7-02 | Minor | A | NFR-X-1 to NFR-X-27 | Unchanged (last report's #2). « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1234), with no decision saying so; the database reads none of them. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 3 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged (last report's #3). `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 1970-1971); no DF reaches N-14. « Les deux pointillés vers N-14 restent hors des flux DF (D-151, D-182) » (line 2220) keeps them on purpose. | — | See question 1. |
| 4 | L10-10 | Major | A | D-193, NFR-X-14, C-01-06, C-27-06, C-12-13, C-28-02, C-32-02, C-17-05, C-22-03, C-22-04, C-22-05 | D-193: « Un élément qui montre des mots à l'écran a un nom qui contient ces mots » (`registry.md`, D-193). Nine elements show fixed words that their contract's name does not contain: C-01-06 « Pas de mot de passe, un code par e-mail » (`P-01.yaml` line 63) / « Pas de mot de passe : on t’envoie un code par e-mail. » (`Login.dc.html` line 45); C-27-06 « Photo et description plus tard » (`P-27.yaml` line 74) / « Photo et description : plus tard, depuis ton profil. » (`Inscription.dc.html` line 47); C-12-13 « Vidéo trop longue » (`P-12.yaml` line 142) / « Vidéo trop longue (1 min max). » (`Compose.dc.html` line 90); C-28-02 « Explication des amis proches » (`P-28.yaml` line 19) / « Coche les amis qui voient ce que tu publies pour « Amis proches ». » (`Compose.dc.html` line 241); C-32-02 « Ce que fait un blocage » (`P-32.yaml` line 19) / « Ils ne peuvent pas te trouver, te demander en ami ni voir tes posts et tes stories. Ils ne savent pas que tu les as bloqués. » (`Profile.dc.html` line 235); C-17-05 « Compteurs du profil » (`P-17.yaml` line 52) / « 12 posts · 48 amis · 1 204 likes » (`Profile.dc.html` line 42); C-22-03 « Temps passé ici » (`P-22.yaml` line 30) / « … passées ici » under the ring (`Profile.dc.html` line 280); C-22-04 « Temps restant avant de pouvoir soutenir » (`P-22.yaml` line 41) / « encore {{minutesLeft}} min » (`Profile.dc.html` line 286); C-22-05 « Offre de soutien » (`P-22.yaml` line 52) / « 1,99 € », « un seul paiement » (`Profile.dc.html` lines 291 to 295). Read on all 311 components: 273 pass because their element shows no words (icons, images, lists, the 39 « Grisage » and « Temps d'utilisation », the 14 unnamed timers) or because their name contains the words shown, and #5 holds the other 29. | — | In `docs/pages/` (written in the repo), give these nine `nom_accessible` the words shown, with `<…>` for the numbers as the contracts already do for `<pseudo>`: for example C-01-06 « Pas de mot de passe : on t'envoie un code par e-mail. », C-17-05 « <n> posts, <n> amis, <n> likes », C-22-04 « encore <n> min ». Then `registry_db.py check`. |
| 5 | L10-10 | Major | B | D-193, C-12-04, C-03-17, C-03-18, C-03-19, C-03-21, C-16-10, C-16-11, C-16-12, C-16-13, C-30-08, C-30-09, C-08-08, C-09-03, C-10-05, C-17-03, C-17-04, C-17-06, C-17-08, C-31-01, C-06-03, C-12-03, C-13-05, C-13-06, C-13-07, C-26-03, C-21-10, C-23-03, C-01-02, C-01-05 | D-193 does not say whether « les mots » include words that are data or that change with the element's state, and the owner asks it for one button only: C-12-04 « Choisir un album » shows « Récents » (`Compose.dc.html` line 53), with the question « son nom accessible doit-il le contenir … (D-193) ? » (`P-12.yaml` line 53). The same question decides 28 more components. Data shown: pseudo, @, légende, description (C-03-17, C-03-18, C-16-10, C-16-11, C-30-08, C-30-09, C-09-03, C-10-05, C-17-03, C-17-04, C-17-06, C-31-01); a conversation's preview and time (C-08-08); a collection's name and « enregistré » (C-06-03, `Main.dc.html` line 779); numbers (C-12-03 « 2/3 », C-21-10, C-26-03 « Aucun ami proche »); the value next to a label (C-13-05 to C-13-07, `Compose.dc.html` lines 131 to 145); the theme names « Noir », « Orange », « Rouge » (C-23-03); a toast's message (C-03-21, C-16-13 « Lien copié. », « Partagé. »…); the timer's line « Cycle 3/10 · 20 % de gris · encore … » (C-17-08, `Profile.dc.html` line 588). Words that change with the state: C-03-19 and C-16-12 « plus » show « moins » once open (their `etats`); C-01-02 shows « Connexion avec Google… » (P-01.a) and C-01-05 « Envoi du code… » (P-01.d) (`inventaire-des-ecrans.md` lines 34, 37). | — | See question 2. Then either the contracts or the question on C-12-04 change; a question about the whole app goes in `docs/questions.md` (CLAUDE.md), which does not exist yet. |
| 6 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged (last report's #5). D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2523), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1271-1274). | — | See question 2. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged (last report's #6). `Main.dc.html` still holds a story player nothing opens (line 319 `<sc-if value="{{storyOn}}"`) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 570) and `usageHint` (line 664), never shown. | — | See question 3. |
| 8 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged (last report's #7). « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 9 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged (last report's #8). D-137 (`registry.md` line 2589) says « amis et notifications (FL-04) »; the table it points to says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1319), and differs too for connexion, médias and minuteur. The table is the detail, so it is probably right. | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 10 | T-04 | Minor | A | D-186, D-190, FL-02, FL-08, F-009 | Unchanged (last report's #9). F-052 (`registry.md` line 1276) and NFR-X-7 (`conception-systeme.md` line 1251, with « un compte bloqué » in its test) now carry the block, so the rule has a tested home. The flows that serve posts still do not cite it: FL-02's decisions (line 78) and FL-08's (line 483) name neither D-186 nor D-190; FL-08's edge case « Post hors de son audience … (D-088, D-089) » (line 517) and the API rows « Recherche » (line 1297) and « Fil … Compose les posts selon l'audience » (line 1299) name only the audience; F-009 « Faire défiler le fil » (`registry.md` line 595) says nothing. | — | In the flows Claude Doc, add « ni ceux d'un compte qui l'a bloqué (D-190) » to FL-08's line 517 and to the « Fil » and « Recherche » rows of the API table, and D-190 to FL-02's and FL-08's decisions. Then import and promote. |
| 11 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged (last report's #10). F-073 « deux téléphones ouverts en même temps ne comptent qu'une fois (D-105) » (`registry.md` line 1572) and FL-09 « Le temps ne compte qu'une fois (D-105) » (`conception-systeme.md` line 580), without D-147's exception. | — | In the registry Claude Doc, end F-073's description « …(D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) »; in the flows Claude Doc, the same in FL-09 line 580. Then import and promote. |
| 12 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged (last report's #11). « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 50, 52), settled by D-131. | — | In the inventory Claude Doc, « vérifié par le serveur (D-131) » and « Nouvel envoi du code, qui remplace le précédent (D-131) ». Then import and promote. |
| 13 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged (last report's #12). F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1304), FL-08 « les tendances comptent les posts visibles de leur palette » (`conception-systeme.md` line 532), NFR-X-1's sources (line 1240). | — | In the registry Claude Doc, F-053.a « … et 3 bandes de couleur (ce qu'elles montrent est ouvert dans F-053, D-139) »; in the flows Claude Doc, end line 532 with « ; depuis D-139, ce que compte ce nombre est ouvert dans F-053 », and add D-139 and D-151 to NFR-X-1's sources; in the inventory, note on P-15 « la maquette classe par palette ; l'appli cherche par graine (D-139) ». Then import and promote. |
| 14 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged (last report's #13). E-16 « renvoyé à chaque ouverture tant que le serveur ne l'a pas enregistré (D-095) » (`registry.md` line 1843), SM-E-16 « Renvoyé sans message à chaque ouverture » (`conception-systeme.md` line 1212). | — | In the registry Claude Doc, E-16 « … renvoyé par FL-12 tant que le serveur ne l'a pas enregistré (D-095, D-112) » and E-16 in D-112's `impacte`; in the flows Claude Doc, SM-E-16 « Renvoyé sans message par FL-12 jusque-là (D-095, D-112) ». Then import and promote. |
| 15 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged (last report's #14). « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 435, 619). | — | In the flows Claude Doc, both cells « E-04 (graine ; algorithme choisi par le serveur, D-086, D-119) », « ; graine de l'ancienne photo effacée (D-125) » in FL-11's, and D-122, D-125 in its decisions. Then import and promote. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged (last report's #15). « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 355). | — | In the inventory Claude Doc, « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged (last report's #16). D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2054), against the canvas order of P-03.b and P-03.c. | — | Reword D-040 in the registry Claude Doc: « lettrés dans l'ordre du canvas, sauf P-03.b et P-03.c, groupés par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged (last report's #17). F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 919); the inventory's « Refuser une invitation » row (`inventaire-des-ecrans.md` line 117). | — | In the registry Claude Doc, add to F-028 `etats_ui` « mêmes états pour Refuser (F-028.a), par analogie (D-042) », and the same note in the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged (last report's #18). « P-16 sans actions en variante » (`registry.md` line 2948, was 2942: D-193 adds 6 lines above it). | — | In the registry Claude Doc, end the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged (last report's #19). D-066 (`registry.md` line 2182) does not say it replaces D-056's text (line 2132). | — | In the registry Claude Doc, add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged (last report's #20). « Voir le post liké » (`inventaire-des-ecrans.md` line 119), « Ouvrir le post liké » (`registry.md` line 838). | — | « Voir le post concerné \| Miniature carrée à droite de chaque notification » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 22 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged (last report's #21). « Un lien de post ouvert sans connexion mène à la connexion (P-01) » in F-019's questions (`registry.md` line 793). | — | Remove that line from F-019's questions in the registry Claude Doc. Then import and promote. |
| 23 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged (last report's #22). « F-050 : règle de l'audience » (`conception-systeme.md` line 222) and « F-050 : agir sur un post suit-il aussi son audience ? » (line 538) still listed as open. | — | In the flows Claude Doc, end both lines « ; réglé depuis : qui le voit (D-088), agir dessus (D-138) ». Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged (last report's #23). F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 792), FL-02 « rangée limitée aux amis » (`conception-systeme.md` line 143); D-082's `impacte` does not name F-019. | — | Remove F-019's question or turn it into « amis seulement (D-082) », add F-019 to D-082's `impacte`, drop « rangée limitée aux amis » from FL-02's list. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged (last report's #24). F-010 « Vrais médias à la place des formes générées » (`registry.md` line 632), « vrais médias : à confirmer » (`inventaire-des-ecrans.md` line 69). | — | Reword F-010's question « Art généré à partir de la graine de chaque photo (D-086, D-119) : voir F-042 », or remove it; in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Unchanged (last report's #25). Partly fixed earlier: F-036 now reads E-04. E-12 still has a plain « images » field (`registry.md` line 1800), D-086's `impacte` names neither E-12 nor F-036 (line 2286), FL-06 « E-12 (images, … » (`conception-systeme.md` line 374), FL-13 « avec ses images » (line 747). | — | In the registry Claude Doc, E-12 « images (médias E-04 : graine, algorithme choisi par le serveur, D-086, D-119) », and E-12, F-036 in D-086's `impacte`; in the flows Claude Doc, FL-06 step 2 « E-12 (médias E-04, … » and FL-13 step 2 « … avec ses médias (E-04) et sa liste « vue par » ». Then import and promote. |

## Questions for the owner

1. **The edges to the crash-report service (finding 3, class B).**
   - a. Keep the dotted edges: D-151 and D-182 record why no DF reaches N-14. Recommended.
   - b. Add one DF from each app to N-14, with no entity and `sensible: true`.
2. **Which words D-193 asks the name to contain (finding 5, class B; it answers C-12-04's question too).**
   - a. Only the fixed words of the element's label in its normal state; data (pseudo, légende, numbers, album or collection name, chosen value, a toast's message) and the words of a passing state are not in the name.
   - b. The fixed words in every state: an element whose words change with its state has a name per state, listed in its `etats` (« plus » then « moins », « Envoi du code… »); data stays out of the name, so C-12-04 keeps « Choisir un album ». Recommended: it is what a screen-reader user who hears the words on screen expects (WCAG 2.5.3, the label in the name), and it keeps names stable for the Maestro tests (D-143).
   - c. Every word shown, data included, written with `<…>` in the contract (« Choisir un album, <album> », « <pseudo> », « Lien copié. »).
3. **Numbers the speed NFRs add to D-126 (finding 6, class B).**
   - a. Record them in D-126 or a new decision. Recommended: « au plus » cannot be tested as an absolute.
   - b. One percentile for all four, recorded.
   - c. Keep D-126 absolute and drop the percentiles.
4. **Leftover code in the design (finding 7, class C).**
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
5. **Wording of the support offer (finding 8, class C).**
   - a. « Une heure passée ici. » everywhere. Recommended.
   - b. « Plus d’une heure passée ici. » everywhere.
   - c. Keep both on purpose, noted on F-015.a.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 32 pages and 71 page states, 72 features, 22 variants, 17 entities, 193 decisions, 16 flows, 37 tables, 14 nodes, 84 data flows, 32 contracts with 311 components); the 9 state diagrams and the 27 NFRs are read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from 825b952 to the working tree (D-193, NFR-X-14's sources, C-12-04's question, the canvas's `support.js`, the import dates), and around it NFR-X-14, D-130, D-143.
- L10-10's design half, on all 311 components: a script matched each `nom_accessible` against the design's visible text (text nodes, not `aria-label`s, per D-193); the 164 it could not match were read one by one in the `.dc.html` files and their scripts (the labels built in JavaScript, such as `moreLabel`, `shareLabel`, `act.cta`, `timerLine`). Visually hidden `<label>`s count as not visible; a field's placeholder counts as visible only when the field has no visible label.
- Every finding of the last report was checked again at its lines.
- L6-05: read with `gh run list` (run 46611111485 on `main`); nothing was run locally.
- The layers no change reached keep the last report's reading (L8-05, L9-06, B10, B9, B8, U); their queries were run again.

## Hand-off to the code check
Commit checked: 825b952 plus the branch's uncommitted docs changes listed at the top. Verdict: ready for the code check. No document has an open Blocking finding.

There is little for the code checker to verify yet: no feature is at step 10, and there is no code.

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 32 pages |
| A test identifier for every component of such a feature | None yet; the 32 contracts hold 311 components |
| A contract file for every data flow between an app and the server | None yet: no feature at step 10. 44 such flows exist, DF-10 to DF-53 |
| A job folder for every background flow that is built | Five server jobs: FL-13 to FL-17; one phone job: FL-12 |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec. NFR-X-1 to NFR-X-27 each name a test |
| A screenshot for every visible criterion per platform | None: no proof block. The `app` command is Maestro (D-143), which finds each element by the contract's `nom_accessible` (D-193) |
| A test for every model-checker failure trace | One trace, settled by D-116. The last CI run (46611111485) found none |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 37 tables, TB-01 to TB-37; TB-15.statut has `bloquee` (D-190) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133) |
