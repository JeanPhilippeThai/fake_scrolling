# Next docs prompts

2026-12-07 · commit 4011ba0 · fingerprint 58b0ec36b624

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
1. **Redraw F-019, then prompt 9** (step 4 of the design cycle). Draw in `claude_design/`: F-019, the share panel (P-07) without « Copier le lien », where « Partager ailleurs » shares the post's generated image (D-242); P-07 is drawn in `Main.dc.html` and `Search.dc.html`. Then run prompt 9 on it (F-019's flag cleared), update the inventory Claude Doc (P-07 loses « Copier le lien » and « Lien copié. »), and `publish-claude-design`.
2. **Prompt 5: flow FL-18 « Premier lancement »** (step 5). Give it: P-27 → F-070 → P-03, with R-01 « Nouveau joueur » becoming R-02 « Joueur » (D-225), and what the phone keeps (E-01). It produces: the first flow of the offline game, and any page or feature it lacks. Open questions: F-070: rules of the identifier; F-070: can the player's identifier be a fictional account's?
3. **Prompt 5: flow FL-19 « Un bot accepte une invitation »** (step 5). Give it: P-11 → F-034 → « Demandé » → the bot's random delay → F-022's notification on P-04 and the new conversation on P-08 (D-221, D-071), with F-034.a's cancel (D-191). It produces: the background job of a bot's answer. Open questions: none in `questions_ouvertes`; the check's lead on what a cancelled request does to the bot's timer (D-191) is for this flow.
4. **Prompt 5: flow FL-20 « La vie des bots »** (step 5). Give it: D-222 and D-223: bots reply to messages after a delay (F-038, F-041), like and comment the player's posts, send invitations and first messages, publish posts and stories (F-009, F-036, E-12), and stories end 24 h after they are posted (D-079, D-234). It produces: the background jobs that make the network look alive. Open questions: F-009: which posts the feed shows and in what order (D-223).
