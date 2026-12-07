# Next docs prompts

2026-12-07 · commit 4011ba0 · fingerprint bc1a2348ce25

Doc tests: all passed (0 blocking, 5 Major, 13 Minor). The docs are at step 1, Design: five features wait for their redraw since the pivot to an offline game (#44), and the feed still draws the Premium post (#45). Step 4 has two Major findings (#49, #50); steps 5 to 8 start over since D-220.

## Where the docs are
| Step | Status | Evidence |
| --- | --- | --- |
| 1 Design | Not done | L1: 1 Major (#44); B1: 2 Minor (#7, #55) |
| 2 Raw extraction | Done | L2, B2 passed |
| 3 Registry, 4 Check and arbitrate | Not done | L3: 2 Major (#45, #49); G: 1 Major (#50); B3 passed; L4, B4 not run, one platform |
| 5 Flows | Not done | L5, B5 not reached: D-220 retired FL-01 to FL-17 |
| 6 Entities and states | Not done | L6, B6 not reached |
| 7 NFRs | Not done | L7, B7 not reached |
| 8 System design | Not done | L8 to L10, B8 to B10 not reached |

## Next prompts
1. **Redraw F-022, F-038, F-055, F-063, F-070 and P-03, then prompt 9** (step 4 of the design cycle; #44, #45, with #55 in the same round). Draw in `claude_design/`: F-022, the notification of an invitation a bot accepted (D-221); F-038, P-09's header without the phone icon (D-231); F-055, P-20 without its Premium line (D-228); F-063, the labels of the erase button, its confirmation and its failure (D-226); F-070, P-27 as the first screen without back arrow, and P-21 without « Se déconnecter », « Déconnecter tous les appareils » or « Clés d’accès » (D-225); P-03, the feed without the Premium post (D-228, #45). Remove the retired screens and artboards #55 lists. Then run prompt 9 on them (flags cleared, D-228's « À dessiner » gains P-03, E-03 loses the type « premium »), update the inventory Claude Doc, and `publish-claude-design`. Open questions: Q-04: which loading, error and failed-send states stay without a network; F-070: rules of the identifier (length, characters, message if taken); F-070: can the player's identifier be a fictional account's?
2. **Prompt 8 on #49 and #50** (step 4). Give it: `claude_skills_output/design_and_docs_check_output.md`, findings #49 (class B: which of the 86 old decisions of D-001 to D-219 that assume a server, a login or several phones still apply after D-220, its question 9; D-024's roles against D-225; D-132's stack) and #50 (class A: add `NFR-X-1` to `NFR-X-29` and the nine `SM-E-xx` to `ids_retires` with D-220, and drop SM-E-10 from F-019's question). It produces: decisions that retire or keep the old ones, and a clean `ids_retires`. Open questions: F-009: post of a shared link deleted or out of its audience after login (D-054, #54).
3. **Prompt 5: flow FL-18 « Premier lancement »** (step 5). Give it: P-27 → F-070 → P-03, with R-01 « Nouveau joueur » becoming R-02 « Joueur » (D-225), and what the phone keeps (E-01). It produces: the first flow of the offline game, and any page or feature it lacks. Open questions: F-070: rules of the identifier; F-070: can the player's identifier be a fictional account's?
4. **Prompt 5: flow FL-19 « Un bot accepte une invitation »** (step 5). Give it: P-11 → F-034 → « Demandé » → the bot's random delay → F-022's notification on P-04 and the new conversation on P-08 (D-221, D-071), with F-034.a's cancel (D-191). It produces: the background job of a bot's answer. Open questions: none in `questions_ouvertes`; the check's lead on what a cancelled request does to the bot's timer (D-191) is for this flow.
5. **Prompt 5: flow FL-20 « La vie des bots »** (step 5). Give it: D-222 and D-223: bots reply to messages after a delay (F-038, F-041), like and comment the player's posts, send invitations and first messages, publish posts and stories (F-009, F-036, E-12), and stories end 24 h after they are posted (D-079, D-234). It produces: the background jobs that make the network look alive. Open questions: F-009: which posts the feed shows and in what order (D-223).
