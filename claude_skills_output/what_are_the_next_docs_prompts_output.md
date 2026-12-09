# Next docs prompts

2026-12-09 · commit c98e30f · fingerprint 7273830ab5e8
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

## Changes to follow
1. **Prompt 5 again: flows FL-18 « Premier lancement », FL-19 « Un bot accepte une invitation », FL-21 « Fin du temps gratuit » and FL-23 « Les cycles du minuteur de couleur »** (step 5). Changed since e8aa2c0: F-024 (the colour timer) and F-027 (the close button) now also cover the new albums panel P-38 (D-298); F-036, a friend unticked from the close friends stays in a story's « Vue par » (D-297). Check and update: FL-23 and FL-21 (P-38 greys and is covered like the other creation pages, D-287, D-135), FL-18 and FL-19 (through F-024, F-027 and F-036 on P-03, P-04, P-08). Give it: `claude_docs/conception-systeme.md` (FL-18, FL-19, FL-21, FL-23), D-297 and D-298 in `claude_docs/registry.md`.

## Next prompts
1. **Prompt 8: sort the check's findings #79, #76, #78** (step 1, then step 5; `claude_skills_output/design_and_docs_check_output.md`). #79 (L1-02, class B): the albums panel P-38 has no empty, loading or error state, and nothing says what P-12 shows when the chosen album holds nothing (« Ta galerie est vide. » would be wrong); the check recommends that P-38 lists only the albums that hold something, as the phone does, with no loading or error state, like P-12 (a decision, nothing to draw); the other choices need a state drawn (an empty album on P-12, or greyed empty albums on P-38). #76 (class A): FL-24 has F-050 read E-09 to grey « Amis proches » (D-292), but F-050 lists only E-03 and E-12, in writing, and E-09 does not list F-050. #78 (Minor, class A): words left stale in the inventory (P-13 caption limit, D-294; P-24 « 8 amis en démo », D-293) and F-046's « sans effet » state (D-296). It produces: the owner's choice for #79 as a decision, the registry and the inventory in line, edited in their Claude Docs, then imported and promoted.
2. **Prompt 15: design system** (step 2). Give it: every screen of `claude_design/fake-scrolling-app/` (one platform, mobile, iPhone and Android), with a state item 1 may have drawn. It produces: `docs/design-system.yaml` (tokens TK-xx, primitives UI-xx), and the list of the design's off-scale values, elements with no primitive, and text/background pairs under 4.5:1.
3. **Prompt 5: flow FL-25 « Rechercher des posts »** (step 5). Give it: P-14 (F-053, states P-14.a, P-14.b) → F-052 → P-15 (states P-15.a to P-15.c) → F-054 → P-16 (F-017, F-018, F-021), with D-139's search by seed, D-158 for the suggestions and D-276 for blocked accounts. It produces: the flow, its cases and the registry's gaps. Open questions: F-052: règle de la recherche par graine (D-139) : comment un texte devient une graine, ce que « proche » veut dire, et un post trop loin est-il écarté (P-15.b) ?
4. **Prompt 5: flow FL-26 « Modifier son profil »** (step 5). Give it: P-17 → F-056 → P-19, and P-17 → F-058 → P-18 (state P-18.a), back to P-17 (F-057, F-062). It produces: the flow, its cases and the registry's gaps.
5. **Prompt 5: flow FL-27 « Enregistrer et partager un post »** (step 5). Give it: P-03, P-16 or P-30 → F-018 → P-06 (F-031 to create a collection, F-027 to close), and → F-019 (variants F-019.a, F-019.c) → P-07, then back to the post; D-224 for the generated art. It produces: the flow, its cases and the registry's gaps. Open questions: F-031: saisie du nom de la collection.
