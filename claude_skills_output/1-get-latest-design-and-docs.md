# Design and docs: incoming vs current

Compared on 2026-12-16. One new decision, D-374: the feed downloads generative-art videos made by us for the invented accounts, with an offline cache. It replaces D-311. The design did not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1272 -> 1273)
- **D-374 « Un fil continu de vidéos téléchargées »** (added). It replaces D-311 and narrows D-220 and D-224:
  - The videos of the invented accounts' posts and stories, friends included (D-221), come from the internet. They form a catalogue of generative-art videos that we make ourselves, rendered on a computer. No real video and no video from another source is used.
  - The catalogue is static files at a host. There is no application server and no online account, and no player data is sent. The host only sees the download requests and the phone's IP address.
  - The player's own posts, stories and messages stay phone-drawn art made from their seed (D-224).
  - The phone keeps a cache of a few hundred MB, outside the 50 MB of D-358 and outside the phone's backup (D-227). It downloads ahead on Wi-Fi only, unless the player allows mobile data in a setting.
  - When there is no network and the cache is empty, the feed falls back to phone-drawn art. It never stops and never shows an error.
  - It is in the first version. What is left to settle is Q-18 (`docs/questions.md`).
  - The system design written for a game without network is to be revisited: D-357, D-358, D-362, D-365, D-373 and the threat model.
  - The design does not change, except the mobile-data setting, which is to be drawn once Q-18 fixes its place.

## Unchanged

Design canvas `fake-scrolling-app` (56 files, same hashes as the last import); `inventaire-des-ecrans.md`; `conception-systeme/` (3 tabs, reused).
