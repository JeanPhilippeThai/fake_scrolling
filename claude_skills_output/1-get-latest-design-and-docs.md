# Design and docs: incoming vs current

Compared on 2026-12-16. One change: the flow FL-31 (the catalogue videos cache) now names the host (a bucket behind Cloudflare's cache, IR-01), says it also sees the time of each request, and that nothing is kept, with no access log (D-385, NFR-X-60). The design is unchanged.

## Docs

### Conception système – Fake scrolling, tab "Tab 1" (`conception-systeme/01-tab-1.md`, rev 906 -> 907)
- **FL-31** (the phone keeps the catalogue videos ready): the sentence on what leaves the phone now reads "l'hébergeur, un bucket derrière le cache de Cloudflare (IR-01), voit l'adresse IP du téléphone, l'heure et les vidéos demandées, et nous n'en gardons rien, sans journal des accès (D-374, D-385, NFR-X-60)". D-385 joins the flow's list of decisions, and the flow now cites NFR-X-60 (new link FL-31 -> NFR-X-60).

## Unchanged

Design canvas "Fake scrolling — app" (56 files, byte-identical); Registre canonique (rev 1291); inventaire des écrans (rev 291); Conception système tabs "Modèle de menaces" (rev 13) and "Infrastructure" (rev 13).
