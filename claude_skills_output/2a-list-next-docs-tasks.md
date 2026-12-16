# Next docs prompts

2026-12-16 · commit 66d26bf
Changes read up to: commit 66d26bf

Doc tests: all passed. The docs are at step 8, System design: steps 1 to 8 are done, but the changes below must be followed before the docs are clean.

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1, B1 passed (#134 resolved: F-087 drawn on P-23, D-387) |
| 2 Raw extraction, design system | Done | L2, DS, B2, BDS passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run (one platform) |
| 5 Flows | Done | L5: Minor only; B5 passed |
| 6 Entities and states | Done | L6: Minor only; B6 passed |
| 7 NFRs | Done | L7 passed; B7: Minor only |
| 8 System design | Done | L8, L9, B8, B9, BINF passed; L10, B10, INF: Minor only |

Doc test: `claude_skills_output/check-docs-match-design.md`, ready for the code check (0 blocking, 1 Major: #51 the backlog T-001 to T-005 still describe the old online app; 39 Minor).

## Changes to follow
1. **Prompt 12 again: data flows** (step 8). Changed since 256a426: F-087 (flag cleared, the switch drawn, D-387), FL-31 (its introduction now says the host is a bucket behind Cloudflare's cache and that we keep nothing of what it sees, no access log, D-385, NFR-X-60). Changed since 98c641f (prompt 5 redone): FL-27 (« Partager ailleurs » of a fictional account's video post sends a frame of its catalogue video from the cache, else its seed's art; tiles and cards show the catalogue video's image, D-379, D-382 (4), D-386), FL-28 (P-23's two switches, F-087's switch under « Carrousels de pause », D-387; the end now names the catalogue download, FL-31), FL-29 (the « Carrousels de pause » switch named). Check and update: DF-93 to DF-108, DF-115 to DF-126. Give it: the « Conception système » doc, D-379, D-382, D-385, D-386, D-387, NFR-X-60. Open questions: Q-19: what the store listings say of the catalogue host; Q-21: the other texts that still say « en art généré » only for « Partager ailleurs ».
2. **Prompt 13 again: page contracts, then prompt 14** (step 8). Changed since 256a426: F-087 (flag cleared, the switch drawn on P-23, D-387). Check and update: C-23-07 to C-23-13. Give it: `docs/pages/P-23.yaml`, D-387, F-087.
3. **Prompt 16 again: infrastructure** (step 8). Changed since 256a426: FL-31 (its introduction now says we keep nothing of what the host sees, NFR-X-60). Changed since 98c641f: FL-27, FL-28, FL-29 (prompt 5 redone: the catalogue video's frame and image, D-382 (4), D-386; P-23's two switches, D-387). Check and update: IR-01. Give it: the « Infrastructure » tab of « Conception système », D-385, NFR-X-60. Open questions: Q-19: what the store listings say of the catalogue host; Q-20: the catalogue's domain name and the Cloudflare account.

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
