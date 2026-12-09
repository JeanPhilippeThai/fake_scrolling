# Design and docs: newest vs current

Compared on 2026-12-09. The registry gains four decisions about how the app's text looks (D-301 to D-304), taken with the design system (prompt 15). Three features are now waiting for a redraw: F-020, F-036 and F-047.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1048 -> 1052)
- **D-301** (new): when the phone is in Simplified Chinese, the interface text uses the phone's own Chinese font (PingFang SC on iPhone, Noto Sans CJK SC on Android). The app ships no Chinese font, and numbers and handles keep the app's font (TK-23). The design does not change.
- **D-302** (new): the hint inside an empty field (« Écris une légende… », « Rechercher », « Ajouter un commentaire… ») uses the secondary grey TK-03. A button or option that cannot be pressed (« Publier », « Suivant », « Amis proches » greyed, « Restaurer l'achat ») stays pale grey (TK-11): D-130's contrast rule does not count an element that is off. F-047 is flagged for a redraw.
- **D-303** (new): the design's small differences listed in `docs/design-system.yaml` are not redrawn. The app uses the nearest token.
- **D-304** (new): a dark fade rises from the bottom of every full-screen post (P-03, P-16, P-30) and every story (P-10), behind the white text. F-020 and F-036 are flagged for a redraw.
- **F-020, F-036, F-047**: `design_a_mettre_a_jour: true`.

## Unchanged

Design canvas « Fake scrolling — app » (52 files); « Conception système » (rev 542); « Inventaire des écrans » (rev 251).
