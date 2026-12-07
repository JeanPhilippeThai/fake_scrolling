# Next docs prompts

2026-12-07 · commit 8b04e7a · fingerprint bc78fd1c3c70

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
1. **Redraw F-037, then prompt 9** (step 1, design cycle step 4). Give it: D-263 « À dessiner : une ligne « Nouvel ami » dans la liste de P-08 »: in `Chat.dc.html`, draw in P-08's list a new friend's conversation with « Nouvel ami · <heure> » in place of the last message, in normal weight and without the blue dot (D-257); run prompt 9 on F-037 to clear its `design_a_mettre_a_jour`, and update the inventory row « Lire l'aperçu d'une discussion » of P-08; then `publish-claude-design`. It produces: the row drawn, the flag cleared.
2. **Prompt 5: flow FL-20 « La vie des bots »** (step 5). Give it: D-222, D-223, D-247 and D-248: on the first launch the phone invents the fake accounts and their posts (FL-18 « Manques du registre »), the same accounts for the same letters (D-258); then bots reply or not to messages and sent posts after a delay (F-038, F-041, F-019.a), like and comment the player's posts, send invitations and first messages, publish posts and stories (F-009, F-036, E-12). It produces: the background jobs that make the network look alive. Open questions: F-009: which posts the feed shows, and in what order (D-223).
3. **Prompt 5: flow FL-21 « Fin du temps gratuit »** (step 5). Give it: the case FL-18 hands over (`conception-systeme.md` « temps gratuit déjà passé »); D-253: the 30 free minutes are counted in E-19 from P-03 on, never on P-27 (D-261), and outlive « Effacer mes données » (F-063) and, on an iPhone, a reinstall; when they end, P-36 covers the current page (F-083, R-02) with « Tes 30 minutes gratuites sont passées. », no back arrow and no cross, and on Android the back gesture quits the app and P-36 is there again at the next opening (D-259); buying or restoring (F-084, P-36.a to P-36.d) unlocks the game. It produces: the background job that ends the free time and opens P-36. Open questions: none; the check's finding #67 (F-083, E-19 and F-070 do not say D-261) can be fixed with it.
4. **Prompt 5: flow FL-22 « Fin d'une story »** (step 5). Give it: a story ends 24 h after it is posted, and its notifications go with it (D-079, D-234, D-148 kept by D-243); F-036, E-12, the row of P-08 and the notifications of P-04 (F-022). It produces: the background job that removes ended stories. Open questions: F-036: seeing one's own story and who saw it (« Ta story » always opens creation, F-026.a); F-036: the order of the story circles in P-08's row (unseen first?).
5. **Prompt 5: flow FL-23 « Les cycles du minuteur de couleur »** (step 5). Give it: F-024's greying, E-14's cycles, counted only while the app is open and in the foreground (D-075, D-255), with P-27 and P-36 never greyed (D-225, D-259). It produces: the background job that advances the colour timer. Open questions: none; the check's lead that E-14 has no field for « arrêté » (FL-18 step 3) waits for E-14's state diagram (step 6).
