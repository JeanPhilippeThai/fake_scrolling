# Design and docs: newest vs current

Compared on 2026-12-09. Prompt 5 again on FL-20 « La vie des bots » and FL-22 « Fin d'une story », after FL-24: both flows now say what D-291 to D-294 change for them, and one owner choice settles who stays in « Vue par » when a close friend is unticked (D-297).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1025 -> 1027)
- D-297: a friend unticked from the close friends list while a « Amis proches » story is running no longer sees it (D-146), but if he had already seen it he stays in « Vue par » (P-37) and the count does not drop. Only a removed or blocked friend leaves the list (D-284).
- F-036 `etats_ui`: the « Vue par » line adds « un ami décoché des amis proches y reste (D-297) ».

### Conception système – Fake scrolling (`conception-systeme.md`, rev 515 -> 528)
- FL-20: cites D-146, D-291, D-292, D-293. The player's post or story exists from the tap on « Partager », even before its art is ready, so the bots' reactions start then (D-291). New decision points: tagged friends react like the other friends and get no notification (D-293); a post whose art is not ready or failed still gets its reactions, and the feed draws it with P-03.a, P-03.b. The « Amis proches » audience cannot be chosen with an empty list (D-292), but the list can empty after publication, and the post follows the list of the moment (D-146). Step 9: a bot's tag notification exists only when a bot tags the player (D-293).
- FL-22: cites D-146, D-291 to D-294, D-297. The player's story goes P-13 → P-13.c → P-08.b; step 1 reads E-04 (the art, if ready: publishing does not wait, D-291), the 24 h count from the tap, the text is 500 characters at most (D-294), « Amis proches » is greyed while the list is empty (D-292). P-10.b now covers the player's own story whose art failed at publication. New decision point on P-28: changing the close friends list during a « Amis proches » story (D-146, D-292, D-297). The notification row adds that a friend tagged in the player's story gets none (D-293).

## Not imported

The design canvas was not imported this round: only the docs changed on claude.ai. « Fake scrolling — inventaire des écrans » is unchanged (rev 238).
