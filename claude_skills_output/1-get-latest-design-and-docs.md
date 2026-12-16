# Design and docs: incoming vs current

Compared on 2026-12-16. The infrastructure now has something rented: the video catalogue, a Cloudflare R2 bucket behind our domain with Cloudflare's cache in front (new resource IR-01), chosen by the new decision D-385 on autopilot. The design does not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 1286 -> 1287)
- **D-385 added** (« Étape 8 : l'infrastructure avec l'hébergeur du catalogue », `auto.statut: a_revoir`): it refines D-373 and D-375 (3). The game rents one thing only, the video catalogue: an R2 bucket (N-30) behind our domain, with Cloudflare's cache in front (IR-01). There is still no application server, database, queue or worker (D-378). The bucket is in Western Europe (R2 location hint WEUR), with no forced jurisdiction. The domain is bought from Cloudflare Registrar on the same account and renews itself (its name and the account are Q-20). The cache keeps a video for 1 year and the catalogue list for 5 minutes. Size: 1,000 to 2,000 videos of about 1 MB (5 MB at most), 1 to 2 GB in all, and a list under 1 MB. There is no backup or failover for the bucket: the team keeps the originals and the publishing tool restores everything. Only the team's publishing tool writes to the bucket, with a token limited to that bucket: new videos first, then the list; a removed video leaves the list first. Before the beta, a fake host on the team's computer serves the same files under the same rules, and the tests of NFR-X-30, NFR-X-57, NFR-X-58 and NFR-X-59 run against it. D-373 point (6) is replaced by D-385 point (6), and D-373 point (1) now covers only the game's data.

### Conception système – Fake scrolling, onglet « Infrastructure » (`conception-systeme/03-infrastructure.md`, rev 7 -> 13)
- The intro now says that one thing is rented, at the beta: the catalogue (IR-01). It now cites NFR-X-57 for the video cache and NFR-X-59 and NFR-X-60 for the online catalogue.
- « Ce qui ne s'applique pas »: no region to choose *for the game's data*. The catalogue's reads go through Cloudflare's cache, with no failover and no backup (D-385). FL-31 joins the background jobs, which now cite D-376 and D-379 instead of D-362. The line « Aucun dossier infra/ » is gone: the `infra/` folder will describe IR-01, created at the beta.
- New section « Le catalogue en ligne »: it repeats D-385 point by point (location, domain over HTTPS only with no HTTP fallback, cache durations, size, publishing order, no access logs or audience measurement, the fake host before the beta, `infra/`).
- YAML: new region `r2-europe-de-l-ouest`. The sizing of N-20 and N-21 now cites D-379 instead of D-362. `ressources` goes from empty to **IR-01** (`type: cdn`, serves N-20 and N-21, flows FL-31 and FL-25, `cache: {videos: 365 jours, liste: 5 min}`, `sauvegarde: aucune`, `secours: aucun`, `journal_des_acces: aucun`).
- New section « À prouver avant la première version »: nothing is missing from the file. Q-19 and Q-20 stay open. The figures to prove are recovery (NFR-X-33, NFR-X-34), volume (NFR-X-31; the cache under 100 MB after a simulated week, NFR-X-57) and the catalogue against the fake host (NFR-X-30, NFR-X-58, NFR-X-59), then against our domain at the beta.

### Conception système – Fake scrolling, onglet « Tab 1 » (`conception-systeme/01-tab-1.md`, rev 880 -> 881)
- FL-31: one line now sends the host, its domain and its cache to the infrastructure tab as « (IR-01, D-385) » instead of « (D-373, D-375) ». The links FL-31 → IR-01 and FL-31 → D-385 replace FL-31 → D-373.

## Unchanged

Design canvas `fake-scrolling-app` (56 files, byte-identical to claude.ai); `inventaire-des-ecrans.md` (rev 291); `conception-systeme/02-modele-de-menaces.md` (rev 13).
