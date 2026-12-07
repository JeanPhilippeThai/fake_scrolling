# Design and docs: newest vs current

Compared on 2026-12-07. The first-launch flow (FL-18) now covers the free time already spent: P-27 is never covered by P-36 and its time does not count, and « Commencer » opens P-36 over the feed when the 30 free minutes are already spent without a purchase (D-261). FL-18's step 4 now names the features that read the image and the author (F-010, F-020), and F-010's question on real media is closed (D-262). The design was not imported: claude.ai holds the same 49 files as the repo's last stamp.

## Docs

### Registre canonique (`registry.md`, rev 933 -> 935)
- **D-261 « Le temps gratuit et P-27 »** (new): P-27 is never covered by P-36, and the time spent on it does not count in the 30 free minutes (E-19), like its greying (F-024); F-083 stays for R-02. A player whose free time is spent without a purchase can reach P-27, for example after an iPhone reinstall: at « Commencer », P-36 covers P-03 at once, with « Tes 30 minutes gratuites sont passées. » (D-259). After « Effacer mes données », the free time left resumes on P-03. The design does not change. Settles question 10 (finding #62).
- **D-262 « F-010 : vrais médias ou art généré »** (new): F-010's question is settled by D-086 and D-224: a post always shows the art generated from its photo or video, never the real media.
- **F-010**: `questions_ouvertes` is now empty (D-262).

### Conception système (`conception-systeme.md`, rev 481 -> 487)
- **FL-18**: decisions gain D-253, D-259 and D-261. The « Effacer mes données » entry says the free time spent and the unlock stay (E-19, D-253). Step 4 names F-009, F-010 and F-020, with the entities each reads (fixes finding #61). The prose says the free time counts from P-03, never on P-27. Two new rows in « Points de décision et erreurs »: P-27 with free time already spent (D-261), and « Commencer » with the 30 minutes spent and no purchase, where P-36 covers P-03 (F-083, D-259, D-261; fixes finding #62).

### Fake scrolling — inventaire des écrans (`inventaire-des-ecrans.md`, rev 222 -> 223)
- P-03 « Voir un post photo »: the data is now « Image du post (art généré à partir de la photo, jamais le vrai média (D-086, D-224, D-262)) », in place of « formes générées en démo ; vrais médias : à confirmer ». Fixes the inventory half of finding #25.

## Unchanged

Design canvas `fake-scrolling-app`: not imported this time; its 49 `project/` files on claude.ai match the hashes of `claude_design/fake-scrolling-app/.claude-ai.json`.
