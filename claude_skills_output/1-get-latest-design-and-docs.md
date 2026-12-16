# Design and docs: incoming vs current

Compared on 2026-12-16. Only "Conception système" changed: the flows FL-24 (publier un post) and FL-30 (discuter dans une conversation) now say where the catalogue videos come in (D-374, D-375, D-376, FL-31). The design and the other docs are unchanged.

## Docs

### Conception système – Fake scrolling, Tab 1 (`conception-systeme/01-tab-1.md`, rev 881 -> 888)
- **FL-24 Publier un post**: adds that the player's own videos stay "l'art que le téléphone dessine à partir de leur graine, jamais une vidéo du catalogue, réservé aux comptes fictifs (D-374)"; D-374 joins the flow's decisions.
- **FL-30 Discuter dans une conversation**, summary: adds "seule la vidéo d'un post de compte fictif, qu'un ami envoie et que P-30 montre, vient du catalogue, lue dans le cache (FL-31)"; D-374, D-375, D-376 join the flow's decisions.
- **FL-30, step 9 (la carte d'un post touchée, P-09 → P-30)**: the data read now includes, for a video post of an invented account, the catalogue video read from the cache (D-375).
- **FL-30, P-09 "Un ami envoie un post"**: the post is kept (D-351), and its catalogue video, if any, goes first in the cache (D-375, FL-31).
- **FL-30, P-30 "Glisser vers le haut ou le bas"**: a catalogue video no longer in the cache is downloaded again when the post is opened if the network allows, otherwise the art drawn from its seed shows, with no error (D-375, D-376, FL-27).
- Registry diff: no ID added or removed; FL-24 and FL-30 changed text; 5 links added (FL-24 → D-374; FL-30 → D-374, D-375, D-376, FL-31).

## Unchanged

Design canvas "Fake scrolling — app" (56 files); Registre canonique (rev 1287); inventaire des écrans (rev 291); Conception système tabs "Modèle de menaces" and "Infrastructure" (rev 13).
