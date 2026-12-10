# Next docs prompts

2026-12-10 · commit 96de50b · fingerprint 71b8e1391641
Changes read up to: commit 96de50b

Doc tests: all passed (0 blocking, 7 Major, 15 Minor). The docs are at step 1, Design: the « Enregistrés » tab of P-17 has no loading or error state (#80, class B, a question for the owner). Step 2 is not done either: prompt 15 was not run again after the last drawings (#81, #82). Steps 3 and 4 are done; step 5 is in progress (FL-18 to FL-27 written).

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 7 Major (#51, waits for the new system design; #80 P-17's « Enregistrés » tab; #81, #82 the design system; #83, #84, #85 FL-26 and FL-27), 15 Minor. #76, #78, #79, #73, #16 fixed |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1-02 has #80 (Major, class B): the « Enregistrés » tab of P-17 has no loading or error state; B1 passed |
| 2 Raw extraction, design system | Not done | L2, B2, BDS passed; DS has #81 and #82 (Major, class A): prompt 15 not run again after #188, #190, #192 |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5 has #83, #84 (Major, class A) and #85 (Major, class B); B5 passed for FL-25 to FL-27; 11 features and 2 pages still in no flow |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, INF, B8 to B10, BINF not reached (D-220) |

## Changes to follow

## Next prompts
1. **Prompt 8: #80** (step 1). Give it: `claude_skills_output/design_and_docs_check_output.md` #80 and its question for the owner (the « Enregistrés » tab of P-17 while the cards' art is drawn, or if it fails; recommended: the cards show at once, only their tiles wait in the collection's colour, a decision only). It produces: a decision, and a redraw item if the owner picks a drawn state.
2. **Prompt 15 again: the design system** (step 2). Give it: `docs/design-system.yaml`, `claude_design/fake-scrolling-app/` (`Profile.dc.html`, `Main.dc.html`, `Search.dc.html`), #81 (the Profile's tabs against UI-14, TK-08, TK-27, 40 px under TK-67; the collection card and P-41's rename field; the 43 state artboards in the header; the trend bands settled by D-308) and #82 (the six collection colours of D-160). It produces: the design system updated, with each new block and colour named or left out with a reason.
3. **Prompt 8: #83, #84, #85** (step 5). Give it: `claude_skills_output/design_and_docs_check_output.md` #83 (FL-26 step 10 to split like FL-25's steps 6 to 10), #84 (F-086 reads E-07), #85 and its question for the owner (« Partager ailleurs » before the post's art is ready; recommended: the line greyed until the art is ready). It produces: the fixes in « Conception système » and the registry, and a decision for #85. Open questions: F-019: « Partager ailleurs » quand l'art du post n'est pas encore dessiné, ou que son dessin a échoué.
4. **Prompt 5: flow FL-28 « Régler l'appli »** (step 5). Give it: P-17 → F-055 → P-20, then P-23 (F-002 the app's icon, F-066 its theme, F-067 the pause carrousels) and P-32 (F-079 unblock an account, P-32.a to P-32.c). It produces: the flow, its cases and the registry's gaps. Open questions: F-066: changement réel de l'icône du téléphone.
5. **Prompt 5: flow FL-29 « Regarder un post en entier »** (step 5). Give it: P-03 (and P-16, P-39, P-42) → F-011 a video, F-012 a carrousel, F-014 an Inspire / Expire post. It produces: the flow, its cases and the registry's gaps. Open questions: F-011: pause et déplacement dans la vidéo non prévus.
