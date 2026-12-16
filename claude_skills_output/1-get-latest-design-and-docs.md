# Design and docs: incoming vs current

Compared on 2026-12-16. The registry gains D-379, the step 8 list of the app's building blocks with the catalogue videos (expo-file-system, expo-network, expo-video), which replaces D-362; the design is unchanged.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1280 -> 1281)
- **D-379 added** ("Étape 8 : les briques de l'appli, avec le catalogue de vidéos"): replaces D-362 and keeps all its building blocks; it is the allowlist of the dependency lint of NFR-X-36. For the catalogue (FL-31): React Native's fetch reads the catalogue list over HTTPS on our single domain, with no cookie or device-specific header (D-375); expo-file-system downloads each video to its own file, puts it in the cache only once complete, and deletes it from there (D-376), in the phone's caches folder that backups skip (NFR-X-57); expo-network tells Wi-Fi, mobile data or offline, is read again before each download and stops one that F-087 no longer allows (NFR-X-58); expo-video plays the catalogue video from the cache, looped and muted (D-341), and the gallery video in P-12's big square (D-168), without cutting the phone's own audio. A video expo-video cannot play is dropped and its seed's art takes its place. No other network library, no notifications, no background task. Android keeps only INTERNET and ACCESS_NETWORK_STATE beyond camera and photos (NFR-X-41). The design does not change.

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 836 -> 837)
- **FL-31**: its note now points to D-379 for the building blocks that download, keep and play the videos (expo-file-system, expo-network, expo-video), instead of D-362; the host and its domain, the download's data flow and its threats stay at step 8 (D-365, D-373, D-375).

## Unchanged

Design canvas "Fake scrolling — app" (56 files); "Fake scrolling — inventaire des écrans" (rev 291); "Conception système" tabs "Modèle de menaces" and "Infrastructure" (rev 5).
