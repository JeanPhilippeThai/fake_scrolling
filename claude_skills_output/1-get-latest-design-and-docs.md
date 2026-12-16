# Design and docs: incoming vs current

Compared on 2026-12-16. The design is unchanged; the docs now record that F-087's mobile-data switch is drawn on P-23 (D-387), so F-087 no longer waits for the design.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1291 -> 1293)
- **D-387 added** (on autopilot, `a_revoir`): on P-23 Interface de l'appli, the switch « Télécharger les vidéos avec les données mobiles » sits under « Carrousels de pause », grey at first, with the grey line « Sinon, seulement en Wi-Fi. » under its name. Cites D-375, F-067, F-087, P-23.
- **F-087**: `design_a_mettre_a_jour: true` removed (prompt 9 found the design matches).

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 291 -> 292)
- **P-23**: the intro now reads « Choix du thème de l'icône, puis deux interrupteurs : les carrousels de pause et les vidéos avec les données mobiles. », and the table gains the row « Télécharger les vidéos avec les données mobiles » (« Sinon, seulement en Wi-Fi. », E-17, grey = Wi-Fi only by default, green = also on mobile data; D-375, D-387).

## Unchanged

Design canvas « Fake scrolling — app » (56 files); Conception système – Fake scrolling (Tab 1, Modèle de menaces, Infrastructure).
