# Top to bottom check · Fake scrolling · 2026-12-02

Documents: commit f82be90 (branch `redraw-f081-keys`, worktree; the only uncommitted change is this report): the registry import at rev 699 (D-211 to D-217, F-082, P-35 and P-35.a to P-35.f), the inventory at rev 209, « Conception système » at rev 474, `docs/pages/P-35.yaml` and the changed `P-02.yaml`, `P-21.yaml`, `P-27.yaml`, `P-34.yaml`, the 6 new artboards and the changed `Profile.dc.html` and `canvas.json` · Mode: B (database rebuilt from the docs at f82be90, fingerprint 515a45db177d45ce, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197), with pages of their own on each phone where they differ (D-202): P-01 and its states and P-12.b on iPhone, P-33 and its states and P-12.c on Android. P-35 is one page on both phones (D-215) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01, L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01 unchanged, D-202; L1-02: P-35 draws its loading, empty and error states, P-35.a to P-35.c, and its removal and creation errors, P-35.d to P-35.f; L1-03: every file of `claude_design/` matches the hash `.claude-ai.json` recorded when it was published on 2026-12-02, and its `round` lists the 6 new artboards as « added », `Profile.dc.html` and `canvas.json` as « changed »; L1-04 passed by query: D-216 cleared F-081's flag) | 0 | 0 | 0 |
| L2 Raw extraction | passed (the inventory rows of P-35, its six states and P-21's new row match `Profile.dc.html` and the six `Etat-P35-*` artboards) | 0 | 0 | 0 |
| L3 Registry | passed (every query passed; L3-11: D-215 « Précise D-214 », D-217 settles F-082's question, D-212 completes D-200, D-213 D-201; L3-14: every element of P-35 and the new row of P-21 is in F-005, F-024, F-073, F-081 or F-082) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included; how iOS and Android differ is read under L1-01 and T-04) | 0 | 0 | 0 |
| L5 Flows | passed (L5-01, L5-06, L5-07 by query; FL-11 gains steps 7', 7'', 7''' and seven P-35 rows (L5-03); L5-02: #31 settled, and #40 settled by f82be90: F-081 now has `operations: [lecture, écriture]`) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed: E-18 still only exists then is erased, and SM-E-02 names F-082's removal as no new state; L6-02: SM-E-02, 1 Minor, unchanged; L6-04 not reached: rules are still named after decisions; L6-05 passed: `tla-models.yml` run 46611111485 on `main` concluded « success », and nothing in `docs/system-design/` changed since 825b952) | 0 | 0 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed for the changed NFR-X-28 and NFR-X-29; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-03: E-18's new field « gestionnaire (AAGUID) » has its column TB-38.aaguid; L8-05 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query: F-082 is on DF-05, DF-10 to DF-13, DF-66, DF-83, DF-84, from both apps; L9-06: all of them `sensible: true`, and the threat model covers the removal and its e-mail; L9-07, L9-09 unchanged; L9-08: 1 finding, unchanged) | 0 | 0 | 1 |
| L10 Page contracts | findings (L10-01, L10-03, L10-06, L10-07, L10-12 by query, and L10-10's uniqueness half; L10-04, L10-05 not run, one platform; L10-02: every inventory row of P-35 and P-21's new row has its component, C-35-01 to C-35-09 and C-21-11, and #36 is settled by the comment in `P-34.yaml`; L10-10's design half: each name matches its `aria-label` or text in `Profile.dc.html`, but see #42; L10-11 passed) | 0 | 0 | 1 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged; L12-03: see #41) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01: C-35-01 to C-35-07 and C-21-11 are drawn in `Profile.dc.html`; B10-03: P-35's entry condition comes from C-21-11, D-215 and FL-11 step 7'; B10-04: C-35-05's « envoi : anneau, désactivé » is not drawn, as for C-31-xx and C-32-04 before it) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-03 by query; B9-01: F-082 triggers its flows; B9-02, B9-04 passed) | 0 | 0 | 0 |
| B8 Data model | passed (B8-03 by query; B8-02: TB-38.aaguid comes from E-18's new field and D-214, D-216) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed: NFR-X-29's removal e-mail from D-215; B7-02: #38 settled by D-213, #6 unchanged) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed | 0 | 0 | 0 |
| B5 Flows | passed (FL-11's new steps follow the links drawn: « Clés d’accès » to P-35, « Retirer » to its window, « Retour » to P-21) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-01: F-082 comes from the P-35 drawn by D-214, D-215; B3-03: D-211 to D-213 answer findings #32 to #38 of the last report, D-214 F-081's question, D-215 the owner's choices for P-35, D-217 F-082's question) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged; P-35 is wanted by D-214 and D-215) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since fda0f7d`, `--since dbca7ac` and `--since origin/main` (ff1550b): no ID disappeared; G-04: 2 findings, #8 and #9 unchanged, #37 settled; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: #32 to #35 settled, and #39 settled by f82be90: C-34-02 writes TB-38.aaguid and FL-01 step 4' « nouvelle clé : identifiant, clé publique, gestionnaire »; 17 findings unchanged, and 2 new: #41 for D-211, #43 for D-211 to D-213) | 0 | 0 | 19 |
| U Traces from the bottom up | passed (U-01: TB-38.aaguid reaches P-35 through C-35-03 and C-35-07, and P-34 through C-34-02; U-03: no new state) | 0 | 0 | 0 |

Totals: 0 blocking, 0 major, 27 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since fda0f7d`, `--since dbca7ac` and `--since origin/main`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- Unchanged: the registry has no field for « iPhone only » or « Android only ». 16 pages and states belong to one phone (P-01, P-01.a to P-01.f and P-12.b on iPhone; P-33, P-33.a to P-33.f and P-12.c on Android). No query can tell them apart, so the check reads them. P-35 and its states are on both.
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`. They were read instead, and each is defined once.
- L9-06 has no query in `checks.sql`.
- The L10-10 query checks only that names are unique on each page, as written in the contract. A name with a placeholder (« Retirer la clé <gestionnaire> ») is counted once, so it cannot see #42.
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.
- The first `check` reported « built from the docs at commit fda0f7d », with the fingerprint of the docs as they are now (515a45db177d45ce): the database had been rebuilt before f82be90 was committed. A `build` stamped it f82be90. Nothing differs.

Since the last report (2026-12-02, at dbca7ac, merged as 2ec58a1): #119 (2f1c50b), #120 (1a0b2c8) and #121 (ff1550b) ran prompt 8 on findings #31 to #38 (D-211 to D-213). This branch drew the passkeys page of Mon compte (c124bf3, D-214, D-215), published it (80b8b50) and imported the docs (fda0f7d: P-35 and its six states, F-082, E-18's manager, TB-38.aaguid, C-21-11, D-216, D-217). A first run of this check at fda0f7d found #39 and #40; f82be90 fixed both (registry rev 699, « Conception système » rev 474, `P-34.yaml`).
- Settled: #31 (FL-11 steps 8a' and 8b erase E-18, and D-208 is in FL-11's decisions), #32 (D-177 « Complétée par D-202 », FL-01's row, TB-02's `raison` and the threat model), #33 (D-197 « Précisée par D-202 »), #34 (D-202 now ends with « Partout où un document renvoie à la connexion (P-01), Android ouvre P-33 », FL-05 adds P-33, `P-02.yaml` and `P-27.yaml` name P-33), #35 (D-212), #36 (the comment above C-34-01 in `P-34.yaml`), #37 (P-34 renamed « Accueil — panneau Proposition de clé d'accès »), #38 (D-213; NFR-X-28 cites it), #39 (C-34-02 `ecrit` ends with `TB-38.aaguid`, `P-34.yaml` line 25; FL-01 step 4' writes « E-18 (nouvelle clé : identifiant, clé publique, gestionnaire) », `conception-systeme.md` line 29), #40 (F-081 `operations: [lecture, écriture]`, `registry.md` line 1783). Questions 5, 6 and 7 are settled.
- Every other finding is still open (#1 to #3, #6 to #26, numbered as before). Each was found again, word for word, at the line numbers given below: a script mapped every quoted line of 2ec58a1 to its line at fda0f7d; f82be90 changed only the three lines of #39 and #40, so the numbers hold, and none of them changed.
- Three new findings still open, #41 to #43, all Minor (#39 and #40, found and fixed on this branch, are listed as settled above). One question is new: 8.

Leads for the next layers, not findings yet:
- New: a key removed on P-35 (F-082) stays in the phone's manager (iCloud Keychain, Google Password Manager). The phone still offers it on P-01 or P-33; the server refuses it, and F-080 shows its error (D-206). Nothing says whether the app tells the manager to forget it (WebAuthn's « signalUnknownCredential », or the same on Android), or whether P-35's window should say so. A product choice for the spec of F-082, or for prompt 8.
- New: FL-11 line 662, F-082's description (`registry.md` line 1799) and D-214 say that after the last key « Google, Apple et le code par e-mail restent ». On Android, Apple is not offered (D-202). True for an Apple account on an iPhone; the wording is the owner's.
- New: D-217 and F-082's states say « identifiant nul ou absent de sa liste »; TB-38.aaguid is `obligatoire: true` and « tout à zéro si le gestionnaire ne se nomme pas » (`conception-systeme.md` line 1861). Read « nul » as « tout à zéro », they agree; the spec of F-082 should say it in those words.
- New: P-35's states mix apostrophes in their names: « Clés d’accès : chargement » (P-35.a, P-35.c, P-35.e) next to « Clés d'accès » (P-35) and « Aucune clé d'accès » (P-35.b) (`registry.md` lines 480 to 507). Not a screen text.
- New, with the unchanged lead below: P-35's « Retirer » buttons are drawn 36 px high (`Profile.dc.html`, the `keysList` rows), under NFR-X-15's 44 × 44 pt.
- New: F-080, F-081 and F-082 exist on both phones, so at step 10 their proofs are `<criterion>.ios.png` and `<criterion>.android.png`; P-35 is one drawing for both (D-215).
- Unchanged: `LoginAndroid.dc.html` and `CleAcces.dc.html` sit in the top row of the canvas past `Profile.dc.html`; P-12.c sits at the end of the canvas, not beside P-12.b. Their `order` is right.
- Unchanged: F-004's « Pas de mot de passe : on t’envoie un code par e-mail. » now sits under the code, the third way in. Its wording is the owner's.
- Unchanged: FL-11 step 8a' now writes E-14 and E-18 (#31 settled); F-076's `entites` match.
- Unchanged: P-12.c exists on Android only, so its proof, at step 10, is `<criterion>.android.png` alone.
- Unchanged: the « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt.
- Unchanged: D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day. The spec of F-034.a should say whether a cancelled request counts.
- Unchanged: components with nothing on screen leave `nom_accessible` empty in two ways, null and `''`.
- Unchanged: a YAML comment in `P-09.yaml` line 119 quotes « en train d'écrire » with a straight apostrophe; not a screen text.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged. FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 983, was 973) and « Inscription → Déconnecté \| F-005 » (line 991, was 981). | — | In the flows Claude Doc, one row per move by FL-16 in SM-E-02's table, and remove those sentences from the F-008 and F-005 rows. Then import and promote. |
| 2 | L7-02 | Minor | A | NFR-X-1 to NFR-X-29 | Unchanged. « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1257, was 1247), with no decision saying so. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 3 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged. `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 2027-2028, were 2016-2017); no DF reaches N-14. | — | See question 1. |
| 42 | L10-10 | Minor | B | C-35-04, C-35-05, F-082, D-215, D-217 | New. C-35-04's name is « Retirer la clé <gestionnaire> » (`P-35.yaml` line 42), as the design's `aria-label="Retirer la clé {{k.manager}}"` (`Profile.dc.html`), and the window says « La clé « <gestionnaire> » n’ouvrira plus ton compte. » Two keys of the same manager (two Android phones on two Google accounts, or two keys D-217 names « Autre gestionnaire ») get the same name on one page; only their date, « Créée le … », tells them apart. The L10-10 query counts the placeholder once. | — | See question 8. |
| 6 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged. D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2671, was 2618), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1296-1299, were 1286-1289). | — | See question 2. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 640, was 570) and `usageHint` (line 761, was 664), never shown. | — | See question 3. |
| 8 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged. « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 361, was 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 9 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged. D-137 (`registry.md` line 2737, was 2684) says « amis et notifications (FL-04) »; the table it points to says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1344, was 1334). | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 10 | T-04 | Minor | A | D-186, D-190, FL-02, FL-08, F-009 | Unchanged. FL-02's decisions (`conception-systeme.md` line 88) and FL-08's (line 493) name neither D-186 nor D-190; FL-08 line 527 and the API rows lines 1322, 1324 (were 1312, 1314) name only the audience; F-009 (`registry.md` line 672, was 643) says nothing. | — | In the flows Claude Doc, add « ni ceux d'un compte qui l'a bloqué (D-190) » to FL-08's line 527 and to the « Fil » and « Recherche » rows, and D-190 to FL-02's and FL-08's decisions. Then import and promote. |
| 11 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged. F-073 (`registry.md` line 1649, was 1620) and FL-09 (`conception-systeme.md` line 590) say the time counts once (D-105), without D-147's exception. | — | End both with « …(D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) ». Then import and promote. |
| 12 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged. « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 51, 53). | — | In the inventory Claude Doc, « vérifié par le serveur (D-131) » and « Nouvel envoi du code, qui remplace le précédent (D-131) ». Then import and promote. |
| 13 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged. F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1382, was 1353), FL-08 line 542, NFR-X-1's sources (line 1263, was 1253). | — | As in the last report: F-053.a, FL-08 line 542 and NFR-X-1's sources say D-139 left this open in F-053; note on P-15 in the inventory. Then import and promote. |
| 14 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged. E-16 (`registry.md` line 1980, was 1928), SM-E-16 (`conception-systeme.md` line 1235, was 1225). | — | In the registry Claude Doc, E-16 « … renvoyé par FL-12 … (D-095, D-112) » and E-16 in D-112's `impacte`; in the flows Claude Doc, SM-E-16 the same. Then import and promote. |
| 15 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged. « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 445, 629). | — | « E-04 (graine ; algorithme choisi par le serveur, D-086, D-119) », « ; graine de l'ancienne photo effacée (D-125) » in FL-11's, and D-122, D-125 in its decisions. Then import and promote. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 358). | — | « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2202, was 2149). | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b et P-03.c, groupés par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 996, was 967); inventory line 119. | — | Add « mêmes états pour Refuser (F-028.a), par analogie (D-042) » to F-028 and the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3244, was 3149). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 2330, was 2277) does not say it replaces D-056's text (line 2280, was 2227). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 121), « Ouvrir le post liké » (`registry.md` line 915, was 886). | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 22 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged. F-019's question « Un lien de post ouvert sans connexion mène à la connexion (P-01) » (`registry.md` line 870, was 841). | — | Remove it. Then import and promote. |
| 23 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged. « F-050 : règle de l'audience » (`conception-systeme.md` line 232) and line 548 still listed as open. | — | End both « ; réglé depuis : qui le voit (D-088), agir dessus (D-138) ». Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 869, was 840), FL-02 line 153; D-082's `impacte` does not name F-019. | — | Settle F-019's question with D-082, add F-019 to D-082's `impacte`, drop « rangée limitée aux amis » from FL-02. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 709, was 680), inventory line 70. | — | Reword or remove F-010's question (D-086, D-119); in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Unchanged. E-12's plain « images » field (`registry.md` line 1937, was 1885), D-086's `impacte` (line 2434, was 2381), FL-06 line 384, FL-13 line 767 (was 757). | — | E-12 « images (médias E-04 …, D-086, D-119) », E-12 and F-036 in D-086's `impacte`, « médias (E-04) » in FL-06 and FL-13. Then import and promote. |
| 41 | T-04 | Minor | A | D-211, F-007, P-02 | New. D-211 « Règle la question de F-007 » (`registry.md` line 3181). F-007 still keeps it in `questions_ouvertes`, rewritten as its answer: « Remplissage automatique depuis l'e-mail selon le téléphone : le code que le téléphone propose, ou un code collé, remplit les 6 cases (D-211) » (line 652), while F-081's settled questions were removed (`questions_ouvertes: []`). The inventory still says « remplissage auto depuis l'e-mail : à confirmer selon le téléphone » (`inventaire-des-ecrans.md` line 50). F-007's states (line 646) and C-02-03 (`P-02.yaml` line 39) have it right. | — | In the registry Claude Doc, F-007's `questions_ouvertes: []`. In the inventory Claude Doc, line 50: « le code proposé par le téléphone, ou collé, remplit les 6 cases (D-211) », and the state in the last column. Then import and promote. |
| 43 | T-04 | Minor | A | D-211, D-212, D-213, FL-01, FL-16, P-33, P-34 | New. FL-01's decisions stop at D-209 (`conception-systeme.md` line 10), though D-211 is about P-02, D-212 about P-33 and P-34, and D-213 about the challenge, all in FL-01. FL-01's row « P-34 \| « Plus tard » \| P-03, sans message ; la proposition revient à la prochaine connexion sans clé » (line 58) does not say that the Android back, the dimmed feed and the handle do the same (D-212), as the inventory (line 736) and C-34-03 (`P-34.yaml` line 40) now do. FL-16's step 5 cites only D-201 (line 883). | — | In the flows Claude Doc, add D-211, D-212 and D-213 to FL-01's decisions; end the P-34 « Plus tard » row with « ; le retour d'Android, un tap sur le fond assombri ou la poignée glissée vers le bas font de même, sauf pendant la création (D-212) ». Then import and promote. |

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
5. **How Apple's sign-in travels on Android (finding 27).** Settled by D-202.
6. **Leaving P-33 and P-34 other than by their buttons (finding 35).** Settled by D-212.
7. **The size of the passkey challenge (finding 38).** Settled by D-213.
8. **Two keys from the same manager on P-35 (finding 42, class B).**
   - a. The accessible name and the window's text add the creation date: « Retirer la clé <gestionnaire> créée le <date> » and « La clé « <gestionnaire> » créée le <date> n’ouvrira plus ton compte. ». The screen does not change. Recommended: the date is already on each row, and it is what D-217 relies on to tell keys apart.
   - b. Keep the names as they are, with a decision that two keys of one manager are told apart by their date on the screen only. A screen-reader user and the `app` command (D-143) would then find two « Retirer » with the same name.
   - c. Name each key after the phone that created it too (its model, kept at creation). It needs a new column and a design change.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 35 pages and 87 page states, 75 features, 22 variants, 18 entities, 217 decisions, 16 flows, 39 tables, 15 nodes, 86 data flows, 35 contracts with 334 components). The 9 state diagrams and the 29 NFRs were read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from 2ec58a1 (the last report's documents, merged) to fda0f7d, then from fda0f7d to f82be90, for `registry.md`, `inventaire-des-ecrans.md`, `conception-systeme.md` and `docs/pages/`; `P-35.yaml`; the diff of `Profile.dc.html` and `canvas.json`, and the text of the six `Etat-P35-*` artboards, compared with the inventory and the contract.
- `canvas.json`: 98 boards, the same 98 in `order`. 87 `Etat-*` artboards, as the inventory says. The hashes of `.claude-ai.json` match every file it lists.
- T-04 for D-211 to D-217: every ID in their `impacte` was read, and every document naming TB-38, E-18, F-081, F-082, P-21, P-34 or P-35 was searched (`registry.md`, `inventaire-des-ecrans.md`, `conception-systeme.md`, `docs/pages/`).
- Every finding of the last report was found again: a script mapped each quoted line of 2ec58a1 to its line at fda0f7d. #31 to #40 were checked against their fixes.
- L6-05: read with `gh run list` (run 46611111485 on `main`). `docs/system-design/` has no change since 825b952. Nothing was run locally.
- The layers no change reached keep the last report's reading (L8-05, L9-07, L9-09, U-02); their queries were run again.

## Hand-off to the code check
Commit checked: f82be90 in the worktree of branch `redraw-f081-keys`; the only uncommitted change is this report. Verdict: ready for the code check. No document has an open Blocking or Major finding. #39 and #40 are fixed in f82be90: every creation of a key, from P-34 or P-35, writes TB-38.aaguid, and F-081 reads and writes.

There is little for the code checker to verify yet: no feature is at step 10, and there is no code.

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 35 pages. P-01 is the iPhone's sign-in, P-33 Android's (D-202); P-35 is on both (D-215) |
| A test identifier for every component of such a feature | None yet; the 35 contracts hold 334 components |
| A contract file for every data flow between an app and the server | None yet: no feature at step 10. 44 such flows exist, DF-10 to DF-53; F-082 uses the « Connexion » group, DF-10 to DF-13. DF-85 to DF-88 go between the apps and the phone's passkey manager (N-15), not the server |
| A job folder for every background flow that is built | Five server jobs: FL-13 to FL-17 (FL-16 also erases passkey challenges after 5 min); one phone job: FL-12 |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec. NFR-X-1 to NFR-X-29 each name a test; NFR-X-29 now also tests the e-mail of a removed key |
| A screenshot for every visible criterion per platform | None: no proof block. The `app` command is Maestro (D-143), which finds each element by the contract's `nom_accessible` (D-193 to D-196). One design for iOS and Android (D-197), with P-01, its states and P-12.b on iPhone only, P-33, its states and P-12.c on Android only (D-199, D-202) |
| A test for every model-checker failure trace | One trace, settled by D-116. The last CI run (46611111485) found none |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 39 tables, TB-01 to TB-39; TB-38 gains `aaguid` (D-216) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133); passkeys through WebAuthn and the system APIs (AuthenticationServices on iOS, Credential Manager on Android, D-201), with a 32-byte challenge (D-213); on Android the system back follows D-200 and D-212 |
