# Design and docs: newest vs current

Compared on 2026-12-05. Two new decisions for step 9: the server and its database are hosted on Google Cloud (D-218), and crash reports go to Sentry (D-219). The design does not change.

## Docs

### Registre canonique – Fake scrolling (`registry.md`, rev 700 -> 701)
- **D-218 added, « Étape 9 : hébergeur du serveur »**: the server (N-08, D-133) runs on Google Cloud Run and its PostgreSQL database (N-01, D-134) on Cloud SQL, in the Paris region (`europe-west9`). The database has only a private address, reachable by the server alone, and is encrypted on disk, backups included (NFR-X-25); Cloud Logging keeps logs 7 days at most (NFR-X-23). A separate staging environment runs on the same model. Chosen over Render and Scaleway. Design unchanged.
- **D-219 added, « Étape 9 : service de rapports de plantage »**: the crash report service (N-14, D-129) is Sentry, in its EU region, for the app (iPhone and Android) and the server. It does not keep the IP address (D-189) and receives only the technical data of NFR-X-5. Design unchanged.
- No ID removed or changed; no ID removed without being retired (G-03: 0).

## Unchanged

Design canvas « Fake scrolling — app » (99 files); « Fake scrolling — inventaire des écrans » (rev 209); « Conception système – Fake scrolling » (rev 474).
