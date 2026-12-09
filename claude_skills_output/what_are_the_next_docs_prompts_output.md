# Next docs prompts

2026-12-09 · commit 33dadfd · fingerprint f57d0df6a585

Doc tests: all passed (0 blocking, 1 Major, 13 Minor). The docs are at step 5, Flows: FL-18 to FL-23 are written and pass (#69 to #71 fixed by #165), and 33 features and 15 pages are in no flow yet.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 1 Major (#51, waits for the new system design), 13 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1, B1 passed (D-290) |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5, B5 passed for FL-18 to FL-23; 33 features and 15 pages in no flow |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, B8 to B10 not reached (D-220) |

## Next prompts
1. **Redraw, then prompt 9** (step 4 of the design cycle). Redraw in `claude_design/` what the flagged features lack: F-045, the list of the phone's albums opened by « Récents » on P-12 (D-295); F-046, the state « Accès à l'appareil photo refusé » on P-12 with a button to the phone's settings, for iPhone and Android (D-296); F-050 and F-072, the « Amis proches » line greyed on P-26 while the close friends list is empty (D-292). Then run prompt 9 (`workflow_docs/method/describe.md`) on them, which clears their `design_a_mettre_a_jour` flags and gives the new states their IDs, then `publish-claude-design`. It produces: the redrawn screens, their registry IDs, and the canvas on claude.ai up to date.
2. **Prompt 5: flow FL-25 « Rechercher des posts »** (step 5). Give it: P-14 (F-053, states P-14.a, P-14.b) → F-052 → P-15 (states P-15.a to P-15.c) → F-054 → P-16 (F-017, F-018, F-021), with D-139's search by seed, D-158 for the suggestions and D-276 for blocked accounts. It produces: the flow, its cases and the registry's gaps. Open questions: F-052: règle de la recherche par graine (D-139) : comment un texte devient une graine, ce que « proche » veut dire, et un post trop loin est-il écarté (P-15.b) ?
3. **Prompt 5: flow FL-26 « Modifier son profil »** (step 5). Give it: P-17 → F-056 → P-19, and P-17 → F-058 → P-18 (state P-18.a), back to P-17 (F-057, F-062). It produces: the flow, its cases and the registry's gaps.
4. **Prompt 5: flow FL-27 « Enregistrer et partager un post »** (step 5). Give it: P-03, P-16 or P-30 → F-018 → P-06 (F-031 to create a collection, F-027 to close), and → F-019 (variants F-019.a, F-019.c) → P-07, then back to the post; D-224 for the generated art. It produces: the flow, its cases and the registry's gaps. Open questions: F-031: saisie du nom de la collection.
5. **Prompt 5: flow FL-28 « Débloquer un compte »** (step 5). Give it: P-21 → F-079 → P-32 (states P-32.a to P-32.c), back to P-21; D-276 and FL-20 for what a blocked bot does, and what comes back once it is unblocked. It produces: the flow, its cases and the registry's gaps.
