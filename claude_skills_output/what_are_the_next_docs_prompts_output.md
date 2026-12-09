# Next docs prompts

2026-12-07 · commit 8b04e7a · fingerprint 29f9dfaad082

Doc tests: all passed (0 blocking, 1 Major, 12 Minor). The docs are at step 5, Flows: FL-18 is written and passes, and five background jobs still have no flow (L5-05).

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 1 Major (#51), 12 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Done | L1, B1 passed (#57 fixed, D-260) |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5 passed so far for FL-18 (#61, #62 fixed, D-261, D-262); L5-05 in progress: five background jobs with no flow; B5 passed |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, B8 to B10 not reached (D-220) |

## Next prompts
1. **Redraw F-059, then prompt 9** (step 1, design cycle step 4). Give it: D-288 « Sur P-17, une ligne grise toujours visible sous le minuteur dit « Les couleurs reviennent après 4 h sans jouer. » (F-059). À dessiner : cette ligne. »: in `Profile.dc.html`, draw that grey line under the timer of P-17 (below the 10 segments and the cycle length), shown at every grey level, black and white included. Run prompt 9 on F-059 to clear its `design_a_mettre_a_jour`, and update the « Suivre le minuteur » row of P-17 in the inventory; then `publish-claude-design`. It produces: the line drawn, the flag cleared.
