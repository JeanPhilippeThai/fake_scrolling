# Next docs prompts

2026-12-16 · commit 256a426
Changes read up to: commit 256a426

Doc tests: all passed. The docs are at step 1, Design: F-087 (the mobile-data switch, D-375) is still to draw on P-23 (#134).

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1: #134 Major (L1-04, F-087 flagged `design_a_mettre_a_jour`); B1 passed |
| 2 Raw extraction, design system | Done | L2, DS, B2, BDS passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5: Minor only; B5 passed (a change to follow: FL-31) |
| 6 Entities and states | Done | L6: Minor only; B6 passed |
| 7 NFRs | Done | L7 passed; B7: Minor only |
| 8 System design | Done | L8, L9, B8, B9, BINF passed; L10, B10, INF: Minor only |

Doc test: `claude_skills_output/check-docs-match-design.md`, ready for the code check (0 blocking, 2 Major: #134, #51 the backlog T-001 to T-005 still describe the old online app; 38 Minor).

## Changes to follow
1. **Prompt 13 again: page contracts, then prompt 14** (step 8). Changed since 5c78085: DF-111 and DF-112 (the shared image of a catalogue video is a frame of it, or the art of its seed, D-382 (4)), DF-120 and DF-122 (now also F-075 and F-085). Changed since 35bd730: DF-123 to DF-126 and N-30 (the catalogue host behind Cloudflare's cache, no access log, D-385, NFR-X-60). Check and update: C-03-31, C-03-35, C-03-37, C-07-09, C-10-09, C-15-12, C-16-24, C-16-26, C-30-14, C-30-16, C-42-06, C-42-08. Give it: `docs/pages/`, D-382, D-385, D-386. Open questions: Q-21: the « Partager ailleurs » image of a catalogue video, the texts still to align.
2. **Prompt 16 again: infrastructure** (step 8). Changed since 35bd730: N-30 (its name now says Cloudflare's cache in front of the bucket), DF-123 to DF-126 (served by the nearest Cloudflare centre, no access log). Check and update: IR-01. Give it: the « Infrastructure » tab of « Conception système », D-375, D-385, NFR-X-60. Open questions: Q-19: what the store listings say of the catalogue host; Q-20: the catalogue's domain name and the Cloudflare account.

## Next prompts
1. **Redraw F-087 on P-23, then prompt 9** (step 1, design cycle step 4). Draw in `claude_design/` the switch « Télécharger les vidéos avec les données mobiles » on P-23, off at first (D-375, F-087: states vert actif, gris inactif). Run prompt 9 (`workflow_docs/method/describe.md`) on what was drawn, which clears F-087's `design_a_mettre_a_jour`, then `tool-send-design-to-claude-ai`. Give it: P-23 in `claude_design/fake-scrolling-app/`, D-374, D-375, F-087, NFR-X-58.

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
- N-29 → N-29: sizing entry (added) (claude_docs/conception-systeme/03-infrastructure.md)
- N-20 → N-20: sizing entry (raison) (claude_docs/conception-systeme/03-infrastructure.md)
- N-21 → N-21: sizing entry (raison) (claude_docs/conception-systeme/03-infrastructure.md)
