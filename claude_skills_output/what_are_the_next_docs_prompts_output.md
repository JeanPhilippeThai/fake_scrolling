# Next docs prompts

2026-12-07 · commit 8b04e7a · fingerprint 03a408ceea19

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
1. **Redraw F-026 and F-036, then prompt 9** (step 1, design cycle step 4). Give it: D-282 « À dessiner : le cercle de « Ta story », la lecture de sa story avec « Vue par », et la liste des amis qui l'ont vue »: in `Chat.dc.html`, while the player has a story in progress, draw a ring on the « Ta story » circle of P-08's row; a tap on its photo plays the player's own stories in P-10 with « Vue par » and the number of friends at the bottom, and a tap on it shows those friends (photo and pseudo); the small + still opens creation with Story preselected (F-026.a), and with no story in progress the whole circle does. Run prompt 9 on F-026 and F-036 to give the new state and list their IDs and clear their `design_a_mettre_a_jour`, and update the inventory rows of P-08 and P-10; then `publish-claude-design`. It produces: the own-story view drawn, the flags cleared.
2. **Prompt 5: flow FL-23 « Les cycles du minuteur de couleur »** (step 5). Give it: F-024's greying, E-14's cycles, counted only while the app is open and in the foreground (D-075, D-255), with P-27 and P-36 never greyed (D-225, D-259). It produces: the background job that advances the colour timer. Open questions: none; the check's lead that E-14 has no field for « arrêté » (FL-18 step 3) waits for E-14's state diagram (step 6).
