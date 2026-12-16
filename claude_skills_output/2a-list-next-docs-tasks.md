# Next docs prompts

2026-12-16 · commit cdaf290
Changes read up to: commit cdaf290

The docs are not clean: fix them before running the next prompts. D-374 and D-375 (videos downloaded from our own static catalogue, 100 MB cache, mobile-data switch) were written after steps 5 to 8 were done, and the system design still describes a game without network.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| check-docs-match-design | `claude_skills_output/check-docs-match-design.md` | Failed: 1 blocking (#127; #128, #130, #131, #132 follow from it), 2 Major (#134 F-087 still to draw on P-23; #129, #133 follow from #127), 35 Minor |

## Fix first
1. **#127 L3-11, T-04** (D-374, D-375, D-357, D-358, D-362, D-365, D-373): the system design was not redone after D-374. D-373 says there is no host while D-375 picks Cloudflare R2. D-362 has no library to download, cache or play a catalogue video. D-365 has no host node. D-357 says « 0 req/s chez nous ». Class A: redo steps 5, 7 and 8 on D-374 and D-375 (tasks 1 to 7 below), each step superseding its old decision with a new one.
2. **#128 L7** (NFR-X-30, NFR-X-31, NFR-X-32, NFR-X-35, NFR-X-36, NFR-X-37): the NFRs still forbid any network but the store's, count every cache in the 50 MB, and say no request reaches a server of ours. Nothing states the 100 MB cache, Wi-Fi-only downloads, or the feed that never errors offline. Class A: task 2.
3. **#130 threat model** (DF of the catalogue download): the threat model says the app connects to nothing but the store; the download flow's threats are in no row. Class A: task 6.
4. **#131 INF** (N-16 to N-28, D-373): the infrastructure tab says « Aucune région ni aucun hébergeur », `ressources: []`. Class A: task 7.
5. **#132 L5** (FL-20, FL-29): no flow covers the catalogue download and its cache; FL-20 and FL-29 still say « sans réseau » and that the phone draws all the art. Class A: task 1.

## Changes to follow
1. **Prompt 5 again: flows** (step 5). Changed since 3644692:
   - E-04 gains « vidéo du catalogue » (D-374, D-375);
   - E-17 gains « vidéos avec les données mobiles »;
   - P-23 gains F-087;
   - Q-07 is settled by D-374.

   Check and update FL-18 to FL-27, FL-29 and FL-30. Do these first:
   - FL-20 and FL-29: the invented accounts' videos come from the catalogue and its cache, with phone-drawn art when the cache runs out, never an error;
   - FL-25: search places a catalogue video by its seed (D-375 point 6);
   - FL-18: the first opening, with no catalogue yet;
   - FL-27: a kept post's video comes first in the cache;
   - a new flow or background job for reading the catalogue list and filling the cache, on Wi-Fi or on mobile data when F-087 allows it.

   If a media's catalogue video changes its states, update SM-E-04 by hand (step 6). Give it: D-374, D-375, `claude_docs/conception-systeme/01-tab-1.md`.
2. **Step 7 by hand: NFRs** (#128). Changed since 3644692: D-374, D-375. Check and update in `docs/cross-cutting.md`:
   - NFR-X-30: load at the host, our only online part;
   - NFR-X-31: 50 MB for the game, plus the 100 MB video cache outside it and outside the backup;
   - NFR-X-32: everything still works in airplane mode, with phone-drawn art;
   - NFR-X-35, NFR-X-36 and NFR-X-37: the host's downloads are the only connection besides the store's, and send no player data.

   Add NFRs for the Wi-Fi-only download and for the feed's speed when it waits on the cache (NFR-X-42, NFR-X-43). Supersede D-357 and D-358 with a decision.
3. **Step 8: the app's building blocks** (D-362), by hand. Add the libraries that download and cache the catalogue's files and play its videos, and the connection to the host to the dependency whitelist of NFR-X-36. Supersede D-362 with a decision.
4. **Prompt 11 again: data model** (step 8). Changed since 3644692: E-04 (« vidéo du catalogue »), E-17 (done: TB-57.videos_donnees_mobiles). Check and update TB-43 (#133: the catalogue video's id), and where the cache's index lives: in the base or beside the files, outside the backup (D-375, D-360).
5. **Prompt 12 again: data-flow graph** (step 8). Changed since 3644692: E-04, E-17, FL-28, D-374.
   - Add a node for the host (Cloudflare R2) and one for the video cache, plus the flows bringing the catalogue list and the videos (#129).
   - Check and update DF-89 to DF-118, which carry E-04 or E-17.
   - Supersede D-365.
6. **Prompts 13 and 14 again: page contracts** (step 8). Changed since 3644692: DF-97 to DF-100 (carry F-087), E-04, E-17, TB-57, P-23. Check and update the components that show a video of an invented account, on P-03, P-10, P-16, P-39 and P-42, so they read the cache and the new flows. Then check the 1,096 components reached through DF-97 to DF-100, E-04 and E-17, which mostly keep their meaning. C-23-14 is done. Then step 8's threat model by hand (#130): the new flows from the host and its threats (a tampered catalogue, a host that is down, what the host sees).
7. **Prompt 16 again: infrastructure** (step 8, last). Changed since 3644692: D-374, D-375, and the new NFRs of task 2 (`(new)` rows). Size the R2 bucket, our domain, the catalogue's size (1,000 to 2,000 loops of about 1 MB) and its upload, with a fake host for local work until the beta. Supersede D-373.

## For the build
- D-163 → T-003: task (docs/backlog.md)
- D-163 → T-001: task (docs/backlog.md)
- D-163 → T-002: task (docs/backlog.md)
- D-352 → T-003: task (docs/backlog.md)
- D-352 → T-001: task (docs/backlog.md)
- D-352 → T-002: task (docs/backlog.md)
- D-362 → T-001: task (docs/backlog.md)
- D-362 → T-002: task (docs/backlog.md)
- D-362 → T-004: task (docs/backlog.md)
- D-362 → T-005: task (docs/backlog.md)
- D-362 → T-003: task (docs/backlog.md)
- D-287 → T-001: task (docs/backlog.md)
- D-287 → T-002: task (docs/backlog.md)
- D-287 → T-003: task (docs/backlog.md)
- N-16 → N-16: sizing entry (added) (claude_docs/conception-systeme/03-infrastructure.md)
- N-17 → N-17: sizing entry (added) (claude_docs/conception-systeme/03-infrastructure.md)
- N-20 → N-20: sizing entry (added) (claude_docs/conception-systeme/03-infrastructure.md)
- N-21 → N-21: sizing entry (added) (claude_docs/conception-systeme/03-infrastructure.md)
- N-16 → N-16: sizing entry (raison) (claude_docs/conception-systeme/03-infrastructure.md)
