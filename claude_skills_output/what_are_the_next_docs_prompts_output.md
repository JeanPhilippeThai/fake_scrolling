# Next docs prompts

2026-12-07 · commit b41c74c · fingerprint 4847172c4554

Doc tests: all passed (0 blocking, 4 Major, 12 Minor). The docs are at step 1, Design: P-36 and P-20's new line, from the one-time unlock, are not drawn yet (#57). Step 5 is in progress: FL-18 has two Major findings (#61, #62), and five background jobs still have no flow.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Passed: ready for the code check, 0 blocking, 4 Major (#51, #57, #61, #62), 12 Minor |

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1: 1 Major (#57); B1 passed |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Done | L3, B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5: 2 Major (#61, #62), L5-05 five background jobs with no flow; B5 passed |
| 6 Entities and states | Not done | L6, B6 not reached (D-220) |
| 7 NFRs | Not done | L7, B7 not reached (D-220) |
| 8 System design | Not done | L8 to L10, B8 to B10 not reached (D-220) |

## Next prompts
1. **Redraw F-083 and F-084, then prompt 9** (step 1, design cycle step 4; finding #57). Give it: D-253 « À dessiner : P-36 et ses états, et la ligne de P-20 »: draw in `claude_design/` P-36 « Débloquer le jeu » and its four states P-36.a to P-36.d (F-083), and the « Restaurer » line in the Options panel of `Profile.dc.html` (P-20, F-084); run prompt 9 on F-083 and F-084 to clear their `design_a_mettre_a_jour`; then `publish-claude-design`. It produces: P-36 and P-20's line drawn, the flags cleared. Open questions: F-083: the texts of P-36 and its states, to write while drawing it; F-083: does P-36 grey (F-024)? recommended no, like P-27; F-083: does the App Store's family sharing count for the unlock? recommended yes, nothing to draw; check lead: what Android's back gesture (D-200) does on P-36 when it covers the app; check lead: which feature owns P-36's cross when opened from P-20 (F-027 does not list P-36).
2. **Prompt 8: sort FL-18's findings** (step 5; findings #61, #62). Give it: #61, FL-18 step 4 names F-009 reading E-03, E-04 and E-01, but F-009 reads E-03 only, and F-010 and F-020 read the image and the author (class A); #62, FL-18 has no case for free time already spent after « Effacer mes données » or an iPhone reinstall (D-253, E-19, R-01, P-27, P-36; class B). It produces: FL-18 in « Conception système » with step 4's features and the free-time case in « Points de décision et erreurs », D-253 in its decisions. Open questions: check question 10: does P-36 cover P-27 for a player whose free time is spent, and does time on P-27 count? recommended P-27 is never covered and its time does not count.
3. **Prompt 5: flow FL-19 « Un bot accepte une invitation »** (step 5). Give it: P-11 → F-034 « Ajouter » → « Demandé » → the bot's random delay, which runs even with the app closed (D-221) → the notification on P-04 (F-022) and the new empty conversation at the top of P-08 (F-037, D-257), both dated at the acceptance (D-255); F-034.a's cancel, after which the bot never accepts and a new « Ajouter » draws a new delay (D-191, D-256); the « Ami » status (D-258). It produces: the background job of a bot's answer to an invitation. Open questions: check question 11 (finding #66): what a new friend's empty conversation shows in P-08 in place of the last message; recommended a short fixed text such as « Nouvel ami » with the time of acceptance.
4. **Prompt 5: flow FL-20 « La vie des bots »** (step 5). Give it: D-222, D-223, D-247 and D-248: on the first launch the phone invents the fake accounts and their posts (FL-18 « Manques du registre »), the same accounts for the same letters (D-258); then bots reply or not to messages and sent posts after a delay (F-038, F-041, F-019.a), like and comment the player's posts, send invitations and first messages, publish posts and stories (F-009, F-036, E-12). It produces: the background jobs that make the network look alive. Open questions: F-009: which posts the feed shows, and in what order (D-223).
5. **Prompt 5: flow FL-21 « Fin du temps gratuit »** (step 5; after items 1 and 2). Give it: D-253: the 30 free minutes are counted in E-19, outlive « Effacer mes données » (F-063) and, on an iPhone, a reinstall; when they end, P-36 covers the current page (F-083, R-02) with no back arrow and no cross; buying or restoring (F-084) unlocks the game; the case of P-27 as item 2 settles it. It produces: the background job that ends the free time and opens P-36. Open questions: none beyond items 1 and 2.
