# Design and docs: incoming vs current

Compared on 2026-12-16. Only the docs changed: the last autopilot round on the catalogue videos (prompts 13 and 14 and the threat model again) came in, with D-382 to D-384, all three marked `a_revoir`, and the threat model's new rows for the catalogue host. The design is unchanged.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1283 -> 1286)
- **D-382 added** (page contracts with the catalogue videos, autopilot, `a_revoir`): the components that show a fictional account's video on P-03, P-10, P-16, P-30 and P-42 read `TB-43.video_catalogue` and the cached file (DF-120, DF-122), note the video as seen in TB-60, and fall back to the art of the same seed. Keeping an invented post also writes `TB-43.duree_video_ms` and `TB-43.video_catalogue`. "Tout effacer" on P-21 empties TB-60 and turns the mobile-data switch off again, and the cache files stay. "Partager ailleurs" (F-019.c) on a fictional video post shares a frame of the catalogue video when it is cached, else the art of its seed, with no metadata (NFR-X-53). The question for the owner: which image goes out when a fictional video post is shared.
- **D-383 added** (threat model with the catalogue host, autopilot, `a_revoir`): the host sees the IP, the time and the file asked for, which is accepted (NFR-X-36, no access logs: NFR-X-60, Q-19 open). A tampered catalogue is countered by HTTPS only, checks before files enter the cache, playback by expo-video alone (NFR-X-59), and team-only writes with 2FA (NFR-X-60). The list is not signed, which is accepted. A host outage blocks nothing (FL-31). The question for the owner: whether to add a signature on top.
- **D-384 added** (what a search's video downloads reveal of the typed word, autopilot, `a_revoir`): accepted. Neither the word nor an ID is sent, nothing is logged, and only missing videos are fetched, mixed with FL-31's background downloads, so D-377 keeps downloading the results during P-15.a. The question for the owner: accept it, or show only cached videos in search.
- **F-036** (story): a friend's story has 2 or 3 images, "5 s chacune pour une photo et sa propre durée pour une vidéo du catalogue (D-374, D-382)". Before, all of them lasted 5 s.
- **F-009** (feed): `entites` gains E-04, and E-04's `utilisee_par` gains F-009.

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 877 -> 880)
- **DF-120, DF-122** (video cache -> app): `features` gains F-009 (the feed reads the list and the cache) and F-019 (sharing reads a frame of the video), per D-382 (5).
- **FL-31**: its note now says the download's threats are in the threat model (D-383, D-384), and the host and its domain are in the infrastructure tab.

### Conception système – Fake scrolling, tab "Modèle de menaces" (`conception-systeme/02-modele-de-menaces.md`, rev 5 -> 13)
- The scope now names the catalogue host as the game's only online part (N-30, D-374, D-375). The attackers now include the host and anyone who would take our domain or our account there. The tab counts 30 sensitive flows, up from 28.
- Existing rows extended: the video cache (N-29, DF-119 to DF-122) stays in the app's private space and holds only the catalogue. The backup carries neither the video cache nor the vault, while seen videos (TB-60) go with the game. The app's only connections are the store and the catalogue domain (D-379).
- Six new rows: the host tracking a player, a tampered catalogue, the host down, a download on mobile data without permission (NFR-X-58), search downloads hinting at the typed word (D-384), and cache files left after "Effacer mes données". The closing line adds NFR-X-59, NFR-X-60, D-383 and D-384, and keeps Q-17 and Q-19 open.

## Unchanged

Design canvas "Fake scrolling — app" (56 files); "Fake scrolling — inventaire des écrans" (rev 291); "Conception système", tab "Infrastructure" (rev 7).
