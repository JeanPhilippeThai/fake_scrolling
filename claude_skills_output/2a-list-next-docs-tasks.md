# Next docs prompts

2026-12-16 · commit 5c78085
Changes read up to: commit 5c78085

The docs are not clean: fix them before running the next prompts. The rerun of steps 5, 7 and 8 for the catalogue videos (#233) revised every decision D-374 flagged except D-373: the infrastructure still describes a game with no host.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| check-docs-match-design | `claude_skills_output/check-docs-match-design.md` | Failed: 1 blocking (#127; #131 follows from it), 2 Major (#134 F-087 still to draw on P-23; #51 backlog T-001 to T-005), 37 Minor |

## Changes to follow
1. **Prompt 5 again: flows** (step 5). Changed since cd04dfb: E-04 (now used by F-009), F-009 (now cites E-04), F-036 (description: catalogue videos). Check and update: FL-19, FL-23, FL-24, FL-26, FL-30 (the rerun rewrote FL-18, FL-20 to FL-22, FL-25, FL-27 to FL-29 and added FL-31). Give it: the « Conception système » flows tab, D-376, D-377.
2. **Prompt 12 again: data flows** (step 8). Changed since cd04dfb: E-04, F-009, F-036, and the flows FL-18, FL-20, FL-21, FL-22, FL-25, FL-27, FL-28, FL-29 (rewritten for the catalogue). Check and update: DF-89 to DF-96, DF-101 to DF-114 (the rerun changed DF-97 to DF-100 and DF-115 to DF-118, and added DF-119 to DF-126). Give it: `claude_docs/registry.md` (data_flows), D-381.
3. **Prompt 13 again: page contracts, then prompt 14** (step 8). Changed since cd04dfb: E-04, F-009, F-036, DF-97 to DF-100 (re-listed), N-20 and N-21 (renamed), TB-43 (new column and index `video_catalogue`). Check and update: the components of `docs/pages/` that read or write E-04 or TB-43 and were not touched by the rerun (C-03-32 to C-03-60, C-04-09 to C-04-18, C-05-08 to C-05-17, C-06-07 to C-06-12, C-07-07, C-07-10, C-08-19 to C-08-37, C-09-18 to C-09-29, and the others `registry_db.py changes cd04dfb` lists for prompt 13). Give it: `docs/pages/`, D-382.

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
