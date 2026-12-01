# Design and docs: newest vs current

Compared on 2026-12-01. The registry gains two decisions that complete D-194: D-195 (durations whose unit changes) and D-196 (curly apostrophes in the contracts). NFR-X-14 now cites them. The design and the inventory are unchanged.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 623 -> 624)
- **D-195 added**: « Durée dont l'unité change, dans un nom lu ». A duration shown with a changing unit (« 42 min », « 1 h 05 », « 12:34 ») is spoken as shown and written `<durée>` in the contract (« <durée> passées ici », « encore <durée> »). A number with a fixed unit stays `<n>` (D-194). Cites D-143, D-194.
- **D-196 added**: « Apostrophe des noms lus et des textes cités dans les contrats ». The spoken names and screen texts quoted in the page contracts use the typographic apostrophe ’, as the design does (« on t’envoie un code par e-mail. », « Plus d’options pour <pseudo> »). Cites D-143, D-193, D-194.

### Conception système – Fake scrolling (`conception-systeme.md`, rev 356 -> 357)
- **NFR-X-14**: its sources now read « D-130, D-193, D-194, D-195, D-196, méthode (verification.md) ».

## Unchanged

Design canvas `fake-scrolling-app` (81 files); `inventaire-des-ecrans.md` (rev 183).
