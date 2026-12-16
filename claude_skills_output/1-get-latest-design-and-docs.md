# Design and docs: incoming vs current

Compared on 2026-12-16. Only one sentence changed: "Conception système" now says that the network state read by expo-network (Wi-Fi, mobile data or none) carries no entity data, so it has no node and no flow in the data-flow graph. The design is unchanged.

## Docs

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 924 -> 925)
- The paragraph above the data-flow graph adds the network state to the inputs that carry no entity data: "l’état du réseau que lit expo-network, Wi-Fi, données mobiles ou aucun, d’où FL-31 sait si F-087 permet le téléchargement (D-379, D-381)". No ID added, removed or changed, no link added or removed.

## Unchanged

Canvas "Fake scrolling — app" (56 files), "Registre canonique – Fake scrolling", "Fake scrolling — inventaire des écrans", "Conception système" tabs "Modèle de menaces" and "Infrastructure".
