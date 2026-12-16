# Top to bottom check · Fake scrolling · 2026-12-16

Documents: commit 66d26bf (branch `tackle-docs-refresh`, one commit on `main` at ab0ea45; the working tree differs only in `claude_skills_output/1-get-latest-design-and-docs.md`, a report). Since the last report (at 98c641f): ab0ea45 (#235) redid prompt 5 on FL-27, FL-28 and FL-29 (« Conception système », Tab 1 rev 907 → 924) and reworded Q-21; 66d26bf imported nothing new, only sync stamps. `registry_db.py changes 98c641f`: 0 ID added, 4 changed (FL-27, FL-28, FL-29, Q-21 `texte`), 0 removed, no sizing entry changed, no one-way change · Mode: B (database built from the docs at commit 66d26bf, fingerprint 6df640ccbc73ac8f, so L0-03 passes)
Method followed: version of 2026-12-15 (check instruction revision 75), unchanged since the last report
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b, P-12.d (iPhone) and P-12.c, P-12.e (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Ready for the code check

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: every input of step 8 exists; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | passed (L1-01, D-197; L1-02 unchanged; L1-03: the 56 files `claude_design/fake-scrolling-app/.claude-ai.json` lists all match their SHA-256, recomputed; the design has not changed since 98c641f, only its sync stamp; L1-04 passed by query) | 0 | 0 | 0 |
| DS Design system | passed (DS-01, DS-05 by query; DS-02 to DS-06 unchanged) | 0 | 0 | 0 |
| L2 Raw extraction | passed (35 screens, 48 states; the inventory unchanged since 98c641f) | 0 | 0 | 0 |
| L3 Registry | passed (L3-01 to L3-04, L3-08, L3-10 by query; `registry.md` unchanged since 98c641f; L3-11: FL-27's new lines follow D-382 (4) and D-386, FL-28's follow D-387; L3-12: Q-19, Q-20 and Q-21 open in `docs/questions.md`; L3-13, L3-14 unchanged) | 0 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | findings (L5-01, L5-06, L5-07 by query; L5-02: FL-27 step 8 now reads E-04 « pour une vidéo du catalogue, son fichier dans le cache » (`01-tab-1.md` line 600), FL-28 step 4 bis has F-087 write E-17 as F-087's `operations` say; #101 grown with FL-28's sentence; L5-03: FL-27's error rows for the share sheet and P-07, P-07.b now cover the catalogue frame (lines 650, 651), FL-28 still ends on P-17 or P-27; L5-04: FL-28's open gap on F-055's two rows, unchanged, is a precision of a description, not a missing feature) | 0 | 0 | 1 |
| L6 Entity states and TLA+ | findings (L6-04 by query; L6-05 passed: `tla-models.yml` run 49506727840 on `main` at 81d88b1, « success », still the last run, and `docs/system-design/` unchanged since 81d88b1; #102, #103 unchanged) | 0 | 0 | 2 |
| L7 NFRs | passed (L7-02, L7-07 by query; no NFR changed) | 0 | 0 | 0 |
| L8 Data model | passed (L8-01 to L8-04 by query; no table changed; L8-05, L8-06 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | passed (L9-01 to L9-05 by query; no data flow, node or threat changed; DF-111, DF-112 already said what FL-27 now says; L9-06 to L9-10 unchanged) | 0 | 0 | 0 |
| L10 Page contracts | findings (L10-01, L10-03 to L10-10, L10-12, L10-13 by query; no contract changed; C-07-09, C-09-24, C-17-43, C-40-06 agree with FL-27's new rows (D-382 (4), D-386); #112, #113 unchanged) | 0 | 0 | 2 |
| INF Infrastructure | findings (INF-01 to INF-05, INF-10 by query; the « Infrastructure » tab did not change; INF-08, INF-09 unchanged; INF-06, INF-07 not reached (no queue, no replica); #124 unchanged) | 0 | 0 | 1 |
| L11 Feature specs | passed as far as step 8 goes (L11-01, L11-02 by query; no spec changed; L11-10 unchanged) | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 by query: Q-19, Q-20 and Q-21 open in `docs/questions.md` only; Q-21 now says FL-27 is aligned (line 160); L12-05: D-220, no forced update; L12-06 not reached, no product brief; L12-07: #104 unchanged; L12-08, L12-09 not reached) | 0 | 1 | 1 |
| B12 Planning and agent documents | findings (B12-01: #51, under L12; B12-02 by query; B12-03 passed, `CLAUDE.md` unchanged) | 0 | 0 | 0 |
| B11 Feature specs | passed (unchanged; B11-02 to B11-04 not reached: no criterion, no event) | 0 | 0 | 0 |
| BINF Infrastructure | passed (BINF-01 by query; BINF-02 unchanged) | 0 | 0 | 0 |
| B10 Page contracts | findings (B10-02, B10-03 by query; #114 unchanged; the rest under #112) | 0 | 0 | 1 |
| B9 Data flows and threat model | passed (B9-01 to B9-04 by query; unchanged) | 0 | 0 | 0 |
| B8 Data model | passed (B8-01 to B8-03 by query; unchanged) | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01 unchanged; B7-02: #119) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (unchanged) | 0 | 0 | 0 |
| B5 Flows | passed (FL-27's new lines come from D-379, D-382 (4) and D-386; FL-28's step 4 bis and end from D-387 and FL-31; FL-29's from the switch's drawn name) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (unchanged) | 0 | 0 | 0 |
| B2 Raw extraction | passed (unchanged) | 0 | 0 | 0 |
| BDS Design system | passed (BDS-01, BDS-02 by query; unchanged) | 0 | 0 | 0 |
| B1 Design | passed | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02, G-05 by query; G-03 passed by query with `--since 98c641f` (the docs of the last report) and with `--since ab0ea45` (the base of the branch): no ID gone; G-04: FL-27, C-07-09, DF-111 and DF-112 now say the same image for « Partager ailleurs »; #126, #63, #72, #90, #105, #116, #118 unchanged, and #125, caused by #124, not counted again; G-06 not reached) | 0 | 0 | 7 |
| T Traces from the top down | findings (T-01 passed; T-02 not reached; T-03 passed; T-04: D-382 (4) and D-386 now reach FL-27 (#138 narrowed), D-387 reaches FL-28's list and step 4 bis; new #139 (D-386 missing from FL-29) and #140 (decisions cited in flows but missing from their lists, older than this run); #136, #137, #135, #123, #121, #115, #117, #99, #74, #87, #88, #89, #64, #65, #17, #19, #20, #21, #26, #53 otherwise unchanged; T-05 passed, unchanged) | 0 | 0 | 23 |
| U Traces from the bottom up | passed (U-01 to U-04 unchanged) | 0 | 0 | 0 |

Totals: 0 blocking, 1 major, 39 minor (#125 follows from #124 and is not counted again).

Registry queries (`registry_db.py check --all --no-fail`, results in the session scratchpad): every check with a query passed with no rows. G-03 passed with `--since 98c641f` and with `--since ab0ea45`. Not reached: every L4 and B4 query (one platform); L12-08, L12-09 (no migration); G-06 (no `mise_en_production`). The CODE checks were left out: they belong to `4a-check-code-matches-docs`.

Tooling notes:
- `$TMPDIR` was unset. The query results were written to the session's scratchpad.
- `changes 98c641f` lists 75 « prompts to run again » from FL-27, FL-28 and FL-29, all data flows reached through FL-21, FL-19 or FL-31 (DF-97 to DF-108, DF-115 to DF-126). FL-27's new lines were already in DF-111, DF-112 and « Flux sensibles », FL-28's in DF-97 to DF-100 and C-23-14, and FL-29 changed only wording. Read, not findings.
- The 5 files `claude_docs/.claude-ai.json` lists also match their SHA-256.

Since the last report (at 98c641f):
- Narrowed: #138, FL-27 now says that « Partager ailleurs » of a catalogue video post sends a frame of its catalogue video, else the art of its seed (introduction, step 8, background work, the share sheet and P-07 rows, `01-tab-1.md` lines 582, 600, 611, 650, 651), with D-379, D-382 and D-386 in its list. D-323, D-379's Skia brick, NFR-X-37, the threat model's share row and F-019.c's `difference` still say « art généré » only.
- Grown: #101, with FL-28's sentence « F-066, F-067 et F-087 écrivent » (line 697).
- New: #139 (D-386 in FL-27 but not in FL-29) and #140 (D-220, D-273, D-276 cited in flows but missing from their lists; these predate this run and were not reported before).
- Still open, unchanged: #51, #135, #136, #137, #102 to #105, #112 to #119, #121, #123 to #126, #99, #90, #63, #72, #74, #87, #88, #89, #64, #65, #17, #19, #20, #21, #26, #53.
- 39 decisions chosen on autopilot wait for the owner's review (`registry_db.py auto-decisions --count`), unchanged.

Leads for the next layers, not findings yet:
- Q-21's text misses a comma: « la ligne de la feuille de partage dans « Flux sensibles » le contrat du bouton … » (`docs/questions.md` line 160). Wording.
- FL-28's P-23 row « … et vidéos avec les données mobiles désactivées (D-375) (D-103, D-227, D-243) » still has two parentheses in a row (`01-tab-1.md` line 714); prompt 5 was redone on FL-28 without changing it. Wording.
- The infrastructure's last section says « Les choix sont D-373 et D-385, pris sur pilote automatique et à revoir par le propriétaire » (`03-infrastructure.md` line 110): the owner's verdict on D-385 may change the region or the backup.
- D-387 is to review too: if the owner picks « pas de ligne » or « Environ 1 Mo par vidéo. », the design, the inventory row (line 466), C-23-14's first state and now FL-28's step 4 bis change with it.
- C-03-35 and its siblings write TB-60 through DF-97 and DF-99, whose `features` do not list F-011, F-012 or F-036; D-382 (5) says FL-31 step 4 does the write. Coherent as decided; noted so that the code check looks for the write in FL-31's job.
- Older ones, carried: the stores' privacy forms (Q-19); NFR-X-53 in the infrastructure's introduction; N-16's redone VACUUM; the store's window missing from « Le graphe »'s list; FL-30's own gap on D-299; the meaning of `frequence: continue`; NFR-X-54 against D-362's development build; P-26's descriptions; Q-17's fallback in C-12-17, C-12-21, C-12-24, C-38-02; « 2 min » of D-114; C-03-54 and C-08-31 on P-03.d, P-08.b; the headings of P-03, P-08, P-11, P-23; C-14-12 and D-158; and the older ones (FL-18's F-083 for R-01, D-353 (3), P-30's rows, D-341 to D-352 said by flows only, F-016.b and F-027.a in no flow, the wording leads, D-169).

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219 | Unchanged. T-002 builds P-01 through DF-10, DF-12 and TB-03 on a PostgreSQL server (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 and D-334 remove; T-003 still names a flag `F-003`; D-133 and D-137 no longer apply (D-243, D-379). All five « Blocked ». | — | T-001 to T-005 « Retired (D-220) », never renumbered, and the new walking-skeleton tasks from T-006, now that #127 is resolved (D-385): the catalogue, its cache and its fake host belong to the skeleton. |
| 139 | T-04, G-04 | Minor | A | D-386, FL-29, FL-27, P-09, P-17, P-40 | New. FL-27 now says the tile on P-17, P-40 and the card on P-09 show, for a video of an invented account, « l’image de sa vidéo du catalogue, sinon l’art de sa graine (D-386) » (`01-tab-1.md` lines 634, 644). FL-29's row for the same tiles and card still says only « Sa première image, immobile, sans signe ; le post s'ouvre en entier au toucher (D-162, D-344) » (line 786), and D-386 is not in FL-29's list (line 744). | — | FL-29's row: « … sans signe ; pour une vidéo d'un compte fictif sur P-09, P-17 ou P-40, l'image de sa vidéo du catalogue, sinon l'art de sa graine (D-386) ; … », and D-386 in its list. |
| 140 | T-04 | Minor | A | D-220, D-273, D-276, FL-18, FL-19, FL-20, FL-22, FL-23, FL-24, FL-28 | New, older than this run. A decision cited in a flow's introduction or steps is missing from that flow's « Décisions : » list: D-220 in FL-18, FL-19, FL-20, FL-22, FL-23, FL-24 and FL-28 (« Tout se passe sur le téléphone … (D-220) », `01-tab-1.md` lines 10, 60, 115, 248, 304, 363, 671); D-273 in FL-19 step 4 (line 74); D-276 in FL-24 step 12 (line 387). Not covered by #74, #99, #123 or #136. | — | Add D-220 to those seven lists, D-273 to FL-19's and D-276 to FL-24's. |
| 135 | T-04, G-04 | Minor | A | D-374, D-375, D-377, F-009, F-011, F-012, F-052 | Unchanged. D-374 names F-009, F-011, F-012 in its `impacte`, D-375 and D-377 name F-052; none of the four cites them. F-052 still reads « trouvés et générés sur le téléphone (D-088, D-139, D-224, D-307, D-310) » (`registry.md` line 1040), while D-377 places every catalogue video on the line and downloads the missing ones. FL-31's « Manques du registre » says « F-009 et F-087 les décrivent » (the download and the cache, `01-tab-1.md` line 931); F-009's description (line 398) says nothing of them. | — | F-009, F-011, F-012: « vidéos des comptes fictifs tirées du catalogue, lues dans le cache, l'art de leur graine sans le fichier (D-374, D-375, D-376) »; F-052: « … générés sur le téléphone, ou tirés du catalogue par leur graine, téléchargés pendant l'anneau (D-375, D-377) ». |
| 136 | T-04 | Minor | A | FL-31, D-378, D-379, D-380, D-381, D-383, D-384 | Unchanged. FL-31's list reads « Décisions : D-086, D-221, D-224, D-227, D-269, D-272, D-307, D-351, D-358, D-374, D-375, D-376, D-377, D-385 » (`01-tab-1.md` line 887). It leaves out D-378, D-379, D-380, D-381, which each name FL-31 in their `impacte` or rule its numbers (D-380 is cited in FL-31 itself, line 902), and D-383, D-384. | — | Add D-378, D-379, D-380, D-381, D-383 and D-384 to FL-31's list. |
| 137 | T-04, G-04 | Minor | A | D-362, D-365, D-379, D-381, NFR-X-54 | Unchanged: N-20 and N-21 cite D-379 (`03-infrastructure.md` lines 46, 51), but three places give the replaced decision alone: NFR-X-54 « Source : modèle de menaces (Conception système), D-220, D-362 » (`docs/cross-cutting.md` line 34); the threat model's icon row « (D-338, D-365) » (`02-modele-de-menaces.md` line 28); the media section « (D-224, D-232, D-362) » (`01-tab-1.md` line 1007). | — | Replace D-362 by D-379 and D-365 by D-381 in those three places. |
| 138 | T-04, G-04 | Minor | A | D-382, Q-21, D-323, D-379, NFR-X-37, F-019.c | Narrowed: FL-27 now follows D-382 (4) (prompt 5 redone in ab0ea45, `01-tab-1.md` lines 582, 600, 611, 650, 651). Still « en art généré » only: D-323 « une seule image fixe, en art généré (D-224) » (`registry.md` line 3465); D-379's Skia brick; NFR-X-37 « l'image générée d'un post » (`docs/cross-cutting.md` line 25); the threat model's share row « Une seule image en art généré (NFR-X-37) » (`02-modele-de-menaces.md` line 23); F-019.c's `difference` « avec l'image générée du post (D-242) » (`registry.md` line 571). Q-21 (`docs/questions.md` line 160) lists exactly these, with no product choice. Precedence: D-382, the latest decision, wins. | — | As Q-21 recommends: those lines cite D-382 (4); then close Q-21. |
| 112 | L10-11, B10-04 | Minor | A | C-03-31, C-39-02, C-42-02, C-13-14, C-27-10, C-03-52, C-06-08, C-06-11, C-16-37, C-17-30 | Unchanged (inventory lines 23, 517, 635, 700; Compose.dc.html lines 140 to 142; Main line 613, Search lines 483, 622; Profile line 1143). | — | Add the missing states, and write the texts as drawn. |
| 113 | L10-02 | Minor | A | C-04-13, C-03-34, C-03-35, C-09-30, C-39-02, C-42-02 | Unchanged (inventory lines 69, 635, 700; `P-16.yaml` line 2; `P-03.yaml` line 2; `P-09.yaml` line 2). | — | Add the two comment lines; reword the two others to say where the element went. |
| 124 | INF-10, G-04 | Minor | A | NFR-X-33, D-359, D-373, N-16, N-17, E-14, E-19 | Unchanged (`docs/cross-cutting.md` line 16; `03-infrastructure.md` lines 45, 59, 60; D-359 `registry.md` line 3740). | — | NFR-X-33: « … ; un plantage perd au plus les 5 dernières secondes du temps compté par le minuteur et du temps gratuit (D-359) ». |
| 114 | B10-01 | Minor | A | C-16-24 to C-16-27, C-30-14 to C-30-17, C-30-19, C-30-20, C-39-06 to C-39-09, C-42-06, C-42-07, C-42-09, C-42-11, D-343, D-345, D-350 | Unchanged (C-16-24, C-16-26, C-30-14, C-30-16, C-42-06 cite D-374 to D-380 for their catalogue states only). | — | Each cites its decision. |
| 115 | T-04, L10-09 | Minor | A | C-03-31, D-325, D-276, C-04-11, D-273, P-10, D-081, D-282 | Unchanged (D-276 `registry.md` line 3190; `P-10.yaml` line 6). | — | D-276 in C-03-31; « parfois » in C-04-11; P-10's parameter « le compte : son @ (TB-52.auteur) ». |
| 121 | T-04 | Minor | A | D-370, F-044, F-045 | Unchanged (D-370 `registry.md` line 3824; F-044 line 911). | — | F-044 and F-045 say D-370, as proposed before. |
| 123 | T-04 | Minor | A | D-373, FL-18 to FL-23, FL-28 | Unchanged: prompt 5 redone on FL-28 added D-387 to its list but not D-373 (D-373 `registry.md` line 3854; the lists at `01-tab-1.md` lines 10, 60, 115, 188, 248, 304, 671). | — | Add D-373 to those seven lists (D-385 precises it for the catalogue only; D-373 still rules the phone). |
| 125 | G-04 | Minor | B | D-359, D-287, NFR-X-33, DF-97 to DF-104, E-14, E-19 | Unchanged (`01-tab-1.md` line 1603; D-359 `registry.md` line 3740). | #124 is the same 5 s, missing from NFR-X-33 | See the question. |
| 126 | G-04 | Minor | A | N-16, F-063, C-21-17, TB-55, FL-28, NFR-X-56 | Unchanged (`03-infrastructure.md` line 48; `docs/pages/P-21.yaml` line 14; TB-55 `01-tab-1.md` line 1443). | — | N-16: « vide la base, sauf les tendances du jour (C-21-17, FL-28), en une seule transaction … ». |
| 116 | G-04 | Minor | A | NFR-X-38, E-13, TB-55, D-307 | Unchanged (`docs/cross-cutting.md` line 26; `01-tab-1.md` lines 1554, 1555, 1804). | — | NFR-X-38 « ni sa graine, calculée en mémoire (D-307, D-309) »; « Propriétaire »: « tendances du jour (D-308) ». |
| 117 | T-04 | Minor | A | D-366, FL-21, D-363, F-017 | Unchanged (D-366 `registry.md` line 3796; FL-21 row `01-tab-1.md` line 235; F-017 line 525). | — | FL-21: a row « Nouveau téléphone, sans achat · les 30 min reviennent ; le jeu revient avec la sauvegarde (D-366) », and D-366 in its list. F-017: « commentaires d'un post inventé recomposés de sa graine (D-363) ». |
| 118 | G-04 | Minor | A | F-057.a | Unchanged (`registry.md` line 1127). | — | « sous le libellé « Identifiant » ». |
| 119 | B7-02 | Minor | B | NFR-X-42 to NFR-X-46, D-356 | Unchanged (`docs/cross-cutting.md` lines 44 to 48); NFR-X-46's 3 s comes from D-378 (6), the percentiles still from no decision. | — | See the question. |
| 101 | L5-02, G-04 | Minor | A | FL-20, FL-25, FL-26, FL-28, FL-30, F-030, F-041, F-042, F-066, F-067, F-087 | Grown. Unchanged in FL-20, FL-25, FL-26, FL-30 (`01-tab-1.md` lines 142, 463, 535, 831). New in FL-28, redone in ab0ea45: « F-066, F-067 et F-087 écrivent » (line 697), while their `operations` are [lecture, écriture] (`registry.md` lines 1235, 1248, 1449), steps 4 and 4 bis read E-17, and FL-28's own gap says « F-066 et F-067 lisent et écrivent E-17 (D-353) » (line 736). | — | « lisent et écrivent » in those five sentences. |
| 102 | L6-02, B6-03 | Minor | A | SM-E-14, FL-23, D-288 | Unchanged (`01-tab-1.md` line 1135; FL-23 line 346; `SM_E_14.tla` `Return`). | — | The row and `N --> S` in SM-E-14. |
| 103 | L6-02, B6-03 | Minor | A | SM-E-19, D-227, D-253, D-280 | Unchanged (`01-tab-1.md` lines 1176, 1183; `SM_E_19.tla` `Reinstall`). | — | The row in SM-E-19. |
| 104 | L12-07 | Minor | A | D-220, D-367, D-373 | Unchanged. `CLAUDE.md` line 20 « Both are empty since D-220 », while `docs/system-design/` holds three models and `docs/pages/` 35 contracts; `docs/features/` and `docs/cross-cutting.md` are not listed; line 14 describes « Conception système » as « the flows (FL-xx) and, later, the rest of the system design », while it has three tabs (flows and data, threat model, infrastructure). | — | `CLAUDE.md`: the two folders as they are; a line for `docs/features/` and `docs/cross-cutting.md`; « Conception système »: its three tabs. |
| 105 | G-04 | Minor | A | SM-E-14 | Unchanged (`SM_E_14.tla` line 44). | — | « … so the timer exists ». |
| 99 | T-04 | Minor | A | D-351, D-353, D-355 | Unchanged (`registry.md` lines 3662, 3682, 3698); D-351 still cited in FL-27 steps (`01-tab-1.md` lines 593, 596) and FL-30 (line 859) without being in their lists. | — | Add them to the flows' lists. |
| 90 | G-04, T-04 | Minor | A | Q-02, Q-08, D-333 | Unchanged: Q-02 « la part du store (15 %) » (`docs/questions.md` line 33), Q-08 and D-333 20 % (lines 78 to 82). | — | Update line in Q-02. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | Unchanged (D-253 `registry.md` line 3054, D-228 line 2904; `docs/questions.md` line 12). | — | D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » »; Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». |
| 72 | G-04, T-04 | Minor | A | D-288, D-278, F-083, FL-21 | Unchanged (D-288 `registry.md` line 3264; F-083 line 1380; FL-21 `01-tab-1.md` line 229). | — | As proposed before. |
| 74 | T-04 | Minor | A | D-275, D-267, D-298, D-314, D-310, D-311, D-312, D-318, D-057, D-281, D-296, D-210 | Unchanged (`01-tab-1.md` lines 10, 60, 115, 188, 363, 439, 507; FL-30's gap line 805). D-318 is still cited in FL-27's entries (line 586), not in its list. | — | Add each to its flow's list. |
| 87 | T-04 | Minor | A | D-308, F-053, F-053.a | Unchanged (`registry.md` line 1066). | — | As proposed before. |
| 88 | T-04, G-04 | Minor | A | D-063, F-070, F-058 | Unchanged (D-063 `registry.md` line 1936; F-070 line 1268). | — | As proposed before. |
| 89 | T-04 | Minor | A | D-318, D-327, FL-24, FL-25, FL-26, P-39, P-40, P-42 | Unchanged (`01-tab-1.md` lines 367, 374, 443, 511, 517). | — | Add P-39, P-40 and P-42 to those entries and first steps. |
| 64 | T-04 | Minor | A | D-250, F-005, D-252, F-070 | Unchanged (D-250 `registry.md` line 3034, D-252 line 3046; F-005 line 378). | — | As proposed before. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, P-13, D-119, D-224, F-042, P-25, D-157, P-11, D-221 | Unchanged (inventory lines 223, 277, 488, 511; `registry.md` line 878). | — | As proposed before. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged (`registry.md` line 1821). | — | As proposed before. |
| 19 | T-04 | Minor | A | F-010, D-046, D-049 | Unchanged (`registry.md` line 4593). | — | As proposed before. |
| 20 | T-04 | Minor | A | D-056, D-066 | Unchanged (`registry.md` lines 1899, 1949). | — | As proposed before. |
| 21 | T-04 | Minor | A | D-056, D-061, D-274, P-04 | Unchanged (inventory line 70). | — | As proposed before. |
| 26 | T-04 | Minor | A | D-086, E-12, F-036 | Unchanged (E-12's « images » `registry.md` line 1560; D-086 line 2049). | — | As proposed before. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged (`registry.md` lines 694, 803). | — | As proposed before. |


« As proposed before »: the fix written for that finding in the report of 2026-12-15 (at 3644692), unchanged. Every fix to a Claude Doc (registry, « Conception système » and its three tabs, inventory) is made there first, then imported and promoted (`1-get-latest-design-and-docs`). The contracts, the specs, `docs/cross-cutting.md`, `docs/questions.md`, `CLAUDE.md` and the models are fixed in the repo. Only `01-tab-1.md` and `docs/questions.md` changed since 98c641f, line for line, so every line number above is still right.

## Questions for the owner
No new question. Q-19, Q-20 (the catalogue's domain name and Cloudflare account) and Q-21 are open in `docs/questions.md`, and D-385 and D-387 wait for the owner's review as autopilot choices (`3-check-autopilot-choices`), with 37 others.

- **#125: the time spent in a system window when the phone ends the app there.** 1. (Recommended) Say it in D-359 and NFR-X-33 (with #124): in a system window the counted time is written every 5 s when the system lets the app run, and at the latest on return; if the system ends the app there, that window's time is lost, in the player's favour. 2. Keep « 5 s au plus » everywhere: the app writes the counted time as it opens a system window. 3. Count a system window's time only on return, from the time it opened and closed.
- **#119: how strict are the speed tests.** 1. Keep the numbers of the tests as written (90th and 95th percentiles, the sample sizes) and add them to D-356. 2. Every measure at its limit every time (100th percentile). 3. Change the percentiles.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 35 pages and 48 page states, 64 features, 22 variants, 16 entities, 387 decisions, 21 questions, 5 tasks, 14 flows, 102 tokens, 33 primitives, 17 model rules, 31 NFRs, 22 tables, 15 nodes, 38 data flows, 35 contracts and 410 components, 23 threats, 5 sizing entries, 3 regions, 1 resource). Nothing was sampled.

- Read: the whole diff of the docs and the design since 98c641f (`01-tab-1.md`: FL-27, FL-28, FL-29; `docs/questions.md`: Q-21; the two `.claude-ai.json` stamps); against them, D-323, D-379, D-382, D-386, D-387, F-019.c, F-066, F-067, F-087, C-07-09, C-09-24, C-17-43, C-40-06, NFR-X-37 and the threat model's share row. Every other document is unchanged since 98c641f (`git diff 98c641f HEAD --stat`), so the other findings keep their evidence.
- For #140, a script compared, for each of the 14 flows, the decisions cited in its introduction, steps and rows (its « Manques du registre » section left out) with its « Décisions : » list.
- Design: the SHA-256 of every file `claude_design/fake-scrolling-app/.claude-ai.json` lists was recomputed (56 files, all match), and those of `claude_docs/.claude-ai.json` (5 files, all match).
- L6-05: `gh run list --workflow tla-models.yml --branch main` (run 49506727840, `main` at 81d88b1, success, still the last run); `docs/system-design/` unchanged since 81d88b1.
- Commands this run: `check --all --no-fail` (session scratchpad `registry_checks.md`), `check G-03 --since 98c641f`, `check G-03 --since ab0ea45`, `changes 98c641f`, `where D-386`, `auto-decisions --count`. TLC was not run locally.

## Hand-off to the code check
Commit checked: 66d26bf. Verdict: ready for the code check. No document carries an open Blocking finding. The backlog still describes the old online app (#51): the code checker should not take T-001 to T-005 as the work to check. The accessible names to test are the contracts' (D-193); the design's `aria-label`s are drafts.

There is no code yet. What the code will have to hold, from the documents today:

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: eight specs started at step 7 (F-024, F-034, F-060, F-061, F-063, F-077, F-078, F-083), no feature at step 10 |
| One folder per entity that such a feature's server folder uses | None: no app server (D-220, D-378, D-385) |
| One route per page that holds such a feature | None yet; 35 pages, P-03 to P-42 |
| A test identifier for every component of such a feature | 410 components in `docs/pages/`, for later; none of a feature at step 10 |
| A contract file for every data flow between an app and the server | None: no server. Network flows: the stores' (DF-105 to DF-108, D-361) and the catalogue host's (DF-123 to DF-126, D-381); the catalogue list's shape is TB-61, checked by NFR-X-59 |
| A boundary test for every such contract file | None yet; the catalogue list and its files will need one, against the fake host (D-375 (3), D-385 (7), NFR-X-59) |
| A job folder for every background flow that is built | None built. FL-19, FL-20, FL-22, FL-23 and FL-31 run app open or on return, with no queue (D-272, D-373, D-376, D-385) |
| A test for every rule (`BR`) and criterion (`AC`) | 17 BRs (16 in the specs, BR-X-1), each checked by a TLA+ rule; no AC yet |
| A test, a benchmark or a load scenario for every requirement (`NFR`) | NFR-X-30 to NFR-X-60 (31), each with its test; those of NFR-X-30, NFR-X-57, NFR-X-58, NFR-X-59 against the fake host (D-385 (7)) |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: the three models pass (run 49506727840) |
| A hidden test for every rule and criterion, and the guards against gamed tests | None yet (T-005, blocked) |
| Every table and column of the data model | TB-40 to TB-58 and TB-60 in one SQLite database (N-16), TB-59 in the phone's vault (N-17), TB-61 a JSON file in the video cache (N-29) (D-359, D-364, D-380); TB-43.video_catalogue and TB-57.videos_donnees_mobiles included |
| Every event named in a spec | None; nothing of the player leaves the phone (D-334, D-374, NFR-X-36) |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet; the modules of D-379 are the allow-list of NFR-X-36's dependency lint |
| A folder for every primitive of the design system | Not yet: 33 primitives (UI-01 to UI-33) and 102 tokens |
| The infrastructure as code | IR-01 (the R2 bucket, our domain, Cloudflare's cache and the write token) in `infra/`, created at the beta (D-385 (6)); the fake host is a test tool, outside `infra/` |
