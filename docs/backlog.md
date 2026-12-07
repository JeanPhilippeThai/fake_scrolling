# Backlog – Fake scrolling

Les tâches à construire, dans l'ordre (méthode, `workflow_docs/method/build.md`). L'avancement n'est écrit que dans la colonne `Status` ; `tackle-next-build-task` prend la première tâche `To do`.

T-001 à T-005 sont le squelette (étape 9). Ils décrivent l'appli en ligne d'avant : depuis le passage au jeu hors ligne (D-220), ils attendent la nouvelle conception système, qui les réécrira ou les remplacera.

| Task | Feature | Serves | Title | Status |
| --- | --- | --- | --- | --- |
| T-001 | — | D-132, D-133 | Dossiers `src/ui/`, `src/platform/`, `src/server/`, `src/shared/` (Expo et React Native pour l'appli, Fastify pour le serveur, TypeScript partout). Règles de lint lancées en CI : interdits d'import, aucun commentaire, recherche de tests contournés. Marqueurs de noms de fichiers listés dans `CLAUDE.md` | Blocked: nouvelle conception système après D-220 (Claude, avec le propriétaire) |
| T-002 | F-003 | D-132, D-133, D-134, D-137 | Appli la plus fine de bout en bout : P-01 (route `P-01-connexion`) envoie la demande de code au serveur (DF-10, DF-12), qui l'écrit dans une table (TB-03) d'une base PostgreSQL locale. Construite et lancée sur un simulateur iPhone et un émulateur Android, le simulateur iPhone sur une machine Mac de GitHub | Blocked: nouvelle conception système après D-220 (Claude, avec le propriétaire) |
| T-003 | — | D-218, D-219, D-129, NFR-X-5, NFR-X-25 | Préproduction sur Google Cloud (D-218), versions de test TestFlight et test interne de Google Play, rapports de plantage dans Sentry (D-219), et un drapeau de feature, `F-003`, servi par notre serveur (D-129 interdit un service de drapeaux tiers) | Blocked: nouvelle conception système après D-220 (Claude, avec le propriétaire) |
| T-004 | — | D-143, NFR-X-14 | Commande `app` (`tools/app/`) sur Maestro : elle atteint P-01 et en prend la capture sur iPhone et sur Android ; ses commandes listées dans `CLAUDE.md` | Blocked: nouvelle conception système après D-220 (Claude, avec le propriétaire) |
| T-005 | — | D-143 | Gardes contre les tests contournés : dépôt privé des tests cachés lu par la CI, tests verrouillés et écrits d'abord, rouge avant vert, relecteur, tests de mutation | Blocked: nouvelle conception système après D-220 (Claude, avec le propriétaire) |
