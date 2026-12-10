# Next docs prompts

2026-12-09 · commit c98e30f · fingerprint 266e4c15804e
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
1. **Redraw: F-018, F-019, F-031** (step 1, design cycle step 4). Draw in `claude_design/fake-scrolling-app/` what D-319, D-320 and D-321 ask: on P-17 (`Profile.dc.html`), a « Enregistrés » part with the player's collections and, in each, its saved posts (D-319, F-018); on P-06 (`Main.dc.html`, `Search.dc.html`, `Profile.dc.html`), « Nouvelle collection » opens a field for the name, the create button grey while the name is empty, the typed name turned into gibberish (D-320, F-031); on P-07, the « Envoyer à » row hidden while the player has no friend, friends ordered by latest exchange (D-321, F-019). Then prompt 9 on F-018, F-019 and F-031 (it gives the new « Enregistrés » page and its feature or variant their IDs, and clears the flags) and `publish-claude-design`. Open questions: F-018: renommer ou supprimer une collection, ou en retirer un post ; F-018: un post enregistré dont l'auteur est ensuite bloqué ; F-031: longueur maximale du nom d'une collection.
