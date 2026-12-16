# Design and docs: incoming vs current

Compared on 2026-12-16. Only the share-sheet data flows changed: DF-111 and DF-112 now say what image leaves the game for a video post of an invented account (D-382), and that it carries no metadata (NFR-X-53).

## Docs

### Conception système – Fake scrolling, onglet « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 888 -> 891)
- **DF-111, DF-112** (`protocole`): was "une image fixe en art généré, dans un fichier temporaire effacé après le partage (D-323, NFR-X-37, NFR-X-39)". Now: "une image fixe, l'art généré du post à l'écran (D-323) ou, pour un post vidéo d'un compte fictif, une image de sa vidéo du catalogue prise par expo-video si le fichier est dans le cache, sinon l'art de sa graine (D-382) ; sans métadonnée (NFR-X-53), dans un fichier temporaire effacé après le partage (NFR-X-37, NFR-X-39)".
- **Data that leaves the game** (table row for DF-111, DF-112): "Une image en art généré d'un post" becomes "Une image d'un post, en art généré ou, pour un post vidéo d'un compte fictif, une image de sa vidéo du catalogue (D-382)", now citing NFR-X-53 as well as NFR-X-37.

## Unchanged

Design canvas `fake-scrolling-app` (every file identical to claude.ai); `registry.md` (rev 1287); `inventaire-des-ecrans.md` (rev 291); `conception-systeme/02-modele-de-menaces.md` (rev 13); `conception-systeme/03-infrastructure.md` (rev 13).
