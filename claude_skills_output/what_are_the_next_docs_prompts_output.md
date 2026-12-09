# Next docs prompts

2026-12-09 · commit c98e30f · fingerprint 8470687c551e
Changes read up to: commit c98e30f

Doc tests: all passed (0 blocking, 3 Major, 14 Minor). The docs are at step 1, Design: the new albums panel P-38 has no empty state (#79, class B, a question for the owner). Step 2 comes next: the design system (prompt 15), with no `docs/design-system.yaml` yet. Steps 3 and 4 are done; step 5 is in progress (FL-18 to FL-24 written).

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 3 Major (#51, waits for the new system design; #76 F-050's entities; #79 P-38's empty album), 14 Minor. #75 fixed by #179, #77 withdrawn (FL-20 step 9: a bot that tags the player writes E-08) |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1-02 has #79 (Major, class B): P-38 has no empty, loading or error state, and P-12 has no state for an empty album |
| 2 Raw extraction, design system | Not done | L2, B2 passed; DS, BDS not reached: no `docs/design-system.yaml` (prompt 15) |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5 has #76 (Major); B5 passed for FL-18 to FL-24; features and pages still in no flow |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, INF, B8 to B10, BINF not reached (D-220) |

## Next prompts
1. **Redraw: F-020, F-036, F-047** (step 1, design cycle step 4). Redraw in `claude_design/fake-scrolling-app/`: D-304's dark fade rising from the bottom behind the white text of every full-screen post (F-020: `Main.dc.html` P-03, `Search.dc.html` P-16, `Chat.dc.html` P-30) and of every story (F-036: `Chat.dc.html` P-10, and the boards `Etat-P10-story-*`); D-302's hint text of an empty field in the secondary grey TK-03 (F-047: « Écris une légende… » on the board `Etat-P26-amis-proches-vide.dc.html`, and the placeholders of the caption, search and comment fields). Then prompt 9 on them (it clears the flags), prompt 15 again on what changed (the fade's token, `docs/design-system.yaml`), and `publish-claude-design`.
2. **Prompt 5: flow FL-25 « Rechercher des posts »** (step 5). Give it: P-14 (F-053, states P-14.a, P-14.b) → F-052 → P-15 (states P-15.a to P-15.c) → F-054 → P-16 (F-017, F-018, F-021), with D-139's search by seed, D-158 for the suggestions and D-276 for blocked accounts. It produces: the flow, its cases and the registry's gaps. Open questions: F-052: règle de la recherche par graine (D-139) : comment un texte devient une graine, ce que « proche » veut dire, et un post trop loin est-il écarté (P-15.b) ?
3. **Prompt 5: flow FL-26 « Modifier son profil »** (step 5). Give it: P-17 → F-056 → P-19, and P-17 → F-058 → P-18 (state P-18.a), back to P-17 (F-057, F-062). It produces: the flow, its cases and the registry's gaps.
4. **Prompt 5: flow FL-27 « Enregistrer et partager un post »** (step 5). Give it: P-03, P-16 or P-30 → F-018 → P-06 (F-031 to create a collection, F-027 to close), and → F-019 (variants F-019.a, F-019.c) → P-07, then back to the post; D-224 for the generated art. It produces: the flow, its cases and the registry's gaps. Open questions: F-031: saisie du nom de la collection.
