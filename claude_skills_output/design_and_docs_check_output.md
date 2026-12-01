# Top to bottom check · Fake scrolling · 2026-12-01

Documents: commit 266e772 (branch `android-screens`, worktree) plus uncommitted changes: the registry import at rev 628 (P-12.c, D-197 to D-200), the inventory at rev 184, « Conception système » at rev 358, `docs/pages/P-12.yaml`, the new artboard `Etat-P12-galerie-acces-refuse-android.dc.html` with `canvas.json`, both `index.html` and both `.claude-ai.json` · Mode: B (database built from the docs at 266e772 with those changes, fingerprint 2b4f49bf1a12700c, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197), with one Android-only page state, P-12.c (D-199) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01, L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01: one mobile design, and D-197 is the decision the check asks for before iOS and Android differ: only P-12.c is Android's own; L1-03: the new artboard is in the repo's `claude_design/` and was published, `.claude-ai.json` lists it under `round` as « added »; L1-04 passed by query) | 0 | 0 | 0 |
| L2 Raw extraction | passed (unchanged) | 0 | 0 | 0 |
| L3 Registry | passed (every query passed, P-12.c included in L3-01 to L3-03 and D-197 to D-200 in L3-10; L3-11: D-199 narrows D-034 to the iPhone and keeps it, D-197 restates D-132, D-092, D-176 and D-141 without changing them, D-198 keeps D-177's relay rule, D-200 adds nothing drawn; no two decisions contradict; L3-14: every element of the new artboard is F-044's or the page's, as on P-12.b) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform (L4-14 included; how iOS and Android differ is read under L1-01 and T-04) | 0 | 0 | 0 |
| L5 Flows | passed (L5-01, L5-06, L5-07 by query; FL-03's table reaches P-12.c, `conception-systeme.md` line 183) | 0 | 0 | 0 |
| L6 Entity states and TLA+ | findings (L6-01, L6-03 passed; L6-02: SM-E-02, 1 Minor, unchanged; L6-04 not reached: rules are still named after decisions; L6-05 passed: `tla-models.yml` run 46611111485 on `main` concluded « success », and nothing in `docs/system-design/` changed since) | 0 | 0 | 1 |
| L7 NFRs | findings (L7-01, L7-03, L7-04 passed: the P-12.c button is 48 px high, NFR-X-15's 48 dp on Android; L7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| L8 Data model | passed (L8-01, L8-02, L8-04 by query; L8-05 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | findings (L9-01 to L9-05 by query; L9-06, L9-07, L9-09 unchanged, see #27 for D-198; L9-08: 1 finding, unchanged) | 0 | 0 | 1 |
| L10 Page contracts | passed (L10-01, L10-03, L10-06, L10-07, L10-12 by query, and L10-10's uniqueness half; L10-04, L10-05 not run, one platform; L10-10's design half: C-12-11 « Ouvrir les réglages » on P-12.b and its Android state « Ouvrir les paramètres » match each artboard's button, `P-12.yaml` line 129, as D-194 asks; L10-11: C-12-07's and C-12-11's Android states are drawn) | 0 | 0 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | not reached (L12-05 and L12-07 unchanged) | 0 | 0 | 0 |
| B12 Planning and agent documents | not reached | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | passed (B10-02 by query; B10-01, B10-03 unchanged; B10-04: « sur Android (P-12.c) » is drawn) | 0 | 0 | 0 |
| B9 Data flows and threat model | passed (B9-03 by query; B9-01, B9-02, B9-04 unchanged) | 0 | 0 | 0 |
| B8 Data model | passed (B8-03 by query; B8-01, B8-02 unchanged) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 passed; B7-02: 1 finding, unchanged) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (unchanged) | 0 | 0 | 0 |
| B5 Flows | passed | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-03: D-197 to D-200 answer L1-01's question, how iOS and Android share the mobile design) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (unchanged; the new artboard is wanted by D-199) | 0 | 0 | 1 |
| G Global rules | findings (G-01, G-02 passed by query; G-03 passed with `--since origin/main` (266e772): no ID disappeared; G-04: 2 findings, unchanged; G-05: the queries above) | 0 | 0 | 2 |
| T Traces from the top down | findings (T-01 passed by the L10-06 query; T-02 not reached, no spec; T-03 passed by the L9-03 and L10-07 queries; T-04: 17 findings unchanged, and 4 new for D-197 to D-200: #27 to #30) | 0 | 1 | 20 |
| U Traces from the bottom up | passed (unchanged) | 0 | 0 | 0 |

Totals: 0 blocking, 1 major, 27 minor.

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L1-04, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, L5-01, L5-06, L5-07, L8-01, L8-02, L8-04, L9-01 to L9-05, L10-01, L10-03, L10-06, L10-07, L10-10, L10-12, B10-02, B9-03, B8-03, G-01 and G-02 passed with no rows; G-03 passed with `--since origin/main`. Every L4 and B4 query is "not reached" (one platform). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- New: the registry has no field for « Android only ». P-12.c says it in its name, « Accès aux photos refusé (Android) », and through D-199; `plateforme` stays `mobile` (D-197). No query can tell an Android-only state from a shared one; the check reads it.
- Unchanged: the database defines neither the state diagrams nor the NFRs, so G-01 and G-02 do not cover `SM-E-xx` and `NFR-X-n`; read instead, each is defined once.
- L9-06 has no query in `checks.sql`.
- The L10-10 query checks only that names are unique on each page; the design half is read.
- `$TMPDIR` was unset; the query results went to the session's scratchpad instead.

Since the last report (2026-12-01, at 1cdd433, merged as 266e772): the owner decided how iOS and Android share the mobile design (D-197 to D-200, registry rev 628); the artboard `Etat-P12-galerie-acces-refuse-android.dc.html` was drawn and published; it is P-12.c (F-044), with its row in the inventory (line 323), its line in FL-03 (`conception-systeme.md` line 183) and its state in C-12-07 and C-12-11 (`P-12.yaml` lines 85, 127, 129).
- The artboard differs from P-12.b's (`Etat-P12-galerie-acces-refuse.dc.html`) in three lines only: its title, « …dans les paramètres du téléphone. » and « Ouvrir les paramètres », the words of D-199.
- Four new findings, #27 to #30, all T-04: what D-197, D-198, D-199 and D-200 change, not yet carried into the documents they reach.
- Every other finding is still open (#1 to #3, #6 to #26, numbered as before). The registry's lines after 248 moved by 4 (P-12.c), after 1157 by 5 (F-044's new state), and after 2951 by 29 (D-197 to D-200); the inventory's after 322 by 1. The new line numbers are given below. The questions keep their order; question 5 is new.

Leads for the next layers, not findings yet:
- New: P-12.b is now the iPhone's state (D-199: « Sur iPhone, P-12.b garde « réglages » »), but its name, its inventory row (line 322) and F-044's state (`registry.md` line 1156) do not say so; they read as the default, with P-12.c as Android's exception, which FL-03 and C-12-11 follow too. Clear enough; « (iPhone) » in P-12.b's name would make the pair symmetric.
- New: F-058's question « Autorisation d'accès à la galerie ; si elle est refusée, même état que F-044 (D-034) ? » (`registry.md` line 1394) is still open. If the answer is yes, P-18 needs D-199's Android words too.
- New: the artboard sits at the end of the canvas (`canvas.json`: x 0, y 11040, in the row of P-32's states), not beside P-12.b (y 4292). Its place in `order` is right after P-12.b, as D-040 letters it.
- New: P-12.c exists on Android only, so its proof, at step 10, is `<criterion>.android.png` alone.
- Unchanged: the « ⋯ » of each P-11 row is drawn 36 × 44 px and the « Ajouter » and « Débloquer » buttons 36 px high, under NFR-X-15's 44 × 44 pt.
- Unchanged: D-191 lets a request be sent, cancelled and sent again; NFR-X-24 counts 25 requests a day. The spec of F-034.a should say whether a cancelled request counts.
- Unchanged: components with nothing on screen leave `nom_accessible` empty in two ways, null and `''`.
- Unchanged: a YAML comment in `P-09.yaml` line 119 quotes « en train d'écrire » with a straight apostrophe; not a screen text.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | L6-02 | Minor | A | SM-E-02, FL-16, D-149 | Unchanged. FL-16 is only in the effect column of « Code expiré → Code envoyé » (`conception-systeme.md` line 961) and « Inscription → Déconnecté \| F-005 » (line 968). | — | In the flows Claude Doc, one row per move by FL-16 in SM-E-02's table, and remove those sentences from the F-008 and F-005 rows. Then import and promote. |
| 2 | L7-02 | Minor | A | NFR-X-1 to NFR-X-27 | Unchanged. « L'appli n'a pas de page transversale à part : elles vivent ici » (`conception-systeme.md` line 1234), with no decision saying so. | — | Move « Exigences non fonctionnelles » to its own Claude Doc, or have `registry-db` read `NFR-X` rows from `conception-systeme.md`. |
| 3 | L9-08 | Minor | B | N-14, N-06, N-07, D-151, D-182 | Unchanged. `N06 -.->\|plantage, sans donnée d'entité\| N14` and the same from N07 (`conception-systeme.md` lines 1970-1971); no DF reaches N-14. | — | See question 1. |
| 6 | B7-02 | Minor | B | NFR-X-10 to NFR-X-13, D-126 | Unchanged. D-126 gives « au plus 2 s », « au plus 0,5 s », « au plus 2 s », « 60 images par seconde » (`registry.md` line 2528, was 2523), the NFRs add percentiles and « moins de 1 % d'images manquées » (`conception-systeme.md` lines 1271-1274). | — | See question 2. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 570) and `usageHint` (line 664), never shown. | — | See question 3. |
| 8 | G-04 | Minor | C | F-015, F-015.a, P-03.c, P-22.a, P-22.b | Unchanged. « Plus d’une heure passée ici. » (`Main.dc.html` line 77, `Etat-P03-premium-echec.dc.html` line 26) against « Une heure passée ici. » (`Profile.dc.html` line 291, `Etat-P22-paiement-echec.dc.html` and `Etat-P22-paiement-annule.dc.html` line 40). | — | See question 4. |
| 9 | G-04 | Minor | A | D-137, FL-03, FL-07, FL-11, FL-12 | Unchanged. D-137 (`registry.md` line 2594, was 2589) says « amis et notifications (FL-04) »; the table it points to says « FL-03, FL-04, FL-07 » (`conception-systeme.md` line 1319). | — | In the registry Claude Doc, drop the flows in brackets from D-137, or copy the table's. Then import and promote. |
| 10 | T-04 | Minor | A | D-186, D-190, FL-02, FL-08, F-009 | Unchanged. FL-02's decisions (`conception-systeme.md` line 78) and FL-08's (line 483) name neither D-186 nor D-190; FL-08 line 517 and the API rows lines 1297, 1299 name only the audience; F-009 (`registry.md` line 599, was 595) says nothing. | — | In the flows Claude Doc, add « ni ceux d'un compte qui l'a bloqué (D-190) » to FL-08's line 517 and to the « Fil » and « Recherche » rows, and D-190 to FL-02's and FL-08's decisions. Then import and promote. |
| 11 | T-04 | Minor | A | D-147, D-105, F-073, FL-09 | Unchanged. F-073 (`registry.md` line 1577, was 1572) and FL-09 (`conception-systeme.md` line 580) say the time counts once (D-105), without D-147's exception. | — | End both with « …(D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) ». Then import and promote. |
| 12 | T-04 | Minor | A | D-131, F-007, F-008, P-02 | Unchanged. « la maquette accepte tout code » and « Nouvel envoi du code (à confirmer) » (`inventaire-des-ecrans.md` lines 50, 52). | — | In the inventory Claude Doc, « vérifié par le serveur (D-131) » and « Nouvel envoi du code, qui remplace le précédent (D-131) ». Then import and promote. |
| 13 | T-04 | Minor | A | D-139, D-151, F-053.a, FL-08, NFR-X-1, P-14 | Unchanged. F-053.a « 3 bandes de la palette d'arrivée » (`registry.md` line 1309, was 1304), FL-08 line 532, NFR-X-1's sources (line 1240). | — | As in the last report: F-053.a, FL-08 line 532 and NFR-X-1's sources say D-139 left this open in F-053; note on P-15 in the inventory. Then import and promote. |
| 14 | T-04 | Minor | A | D-112, D-095, E-16, SM-E-16 | Unchanged. E-16 (`registry.md` line 1848, was 1843), SM-E-16 (`conception-systeme.md` line 1212). | — | In the registry Claude Doc, E-16 « … renvoyé par FL-12 … (D-095, D-112) » and E-16 in D-112's `impacte`; in the flows Claude Doc, SM-E-16 the same. Then import and promote. |
| 15 | T-04 | Minor | A | D-119, D-125, FL-07, FL-11 | Unchanged. « E-04 (graine et algorithme, D-086) » written from the phone (`conception-systeme.md` lines 435, 619). | — | « E-04 (graine ; algorithme choisi par le serveur, D-086, D-119) », « ; graine de l'ancienne photo effacée (D-125) » in FL-11's, and D-122, D-125 in its decisions. Then import and promote. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 356, was 355). | — | « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b, P-03.c | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 2059, was 2054). | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b et P-03.c, groupés par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 923, was 919); inventory line 117. | — | Add « mêmes états pour Refuser (F-028.a), par analogie (D-042) » to F-028 and the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 2995, was 2966). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 2187, was 2182) does not say it replaces D-056's text (line 2137). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 119), « Ouvrir le post liké » (`registry.md` line 842, was 838). | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 22 | T-04 | Minor | A | D-024, D-054, F-019 | Unchanged. F-019's question « Un lien de post ouvert sans connexion mène à la connexion (P-01) » (`registry.md` line 797, was 793). | — | Remove it. Then import and promote. |
| 23 | T-04 | Minor | A | D-138, D-088, F-050, FL-03, FL-08 | Unchanged. « F-050 : règle de l'audience » (`conception-systeme.md` line 222) and line 538 still listed as open. | — | End both « ; réglé depuis : qui le voit (D-088), agir dessus (D-138) ». Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019, FL-02 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement » (`registry.md` line 796, was 792), FL-02 line 143; D-082's `impacte` does not name F-019. | — | Settle F-019's question with D-082, add F-019 to D-082's `impacte`, drop « rangée limitée aux amis » from FL-02. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-119, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 636, was 632), inventory line 69. | — | Reword or remove F-010's question (D-086, D-119); in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-119, E-12, FL-06, FL-13 | Unchanged. E-12's plain « images » field (`registry.md` line 1805, was 1800), D-086's `impacte` (line 2291, was 2286), FL-06 line 374, FL-13 line 747. | — | E-12 « images (médias E-04 …, D-086, D-119) », E-12 and F-036 in D-086's `impacte`, « médias (E-04) » in FL-06 and FL-13. Then import and promote. |
| 27 | T-04 | Major | B | D-198, F-001.a, N-07, N-10, DF-62, DF-63 | New. D-198: « la connexion Apple s'y fait dans une page du navigateur » (`registry.md` line 2960), and its `impacte` is only `[F-001.a, D-177]`. The data flows still say an SDK: `{id: DF-62, de: N-07, vers: N-10, … protocole: "HTTPS, SDK du fournisseur"…}` and DF-63 back (`conception-systeme.md` lines 2102-2103). The threat model covers DF-62 and DF-63 only for a false token and an unproven address (lines 2187-2188); nothing covers how Apple's answer comes back from the browser to the Android app. F-001.a (`registry.md` line 451) does not cite D-198. Not Blocking: the flows' nodes, entities and features stay right, only how they travel predates D-198. | — | See question 5. Whichever is chosen: D-198 cites F-001.a and the data flows it changes in `impacte`, and F-001.a's `difference` ends « ; sur Android, dans une page du navigateur (D-198) ». Then import and promote. |
| 28 | T-04 | Minor | A | D-197, F-001, F-044, P-01, P-12 | New. D-197 settles that the provider's screens and the photo-access request are system windows, never drawn (`registry.md` line 2954). Still open as « to be drawn or confirmed »: F-001 « Écran d'autorisation du fournisseur non dessiné » (`registry.md` line 460); « Compte Apple (écran d'autorisation Apple : à confirmer) » (`inventaire-des-ecrans.md` line 25); « Retour à P-01, à confirmer avec cet écran » (`conception-systeme.md` line 38) and « F-001 : l'écran d'autorisation du fournisseur et son annulation » (line 70); F-044 « Vraie galerie et autorisation d'accès » (`registry.md` line 1159) and « vraie galerie et autorisation : à confirmer » (`inventaire-des-ecrans.md` line 313). What a cancelled provider window does is not settled by D-197. | — | In the registry Claude Doc, F-001's question becomes « Annulation dans la fenêtre du fournisseur (non dessinée, D-197) : retour à P-01 ? », and F-044's « Vraie galerie (la demande d'accès est une fenêtre du système, D-197) »; the same wording in the inventory lines 25 and 313 and in the flows lines 38 and 70. Then import and promote. |
| 29 | T-04 | Minor | A | D-199, P-12.c, F-044 | New. The inventory's « Choisir une photo ou une vidéo » row ends « galerie vide (P-12.a) ; accès refusé (P-12.b) » (`inventaire-des-ecrans.md` line 313), while C-12-07 has « accès refusé (P-12.b ; sur Android P-12.c, D-199) » (`P-12.yaml` line 85). | — | In the inventory Claude Doc, « accès refusé (P-12.b ; sur Android P-12.c, D-199) ». Then import and promote. |
| 30 | T-04 | Minor | A | D-200, F-005, P-03, P-29 | New. D-200: on Android, the system back « fait ce que fait la flèche retour, « Annuler » ou « Fermer » de la page (F-005) », brings a main page back to P-03 and quits from P-03 and P-29 (`registry.md` line 2972). F-005 still reads « Flèche retour en haut à gauche. » (line 525), with pages that hold neither P-03, the other main pages nor P-29, and no other document cites D-200. Nothing is drawn (D-200: « Le design ne change pas »), so its pages stay as drawn. | — | In the registry Claude Doc, F-005's description ends « ; sur Android, aussi le geste ou le bouton retour du système, sur toute page (D-200) ». Then import and promote. |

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
5. **How Apple's sign-in travels on Android (finding 27, class B).** In a browser page, Apple sends its answer to a web address, not to the app.
   - a. Apple answers the server: a new flow N-10 → N-08 (`sensible: true`), the server hands the session back to the Android app by a link the app alone can open (an Android App Link checked by the domain), DF-62 and DF-63 say « page du navigateur (D-198) », and the threat model gains a row for that hand-back (a link caught by another app, an answer replayed), with an NFR or a decision. Recommended: it is how Apple's web sign-in works.
   - b. Keep the graph: DF-62 and DF-63 only change their protocol to « HTTPS, page du navigateur (D-198) », and the threat model gains the same row.
   - c. Decide the path at step 10, in F-001's spec, and write it as a question on F-001 now.

## What was sampled
Mode B: the queries covered every ID and link (2 roles, 32 pages and 72 page states, 72 features, 22 variants, 17 entities, 200 decisions, 16 flows, 37 tables, 14 nodes, 84 data flows, 32 contracts with 311 components); the 9 state diagrams and the 27 NFRs are read. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: the diff from 266e772 to the working tree (P-12.c, F-044, D-197 to D-200, the inventory row, FL-03's line, `P-12.yaml`, `canvas.json`), the new artboard against P-12.b's, line by line.
- T-04 for D-197 to D-200: every ID in their `impacte` and every document naming Apple, Google Play, the App Store, Android, a browser, a system window or the back arrow was searched (`registry.md`, `inventaire-des-ecrans.md`, `conception-systeme.md`, `docs/pages/`).
- Every finding of the last report was checked again at its lines; `docs/system-design/` has no change since 266e772.
- L6-05: read with `gh run list` (run 46611111485 on `main`); nothing was run locally.
- The layers no change reached keep the last report's reading (L8-05, L9-06, B9, B8, U); their queries were run again.

## Hand-off to the code check
Commit checked: 266e772 in the worktree of branch `android-screens`, with the uncommitted changes listed at the top. Verdict: ready for the code check. No document has an open Blocking finding. Until question 5 is answered, the code checker should not trust DF-62 and DF-63's protocol (#27).

There is little for the code checker to verify yet: no feature is at step 10, and there is no code.

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 32 pages |
| A test identifier for every component of such a feature | None yet; the 32 contracts hold 311 components |
| A contract file for every data flow between an app and the server | None yet: no feature at step 10. 44 such flows exist, DF-10 to DF-53 |
| A job folder for every background flow that is built | Five server jobs: FL-13 to FL-17; one phone job: FL-12 |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec. NFR-X-1 to NFR-X-27 each name a test |
| A screenshot for every visible criterion per platform | None: no proof block. The `app` command is Maestro (D-143), which finds each element by the contract's `nom_accessible` (D-193 to D-196). One design for iOS and Android (D-197); P-12.c and C-12-11's « Ouvrir les paramètres » exist on Android only (D-199) |
| A test for every model-checker failure trace | One trace, settled by D-116. The last CI run (46611111485) found none |
| A hidden test for every rule and criterion, and the guards against gamed tests | None: no `BR` or `AC` yet |
| Every table and column of the data model | 37 tables, TB-01 to TB-37 |
| Every event named in a spec | None |
| One flag per feature not fully released | None: no backlog |
| The import rules | None yet. The stack is React Native with Expo and a Fastify server, in TypeScript (D-132, D-133); on Android the system back follows D-200 |
