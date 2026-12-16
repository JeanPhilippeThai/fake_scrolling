# Design and docs: incoming vs current

Compared on 2026-12-16. The design is unchanged. The docs bring in the data model of the catalogue videos (D-380, on autopilot, to review): a third storage, the catalogue video cache (N-29), the list of the catalogue in it (TB-61), the videos seen in the game database (TB-60), and the catalogue video id on a media (TB-43.video_catalogue), with four new data flows (DF-119 to DF-122).

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1281 -> 1282)
- **D-380 added** (« Étape 8 : où le téléphone note le catalogue de vidéos et les vidéos vues », auto, `a_revoir`). It specifies D-359, D-364 and D-376 for D-374 and D-375:
  - the media of a post or story of an invented account, friends included, keeps the id of its catalogue video (TB-43.video_catalogue), with the seed and the duration of the catalogue list, so a kept post finds its video again, or draws the art of the same seed;
  - a third storage, the catalogue video cache (N-29): files in the phone's caches folder, out of the backup, which the phone may empty. It holds the catalogue list as the host serves it (TB-61: id, seed, duration, size), replaced whole, and one file per whole video named by its id, with no index;
  - the videos the player has seen, with the time, are in the game database (TB-60), not in the cache: they follow the game in the phone backup (D-227) and are wiped by « Effacer mes données » (F-063); a full cache deletes first the video seen longest ago, the kept posts' videos last;
  - a phone that empties its caches folder loses the list and the files together: that is FL-31's first opening, and nothing of the game is lost. The design does not change.
  - Question for the owner's review: « Le jeu retient quelles vidéos le joueur a déjà vues, pour ne pas les lui remontrer. Ce souvenir suit-il sa partie sur un nouveau téléphone ? »

### Conception système – Fake scrolling, tab « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 837 -> 853)
- **FL-31**, step 4: the seen video is noted « dans la base du jeu (TB-60, D-380) », no longer « dans le cache (D-375) ». Its note now says where each thing is kept: TB-61 and its files in N-29, the seen videos in TB-60, the video id in TB-43 (D-380).
- **Data model**: 22 tables (TB-40 to TB-61) in three storages, no longer 20 in two.
  - **TB-43** (`medias`): new optional column `video_catalogue` (TEXT, no foreign key, since the list is in the cache), and a new index on it; its reason says a kept post finds its video or draws the art of its seed (D-375, D-376, D-380).
  - **TB-60 added** (`videos_vues`, in N-16, no entity): `video` (primary key, the catalogue id) and `vue_le` (the order a full cache deletes in), index on `vue_le`. A video removed from the catalogue keeps its row.
  - **TB-61 added** (`catalogue`, a collection in N-29, no entity): `id`, `graine` (hex string), `duree_ms` (5000 to 15000), `octets`; one JSON file, reread at each opening.
  - The field-to-column table gets two rows for TB-60 and TB-61; the closing note says D-380 settles the catalogue video of E-04 and where the cache keeps its list and the seen videos.
- **Data flows**: 14 nodes (N-16 to N-29) and 34 flows (DF-89 to DF-122).
  - **N-29 added**: « Cache des vidéos du catalogue », storage, model `fichiers` (expo-file-system, D-379), out of the backup, 100 MB at most (NFR-X-57, D-380).
  - **DF-119 to DF-122 added**: each app writes to N-29 (the list replaced whole, each video stored only whole, a file deleted by the full cache; F-052, FL-31) and reads from it (expo-video plays the video from the cache; F-011, F-012, F-036, F-052, FL-31). Not sensitive: the same for every player.
  - The coverage note adds that N-29 is reached by DF-119 to DF-122, and that the catalogue host and the download flows are not in the graph yet (D-374, D-375). 28 of the 34 flows are sensitive.

### Conception système – Fake scrolling, tab « Infrastructure » (`conception-systeme/03-infrastructure.md`, rev 5 -> 7)
- The intro now names three storages, the catalogue video cache (N-29) included.
- **N-29 sizing added**: 1 primary, no replica, no failover, 2 s (« sans cache, le fil montre l'art que dessine le téléphone »), backup « aucune copie : la liste et les vidéos se retéléchargent »; a file enters the cache only whole, 100 MB at most, the seen videos are in N-16 (NFR-X-57, NFR-X-34, D-374, D-375, D-376, D-380).

## Unchanged

Design canvas « Fake scrolling — app » (56 files); « Fake scrolling — inventaire des écrans » (rev 291); « Conception système », tab « Modèle de menaces » (rev 5).
