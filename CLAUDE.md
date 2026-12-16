# CLAUDE.md

@.claude/workflow-claude-rules.md

## The app

Fake scrolling: a mobile game that looks like a social-feed app (D-220): no app server and no account, the friends are bots, and the player's data stays on the phone. The only download is our own catalogue of generative-art videos for the invented accounts, served as static files, with a cache for offline play (D-374, D-375). Specified with the method in [workflow_docs/method.md](workflow_docs/method.md). No app code yet: the work is on the design and the docs. The docs and the design are in French; the app launches in French, English, German, Spanish and Simplified Chinese, following the phone's language (D-233).

## Links on claude.ai

- Design canvas: [Fake scrolling — app](https://claude.ai/artifact/9fxJvdH8dPEDrrLKNWerJT).
- Claude Doc [Registre canonique – Fake scrolling](https://claude.ai/artifact/A5qaJU9xAkPWfJ6JUNfWHV): the registry in force (D-038).
- Claude Doc [Fake scrolling — inventaire des écrans](https://claude.ai/artifact/JrVRgnJKXnwGC28FuPVUwz).
- Claude Doc [Conception système – Fake scrolling](https://claude.ai/artifact/V35ZLk13bPhs4byZvSoaXg): the flows (FL-xx) and, later, the rest of the system design.

## Where things are

- `claude_design/`: the official design. View it with the `tool-show-designs` skill. `fake-scrolling-app/.claude-ai.json` records what claude.ai held at the last import.
- `claude_docs/`: the docs. Read `INDEX.md` first. Decisions (D-xxx), features (F-xxx) and retired IDs (`ids_retires`) live in `registry.md`, the import of the registry Claude Doc.
- `docs/system-design/` (TLA+ models, a `.tla` and its `.cfg` each) and `docs/pages/` (page contracts, one `P-NN.yaml` per page, prompt 13): written in the repo, not in a Claude Doc, and listed in "Conception système". Both are empty since D-220: the system design starts over. Check a model locally with `java -cp tla2tools.jar tlc2.TLC -deadlock -config <Model>.cfg <Model>.tla`.
- `docs/questions.md`: the open questions about the whole app (`Q-NN`); a question about one feature goes in its `questions_ouvertes`.
- `docs/backlog.md`: the build tasks (`T-NNN`) that `4-build-next-task` takes in order. T-001 to T-005 describe the old online app and wait for the new system design.
- `claude_skills_output/`: skill reports. `2a-list-next-docs-tasks.md` says what to do next.
- `newest_claude_*/`: gitignored scratch imports from claude.ai.
- `.claude/import-exclude.txt`: artifacts the import leaves out, such as the archived HTML registry page.
- `.registry/registry.db`: the registry database, rebuilt by the `tool-id-database` skill, never committed.

## CI

- `registry_db.py check` on the docs, and a check that this file includes the shared rules, on every pull request ([workflow-claude-registry-db.yml](.github/workflows/workflow-claude-registry-db.yml)).
- TLC on every model of `docs/system-design/`, on pull requests and pushes to `main` that touch that folder; it passes when there is no model ([tla-models.yml](.github/workflows/tla-models.yml)).
