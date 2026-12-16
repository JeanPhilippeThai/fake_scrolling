# Design and docs: incoming vs current

Compared on 2026-12-16. Only the "Conception système" doc changed: the catalogue host (N-30) and its flows DF-123 to DF-126 now say the videos are served through Cloudflare's cache and that no access log is kept (IR-01, D-385, NFR-X-60). The design did not change.

## Docs

### Conception système – Fake scrolling, onglet « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 894 -> 906)
- **N-30** (hébergeur du catalogue): now "un bucket de fichiers statiques derrière notre nom de domaine, avec le cache de Cloudflare devant lui (IR-01)", and the pre-beta fake host is "sur l'ordinateur de l'équipe"; cites D-385.
- **DF-123, DF-125** (appli → hébergeur): the GET goes "au centre de Cloudflare le plus proche du téléphone (IR-01, D-385)", and "nous n'en gardons rien, sans journal des accès (D-374, D-385, NFR-X-60)".
- **DF-124, DF-126** (hébergeur → appli): add "servies par le cache de Cloudflare, qui garde une vidéo un an et la liste 5 minutes (IR-01, D-385)".
- Intro paragraph of the data flows: the host is "derrière le cache de Cloudflare (D-375, IR-01, D-385)".
- Coverage paragraph: the host answers "par le cache de Cloudflare"; F-009, F-011, F-012 and F-036 take cached videos "seulement pour les posts et les stories des comptes fictifs : celles du joueur restent l'art de leur graine (… D-374, D-376, FL-24)".
- Data-exposure table: the IP/time/file row adds "et nous n'en gardons rien (D-374, D-385, NFR-X-36, NFR-X-60)".
- E-04 Média row: the catalogue video is now said to be that "d'un post ou d'une story d'un compte fictif, jamais du joueur (FL-24)".

## Unchanged

Design canvas "Fake scrolling — app" (56 files); Registre canonique (`registry.md`, rev 1291); inventaire des écrans (`inventaire-des-ecrans.md`, rev 291); Conception système tabs « Modèle de menaces » and « Infrastructure » (rev 13).
