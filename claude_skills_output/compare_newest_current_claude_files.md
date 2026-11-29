# Design and docs: newest vs current

Compared on 2026-11-29. The system design gains its threat model, and the registry the eight decisions that settle what it found (D-182 to D-189): phone backups, server logs, flooding limits, removing and blocking, receipt reuse, and the usual server locks.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 587 -> 590)
- **D-182** (new): the threat model lives in « Conception système », section « Modèle de menaces »; the two dotted edges to N-14 stay outside the DF flows, as D-151 says.
- **D-183** (new): nothing of the app goes into the phone's backup or a phone-to-phone transfer; a new or restored phone signs in again (NFR-X-22).
- **D-184** (new): server logs keep the account's internal number, the kind of action, the time and the result, 7 days at most, never the IP address (NFR-X-23).
- **D-185** (new): per account, 15 likes, comments, messages, saves or shares a minute, 15 searches a minute, 5 posts or stories an hour, 25 friend requests a day; 150 exchanges a minute per IP address (NFR-X-24).
- **D-186** (new): a person can remove a friend (friendship and conversation erased for both) and block any account. Both are to be drawn.
- **D-187** (new): one store purchase supports one account only, even after that account is deleted; new table TB-37.
- **D-188** (new): accepted risk, a rebuilt app can send readable text to its own friends.
- **D-189** (new): database reachable by the server only and encrypted on disk, no secret in the repo, owner-only access with two-step sign-in, WebSocket closed with its session, crash reports keep no IP address.
- **F-034**: `design_a_mettre_a_jour: true` (D-186); the open question « Retirer un ami ou bloquer un compte : aucune feature » is replaced by four questions on where the two actions live, unblocking, what the blocked account sees, and what happens to likes, comments and tags already made.
- **F-015**: description adds « Un achat du store ne soutient qu'un seul compte (D-187). »

### Conception système – Fake scrolling (`conception-systeme.md`, rev 300 -> 314)
- New section **« Modèle de menaces »**: who attacks, 31 threats on the flows, 8 on the stores and the crash-report path, each with its protection and the NFR or decision that holds it, then the gaps found and settled.
- **NFR-X-22 to NFR-X-27** (new): phone backups, server logs, flooding limits, database, secrets and access, request validation and parameterized queries.
- **NFR-X-4**: « sauvegardes et journaux compris (D-184) ». **NFR-X-5**: the crash-report service keeps no IP address (D-189). **NFR-X-9**: the server also closes the session's WebSocket (D-189).
- **TB-37** `achats_utilises` (new, N-01, no entity): the fingerprint of each recorded purchase; the model has 37 tables.
- **FL-04**, **FL-07**, **SM-E-09**: removing a friend and blocking an account are decided (D-186); where and how stay open in F-034.
- « Flux sensibles »: « Repris dans « Modèle de menaces ». »

## Unchanged

Design canvas `fake-scrolling-app` (75 files); `inventaire-des-ecrans.md` (rev 176, reused).
