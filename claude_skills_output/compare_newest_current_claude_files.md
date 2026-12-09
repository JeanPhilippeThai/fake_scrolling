# Design and docs: newest vs current

Compared on 2026-12-09. Prompt 5 on FL-24 « Publier un post »: the new flow is written, and six owner choices settle the open questions of the post creation (D-291 to D-296). Four features now wait for a redraw: the album list (F-045), the camera access refused state (F-046), and the greyed « Amis proches » line (F-050, F-072).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1015 -> 1025)
- D-291: publishing never waits nor fails; the fade on P-13.c waits for the art, and when drawing fails there is no fade, the feed or P-10 draws it later. F-051 `etats_ui` says so.
- D-292: « Amis proches » is greyed on P-26 while the close friends list is empty, and the audience goes back to « Amis » when the list is emptied on P-28. F-050 and F-072 get it in `etats_ui`, carry `design_a_mettre_a_jour: true`, and F-072's open question is closed.
- D-293: the tag panel P-24 lists all the player's friends and only them; a tagged bot gets no notification and reacts like any other friend. F-048's description says so and its two open questions are closed.
- D-294: a caption is 500 characters at most, input stops, no counter. F-047 `etats_ui` adds it; its open question is closed.
- D-295: « Récents » opens the list of the phone's albums. F-045 gets a description and states, `design_a_mettre_a_jour: true`; its open question is closed.
- D-296: the camera button opens the phone's own camera; refused access shows « Accès à l'appareil photo refusé » with a button to the phone's settings. F-046 adds that state, carries `design_a_mettre_a_jour: true`; its two open questions are closed.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 513 -> 515)
- New section FL-24 « Publier un post »: entries (the + button, « Ta story »), 12 steps from P-12 to P-03.d or P-08.b, 26 decision points, and 5 registry gaps (the draft lives in no entity, E-01's post count, E-03's publication moment, the three things to draw, the settled questions).

## Not imported

The design canvas was not imported this round: only the docs changed on claude.ai. « Fake scrolling — inventaire des écrans » is unchanged (rev 238).
