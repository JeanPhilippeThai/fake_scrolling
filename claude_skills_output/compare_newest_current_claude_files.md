# Design and docs: newest vs current

Compared on 2026-12-07. The screen inventory no longer lists « lien copié » among the confirmation messages of the feed (P-03) and of a post opened from a search (P-16): « Copier le lien » is gone (D-242, D-244). The design was not imported: claude.ai holds the same 44 files as the repo's last stamp.

## Docs

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 217 -> 219)
- P-03 « Lire une confirmation »: the data is now « Texte de l'action (enregistré, partagé, envoyé à un ami) », without « lien copié ».
- P-16 « Lire une confirmation »: the data is now « Texte de l'action (enregistré, retiré, partagé, envoyé à un ami) », without « lien copié ». Fixes finding #60.

## Unchanged

Registre canonique (`registry.md`, rev 927); Conception système (`conception-systeme.md`, rev 481). Design canvas `fake-scrolling-app`: not imported this time; its 44 `project/` files on claude.ai match the hashes of `claude_design/fake-scrolling-app/.claude-ai.json`.
