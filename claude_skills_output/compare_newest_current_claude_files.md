# Design and docs: newest vs current

Compared on 2026-12-09. Prompt 8 on findings #69, #70 and #71: watching a story can now delete it and its notifications (F-036), the player rewatching their own story is written down (FL-22, D-284), and a blocked account's posts are left out of the post search (F-052, F-078, D-276).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1010 -> 1015)
- F-036 « Voir une story »: `entites` adds E-08 and `operations` adds « suppression »: when a story ends, its images, text, « vue par » and the notifications that lead to it are erased (#69).
- E-08 « Notification »: `utilisee_par` adds F-036, the other side of the same link.
- F-052 « Rechercher des posts »: the description ends « ; jamais ceux d'un compte bloqué (D-276) » (#71).
- F-078 « Bloquer un compte »: the description adds « ses posts et ses stories n'apparaissent plus chez la personne (D-276) »; its open question on the post search is removed, D-276 answered it (#71).

### Conception système – Fake scrolling (`conception-systeme.md`, rev 509 -> 513)
- FL-22 « Fin d'une story »: D-284 joins the decision list; step 3 now writes « E-12 (revue par le joueur, à la fermeture de P-10, D-284 ; il ne compte pas dans « vue par », D-282) » instead of « — (D-282) » (#70, and #74's D-284 part); the prose says « F-051 lit et écrit, F-036 lit, écrit et supprime » (#69); « Manques du registre » adds that E-12 has no field yet for « revue par le joueur » (D-284), for step 6.

## Unchanged

Design canvas « Fake scrolling — app » (every `project/` file has the same hash; only the claude.ai viewer runtime `dc-runtime.js` is newer); « Fake scrolling — inventaire des écrans » (rev 238).
