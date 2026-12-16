# Design and docs: incoming vs current

Compared on 2026-12-16. The catalogue host enters the data-flow graph: a new node N-30 (Cloudflare R2) and four flows DF-123 to DF-126, chosen in D-381, which replaces D-365. The design did not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1282 -> 1283)
- **D-381** added: "Étape 8 : le graphe des flux de données, avec l'hébergeur du catalogue". Replaces D-365 and keeps all its nodes and flows: 15 nodes (N-16 to N-30), 38 flows (DF-89 to DF-126). Cloudflare R2 is a third party, not a server: it serves only static files, the same for every player, and receives nothing from the player (D-374, D-378). The request to the host is sensitive because the host sees the phone's IP address, the time and the videos requested; its answers are not. 30 of 38 flows are sensitive. "Le design ne change pas."

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 853 -> 877)
- **N-30** added: "Cloudflare R2 : l'hébergeur du catalogue de vidéos, des fichiers statiques derrière notre nom de domaine […] ; avant la bêta, un faux hébergeur sur l'ordinateur (D-374, D-375)".
- **DF-123, DF-125** added (iOS / Android app -> N-30): HTTPS GET on our one domain, no cookie nor device-specific header; React Native fetch for the catalogue list, expo-file-system for each video named by its id; on Wi-Fi, or mobile data if F-087 allows (NFR-X-58), app open in the foreground (D-376). Sensitive. Feature F-052, flow FL-31.
- **DF-124, DF-126** added (N-30 -> iOS / Android app): the catalogue list in JSON (per video: id, seed, duration, size, TB-61) and each video, about 1 MB, stored in the cache only when whole. Not sensitive.
- **DF-97 to DF-100** (game database flows) and **DF-115 to DF-118** (phone backups) now also cite FL-31 (the videos seen, TB-60, D-380); the backup comment adds "ni le cache des vidéos (D-380)".
- **N-20, N-21**: the app nodes now cite D-379 instead of D-362.
- **FL-31**: its text now names the download as DF-123 to DF-126 between each app and the host (N-30, D-381), instead of pointing to D-365; its decision link moves from D-365 to D-381.
- Section text: "ses choix sont dans D-381, qui remplace D-365. 15 nœuds (N-16 à N-30) et 38 flux (DF-89 à DF-126)"; the Mermaid graph draws N-30 and its four flows; "30 des 38 flux sont sensibles (D-381)".
- Threat-model summary table: new row "L'adresse IP du téléphone, l'heure et le fichier demandé […] ; rien du joueur (D-374, NFR-X-36)" over DF-123, DF-125. E-04 Média's rights add: "Sa vidéo du catalogue est à nous, la même pour tous les joueurs : le téléphone n'en garde que l'id et, dans son cache, le fichier (D-374, D-380)".

## Unchanged

Design canvas `fake-scrolling-app` (56 files); `inventaire-des-ecrans.md` (rev 291); `conception-systeme/02-modele-de-menaces.md` (rev 5); `conception-systeme/03-infrastructure.md` (rev 7).
