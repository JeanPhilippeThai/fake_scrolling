# Top to bottom check · Fake scrolling · 2026-12-07

Documents: commit a0670ac (`main`, clean): the registry import at rev 805 (D-220 to D-231, the offline game), the inventory at rev 209 (unchanged since 2026-12-02), « Conception système » at rev 475 (one paragraph: « À refaire pour le jeu hors ligne (D-220) »), `docs/backlog.md`, `docs/questions.md` (Q-01 to Q-04); no `docs/pages/` and no `docs/system-design/` (removed by D-220); `claude_design/` unchanged since its publication on 2026-12-02 · Mode: B (database built from the docs at a0670ac, fingerprint 8014ec8f2962258e, which matches the docs as they are now, so L0-03 passes)
Method followed: version of 2026-11-26 (check instruction revision 58)
Platforms: mobile, one design shared by iOS and Android (D-197); the only pages of one phone left are P-12.b (iPhone) and P-12.c (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Not ready: 3 blocking findings (#46, #47, #48)

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: the app is back at step 4 since D-220, and its inputs, design, inventory and registry, exist; the system design is not required yet; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | findings (L1-01 passed, D-197; L1-02 passed: the loading and error states that assumed a server are open as Q-04; L1-03 passed: every one of the 99 files `.claude-ai.json` lists matches its hash; L1-04: 5 rows, #44) | 0 | 1 | 0 |
| L2 Raw extraction | passed (the inventory still matches the design, which was not redrawn; the rows of retired pages follow the design, see #55) | 0 | 0 | 0 |
| L3 Registry | findings (L3-01 to L3-04, L3-08, L3-10 by query; L3-11: #46, #47, #48; L3-12: #49; L3-13 passed, the « Accès supposé » questions of F-022, F-028 and F-048 are open; L3-14: #45) | 3 | 2 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | not reached: D-220 retired FL-01 to FL-17; the system design starts over | 0 | 0 | 0 |
| L6 Entity states and TLA+ | not reached: no state diagram and no model (D-220). L6-05: `tla-models.yml` run 47803970590 on `main` concluded « success » with no model | 0 | 0 | 0 |
| L7 NFRs | not reached: no NFR since rev 475 (but see #50) | 0 | 0 | 0 |
| L8 Data model | not reached (D-220) | 0 | 0 | 0 |
| L9 Data flows and threat model | not reached (D-220) | 0 | 0 | 0 |
| L10 Page contracts | not reached: `docs/pages/` removed (D-220) | 0 | 0 | 0 |
| L11 Feature specs | not reached | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 passed: Q-01 to Q-04 in `docs/questions.md`, the rest in `questions_ouvertes`; L12-05 passed: D-220, no forced update and no server; L12-06 not reached, no product brief; L12-07 passed: every path `CLAUDE.md` gives exists, and it says `docs/system-design/` and `docs/pages/` hold nothing for now; markers and the app command are not reached, no code) | 0 | 1 | 0 |
| B12 Planning and agent documents | findings (B12-01: #51, counted under L12; B12-02 passed: Q-01 to Q-04 cite existing IDs; B12-03 passed: what `CLAUDE.md` says of the app is D-220 to D-222) | 0 | 0 | 0 |
| B11 Feature specs | not reached | 0 | 0 | 0 |
| B10 Page contracts | not reached | 0 | 0 | 0 |
| B9 Data flows and threat model | not reached | 0 | 0 | 0 |
| B8 Data model | not reached | 0 | 0 | 0 |
| B7 NFRs | not reached | 0 | 0 | 0 |
| B6 Entity states and TLA+ | not reached | 0 | 0 | 0 |
| B5 Flows | not reached | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (B3-01: F-063 and F-070 changed by D-226 and D-225, from P-21 and P-27 drawn; B3-02: R-01 « Nouveau joueur » and R-02 « Joueur » come from D-225; B3-03: D-220 to D-231 are the owner's choices for the offline game) | 0 | 0 | 0 |
| B2 Raw extraction | passed | 0 | 0 | 0 |
| B1 Design | findings (#55 new, #7 unchanged) | 0 | 0 | 2 |
| G Global rules | findings (G-01, G-02 passed by query; G-02 read: the citations of NFR-X and SM-E, caused by #50; G-03 passed by query with `--since 9c99194`, the docs before the pivot, but fails on reading: #50; G-04: nothing new beyond #45 and #55; G-05: the queries above) | 0 | 1 | 0 |
| T Traces from the top down | findings (T-01, T-02 not reached; T-03 passed as far as the registry goes, by the L3-03 query: R-01 reaches F-070 and P-27 only; T-04: #46 to #48 under L3, #52, #53, #54 new, 9 unchanged) | 0 | 0 | 11 |
| U Traces from the bottom up | not reached: no column, flow or state diagram | 0 | 0 | 0 |

Totals: 3 blocking, 5 major, 13 minor (#54 is caused by #49 and not counted).

Registry queries (`registry_db.py check --all --no-fail`): L0-03, L0-04, L0-05, L3-01, L3-02, L3-03, L3-04, L3-08, L3-10, G-01 and G-02 passed with no rows; L1-04 returned 5 rows (#44); G-03 passed with `--since 9c99194`. Every L4 and B4 query is "not reached" (one platform); every L5 to L10, B8 to B10 query is "not reached" (no flows, data model, data flows or page contracts since D-220). The CODE checks were left out: they belong to `test-code-conformity`.

Tooling notes:
- The database defines neither the state diagrams nor the NFRs, so G-02 and G-03 cannot see that `NFR-X-1` to `NFR-X-29` and the `SM-E-xx` vanished without being retired (#50). They were read instead.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- `$TMPDIR` was unset. The query results went to the session's scratchpad instead.

Since the last report (2026-12-02, at f82be90): #122 (ce228bf) landed the passkeys page, #123 (ba1a475) the backlog T-001 to T-005, #124 (9c99194) Q-02, and #125 (a0670ac) the pivot to an offline game (D-220 to D-231): 215 IDs of the registry retired, the system design, the page contracts and the TLA+ models removed.
- Settled because what they were about is retired (D-220, D-225, D-228): #1 (SM-E-02), #2 and #6 (the NFRs), #3 (N-14), #9 (D-137 against the flows table), #10, #15 and #23 (the flows), #11 (F-073), #12 and #41 (P-02, F-007), #14 (E-16), #42 (P-35), #43 (FL-01). #13: FL-08 and NFR-X-1 are gone, and F-053's question now asks what the three bands of a trend show. The inventory rows of P-02 that #12 and #41 quoted fall under #55.
- Settled by D-228: #8 (the support offer disappears; its screens are in #55).
- Settled in rev 805: #22 (F-019's question on a link opened without login is gone).
- Questions 1, 2, 4 and 8 are moot; 5, 6 and 7 were settled before. Question 3 is still open.
- Still open, unchanged: #7, #16 to #21, #24 to #26, at the line numbers given below.
- New: #44 to #55.

Leads for the next layers, not findings yet:
- New: the error states that say « Vérifie ta connexion » (F-056 and P-19.b, F-070 and P-27.b, F-077, F-078 and P-31.a) and the failed sends (F-016, F-018, F-019.a, F-030, F-031, F-041, F-042, F-051) assume a network. Q-04 holds them; the decision it asks for will retire their IDs.
- New: E-01 is still named « Compte utilisateur », and F-070's states say « Créer mon compte », « Création du compte… », « Ton compte n’a pas été créé. », as P-27 draws them, while D-225 has no account. Wording for the redraw of F-070 (#44).
- New: F-024's pages leave out P-27 because D-052 said « Jamais grisée » (inventory, P-27). D-225 replaces D-052 without saying whether P-27 stays out. After F-063 erases E-14, the timer starts again from zero, so it may not matter.
- New: the « Regroupements effectués » notes still name retired IDs (F-015's row, F-002 « sur P-01, P-22, P-23, P-29 », F-024 « sauf la connexion (P-01, P-02) », « Même page : F-003, F-007 … F-008 », `registry.md` lines 3416 to 3440). They record past merges, and G-02 accepts them because the IDs are retired.
- New: E-09's status « bloqué par l'un des deux » and F-078's « il n'est pas prévenu » now describe a bot; F-077's « effacées chez les deux » too. Nothing contradicts D-221 to D-223, but a spec of F-077 and F-078 will need to say what a bot does.
- Unchanged: P-11's « ⋯ » and « Ajouter » and « Débloquer » are drawn under 44 × 44 pt; there is no NFR to check them against since rev 475.
- Unchanged: D-191 lets a request be sent, cancelled and sent again; with a bot that accepts after a few seconds to a few minutes (D-221), the spec of F-034.a should say what a cancelled request does to the bot's timer.
- Unchanged: a YAML comment quoted « en train d'écrire » with a straight apostrophe in `P-09.yaml`; the file is gone.

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 46 | L3-11 (T-04) | Blocking | A | D-224, E-04, E-13, F-044, F-046, F-058, D-100, D-120, D-123, D-139 | New. D-224 (`registry.md` line 2800): « le téléphone choisit l'algorithme de chaque média, le garde avec lui (E-04) … Rien ne quitte le téléphone, ni graine ni photo … la recherche de posts (F-052) se fait sur le téléphone », with E-04, F-044, F-046 and F-058 in its `impacte`. Against it: E-04 « graine (…, seule à quitter le téléphone, D-086) » (line 1436), « algorithme …, choisi par le serveur et décrit en données (D-086, D-119) » (line 1437), « heure d'arrivée de la graine sur le serveur, pour l'effacer après 24 h (D-123) » (line 1440); F-044 « sa graine part au serveur et l'art se prépare en arrière-plan (D-120) » (line 919); F-046 « Sa graine part aussitôt au serveur (D-120) » (line 955); F-058 « renvoyé sans message tant que le serveur ne l'a pas (D-100) » (line 1172); E-13 « graine obtenue (seule envoyée, D-139) » (line 1518). Decisions come first in the precedence order, so the registry is wrong. | — | In the registry Claude Doc: E-04 « graine (empreinte de la photo ou de la vidéo, qui ne quitte pas le téléphone, D-224) », « algorithme qui dessine l'art généré, choisi par le téléphone (D-224) », and remove the line of D-123; F-044 and F-046 « l'art se prépare en arrière-plan sur le téléphone (D-224) »; F-058 « enregistrement : appliqué tout de suite (D-224) »; E-13 « graine obtenue (sur le téléphone, D-224) ». Then import and promote. |
| 47 | L3-11 (T-04) | Blocking | A | D-230, D-227, E-14, F-060, D-074, D-105, D-111, D-147 | New. D-230 (line 2836): « Le minuteur appartient au téléphone … Les règles entre plusieurs téléphones (D-105, D-111, D-147) ne s'appliquent plus », with E-14 and F-060 in its `impacte`. Against it: E-14 « compte (D-074) ; deux téléphones ouverts ensemble ne comptent qu'une fois (D-105), sauf une période arrivée plus de 7 jours après sa fin (D-147) » (line 1526); F-060 « deux téléphones hors connexion : le serveur garde le changement fait le plus tard (D-111) » (line 1202). | — | In the registry Claude Doc: E-14's first field « téléphone, pas le compte (D-230) »; remove F-060's state of D-111. Then import and promote. |
| 48 | L3-11 (T-04) | Blocking | A | D-220, D-223, F-036, D-078, D-110 | New. D-220 (line 2776): « pas de serveur de notre côté … Tout reste sur le téléphone », and D-223 has F-036 in its `impacte`. F-036 still says « « vue » enregistrée à la fermeture, renvoyée sans message tant que le serveur ne l'a pas (D-078) » (line 803), « fin : 24 h après la publication, une tâche de fond la passe à Finie et l'efface du serveur, images et « vue par » (D-079, D-110, FL-13) » (line 804), and its question cites FL-13 (line 811), retired by D-220. | — | In the registry Claude Doc: F-036 « « vue » enregistrée à la fermeture (D-078) » and « fin : 24 h après la publication, la story disparaît du téléphone (D-079) »; the question « Une story en cours de lecture sur P-10 quand sa fin arrive : la lecture va-t-elle jusqu'au bout ? ». Then import and promote. |
| 44 | L1-04 | Major | A | F-022, F-038, F-055, F-063, F-070, D-221, D-225, D-226, D-228, D-231 | New. The L1-04 query returns F-022 (`registry.md` line 615), F-038 (832), F-055 (1109), F-063 (1235) and F-070 (1292), each `design_a_mettre_a_jour: true`. Their « À dessiner » are in D-221 (the notification of an accepted invitation), D-225 (P-27 as the first screen, without back arrow; P-21 without « Se déconnecter », « Déconnecter tous les appareils » or « Clés d’accès »), D-226 (the labels of the button, the confirmation and the failure), D-228 (P-20 without its Premium line) and D-231 (P-09's header without the phone). Every file of `claude_design/` still has the hash of the 2026-12-02 publication: nothing was redrawn. | — | Step 4 of the design cycle: draw them in `claude_design/`, run prompt 9 to clear the flags, then `publish-claude-design`. |
| 45 | L3-14 | Major | A | P-03, E-03, D-228, F-015, F-015.a | New. `Main.dc.html` still draws the Premium post in the feed (lines 70 to 77, `makePremium` line 714), and the inventory lists it on P-03: « Voir un post Premium », « Soutenir le projet » (`inventaire-des-ecrans.md` lines 77, 78). D-228 retired F-015 and F-015.a, so the element is in no feature of P-03 (line 22), and no feature of P-03 is flagged: D-228's « À dessiner » names only P-20 (line 2824). E-03 still has the type « premium » (line 1421). | — | In the registry Claude Doc: add P-03 to D-228's « À dessiner » (« et le fil (P-03) sans le post Premium »), set `design_a_mettre_a_jour: true` on F-009, and remove « premium » from E-03's types. Then import and promote, and redraw P-03 with #44. |
| 49 | L3-12 | Major | B | D-220, D-024, D-054, D-078, D-100, D-110, D-120, D-123, D-132, … | New. D-220 says « Les décisions qui supposent un serveur, une connexion ou plusieurs téléphones ne s'appliquent plus » (line 2778), but names only D-129, D-133, D-134, D-218 and D-219 in its `impacte`; D-221 to D-231 name 22 more. 93 other decisions of D-001 to D-219 speak of the server, the login, the e-mail, the session, passkeys, the support offer or several phones, and none says whether it still applies. Some contradict a newer decision without being replaced: D-024 « Deux rôles : R-01 Personne non connectée (P-01, P-02) et R-02 Utilisateur connecté » (line 1663) against D-225's R-01 « Nouveau joueur » and R-02 « Joueur ». Others are half in force: D-132 (line 2248), React Native with Expo and Skia for the app, which the new system design needs, next to choices made for a server. Live features still cite them (#46, #48, #54). | — | See question 9. |
| 50 | G-03 | Major | A | NFR-X-1 to NFR-X-29, SM-E-02, SM-E-03, SM-E-04, SM-E-08, SM-E-09, SM-E-10, SM-E-12, SM-E-14, SM-E-16, D-220 | New. « Conception système » rev 474 defined `NFR-X-1` to `NFR-X-29` (« Exigences non fonctionnelles ») and nine state diagrams `SM-E-xx` (« États des entités »); rev 475 removed them. D-220 retires « ses flows (FL), nœuds (N), tables (TB) et flux de données (DF), les composants des contrats de pages (C) et les modèles TLA+ », not the NFRs or the state diagrams, and `ids_retires` (from line 2848) lists none of them. They are still cited: F-019's question « (F-041, D-085, SM-E-10) » (line 588), T-003 and T-004 (`docs/backlog.md` lines 11, 12: NFR-X-5, NFR-X-25, NFR-X-14), and many decisions (for example lines 2094, 2590). G-02 (read) fails on each citation. | — | In the registry Claude Doc, add `NFR-X-1` to `NFR-X-29` and the nine `SM-E-xx` to `ids_retires` with D-220, and name « ses exigences (NFR) et ses diagrammes d'états (SM-E) » in D-220's list. Remove SM-E-10 from F-019's question. Then import and promote. |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, F-003, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-218, D-219, NFR-X-5, NFR-X-14, NFR-X-25 | New. T-002 serves F-003 on P-01, through DF-10, DF-12 and TB-03 in PostgreSQL (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a Fastify server, Google Cloud and Sentry (lines 9, 11), which D-220 removes; T-003 and T-004 serve NFR-X-5, NFR-X-25 and NFR-X-14, which no longer exist (#50). The backlog says so (« ils attendent la nouvelle conception système », line 5) and marks all five « Blocked ». | #50, for the NFRs | When the new system design is written: give T-001 to T-005 the status « Retired (D-220) », never renumbered, and write the new walking-skeleton tasks from T-006. Until then, nothing to build from them. |
| 52 | T-04 | Minor | A | D-221, D-072, E-08, F-022 | New. D-221 (line 2782) replaces D-072, which said « E-08 ne prend pas de nouveau type », and adds a notification when a bot accepts; E-08 is in its `impacte`. E-08's types are still « like, commentaire, invitation, identification » (line 1471). F-022's description already names « les invitations qu'ils acceptent ». | — | In the registry Claude Doc, E-08 « type (like, commentaire, invitation, invitation acceptée (D-221), identification) », or let prompt 9 add it when F-022 is redrawn (#44). Then import and promote. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | New. F-037 « mis à jour en direct (D-084, D-085) » (line 817): D-222 replaces D-084, whose « En train d'écrire montre la vraie saisie de l'ami » (line 1963) no longer holds. F-028 « sans notifier l'expéditeur (D-072) » (line 701): D-221 replaces D-072 for adding a friend. | — | In the registry Claude Doc, F-037 « (D-085, D-222) »; F-028 « (D-070) » alone, or name D-221 if the owner wants the bot told. Then import and promote. |
| 54 | T-04 | Minor | A | F-009, D-054, D-225, F-019.b | New. F-009's question « Post du lien partagé supprimé ou hors de son audience après la connexion (D-054) » (line 428): there is no login since D-225, and F-019's question proposes removing « Copier le lien » (line 587). | #49 | Settle with question 9: if D-054 no longer applies, remove the question, or tie it to F-019's question on links. Then import and promote. |
| 55 | B1-01 | Minor | A | P-01, P-02, P-22, P-29, P-33, P-34, P-35, P-03.c, P-03.g, P-21.b, P-27.c, D-220, D-225, D-228 | New. The design still draws every retired screen: `Login.dc.html` (P-01), `LoginAndroid.dc.html` (P-33), `Code.dc.html` (P-02), `CleAcces.dc.html` (P-34), `MiseAJour.dc.html` (P-29), the « Clés d’accès » (P-35, `onKeys`, from line 267) and Premium (P-22, `onPremium`, from line 329) views of `Profile.dc.html`, and 29 `Etat-*` artboards: `Etat-P01-*` (6), `Etat-P02-*` (3), `Etat-P33-*` (6), `Etat-P34-*` (3), `Etat-P35-*` (6), `Etat-P22-paiement-echec`, `Etat-P22-paiement-annule`, `Etat-P03-premium-echec`, `Etat-P21-deconnexion-echec`, `Etat-P27-inscription-expiree`. The inventory describes them (sections P-01, P-02, P-22, P-29, P-33, P-34, P-35, and the rows of P-03.c, P-03.g, P-21.b, P-27.c), as it should while they are drawn. | — | In the same round as #44: remove them from `claude_design/` and `canvas.json`, then update the inventory Claude Doc (35 screens become 28), import, promote, and publish. |
| 7 | B1-01 | Minor | C | P-03, P-10, F-036, F-052, D-074, D-086, D-139, D-228 | Unchanged. `Main.dc.html` still holds a story player nothing opens (line 319) and a search state with no entry; `Profile.dc.html` computes `leaves` (line 640) and `usageHint` (line 761), never shown. `usageHint` speaks of the support offer, gone with D-228. | — | See question 3. |
| 16 | T-04 | Minor | A | D-089, F-053, P-14 | Unchanged. « origine des suggestions : à confirmer » (`inventaire-des-ecrans.md` line 358). | — | « tirées au hasard par l'app à chaque ouverture (D-089) ». Then import and promote. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged. D-040 « lettré dans l'ordre du canvas » (`registry.md` line 1743). P-03.c is retired (D-228), P-03.b is still out of canvas order. | — | Reword D-040: « lettrés dans l'ordre du canvas, sauf P-03.b, groupé par feature », or drop the order clause. Then import and promote. |
| 18 | T-04 | Minor | A | D-042, F-028, F-028.a | Unchanged. F-028 « réponse en cours : anneau dans « Accepter » » (`registry.md` line 714); inventory lines 118, 119. | — | Add « mêmes états pour Refuser (F-028.a), par analogie (D-042) » to F-028 and the inventory. Then import and promote. |
| 19 | T-04 | Minor | A | F-010, F-010.a, D-046, D-049 | Unchanged. « P-16 sans actions en variante » (`registry.md` line 3418). | — | End the F-010 row with « ; actions ajoutées par D-046 et D-049 ». Then import and promote. |
| 20 | T-04 | Minor | A | D-056, D-066, P-04.a | Unchanged. D-066 (`registry.md` line 1873) does not say it replaces D-056's text (line 1823). | — | Add to D-066's `choix` « ; remplace le texte de D-056 ». Then import and promote. |
| 21 | T-04 | Minor | A | D-056, D-061, F-022, P-04 | Unchanged. « Voir le post liké » (`inventaire-des-ecrans.md` line 121), « Ouvrir le post liké » (`registry.md` line 632). | — | « Voir le post concerné » in the inventory, « Ouvrir le post concerné depuis sa miniature » in F-022. Then import and promote. |
| 24 | T-04 | Minor | A | D-082, F-019 | Unchanged. F-019 « Envoyer à un ami (F-019.a) : amis seulement (ami ou non, E-09) » (`registry.md` line 586); D-082's `impacte` does not name F-019 (line 1955). FL-02 is gone. | — | Settle F-019's question with D-082 and add F-019 to D-082's `impacte`. Then import and promote. |
| 25 | T-04 | Minor | A | D-086, D-224, F-010, P-03 | Unchanged. « Vrais médias à la place des formes générées » (`registry.md` line 448), inventory line 70. D-224 now draws the art on the phone. | — | Reword or remove F-010's question (D-086, D-224); in the inventory, « vrais médias : art généré, D-086 ». Then import and promote. |
| 26 | T-04 | Minor | A | D-086, D-224, E-12, F-036 | Unchanged. E-12's plain « images » field (`registry.md` line 1504); D-086's `impacte` (line 1975) names neither E-12 nor F-036. FL-06 and FL-13 are gone. | — | E-12 « images (médias E-04, D-086, D-224) », E-12 and F-036 in D-086's `impacte`. Then import and promote. |

## Questions for the owner

3. **Leftover code in the design (finding 7, class C).** Unchanged.
   - a. Remove the story player and the search state from `Main.dc.html`, `leaves` and `usageHint` from `Profile.dc.html`. Recommended, in the same round as #44 and #55.
   - b. Keep the story player with an entry on the Accueil; remove the rest.
   - c. Keep them, with a decision that they are unused design code.
9. **Which old decisions still apply after D-220 (finding 49, class B).**
   - a. One new decision lists, by ID, every decision of D-001 to D-219 that no longer applies, and the part that still does for the mixed ones (D-024, D-132…); Claude drafts the list from the 93 candidates, the owner checks it. Recommended: the new system design and features #46, #48, #54 then cite only decisions in force.
   - b. Keep D-220's general rule, and settle each old decision when the new system design meets it (prompt 6). Cheaper now, but features keep citing decisions that may not apply.
   - c. Add the old server decisions to `ids_retires` with D-220. It loses their history, and a decision that is half in force (D-132) cannot be retired whole.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 86 pages and page states, 59 features, 19 variants, 14 entities, 231 decisions, 561 retired IDs). There are no flows, tables, nodes, data flows or contracts left. `newest_claude_design/` and `newest_claude_docs/` were ignored.

- Read in full: every feature and entity of `registry.md` (lines 367 to 1544), D-220 to D-231, `conception-systeme.md`, `docs/backlog.md`, `docs/questions.md`, `CLAUDE.md`.
- Read in part: the inventory sections of P-03, P-17 to P-23 and P-27; `Main.dc.html` and `Profile.dc.html` where they draw the Premium post, the Premium and « Clés d’accès » views and the old buttons of P-21.
- T-04 for D-220 to D-231: every ID in their `impacte` was read. Every feature and entity was searched for « serveur », « connexion », « appareil », « téléphones », « premium », « en direct » and the retired FL, TB and DF IDs.
- #49: a script listed the decisions of D-001 to D-219 whose `choix` speaks of the server, the login, the e-mail, the session, passkeys, the support offer or several phones, and that no decision of D-220 to D-231 names: 93. Some match only through a word (« connexion » in an error text); the list is a lead for question 9, not a verdict on each.
- #50: `conception-systeme.md` at 9c99194 (rev 474) was read for its NFR and SM-E IDs; `ids_retires` was searched for them.
- `claude_design/fake-scrolling-app/`: the SHA-256 of every file `.claude-ai.json` lists was recomputed: 99 files, all match.
- L6-05: read with `gh run list` (run 47803970590 on `main`). Nothing was run locally.
- Every open finding of the last report was looked up again at its quoted text.

## Hand-off to the code check
Commit checked: a0670ac on `main`. Verdict: not ready. Do not trust yet: the features and entities of `claude_docs/registry.md` named in #46, #47 and #48 (E-04, E-13, E-14, F-036, F-044, F-046, F-058, F-060), which still describe a server; `docs/backlog.md` (#51), whose five tasks build the online app; and the decisions of D-001 to D-219 that question 9 has not sorted.

There is nothing for the code checker to verify: there is no code, no feature is at step 10, and the system design starts over (D-220).

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: no feature has a spec |
| One route per page that holds such a feature | None yet; the registry has 28 pages, P-27 first (D-225) |
| A test identifier for every component of such a feature | None: no page contract since D-220 |
| A contract file for every data flow between an app and the server | None: no server (D-220) |
| A job folder for every background flow that is built | None: no flow since D-220. The bots' delays (D-221, D-222), their life of their own (D-223) and the end of a story (D-079) will need phone jobs in the new system design |
| A test for every rule (`BR`) and criterion (`AC`) | None: no spec |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: no model |
| A hidden test for every rule and criterion, and the guards against gamed tests | None |
| Every table and column of the data model | None: no data model since D-220; everything is stored on the phone (D-220, D-227) |
| Every event named in a spec | None |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet. D-132 (React Native with Expo, Skia) may still hold for the app: see question 9 |
