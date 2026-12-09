# Design and docs: newest vs current

Compared on 2026-12-09. The « Vue par » panel (P-37) now has a loading and an error state, like the other friend lists (D-290). Only the docs were imported: the design canvas on claude.ai holds exactly the 49 files of `claude_design/fake-scrolling-app/.claude-ai.json`, so `claude_design/` stays as it is.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1008 -> 1010)
- **D-290** (new): the « Vue par » list of P-37 (F-036) follows D-043 and D-067, like the friend lists of P-24 and P-28: a centred ring in the list while the friends' photos are drawn (D-224), then a message in place with « Réessayer » if it fails (D-239). No new artboard.
- **F-036**: `etats_ui` gains « liste « Vue par » (P-37) en chargement : anneau centré dans la liste ; en échec : message sur place avec « Réessayer » (D-290) ».

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 237 -> 238)
- **P-37**, row « Voir qui a vu sa story »: visible states gain « chargement de la liste : anneau centré ; erreur : message sur place avec « Réessayer » (D-290, non dessinés) ».

## Unchanged

Design canvas « Fake scrolling — app » (not re-imported: identical to the last exchange); Conception système – Fake scrolling (rev 509).
