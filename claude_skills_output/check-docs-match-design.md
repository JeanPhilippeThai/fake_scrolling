# Top to bottom check · Fake scrolling · 2026-12-16

Documents: commit 5c78085 (branch `tackle-docs-refresh`, one local commit on `origin/main` at 95879f2; the working tree differs only in `claude_skills_output/1-get-latest-design-and-docs.md`, a report). Since the last report (at cd04dfb, whose docs are f7ab644's): 95879f2 (#233) redid steps 5, 7 and 8 for the catalogue videos on autopilot (D-376 to D-384, FL-31, NFR-X-57 to NFR-X-60, TB-60, TB-61, N-29, N-30, DF-119 to DF-126, Q-19, the threat model, ten page contracts, F-063's spec); 5c78085 is an import with no change on claude.ai, only the sync stamps. `registry_db.py changes f7ab644`: 27 IDs added, 60 changed, 0 removed · Mode: B (database built from 5c78085, fingerprint 7b53f5cb5b65cb02, so L0-03 passes)
Method followed: version of 2026-12-15 (check instruction revision 75), unchanged since the last report
Platforms: mobile, one design shared by iOS and Android (D-197, D-243); the only pages of one phone are P-12.b, P-12.d (iPhone) and P-12.c, P-12.e (Android) (per-platform registries: none; `claude_docs/registry.md` is the only registry)

## Verdict
Not ready: 1 blocking finding (#127; #131 is Blocking too, and follows from it)

## Layers
| Layer | Status | Blocking | Major | Minor |
| --- | --- | --- | --- | --- |
| L0 Method and inputs | passed (L0-03, L0-04, L0-05 by query; L0-01: every input of step 8 exists; L0-02 unchanged) | 0 | 0 | 0 |
| L1 Design | findings (L1-01, D-197; L1-02: no screen added; L1-03: the 56 files `.claude-ai.json` lists all match their SHA-256, recomputed; L1-04: #134, F-087 still flagged and P-23 still has no mobile-data switch) | 0 | 1 | 0 |
| DS Design system | passed (DS-01, DS-05 by query; DS-02 to DS-04, DS-06: neither the design nor the design system changed; the new component states use existing primitives, UI-18, UI-25, UI-31) | 0 | 0 | 0 |
| L2 Raw extraction | passed (35 screens, 48 states; the inventory did not change) | 0 | 0 | 0 |
| L3 Registry | findings (L3-01 to L3-04, L3-08, L3-10 by query: D-376 to D-384 well formed; L3-11: #127, shrunk: D-378 precises D-357 and D-358, D-379 replaces D-362, D-381 replaces D-365, but nothing revises D-373, which still contradicts D-375 (3); L3-12: Q-18's system-design work is done but for the infrastructure (#131), Q-19 open; L3-13 unchanged; L3-14: nothing drawn since) | 1 | 0 | 0 |
| L4 Canonical registry (platform merge) | not run: the app has one platform | 0 | 0 | 0 |
| L5 Flows | findings (L5-01, L5-06, L5-07 by query; FL-31 holds the catalogue's background work with 13 decision points, each leading somewhere (L5-03, L5-05); FL-18, FL-20, FL-21, FL-22, FL-25, FL-27, FL-28 and FL-29 now say what comes from the catalogue; L5-02: FL-31 step 3 writes E-04 through F-051, which writes; #101 unchanged) | 0 | 0 | 1 |
| L6 Entity states and TLA+ | findings (L6-04 by query; SM-E-04 now says a catalogue video is no state of the media (`01-tab-1.md`); L6-05 passed: `tla-models.yml` run 49506727840 on `main` at 81d88b1, « success », still the last run, and `docs/system-design/` unchanged since 81d88b1; #102, #103 unchanged) | 0 | 0 | 2 |
| L7 NFRs | passed (L7-02, L7-07 by query; read: NFR-X-30, NFR-X-31, NFR-X-32, NFR-X-35, NFR-X-36, NFR-X-37, NFR-X-41 to NFR-X-43, NFR-X-46 follow D-374 to D-378, and NFR-X-57 to NFR-X-60 each have a number or a test; #128 resolved) | 0 | 0 | 0 |
| L8 Data model | passed (L8-01 to L8-04 by query; read: E-04's catalogue video is TB-43.video_catalogue, the list is TB-61 in N-29, the videos seen are TB-60 in N-16 (D-380); #133 resolved; L8-05, L8-06 unchanged) | 0 | 0 | 0 |
| L9 Data flows and threat model | passed (L9-01 to L9-05 by query; read: N-29 and N-30 with DF-119 to DF-126 (#129 resolved); DF-123 and DF-125 `sensible: true`, each covered by the threat model's six new rows, each with its NFR or decision (L9-06, L9-07; #130 resolved); L9-09: D-379 is the stack; L9-08, L9-10 unchanged) | 0 | 0 | 0 |
| L10 Page contracts | findings (L10-01, L10-03 to L10-10, L10-12, L10-13 by query; read: C-03-31, C-03-35, C-03-37, C-10-09, C-10-10, C-15-12, C-15-14, C-16-24, C-16-26, C-30-14, C-30-16, C-42-06, C-42-08, C-07-09, C-21-17 and the components that keep an invented post follow D-382; L10-02 and L10-11 for C-23-14 wait for the drawing (#134); #112, #113 unchanged) | 0 | 0 | 2 |
| INF Infrastructure | findings (INF-01 to INF-05, INF-10 by query: N-29 has its sizing entry; INF-08 read: #131 (caused by #127), the tab still says « Aucune région ni aucun hébergeur à choisir » and `ressources: []` while D-375 (3) chooses Cloudflare R2; #124 unchanged) | 0 | 0 | 1 |
| L11 Feature specs | passed as far as step 7 goes (L11-01, L11-02 by query; F-063's spec lists FL-31, D-376, D-380, D-382; L11-10 unchanged) | 0 | 0 | 0 |
| L12 Planning and agent documents | findings (L12-01: #51; L12-02 passed; L12-03 by query: Q-19 open in `docs/questions.md` only; L12-05: D-220, no forced update; L12-06 not reached, no product brief; L12-07: #104 unchanged; L12-08, L12-09 not reached) | 0 | 1 | 1 |
| B12 Planning and agent documents | findings (B12-01: #51, under L12; B12-02 by query; B12-03 passed: `CLAUDE.md` line 7 matches D-374, D-375 and D-378) | 0 | 0 | 0 |
| B11 Feature specs | passed (unchanged; B11-02 to B11-04 not reached: no criterion, no event) | 0 | 0 | 0 |
| BINF Infrastructure | passed (BINF-01 by query: no resource; BINF-02: N-29 is needed by NFR-X-57) | 0 | 0 | 0 |
| B10 Page contracts | findings (B10-02, B10-03 by query; B10-01: the changed components are drawn; their new states are not visible, or cite D-374 to D-382, which say « Le design ne change pas »; #114 unchanged; B10-04: under #112) | 0 | 0 | 1 |
| B9 Data flows and threat model | passed (B9-01 to B9-04 by query; N-30 is a third party decided by D-375; DF-119 to DF-126 carry E-04, which F-052 and FL-31 use) | 0 | 0 | 0 |
| B8 Data model | passed (B8-01 to B8-03 by query; TB-60 and TB-61 have no entity, explained by D-380 and FL-31's « Manques du registre ») | 0 | 0 | 0 |
| B7 NFRs | findings (B7-01: NFR-X-57 to NFR-X-60 come from D-374 to D-383 and the threat model; B7-02: #119) | 0 | 0 | 1 |
| B6 Entity states and TLA+ | passed (unchanged) | 0 | 0 | 0 |
| B5 Flows | passed (FL-31 has no page step of its own; its pages are those of FL-20, FL-25, FL-27, FL-29; its decision points come from D-374 to D-377) | 0 | 0 | 0 |
| B4 Canonical registry | not run: the app has one platform | 0 | 0 | 0 |
| B3 Per-platform registries | passed (D-376 to D-384 answer D-374, D-375 and Q-18's request for the system design) | 0 | 0 | 0 |
| B2 Raw extraction | passed (the inventory did not change) | 0 | 0 | 0 |
| BDS Design system | passed (BDS-01, BDS-02 by query; unchanged) | 0 | 0 | 0 |
| B1 Design | passed | 0 | 0 | 0 |
| G Global rules | findings (G-01, G-02, G-05 by query; G-03 passed by query with `--since f7ab644` (the docs of the last report) and with `--since 96de50b`: no ID gone; G-04: #126, #125, #63, #72, #90, #105, #116, #118 unchanged; G-06 not reached) | 0 | 0 | 8 |
| T Traces from the top down | findings (T-01: C-15-12's catalogue columns reach N-29 and N-30 by DF-119 to DF-126; T-02 not reached; T-03 passed; T-04: #127, #135 shrunk; #136, #137 new; #123, #121, #115, #117, #99, #74, #87, #88, #89, #64, #65, #17, #19, #20, #21, #26, #53 unchanged; T-05: NFR-X-57 reaches N-29's sizing entry; the host of D-375 still reaches no resource, #131) | 0 | 0 | 20 |
| U Traces from the bottom up | passed (U-01: TB-43.video_catalogue → C-03-35 → F-011 → P-03 → the drawn video post; TB-60 → FL-31 step 4; TB-61 → C-15-12 and FL-31; U-02: DF-119 to DF-126 → FL-31, F-052; U-03, U-04 unchanged) | 0 | 0 | 0 |

Totals: 1 blocking, 2 major, 37 minor. Not counted again, because it follows from #127: #131 (Blocking).

Registry queries (`registry_db.py check --all --no-fail`, results in the session scratchpad): every check with a query passed with no rows, except L1-04 (one row: F-087, `registry.md` line 1441, #134). G-03 passed with `--since f7ab644` and with `--since 96de50b`. Not reached: every L4 and B4 query (one platform); L12-08, L12-09 (no migration); G-06 (no `mise_en_production`). The CODE checks were left out: they belong to `4a-check-code-matches-docs`.

Tooling notes:
- `$TMPDIR` was unset. The query results were written to the session's scratchpad.
- `.claude-ai.json` does not list `index.html`, `artifact-type/dc-runtime.js` and `project/support.js`; they are the canvas runtime, not drawn screens.
- The registry's YAML is now split into two fenced blocks between D-381 and D-382 (`registry.md` around line 3929); the script reads both (L0-04 passes), so it is no misread.

Since the last report (at cd04dfb):
- Resolved: #128 (the NFRs, D-378), #129 (the data flows, D-381), #130 (the threat model, D-383, D-384), #132 (FL-31, and FL-20 and FL-29 rewritten), #133 (TB-43.video_catalogue, D-380).
- Shrunk: #127 (only D-373 is left unrevised); #135 (F-036 now cites D-374 and D-382, F-009 now lists E-04; F-009, F-011, F-012 and F-052 still cite neither D-374 nor D-375).
- New: #136, #137 (Minor).
- Still open, unchanged: #131, #134, #51, #101 to #105, #112 to #119, #121, #123 to #126, #99, #90, #63, #72, #74, #87, #88, #89, #64, #65, #17, #19, #20, #21, #26, #53. The « Tab 1 » line numbers moved with the rerun; the table gives the new ones.
- 37 decisions chosen on autopilot wait for the owner's review (`registry_db.py auto-decisions --count`), 7 more than before (D-376, D-377, D-378, D-380, D-382, D-383, D-384).

Leads for the next layers, not findings yet:
- INF-09: DF-123 and DF-125 are sensitive for the phone's IP address, which reaches Cloudflare R2 in a region nobody chose; NFR-X-60 turns off our access logs, and what Cloudflare keeps of itself is Q-19's. The rerun of prompt 16 (#131) can say whether that meets NFR-X-35 « residence = téléphone du joueur ».
- F-019.c's `difference` « avec l'image générée du post (D-242) » (`registry.md` line 571), and NFR-X-37's « l'image générée d'un post », now also mean a frame of a catalogue video (D-382 (4)). Readable either way, since the catalogue is generative art; a wording to align when F-019 gets its spec.
- FL-27's row P-23 « … et vidéos avec les données mobiles désactivées (D-375) (D-103, D-227, D-243) » has two parentheses in a row (`01-tab-1.md`, FL-27's decision points). Wording.
- C-03-35 and its siblings write TB-60 through DF-97 and DF-99, whose `features` do not list F-011, F-012 or F-036; D-382 (5) says those flows gain only F-087 and FL-31, and FL-31 step 4 does the write. Coherent as decided; noted so that the code check looks for the write in FL-31's job, not in F-011's folder.
- Older ones, carried: the stores' privacy forms are now Q-19; NFR-X-53 in the infrastructure's introduction; N-16's redone VACUUM; the store's window missing from « Le graphe »'s list; FL-30's own gap on D-299; the meaning of `frequence: continue`; NFR-X-54 against D-362's development build; P-26's descriptions; Q-17's fallback in C-12-17, C-12-21, C-12-24, C-38-02; « 2 min » of D-114; C-03-54 and C-08-31 on P-03.d, P-08.b; the headings of P-03, P-08, P-11, P-23; C-14-12 and D-158; and the older ones (FL-18's F-083 for R-01, D-353 (3), P-30's rows, D-341 to D-352 said by flows only, F-016.b and F-027.a in no flow, the wording leads, D-169).

## Findings
| # | Check | Severity | Class | IDs | Evidence | Caused by | Proposed fix |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 127 | L3-11, T-04 | Blocking | A | D-374, D-375, D-373 | Shrunk. D-374 (`registry.md` line 3867) names D-357, D-358, D-362, D-365, D-373 and the threat model « à revoir »; the rerun (#233) revised all but one: D-378 precises D-357 and D-358, D-379 « Remplace D-362 », D-381 « Remplace D-365 », D-383 redoes the threat model. Nothing precises or replaces D-373, which still says « (1) Aucun hébergeur ni aucune région à choisir » (line 3857), against D-375 (3) « L'hébergeur est Cloudflare R2, derrière un nom de domaine à nous, payé au plus tard à la bêta » (line 3871). FL-31's « Manques du registre » (`01-tab-1.md` line 933) even sends « l'hébergeur et son domaine à l'infrastructure (D-373, D-375) », where they are not. Precedence: D-375, the owner's and the latest, wins. | — | Prompt 16 again on D-374 to D-384 (#131), with a decision that precises D-373 for the catalogue's host; then import, promote, and the doc tests again. |
| 131 | L3-11, INF-08, T-05 | Blocking | A | D-373, D-375, N-30, N-29, NFR-X-57, FL-31 | Shrunk a little: the introduction (`03-infrastructure.md` line 4) now lists N-29, and N-29 has its sizing entry (lines 63 to 72). Still: line 4 « rien n'est hébergé ni loué chez nous »; line 8 « Aucune région ni aucun hébergeur à choisir »; line 12 « Aucun dossier infra/ : rien n'est déployé hors des deux stores »; line 74 `ressources: []`. The R2 bucket, our domain and the fake host of D-375 (3) are in no resource and no region. Line 11 lists the background jobs FL-19 to FL-23, not FL-31, and cites D-362 (now replaced by D-379); line 4 says the numbers come from NFR-X-30 to NFR-X-35, while N-29's come from NFR-X-57. | #127 | Prompt 16 again: the host's region and its resources (the bucket, the domain, the fake host for tests) with their `raison` (D-375, NFR-X-30, NFR-X-59, NFR-X-60), whether they go in `infra/`; lines 4, 8, 11 and 12 rewritten for the catalogue; a decision that precises D-373. |
| 134 | L1-04 | Major | A | F-087, P-23, C-23-14, D-375, UI-12 | Unchanged. F-087 `design_a_mettre_a_jour: true` (`registry.md` line 1452; query L1-04). D-375 (2): « P-23 est à redessiner avec l'interrupteur ». `claude_design/fake-scrolling-app/project/Profile.dc.html` draws P-23's switches from a list whose only entry is « Carrousels de pause » (line 947). | — | Step 4 of the design cycle: draw the switch on P-23 under « Carrousels de pause », with UI-12, off at first; prompt 9 clears the flag and adds the row to the inventory; then `tool-send-design-to-claude-ai`. |
| 135 | T-04, G-04 | Minor | A | D-374, D-375, D-377, F-009, F-011, F-012, F-052 | Shrunk: F-036 now cites D-374 and D-382, and F-009 lists E-04. D-374 still names F-009, F-011, F-012 in its `impacte`, D-375 and D-377 name F-052; none of the four cites them. F-052 still reads « trouvés et générés sur le téléphone (D-088, D-139, D-224, D-307, D-310) » (`registry.md` line 1040), while D-377 places every catalogue video on the line and downloads the missing ones. FL-31's « Manques du registre » says « F-009 et F-087 les décrivent » (the download and the cache, `01-tab-1.md` line 931); F-009's description (line 398) says nothing of them. | — | F-009, F-011, F-012: « vidéos des comptes fictifs tirées du catalogue, lues dans le cache, l'art de leur graine sans le fichier (D-374, D-375, D-376) »; F-052: « … générés sur le téléphone, ou tirés du catalogue par leur graine, téléchargés pendant l'anneau (D-375, D-377) ». |
| 136 | T-04 | Minor | A | FL-31, D-379, D-380, D-381, D-378 | New. FL-31's list « Décisions : D-086, D-221, D-224, D-227, D-269, D-272, D-307, D-351, D-358, D-374, D-375, D-376, D-377 » (`01-tab-1.md` line 887) leaves out D-378, D-379, D-380 and D-381, which each name FL-31 in their `impacte` (D-379, D-380, D-381) or rule its numbers (D-378), and which FL-31 itself cites (step 4: « TB-60, D-380 »; « Manques du registre »: D-379, D-381). | — | Add D-378, D-379, D-380, D-381 (and D-383, D-384) to FL-31's list. |
| 137 | T-04, G-04 | Minor | A | D-362, D-365, D-379, D-381, NFR-X-54 | New. D-379 « Remplace D-362 » and D-381 « Remplace D-365 », yet some documents still give the replaced one alone as their source: NFR-X-54 « Source : modèle de menaces (Conception système), D-220, D-362 » (`docs/cross-cutting.md` line 34); the infrastructure's N-20 and N-21 `raison: [… D-362]` (`03-infrastructure.md` lines 30, 35); the threat model's icon row « (D-338, D-365) » (`02-modele-de-menaces.md` line 28); the media section « (D-224, D-232, D-362) » (`01-tab-1.md` line 1007). The other mentions name both (NFR-X-36) or tell the history (`01-tab-1.md` line 1599). | — | Replace D-362 by D-379 and D-365 by D-381 in those five places (the infrastructure's with #131). |
| 51 | L12-01, B12-01 | Major | A | T-001 to T-005, P-01, DF-10, DF-12, TB-03, D-132, D-133, D-134, D-137, D-218, D-219 | Unchanged. T-002 builds P-01 through DF-10, DF-12 and TB-03 on a PostgreSQL server (`docs/backlog.md` line 10), all retired by D-220 and D-225; T-001 and T-003 build a server, Google Cloud and Sentry (lines 9, 11), which D-220 and D-334 remove; T-003 still names a flag `F-003`; D-133 and D-137 no longer apply (D-243, D-379). All five « Blocked ». | — | T-001 to T-005 « Retired (D-220) », never renumbered, and the new walking-skeleton tasks from T-006, once #127 is done (the catalogue, its cache and its fake host belong to the skeleton). |
| 112 | L10-11, B10-04 | Minor | A | C-03-31, C-39-02, C-42-02, C-13-14, C-27-10, C-03-52, C-06-08, C-06-11, C-16-37, C-17-30 | Unchanged (inventory lines 23, 516, 634, 699; Compose.dc.html lines 140 to 142; Main line 613, Search lines 483, 622; Profile line 1143). | — | Add the missing states, and write the texts as drawn. |
| 113 | L10-02 | Minor | A | C-04-13, C-03-34, C-03-35, C-09-30, C-39-02, C-42-02 | Unchanged (inventory lines 69, 634, 699; `P-16.yaml` line 2; `P-03.yaml` line 2; `P-09.yaml` line 2). | — | Add the two comment lines; reword the two others to say where the element went. |
| 124 | INF-10, G-04 | Minor | A | NFR-X-33, D-359, D-373, N-16, N-17, E-14, E-19 | Unchanged (`docs/cross-cutting.md` line 16; `03-infrastructure.md` lines 45, 59, 60; D-359 `registry.md` line 3741). | — | NFR-X-33: « … ; un plantage perd au plus les 5 dernières secondes du temps compté par le minuteur et du temps gratuit (D-359) ». |
| 114 | B10-01 | Minor | A | C-16-24 to C-16-27, C-30-14 to C-30-17, C-30-19, C-30-20, C-39-06 to C-39-09, C-42-06, C-42-07, C-42-09, C-42-11, D-343, D-345, D-350 | Unchanged (C-16-24, C-16-26, C-30-14, C-30-16, C-42-06 now cite D-374 to D-380 for their catalogue states only). | — | Each cites its decision. |
| 115 | T-04, L10-09 | Minor | A | C-03-31, D-325, D-276, C-04-11, D-273, P-10, D-081, D-282 | Unchanged (D-276 `registry.md` line 3191; `P-10.yaml` line 6). | — | D-276 in C-03-31; « parfois » in C-04-11; P-10's parameter « le compte : son @ (TB-52.auteur) ». |
| 121 | T-04 | Minor | A | D-370, F-044, F-045 | Unchanged (D-370 `registry.md` line 3825; F-044 line 911). | — | F-044 and F-045 say D-370, as proposed before. |
| 123 | T-04 | Minor | A | D-373, FL-18 to FL-23, FL-28 | Unchanged (D-373 `registry.md` line 3855; the lists at `01-tab-1.md` lines 10, 60, 115, 188, 248, 304, 671). | — | Add D-373 to those seven lists, or the decision that precises it (#127). |
| 125 | G-04 | Minor | B | D-359, D-287, NFR-X-33, DF-97 to DF-104, E-14, E-19 | Unchanged (`01-tab-1.md` line 1603; D-359 `registry.md` line 3741). | #124 is the same 5 s, missing from NFR-X-33 | See the question. |
| 126 | G-04 | Minor | A | N-16, F-063, C-21-17, TB-55, FL-28, NFR-X-56 | Unchanged (`03-infrastructure.md` line 48; `docs/pages/P-21.yaml` line 14; TB-55 `01-tab-1.md` line 1443). | — | N-16: « vide la base, sauf les tendances du jour (C-21-17, FL-28), en une seule transaction … ». |
| 116 | G-04 | Minor | A | NFR-X-38, E-13, TB-55, D-307 | Unchanged (`docs/cross-cutting.md` line 26; `01-tab-1.md` lines 1554, 1555, 1804). | — | NFR-X-38 « ni sa graine, calculée en mémoire (D-307, D-309) »; « Propriétaire »: « tendances du jour (D-308) ». |
| 117 | T-04 | Minor | A | D-366, FL-21, D-363, F-017 | Unchanged (D-366 `registry.md` line 3797; FL-21 row `01-tab-1.md` line 235; F-017 line 525). | — | FL-21: a row « Nouveau téléphone, sans achat · les 30 min reviennent ; le jeu revient avec la sauvegarde (D-366) », and D-366 in its list. F-017: « commentaires d'un post inventé recomposés de sa graine (D-363) ». |
| 118 | G-04 | Minor | A | F-057.a | Unchanged (`registry.md` line 1127). | — | « sous le libellé « Identifiant » ». |
| 119 | B7-02 | Minor | B | NFR-X-42 to NFR-X-46, D-356 | Unchanged (`docs/cross-cutting.md` lines 44 to 48); NFR-X-46's new 3 s comes from D-378 (6), the percentiles still from no decision. | — | See the question. |
| 101 | L5-02, G-04 | Minor | A | FL-20, FL-25, FL-26, FL-30, F-030, F-041, F-042 | Unchanged (`01-tab-1.md` lines 142, 463, 535, 831). | — | « lisent et écrivent » in those four sentences. |
| 102 | L6-02, B6-03 | Minor | A | SM-E-14, FL-23, D-288 | Unchanged (`01-tab-1.md` line 1135; FL-23 line 346; `SM_E_14.tla` `Return`). | — | The row and `N --> S` in SM-E-14. |
| 103 | L6-02, B6-03 | Minor | A | SM-E-19, D-227, D-253, D-280 | Unchanged (`01-tab-1.md` lines 1176, 1183; `SM_E_19.tla` `Reinstall`). | — | The row in SM-E-19. |
| 104 | L12-07 | Minor | A | D-220, D-367, D-373 | Unchanged. `CLAUDE.md` line 20 « Both are empty since D-220 », while `docs/system-design/` holds three models and `docs/pages/` 35 contracts; `docs/features/` and `docs/cross-cutting.md` are not listed; line 14 describes « Conception système » as « the flows (FL-xx) and, later, the rest of the system design », while it has three tabs (flows and data, threat model, infrastructure). | — | `CLAUDE.md`: the two folders as they are; a line for `docs/features/` and `docs/cross-cutting.md`; « Conception système »: its three tabs. |
| 105 | G-04 | Minor | A | SM-E-14 | Unchanged (`SM_E_14.tla` line 44). | — | « … so the timer exists ». |
| 99 | T-04 | Minor | A | D-351, D-353, D-355 | Unchanged (`registry.md` lines 3663, 3683, 3699). | — | Add them to the flows' lists. |
| 90 | G-04, T-04 | Minor | A | Q-02, Q-08, D-333 | Unchanged: Q-02 « la part du store (15 %) » (`docs/questions.md` line 33), Q-08 and D-333 20 % (lines 78 to 82). | — | Update line in Q-02. |
| 63 | G-04, T-04 | Minor | A | D-228, D-229, D-253, Q-01 | Unchanged (D-253 `registry.md` line 3055, D-228 line 2905; `docs/questions.md` line 12). | — | D-253 « Remplace D-229 et la part de D-228 « Rien n'est à acheter dans l'appli » »; Q-01 « l'appli vend un achat dans l'appli, le déblocage du jeu (D-253) ». |
| 72 | G-04, T-04 | Minor | A | D-288, D-278, F-083, FL-21 | Unchanged (D-288 `registry.md` line 3265; F-083 line 1380; FL-21 `01-tab-1.md` line 229). | — | As proposed before. |
| 74 | T-04 | Minor | A | D-275, D-267, D-298, D-314, D-310, D-311, D-312, D-318, D-057, D-281, D-296, D-210 | Unchanged (`01-tab-1.md` lines 10, 60, 115, 188, 363, 439, 507, 582; FL-30's gap line 805). | — | Add each to its flow's list. |
| 87 | T-04 | Minor | A | D-308, F-053, F-053.a | Unchanged (`registry.md` line 1066). | — | As proposed before. |
| 88 | T-04, G-04 | Minor | A | D-063, F-070, F-058 | Unchanged (D-063 `registry.md` line 1937; F-070 line 1268). | — | As proposed before. |
| 89 | T-04 | Minor | A | D-318, D-327, FL-24, FL-25, FL-26, P-39, P-40, P-42 | Unchanged (`01-tab-1.md` lines 367, 374, 443, 511, 517). | — | Add P-39, P-40 and P-42 to those entries and first steps. |
| 64 | T-04 | Minor | A | D-250, F-005, D-252, F-070 | Unchanged (D-250 `registry.md` line 3035, D-252 line 3047; F-005 line 378). | — | As proposed before. |
| 65 | T-04 | Minor | A | P-27, D-052, D-225, P-13, D-119, D-224, F-042, P-25, D-157, P-11, D-221 | Unchanged (inventory lines 223, 277, 487, 510; `registry.md` line 878). | — | As proposed before. |
| 17 | T-04 | Minor | A | D-040, P-03.b | Unchanged (`registry.md` line 1822). | — | As proposed before. |
| 19 | T-04 | Minor | A | F-010, D-046, D-049 | Unchanged (now `registry.md` line 4585). | — | As proposed before. |
| 20 | T-04 | Minor | A | D-056, D-066 | Unchanged (`registry.md` lines 1900, 1950). | — | As proposed before. |
| 21 | T-04 | Minor | A | D-056, D-061, D-274, P-04 | Unchanged (inventory line 70). | — | As proposed before. |
| 26 | T-04 | Minor | A | D-086, E-12, F-036 | Unchanged (E-12's « images » `registry.md` line 1561; D-086 line 2050). | — | As proposed before. |
| 53 | T-04 | Minor | A | D-222, D-084, F-037, D-221, D-072, F-028 | Unchanged (`registry.md` lines 694, 803). | — | As proposed before. |

« As proposed before »: the fix written for that finding in the report of 2026-12-15 (at 3644692), unchanged. Every fix to a Claude Doc (registry, « Conception système » and its three tabs, inventory) is made there first, then imported and promoted (`1-get-latest-design-and-docs`). The contracts, the specs, `docs/cross-cutting.md`, `docs/questions.md`, `CLAUDE.md` and the models are fixed in the repo. #134 is a drawing, in `claude_design/`, then sent back to claude.ai.

## Questions for the owner
No new question: #127, #131, #136 and #137 are class A. Q-19 (what the stores' privacy forms say of the host) is already open in `docs/questions.md`, and seven decisions of the rerun wait for the owner's review as autopilot choices (`3-check-autopilot-choices`).

- **#125: the time spent in a system window when the phone ends the app there.** 1. (Recommended) Say it in D-359 and NFR-X-33 (with #124): in a system window the counted time is written every 5 s when the system lets the app run, and at the latest on return; if the system ends the app there, that window's time is lost, in the player's favour. 2. Keep « 5 s au plus » everywhere: the app writes the counted time as it opens a system window. 3. Count a system window's time only on return, from the time it opened and closed.
- **#119: how strict are the speed tests.** 1. Keep the numbers of the tests as written (90th and 95th percentiles, the sample sizes) and add them to D-356. 2. Every measure at its limit every time (100th percentile). 3. Change the percentiles.

## What was sampled
Mode B: the queries covered every ID and link of the docs (2 roles, 35 pages and 48 page states, 64 features, 22 variants, 16 entities, 384 decisions, 19 questions, 5 tasks, 14 flows, 102 tokens, 33 primitives, 17 model rules, 31 NFRs, 22 tables, 15 nodes, 38 data flows, 35 contracts and 410 components, 23 threats, 5 sizing entries, 2 regions, no resource). Nothing was sampled.

- Read: the whole diff of the docs since f7ab644 (registry: F-009, F-036, E-04, D-376 to D-384; « Tab 1 »: FL-18 to FL-31, SM-E-04, TB-43, TB-60, TB-61, N-29, N-30, DF-97 to DF-100, DF-115 to DF-126, « Flux sensibles », « Propriétaire »; « Modèle de menaces »; « Infrastructure »; `docs/cross-cutting.md`; `docs/questions.md` Q-19; `docs/features/F-063-erase-data.md`; the contracts P-03, P-05, P-06, P-07, P-10, P-15, P-16, P-21, P-30, P-42); D-374 and D-375 against D-357, D-358, D-362, D-365, D-373 and what replaced them; F-009, F-011, F-012, F-019, F-052, F-087 in the registry; every citation of D-362 and D-365 in the docs; the infrastructure tab in full; `CLAUDE.md`; `docs/backlog.md`.
- Design: the SHA-256 of every file `.claude-ai.json` lists was recomputed (56 files, all match); P-23's switches in `Profile.dc.html`.
- L6-05: `gh run list --workflow tla-models.yml --branch main` (run 49506727840, `main` at 81d88b1, success, still the last run); `docs/system-design/` unchanged since.
- Commands this run: `registry_db.py check --all --no-fail` (session scratchpad `registry_checks.md`), `check G-03 --since f7ab644`, `check G-03 --since 96de50b`, `changes f7ab644`, `auto-decisions --count`, a count of IDs by kind. TLC was not run locally.

## Hand-off to the code check
Commit checked: 5c78085. Verdict: not ready (#127). Do not trust yet, until the infrastructure follows D-375: decision D-373 and the « Infrastructure » tab (its host, region and resources). The rest of the system design now follows D-374 and D-375 (D-376 to D-384), and holds as in the last report otherwise. The accessible names to test are the contracts' (D-193); the design's `aria-label`s are drafts.

There is no code yet. What the code will have to hold, from the documents today:

| Expectation | From the documents today |
| --- | --- |
| One folder per canonical feature at step 10 or beyond | None: eight specs started at step 7 (F-024, F-034, F-060, F-061, F-063, F-077, F-078, F-083), no feature at step 10 |
| One folder per entity that such a feature's server folder uses | None: no app server (D-220, D-378) |
| One route per page that holds such a feature | None yet; 35 pages, P-03 to P-42 |
| A test identifier for every component of such a feature | 410 components in `docs/pages/` (C-23-14 among them), for later; none of a feature at step 10 |
| A contract file for every data flow between an app and the server | None: no server. Network flows: the stores' (DF-105 to DF-108, D-361) and the catalogue host's (DF-123 to DF-126, D-381); the catalogue list's shape is TB-61, checked by NFR-X-59 |
| A boundary test for every such contract file | None yet; the catalogue list and its files will need one, against the fake host (D-375, NFR-X-59) |
| A job folder for every background flow that is built | None built. FL-19, FL-20, FL-22, FL-23 and FL-31 run app open or on return, with no queue (D-272, D-373, D-376) |
| A test for every rule (`BR`) and criterion (`AC`) | 17 BRs (16 in the specs, BR-X-1), each checked by a TLA+ rule; no AC yet |
| A test, a benchmark or a load scenario for every requirement (`NFR`) | NFR-X-30 to NFR-X-60 (31), each with its test |
| A screenshot for every visible criterion per platform | None: no proof block |
| A test for every model-checker failure trace | None: the three models pass (run 49506727840) |
| A hidden test for every rule and criterion, and the guards against gamed tests | None yet (T-005, blocked) |
| Every table and column of the data model | TB-40 to TB-58 and TB-60 in one SQLite database (N-16), TB-59 in the phone's vault (N-17), TB-61 a JSON file in the video cache (N-29) (D-359, D-364, D-380); TB-43.video_catalogue and TB-57.videos_donnees_mobiles included |
| Every event named in a spec | None; nothing of the player leaves the phone (D-334, D-374, NFR-X-36) |
| One flag per feature not fully released | None: the backlog's tasks are blocked (#51) |
| The import rules | None yet; the modules of D-379 are the allow-list of NFR-X-36's dependency lint |
| A folder for every primitive of the design system | Not yet: 33 primitives (UI-01 to UI-33) and 102 tokens |
| The infrastructure as code | None yet: `ressources: []`; the R2 bucket, the domain and the fake host of D-375 (3) are to be declared (#131) |
