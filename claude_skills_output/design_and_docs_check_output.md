# Top to bottom check · Fake scrolling · 2026-12-02

Documents: commit dbca7ac (branch `prompt8-findings-28-30`, worktree, no uncommitted change): the registry import at rev 676 (D-201 to D-210, F-080, F-081, E-18, P-33, P-34, P-03.g), the inventory at rev 205, « Conception système » at rev 437, `docs/pages/P-33.yaml`, `P-34.yaml` and the changed `P-01.yaml`, `P-03.yaml`, `P-21.yaml`, the 13 new artboards and the 9 changed ones · Mode: B (database rebuilt from the docs at dbca7ac, fingerprint e77a903da382bd33, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197), with pages of its own on each phone where they differ (D-202): P-01 and its states and P-12.b on iPhone, P-33 and its states and P-12.c on Android (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01, L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01: D-202 is the decision that gives each phone its own screens where they differ, P-01 / P-33 and P-12.b / P-12.c; L1-02: P-34 draws its creation, error and success states, and D-206 says why F-080's loading and error are not drawn; L1-03: every file of `claude_design/` matches the hash `.claude-ai.json` recorded when it was published on 2026-12-02, and its `round` lists the 13 new artboards as « added »; L1-04 passed by query: D-201's and D-202's flags are cleared) | 0 | 0 | 0 |
| L2 Raw extraction | passed (the inventory rows of P-33, P-34 and P-03.g match their artboards) | 0 | 0 | 0 |
| L3 Registry | passed (every query passed; L3-11: D-201 replaces D-171 and D-202 replaces D-198, each marked « Remplacée par »; D-203 and D-208 complete D-175 and D-174 without contradicting them; see #33 for D-197; L3-14: every element of the 13 new artboards is F-080's, F-081's, F-024's or F-073's, or the page's) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included; how iOS and Android differ is read under L1-01 and T-04) | 0 | 0 | 0 |
| L5 Flows | findings (L5-01, L5-06, L5-07 by query; FL-01 covers P-33 and P-34, FL-16 gains step 5 for the passkey challenges (L5-05); L5-02: 1 finding, #31) | 0 | 1 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed: E-18 only exists then is erased, and SM-E-02 gains F-080's move; L6-02: SM-E-02, 1 Minor, unchanged; L6-04 not reached: rules are still named after decisions; L6-05 passed: `tla-models.yml` run 46611111485 on `main` concluded « success », and nothing in `docs/system-design/` changed since) | 0 | 0 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed for NFR-X-28 and NFR-X-29; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-03: every field of E-18 and E-02's new « défi » has its column in TB-38 or TB-39; L8-05 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query; L9-06: DF-85 to DF-88 are `sensible: true` and the threat model covers them and N-15; L9-07, L9-09 unchanged; L9-08: 1 finding, unchanged) | 0 | 0 | 1 |
| L10 Page contracts | findings (L10-01, L10-03, L10-06, L10-07, L10-12 by query, and L10-10's uniqueness half; L10-04, L10-05 not run, one platform; L10-10's design half: the names of C-01-07, C-33-01 to C-33-06, C-34-01 to C-34-03 and C-03-30 match their artboards; L10-11: F-080's « désactivé » is drawn on P-01.a, P-01.d, P-33.a, P-33.d; L10-02: 1 finding, #36) | 0 | 1 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01: C-03-30 is drawn on `Etat-P34-cle-creee.dc.html`, the others on `LoginAndroid.dc.html` and `CleAcces.dc.html`; B10-03: P-34's entry condition comes from FL-01, D-201, D-205; B10-04 passed) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-03 by query; B9-01: DF-85 to DF-88 are triggered by F-080 and F-081; B9-02: N-15 comes from D-201; B9-04 passed) | 0 | 0 | 0 |
| B8 Data model | passed (B8-03 by query; B8-01: TB-38 stores E-18, TB-39 E-02, both from D-201; B8-02 passed) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed: NFR-X-28 from D-201, NFR-X-29 from D-175, D-203, D-208; B7-02: 2 findings, #6 unchanged and #38 new) | 0 | 0 | 2 |
| B6 Entity states and TLA+ | passed (F-080's move into Session ouverte comes from D-201) | 0 | 0 | 0 |
| B5 Flows | passed (the new FL-01 rows follow the links drawn: the key button to P-03, Google, Apple, « Se connecter » and « Créer mon compte » to P-34, « Plus tard » to P-03; see #35 for what is not drawn) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-03: D-201 to D-208 answer the owner's sign-in review; D-209 and D-210 answer findings #28 to #30 of the last report) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged; P-33 and P-34 are wanted by D-202 and D-205) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since 266e772` and with `--since origin/main` (605a50d): DF-62 and DF-63 are in `ids_retires` with D-202; G-04: 3 findings, #8 and #9 unchanged, #37 new; G-05: the queries above) | 0 | 0 | 3 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: #27 to #30 are settled; 17 findings unchanged, and 4 new for D-200, D-202: #32 to #35) | 0 | 1 | 20 |
| U Traces from the bottom up | passed (U-01: TB-38 and TB-39 reach P-01, P-33, P-34 and FL-16; U-03: F-080's move is triggered by C-01-07 and C-33-02) | 0 | 0 | 0 |

Totals: 0 blocking, 3 major, 29 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since 266e772` and `--since origin/main`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- Wider than last time: the registry has no field for « iPhone only » or « Android only ». Now 16 pages and states belong to one phone: P-01, P-01.a to P-01.f and P-12.b (iPhone), P-33, P-33.a to P-33.f and P-12.c (Android). Their names say it, and so does D-202; `plateforme` stays `mobile` (D-197). No query can tell them apart, so the check reads them. The contracts give a hint: a component of P-01 cites only the iOS app's flows, a component of P-33 only the Android app's.
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`. They were read instead, and each is defined once.
- L9-06 has no query in `checks.sql`.
- The L10-10 query checks only that names are unique on each page. The design half is read.
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.
- The first `check` reported « built from the docs at commit 605a50d »: the database had been built before dbca7ac with the same fingerprint. A `build` stamped it dbca7ac. Nothing differs.

Since the last report (2026-12-01, at 266e772 with the changes merged as bf20406): 605a50d (#116, #117) added passkeys and an Android sign-in page (D-201 to D-208: F-080, F-081, E-18, TB-38, TB-39, N-15, DF-85 to DF-88, NFR-X-28, NFR-X-29, P-33 and its six states, P-34 and its two states, P-03.g; DF-62 and DF-63 retired). dbca7ac carried D-197, D-199 and D-200 into the documents and recorded D-209 and D-210.
- Settled: #27 (D-202 removes Apple from Android, so DF-62 and DF-63 are retired and N-10 is « iPhone seulement »), #28 (F-001's question removed and D-209 in its states; F-044's question, the inventory lines 26 and 315, and FL-01 lines 40 and 79 rewritten), #29 (inventory line 315), #30 (F-005's description, `registry.md` line 569). Question 5 is settled by D-202.
- Every other finding is still open (#1 to #3, #6 to #26, numbered as before). Each was found again, word for word, at the new line numbers given below.
- Eight new findings, #31 to #38. Three are Major: #31, FL-11 does not erase the passkeys (D-208); #32, D-202's rule for Apple relay addresses is not carried into D-177, FL-01, TB-02 and the threat model; #36, an inventory element of P-34 has no component. Two questions are new: 6 and 7.

Leads for the next layers, not findings yet:
- Settled since the last report: P-12.b is named « (iPhone) », and F-058's question is answered by D-210.
- New: `LoginAndroid.dc.html` and `CleAcces.dc.html` sit in the top row of the canvas at x 3290 and 3760, past `Profile.dc.html` (x 1880), with an empty column between; `Login.dc.html` is at x -940. P-33's states sit after P-32's (y 11040, 12004). Their `order` is right.
- New: F-004's « Pas de mot de passe : on t’envoie un code par e-mail. » is still true, but now sits under the code, the third way in after the key and Google. Its wording is the owner's to keep or change.
- New: F-080 and F-081 exist on both phones, so at step 10 their proofs are `<criterion>.ios.png` and `<criterion>.android.png`. P-01's are `.ios.png` only, P-33's `.android.png` only.
- New: FL-11's step 8a' writes E-02 only, while F-076 lists E-02, E-14 and E-18. E-18 is #31. E-14 (the timer kept on the phone, erased at sign-out) was already missing before D-208.
- Unchanged: P-12.c sits at the end of the canvas, not beside P-12.b.
- Unchanged: P-12.c exists on Android only, so its proof, at step 10, is `<criterion>.android.png` alone.
- Unchanged: the « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt.
- Unchanged: D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day. The spec of F-034.a should say whether a cancelled request counts.
- Unchanged: components with nothing on screen leave `nom_accessible` empty in two ways, null and `''`.
- Unchanged: a YAML comment in `P-09.yaml` line 119 quotes « en train d'écrire » with a straight apostrophe; not a screen text.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 31 | L5-02 | Major | A | FL-11, F-076, F-063, E-18, D-208 | New. F-076 writes `entites: [E-02, E-14, E-18]` (`registry.md` line 1668) and F-063 lists E-18 (line 1506), and D-208 erases the passkeys with « Déconnecter tous les appareils ». FL-11's step 8a' writes only « E-02 (toutes les sessions du compte fermées, sur tous les téléphones, D-174) » (`conception-systeme.md` line 634), step 8b « E-01 à E-12, E-14, E-15, E-16 » (line 635), and FL-11's decisions (line 612) do not name D-208. SM-E-02 (line 982) and NFR-X-29 already say it. | — | In the flows Claude Doc, step 8a' writes « E-02 (…, D-174), E-18 (toutes les clés d'accès du compte effacées, D-208) », step 8b adds E-18 to the entities erased, and D-208 joins FL-11's decisions. Then import and promote. |
| 32 | T-04 | Major | A | D-202, D-177, FL-01, TB-02, F-007 | New. D-202: « Complète D-177 : le code par e-mail envoyé à l'adresse de relais Apple d'un compte (…@privaterelay.appleid.com), qu'Apple fait suivre, ouvre ce compte » (`registry.md` line 3074). D-177 still says only « Une adresse de relais Apple (…) ne relie jamais : ce compte Apple garde son propre compte » (line 2924), with no note. FL-01 says « Le même compte s'ouvre ; une adresse de relais Apple ne relie jamais » (`conception-systeme.md` line 50), and the threat model says the same (line 2242). TB-02 gives an e-mail row to « une adresse vérifiée (…) quel que soit le moyen (D-177) » and keeps the relay in `adresse_email` « pour l'alerte (D-175) » (line 1382). Nothing says how F-007 finds the Apple account from its relay address. Read as written, a code sent to it finds no account and opens P-27. | — | In the registry Claude Doc, end D-177 with « Complétée par D-202 : un code envoyé à l'adresse de relais ouvre le compte Apple qui l'a ». In the flows Claude Doc, FL-01 line 50 gets « ; un code envoyé à l'adresse de relais d'un compte Apple ouvre ce compte (D-202) ». TB-02's `raison` says where F-007 finds it, for example « une adresse de relais Apple a aussi sa ligne e-mail, pour son seul compte (D-202) ». Then import and promote. |
| 36 | L10-02 | Major | A | P-34, F-081 | New. The inventory lists « Voir l'Accueil derrière » on P-34, « Le fil assombri sous le panneau », data « Fil du jour » (`inventaire-des-ecrans.md` line 732). `docs/pages/P-34.yaml` has no component for it and no comment saying why: its only comment is about C-34-05 (F-073). No other panel lists the page behind it. | — | Either remove the row from the inventory (the feed behind is P-03's), or add a comment above C-34-01 in `P-34.yaml`: « le fil derrière est celui de P-03 ; aucun composant ici ». Then import and promote if the inventory changes. |
| 1 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged. FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 973, was 961) and « Inscription → Déconnecté \| F-005 » (line 981, was 968). | — | In the flows Claude Doc, one row per move by FL-16 in SM-E-02's table, and remove those sentences from the F-008 and F-005 rows. Then import and promote. |
| 2 | L7-02 | Minor | A | NFR-X-1 to NFR-X-29 | Unchanged. « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1247, was 1234), with no decision saying so. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 3 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged. `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 2016-2017, were 1970-1971); no DF reaches N-14. | — | See question 1. |
| 6 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged. D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2618, was 2528), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1286-1289, were 1271-1274). | — | See question 2. |
| 38 | B7-02 | Minor | B | NFR-X-28, D-201 | New. NFR-X-28 asks for a « défi de 32 octets tiré au hasard » (`conception-systeme.md` line 1277) and cites only D-201, which says « défi tiré au hasard, à usage unique et valable 5 min » with no size (`registry.md` line 3068). | — | See question 7. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 570) and `usageHint` (line 664), never shown. | — | See question 3. |
| 8 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged. « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 9 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged. D-137 (`registry.md` line 2684, was 2594) says « amis et notifications (FL-04) »; the table it points to says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1334, was 1319). | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 37 | G-04 | Minor | A | P-34 | New. The registry names P-34 « Proposition de clé d'accès » (`registry.md` line 469), as does `docs/pages/P-34.yaml` line 2; the inventory heads it « P-34 Accueil — panneau Proposition de clé d'accès » (`inventaire-des-ecrans.md` line 726). It is the only page whose two names differ, and the other panels over the feed are named « Accueil — panneau … » in the registry too (P-04). | — | In the registry Claude Doc and `P-34.yaml`, « Accueil — panneau Proposition de clé d'accès », or the inventory's heading shortened. Then import and promote. |
| 10 | T-04 | Minor | A | D-186, D-190, FL-02, FL-08, F-009 | Unchanged. FL-02's decisions (`conception-systeme.md` line 88, was 78) and FL-08's (line 493, was 483) name neither D-186 nor D-190; FL-08 line 527 and the API rows lines 1312, 1314 name only the audience; F-009 (`registry.md` line 643, was 599) says nothing. | — | In the flows Claude Doc, add « ni ceux d'un compte qui l'a bloqué (D-190) » to FL-08's line 527 and to the « Fil » and « Recherche » rows, and D-190 to FL-02's and FL-08's decisions. Then import and promote. |
| 11 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged. F-073 (`registry.md` line 1620, was 1577) and FL-09 (`conception-systeme.md` line 590, was 580) say the time counts once (D-105), without D-147's exception. | — | End both with « …(D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) ». Then import and promote. |
| 12 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged. « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 51, 53, were 50, 52). | — | In the inventory Claude Doc, « vérifié par le serveur (D-131) » and « Nouvel envoi du code, qui remplace le précédent (D-131) ». Then import and promote. |
| 13 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged. F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1353, was 1309), FL-08 line 542 (was 532), NFR-X-1's sources (line 1253, was 1240). | — | As in the last report: F-053.a, FL-08 line 542 and NFR-X-1's sources say D-139 left this open in F-053; note on P-15 in the inventory. Then import and promote. |
| 14 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged. E-16 (`registry.md` line 1928, was 1848), SM-E-16 (`conception-systeme.md` line 1225, was 1212). | — | In the registry Claude Doc, E-16 « … renvoyé par FL-12 … (D-095, D-112) » and E-16 in D-112's `impacte`; in the flows Claude Doc, SM-E-16 the same. Then import and promote. |
| 15 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged. « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 445, 629, were 435, 619). | — | « E-04 (graine ; algorithme choisi par le serveur, D-086, D-119) », « ; graine de l'ancienne photo effacée (D-125) » in FL-11's, and D-122, D-125 in its decisions. Then import and promote. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 358, was 356). | — | « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2149, was 2059). | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b et P-03.c, groupés par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 967, was 923); inventory line 119 (was 117). | — | Add « mêmes états pour Refuser (F-028.a), par analogie (D-042) » to F-028 and the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3149, was 2995). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 2277, was 2187) does not say it replaces D-056's text (line 2227, was 2137). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 121, was 119), « Ouvrir le post liké » (`registry.md` line 886, was 842). | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 22 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged. F-019's question « Un lien de post ouvert sans connexion mène à la connexion (P-01) » (`registry.md` line 841, was 797). | — | Remove it. Then import and promote. |
| 23 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged. « F-050 : règle de l'audience » (`conception-systeme.md` line 232, was 222) and line 548 (was 538) still listed as open. | — | End both « ; réglé depuis : qui le voit (D-088), agir dessus (D-138) ». Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 840, was 796), FL-02 line 153 (was 143); D-082's `impacte` does not name F-019. | — | Settle F-019's question with D-082, add F-019 to D-082's `impacte`, drop « rangée limitée aux amis » from FL-02. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 680, was 636), inventory line 70 (was 69). | — | Reword or remove F-010's question (D-086, D-119); in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Unchanged. E-12's plain « images » field (`registry.md` line 1885, was 1805), D-086's `impacte` (line 2381, was 2291), FL-06 line 384 (was 374), FL-13 line 757 (was 747). | — | E-12 « images (médias E-04 …, D-086, D-119) », E-12 and F-036 in D-086's `impacte`, « médias (E-04) » in FL-06 and FL-13. Then import and promote. |
| 33 | T-04 | Minor | A | D-197, D-202, D-198, P-33 | New. D-202 « Remplace D-198 et précise D-197 » (`registry.md` line 3074), and D-171 and D-198 now end with « Remplacée par … ». D-197 has no such note and still reads « Une page n'a une version Android que là où (…) : P-12.c (D-199) » and lists among Android's system windows « la page Apple dans le navigateur (F-001.a, D-198) » (line 3044). Both are untrue since D-202: P-33 and its states are Android's too, and Apple is not on Android. | — | In the registry Claude Doc, end D-197's `choix` with « Précisée par D-202 : P-01 et ses états ont aussi leur version Android, P-33 ; Apple n'est plus sur Android ». Then import and promote. |
| 34 | T-04 | Minor | A | D-202, P-01, P-33 | New. D-202 makes P-33 Android's sign-in page (`registry.md` line 3074); only FL-01 says so in general (« Sur Android, P-33 remplace P-01 », `conception-systeme.md` line 32). Every other way back to sign-in names P-01 alone: F-063, F-071, F-076's states (`registry.md` lines 1511, 1596, 1671); FL-01's entries and P-02's and P-27's returns (`conception-systeme.md` lines 14-16, 43, 62); FL-11 (lines 633-635, 659, 662, 667); SM-E-02's « Déconnecté (P-01) » (line 936); FL-05's never-greyed pages « P-01, P-02 et P-27 » (lines 320, 343); the inventory (lines 48, 517, 518, 605); the contracts' comments and states (`P-02.yaml` line 5 « saisie sur P-01 (C-01-05, F-003) », `P-27.yaml` lines 5 and 72, `P-21.yaml` lines 39 and 108). | — | In the registry Claude Doc, end D-202's `choix` with « Partout où un document renvoie à la connexion (P-01), Android ouvre P-33 », and add P-33 to FL-05's never-greyed pages. In the repo, `P-02.yaml` line 5 becomes « saisie sur P-01 (C-01-05) ou P-33 (C-33-05) », and `P-27.yaml` line 5 the same for F-001. Then import and promote. |
| 35 | T-04 | Minor | B | D-200, P-33, P-34, F-081, F-005 | New. D-200 (`registry.md` line 3062) predates P-33 and P-34. It sends the Android back to the page's « flèche retour, « Annuler » ou « Fermer » », brings a main page back to P-03, and quits from P-03 and P-29. P-33 has none of those and no session for P-03. P-34 has only « Créer une clé d’accès » and « Plus tard » (`P-34.yaml`). Its artboard draws a drag handle (`CleAcces.dc.html` line 63) and a dimmed backdrop (line 61) with no action, while every other panel closes on « tap sur le fond assombri » (`inventaire-des-ecrans.md` lines 115 to 669). | — | See question 6. |

## Questions for the owner

1. **The edges to the crash-report service (finding 3, class B).**
   - a. Keep the dotted edges: D-151 and D-182 record why no DF reaches N-14. Recommended.
   - b. Add one DF from each app to N-14, with no entity and `sensible: true`.
2. **Numbers the speed NFRs add to D-126 (finding 6, class B).**
   - a. Record them in D-126 or a new decision. Recommended: « au plus » cannot be tested as an absolute.
   - b. One percentile for all four, recorded.
   - c. Keep D-126 absolute and drop the percentiles.
3. **Leftover code in the design (finding 7, class C).**
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
4. **Wording of the support offer (finding 8, class C).**
   - a. « Une heure passée ici. » everywhere. Recommended.
   - b. « Plus d’une heure passée ici. » everywhere.
   - c. Keep both on purpose, noted on F-015.a.
5. **How Apple's sign-in travels on Android (finding 27).** Settled by D-202: Apple is on the iPhone only.
6. **Leaving P-33 and P-34 other than by their buttons (finding 35, class B).**
   - a. On P-33, the Android back quits the app, as on P-03 and P-29. On P-34, the back, a tap on the dimmed feed and a swipe down on the handle each do what « Plus tard » does. Recommended: it is what each gesture does on the other panels, and the offer still comes back at the next sign-in without a key.
   - b. P-33 as in a. P-34 closes only by its buttons: the back does nothing there, and the handle is removed from the design.
   - c. P-33 as in a. On P-34, the back does « Plus tard », but the backdrop and the handle do nothing.
7. **The size of the passkey challenge (finding 38, class B).**
   - a. Record « 32 octets » in D-201. Recommended: WebAuthn asks for at least 16, and 32 is the usual choice.
   - b. NFR-X-28 asks for « au moins 16 octets, comme le demande WebAuthn » and cites the standard as its source.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 34 pages and 81 page states, 74 features, 22 variants, 18 entities, 210 decisions, 16 flows, 39 tables, 15 nodes, 86 data flows, 34 contracts with 324 components). The 9 state diagrams and the 29 NFRs were read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from bf20406 (the last report's documents, merged) to dbca7ac for `registry.md`, `inventaire-des-ecrans.md`, `conception-systeme.md` and `docs/pages/`. Also read: `P-33.yaml` and `P-34.yaml`, and the 13 new artboards. `LoginAndroid.dc.html` and the six P-33 states were compared with `Login.dc.html` and the P-01 states line by line: they differ only in their title and the missing Apple button. P-34's three states and `CleAcces.dc.html` were read for their text. The changed `Login.dc.html`, `Code.dc.html`, `Inscription.dc.html` and the six P-01 states were checked for where each link goes and for the key button's state.
- `canvas.json`: 92 boards, the same 92 in `order`. 81 `Etat-*` artboards, as the inventory says. The hashes of `.claude-ai.json` match every file.
- T-04 for D-201 to D-210: every ID in their `impacte` was read. Every document naming P-01, Apple's relay, passkeys, D-171, D-197, D-198, DF-62 or DF-63 was searched (`registry.md`, `inventaire-des-ecrans.md`, `conception-systeme.md`, `docs/pages/`).
- Every finding of the last report was found again: a script matched each quoted line of bf20406 to its line at dbca7ac. #27 to #30 were checked against their fixes.
- L6-05: read with `gh run list` (run 46611111485 on `main`). `docs/system-design/` has no change since 266e772. Nothing was run locally.
- The layers no change reached keep the last report's reading (L8-05, L9-07, L9-09, U-02); their queries were run again.

## Hand-off to the code check
Commit checked: dbca7ac in the worktree of branch `prompt8-findings-28-30`, with no uncommitted change. Verdict: ready for the code check. No document has an open Blocking finding. Until #32 is fixed, the code checker should not trust how F-007 finds an Apple account from its relay address (D-177 against D-202, TB-02). Until #31 is fixed, it should not trust FL-11 for what « Déconnecter tous les appareils » and the account deletion erase; F-076, F-063, SM-E-02 and NFR-X-29 have it right.

There is little for the code checker to verify yet: no feature is at step 10, and there is no code.

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 34 pages. P-01 is the iPhone's sign-in, P-33 Android's (D-202) |
| A test identifier for every component of such a feature | None yet; the 34 contracts hold 324 components |
| A contract file for every data flow between an app and the server | None yet: no feature at step 10. 44 such flows exist, DF-10 to DF-53. DF-85 to DF-88 go between the apps and the phone's passkey manager (N-15), not the server |
| A job folder for every background flow that is built | Five server jobs: FL-13 to FL-17 (FL-16 now also erases passkey challenges after 5 min); one phone job: FL-12 |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec. NFR-X-1 to NFR-X-29 each name a test |
| A screenshot for every visible criterion per platform | None: no proof block. The `app` command is Maestro (D-143), which finds each element by the contract's `nom_accessible` (D-193 to D-196). One design for iOS and Android (D-197), with P-01, its states and P-12.b on iPhone only, P-33, its states and P-12.c on Android only (D-199, D-202) |
| A test for every model-checker failure trace | One trace, settled by D-116. The last CI run (46611111485) found none |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 39 tables, TB-01 to TB-39 |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133); passkeys through WebAuthn and the system APIs (AuthenticationServices on iOS, Credential Manager on Android, D-201); on Android the system back follows D-200 |
