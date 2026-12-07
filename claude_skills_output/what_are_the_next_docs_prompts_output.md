# Next docs prompts

2026-12-07 · commit d3a13e4 · fingerprint 0a05061fbf6c

The docs are not clean: fix them before running the next prompts.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Failed: Not ready, 3 blocking findings (#58, #59, #60) |

## Fix first
1. **#58 L3-11** (P-12, F-044, D-120, D-121, D-224, D-232, D-243): the inventory's P-12 row « Choisir une photo ou une vidéo » still says the photo's seed « part au serveur dès le choix (D-120) » and « le serveur efface sa graine (D-121) », against D-224, D-232 and D-243. In the inventory Claude Doc, P-12 row: « l'art de la photo se prépare en arrière-plan sur le téléphone dès le choix (D-224, D-232) » and « second tap retire » without the server. Then import and promote.
2. **#59 L3-11** (P-16, P-03.e, P-03.f, F-016, F-018, D-046, D-239): the inventory's P-16 still gives the like and the save a failure state « comme P-03.e » / « comme P-03.f », states D-239 retired. In the inventory Claude Doc, remove « ; échec : comme P-03.e, non dessiné ici (D-046) » and « ; échec : comme P-03.f, non dessiné ici (D-046) » from P-16. Then import and promote.
3. **#60 L3-11** (P-03, P-16, F-019, F-019.b, D-242, D-244): the inventory's confirmation messages on P-03 and P-16 still list « lien copié », removed by D-242 and D-244. In the inventory Claude Doc, remove « lien copié, » from both rows. Then import and promote.
