# Next docs prompts

2026-12-09 · commit e8aa2c0 · fingerprint e9d62570bf22
Changes read up to: commit e8aa2c0

Doc tests: all passed (0 blocking, 4 Major, 14 Minor). The docs are at step 1, Design: four flagged features wait for their redraw (#75). Step 2 comes next: the method sync added the design system (prompt 15), and `docs/design-system.yaml` does not exist yet. Steps 3 and 4 are done; step 5 is in progress (FL-18 to FL-24 written).

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 4 Major (#51, waits for the new system design; #75 the redraw; #76, #77 FL-24's entities), 14 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1-04 has #75 (Major): F-045, F-046, F-050, F-072 flagged `design_a_mettre_a_jour` (next prompts, item 1) |
| 2 Raw extraction, design system | Not done | L2, B2 passed; DS, BDS not reached: no `docs/design-system.yaml` (prompt 15) |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5 has #76, #77 (Major); B5 passed for FL-18 to FL-24; features and pages still in no flow |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, INF, B8 to B10, BINF not reached (D-220) |

## Changes to follow
1. **Prompt 5 again: flows FL-20 « La vie des bots » and FL-22 « Fin d'une story »** (step 5). Changed since 33dadfd, with FL-24: F-047, the caption is 500 characters at most (D-294); F-048, the player tags only their friends, and a tagged friend gets no notification and reacts like any other friend (D-293); F-050, « Amis proches » greyed while the close friends list is empty (D-292); F-051, the post or story is saved at once, even before its art is ready, and a failed art shows no fade (D-291). Check and update: FL-20 (F-048, F-051: what bots do with a post that tags them, D-293, D-271) and FL-22 (F-047, F-048, F-050 through P-13, F-051: a story published before its art is ready, D-291). Give it: `claude_docs/conception-systeme.md` (FL-20, FL-22, FL-24), D-291 to D-294 in `claude_docs/registry.md`.

## Next prompts
1. **Redraw, then prompt 9** (step 4 of the design cycle, finding #75). Redraw in `claude_design/` what the flagged features lack: F-045, the list of the phone's albums opened by « Récents » on P-12 (D-295); F-046, the state « Accès à l'appareil photo refusé » on P-12 with a button to the phone's settings, for iPhone and Android (D-296); F-050 and F-072, the « Amis proches » line greyed on P-26 while the close friends list is empty (D-292). Then run prompt 9 (`workflow_docs/method/describe.md`) on them, which clears their `design_a_mettre_a_jour` flags and gives the new states their IDs, then `publish-claude-design`. It produces: the redrawn screens, their registry IDs, and the canvas on claude.ai up to date.
2. **Prompt 15: design system** (step 2). Give it: every screen of `claude_design/fake-scrolling-app/` (one platform, mobile, iPhone and Android), with the screens redrawn by item 1. It produces: `docs/design-system.yaml` (tokens TK-xx, primitives UI-xx), and the list of the design's off-scale values, elements with no primitive, and text/background pairs under 4.5:1.
3. **Prompt 8: sort the check's findings #76, #77, #78** (step 5, class A, `claude_skills_output/design_and_docs_check_output.md`). #76: FL-24 has F-050 read E-09 to grey « Amis proches » (D-292), but F-050 lists only E-03 and E-12, in writing, and E-09 does not list F-050. #77: F-051 still lists E-08 and E-08 lists F-051, though no notification is written for a tagged friend (D-293). #78: words left stale by D-293 to D-296 in the inventory (P-12 album list and photo taking, P-13 caption limit, P-24 « 8 amis en démo ») and F-046's « sans effet » state. It produces: the registry and the inventory in line with FL-24, edited in their Claude Docs, then imported and promoted.
4. **Prompt 5: flow FL-25 « Rechercher des posts »** (step 5). Give it: P-14 (F-053, states P-14.a, P-14.b) → F-052 → P-15 (states P-15.a to P-15.c) → F-054 → P-16 (F-017, F-018, F-021), with D-139's search by seed, D-158 for the suggestions and D-276 for blocked accounts. It produces: the flow, its cases and the registry's gaps. Open questions: F-052: règle de la recherche par graine (D-139) : comment un texte devient une graine, ce que « proche » veut dire, et un post trop loin est-il écarté (P-15.b) ?
5. **Prompt 5: flow FL-26 « Modifier son profil »** (step 5). Give it: P-17 → F-056 → P-19, and P-17 → F-058 → P-18 (state P-18.a), back to P-17 (F-057, F-062). It produces: the flow, its cases and the registry's gaps.
