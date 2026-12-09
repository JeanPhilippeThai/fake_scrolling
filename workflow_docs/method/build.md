# Build the app

Part of [the method](../method.md). Snapshot of the "Build" tab of the Claude Doc ["Building apps with Claude: the method"](https://claude.ai/artifact/CNNN4eUxaLSfQh2ohtNAP4), revision 36, taken on 2026-12-09.

Steps 9 and 10, narrow and deep: how Claude works on the repo, the loop for one feature, and what happens when the description changes after code exists. Read this part at the start of every coding session. "The description" means everything decided in [Describe the app](describe.md) and [Code structure](code-structure.md): the registry, flows, state models and system design.

## Five rules

Five rules hold for every task of steps 9 and 10, whoever carries it out. The rest of this part and [Verification](verification.md) say how each one holds.

| Rule | What it means | How it holds |
| --- | --- | --- |
| 1. Done means proven | A task is done when evidence shows that it works, never because the code is written or an agent says so | Tests named after their IDs, proofs on the real app on every platform with the screenshots in the pull request, every check green |
| 2. Use it like a real person | Scripted proofs check only what someone thought of; the app must also hold up for a user who does not follow the script | A user agent uses each feature off-script, and an attacker agent goes at its server, before review (step 5 of the loop below) |
| 3. The builder never grades | The agent that writes the code never writes, changes or sees all of the checks that judge it, and never decides that its own work is done | The test writer, the builder, the reviewer, the user agent and the attacker agent are separate agents; hidden tests; the session, not the builder, runs the proofs |
| 4. Guard the one-way doors | A change whose effect cannot easily be undone never lands without your decision and a way back | [One-way doors](#one-way-doors), below: a decision (`D`) for each, and a gate in CI |
| 5. Every correction becomes a check | A mistake found once is caught automatically from then on, so the checks grow with the project | [Corrections become checks](#corrections-become-checks), below: the cheapest check that would have caught it, proven and logged |

## Working with Claude

Claude starts every session with no memory of the last one. `CLAUDE.md` is its map: what the project is, where each source of truth lives, how to work. Keep it short, and keep it pointing to the docs instead of copying them. Start every session from the main checkout, up to date with git fetch origin main && git merge --ff-only origin/main, before opening a task's worktree: Claude Code loads the skills from the checkout the session starts in, so a checkout behind main runs old skills.

The loop for one feature (step 10; the shared skill tackle-next-build-task runs it, and step 9 before it, one item per run):

1. **Check:** open pull requests, the feature's `questions_ouvertes` and app-wide questions that block the task, the task's row in the backlog.
2. **Detail:** write the feature's spec for this feature only, starting from its components in the page contracts (rules, criteria with their proof blocks, data, API calls, events). A contract that still holds a MANQUANT stops the feature here, citing its `F`, `FL`, `E` and `D` IDs.
3. **Tests first:** the test writer, a separate agent that never reads the code, turns the feature's rules and acceptance criteria into tests named after their IDs, plus the hidden tests (see [Verification](verification.md#tests-claude-cannot-game)). They land before any code and fail; the builder never changes them.
4. **Build:** small steps, one idea at a time, inside the feature's folder. Each step is explained in the chat or the pull request, never in a code comment.
5. **Prove it:** drive the real app with the `app` command on every platform the feature is on (web, desktop, iOS, Android), follow each proof block, check the snapshot, save the screenshots (see [Verification](verification.md)). A failing proof goes back to step 4. Then a user agent, which has read neither the spec nor the code, uses the feature off-script as a real person would (see [Verification](verification.md#using-it-like-a-real-person)); what it finds goes back to step 4 too. A feature with a server side then faces an attacker agent, which goes at the server without the app (see [Verification, "Using it like an attacker"](verification.md#using-it-like-an-attacker)); what it finds goes back to step 4 as well.
6. **Fix the docs:** if the code proved a doc wrong, update it in the same pull request. A change to the description follows "When the design changes" below: listed first, applied only after your OK, recorded as a decision.
7. **Turn corrections into checks:** each mistake corrected during the task, by you, the reviewer, a proof, the user agent or the attacker agent, gets the check that would have caught it ("Corrections become checks" below).
8. **Ship:** all checks green, import bans, hidden tests, the gaming scan and the one-way gate included, proofs passing on every platform the feature is on, then a pull request with the screenshots attached. Merging deploys the feature with its flag off; releasing it is step 11, in [Release and watch](release.md). The merge also updates the task's status in the backlog.

Recommended defaults, to adapt per project and write into its `CLAUDE.md`:

- No feature without a registry entry (`F`) and a backlog row.
- Claude never changes the registry on its own: it lists the change, you approve, then it applies it and adds the decision.
- IDs are never renumbered. Claude never releases a feature or turns a flag up on its own.
- No one-way door without its decision (`D`) and its way back, approved by you first.
- Never weaken a test or a proof block to make it pass. A feature is not done until its proofs pass on every platform it is on.
- A correction is done only when the check that would have caught it exists.
- A question that blocks the work stops it. A question that does not block goes to the feature's `questions_ouvertes` (or the register, if app-wide), and the work goes on.
- A shortcut taken on purpose is written in the workarounds log, with what it would take to remove it.
- A task too big to review in one sitting is split into several pull requests, each one coherent and green.
- Follow the rules in [Code structure](code-structure.md): one folder per feature, no imports between features or across the UI/platform line, no comments in code, file names that carry their rules.

## One-way doors

A one-way door is a change whose effect cannot easily be undone once it has landed or run: rolling the code back does not bring the data, the old behaviour or what was sent back. Most changes are two-way doors, and Claude goes through them without asking. One-way doors wait for you.

| One-way door | Why it is one-way | The usual way back |
| --- | --- | --- |
| A migration that drops, renames or rewrites a table or a column, or deletes or rewrites rows | The data is gone or changed for every user | Two steps: add the new shape and copy into it, switch the code, drop the old shape only in a later release; a backup proven restorable before it runs |
| Changing or removing an API contract that an installed app version uses | Old app versions break, and users cannot be made to update | A new version of the contract beside the old one, kept until the oldest supported app version drops |
| Changing a public URL, a deep link, or an event name that dashboards read | Links, bookmarks and dashboards break | A redirect or an alias for the old name |
| Sending to real people or moving money: emails, push notifications, payments, a store submission | What is sent cannot be unsent | Behind a flag, tried on staging and on test accounts first |
| Moving stored data to another region, or changing a store's engine or how many primaries it has | The data must be copied while users keep writing to it, and the old set-up cannot simply be switched back on | Both set-ups side by side: copy, move the reads, then the writes, and keep the old one until the copy is checked; a backup proven restorable first |
| Deleting user data, deleting or renumbering an ID, rewriting the history of `main` | The data or the traceability is lost | Retire instead of delete; a backup first |

Rules:

- A one-way door needs a decision (`D`) that you approve before the pull request opens: what it changes, why, and its way back. Claude lists the doors a task needs and asks; it never goes through one on its own, even with a way back.
- The pull request that goes through a door cites its decision in its description, on a line `One-way door: D-NN`.
- The one-way gate, a CI check set up in step 9, fails a pull request that holds a destructive migration (`DROP`, `RENAME`, `ALTER … TYPE`, `TRUNCATE`, or `DELETE` or `UPDATE` on existing rows) or that changes or deletes an existing API contract file in `shared/`, unless it cites a `D` that exists in the registry. Each new kind of door that a correction reveals is added to the gate.
- What the gate cannot see (a send to real people, a store submission, an action in a provider's console) is caught by the reviewer and by the session, which asks you first.

## Corrections become checks

Whenever something is corrected, by you in review, by the reviewer agent, by a failing proof, by the user agent, by the attacker agent, by CI or by a bug seen in production, the fix is not done until a check exists that would have caught it. The checks grow with the project, and the same mistake is never fixed by hand twice.

1. **Find the check.** Ask what would have caught the mistake, and take the cheapest check that does, in this order: a test named after the rule or criterion it breaks, written by the test writer (a missing rule is a change to the spec: you decide it first, as "When the design changes" says); a lint rule or a pattern of the gaming scan, for a mistake in how code is written rather than in what it does; a check of the registry database, for a mistake in the docs (those checks are shared by every app, so it is proposed to the method); a line in the review checklist, `docs/review-checklist.md`, which the reviewer agent reads on every pull request, only when no automatic check fits.
2. **Prove it.** The check fails on the mistake (the code before the fix, or a planted defect for a lint rule or a registry check) and passes once it is fixed.
3. **Keep the roles.** The builder never writes the check that judges its own work: tests come from the test writer, the other checks from the session.
4. **Log it** in `docs/corrections.md`, one row each: the date, what was corrected, who found it, the check it became.
5. **Promote what repeats.** A line of the review checklist that keeps finding the same mistake becomes a lint rule or a test.

A failing hidden test is the one exception: it is already a check, and it never becomes a visible test (see [Verification](verification.md#tests-claude-cannot-game)).

## When the design changes

A change to the description never goes straight into the code: Claude first lists everything it touches, you decide, and the rework becomes backlog tasks. This holds whether you start the change or the feature loop finds a doc is wrong.

1. **Name the change.** Which IDs change (`F`, `E`, `FL`, `SM`, `NFR`, `D`) and how: added, changed, merged, split or removed.
2. **List the impact.** Claude runs the impact query on the registry database (see [Reference](reference.md)) to list everything linked to those IDs, then uses prompt 7 below to sort it. It changes nothing.
3. **Decide.** You approve, adjust or drop the change. It goes into the registry as a decision (`D`) with its reason.
4. **Update the description first.** Registry, flows and system design change in one pull request that cites the `D`. Prompt 3 runs again to check the registry, prompt 14 rechecks the page contracts, the registry database checks run in CI, and the model checker reruns every changed TLA+ model.
5. **Plan the rework.** Each built feature that is affected gets a backlog task citing the `D`. Features not built yet only need their spec to follow.
6. **Build.** Those tasks go through the normal feature loop, one feature folder each.

**Prompt 7: impact of a change** (added to the six in [Describe the app](describe.md), same style)

```text
Changement proposé : [décris le changement, avec les IDs concernés].
Sans rien modifier, liste tout ce qu'il impacte en suivant les IDs :
- Features et variantes (F), avec leur dossier de code.
- Specs : règles (BR) et critères (AC) concernés.
- Tests et blocs de preuve nommés d'après ces IDs.
- Tâches du backlog dont la colonne Serves cite ces IDs, et pull requests ouvertes.
- Entités (E), flows (FL) et diagrammes d'états (SM) touchés, avec leurs modèles TLA+ et les règles qu'ils vérifient.
- Décisions (D) existantes que ce changement contredit.
Classe chaque impact : à modifier, à déplacer, à supprimer.
N'applique rien : j'arbitre d'abord, puis la décision va dans `decisions`.
```

Because each feature has its own folder, a change in the registry shows up in the code as follows:

| Change in the description | What happens in the code |
| --- | --- |
| New feature | A new folder, spec and tasks. Nothing existing moves |
| Feature's behavior or data changed | Its spec and tests change first, then its code. Only its folder is touched |
| New variant (`F-012.a`) | Code goes in the parent's folder; no new folder |
| Two features merged | One ID survives; the other leaves `features` and is never reused, and its `D` says where it went. Its code moves into the surviving folder, and the old folder is deleted |
| Feature split | The original keeps its ID for one part; the other part gets a new `F` and its own folder, and its code moves there |
| Feature removed | It leaves `features`, its ID is never reused, and its `D` records why. Its folder, tests and tasks are deleted |
| Entity changed (`E`) | Every feature in its `utilisee_par` is affected, plus a data migration task. Its TLA+ model is updated and rechecked before any code changes |
| Architecture decision changed (framework, API split) | The framework or shared change is its own task first, then one task per feature that must adapt |
| A released feature changed | The change ships behind its own flag and is released like a new feature. The server keeps serving app versions that predate it |
| A token or a primitive changed (`TK`, `UI`) | The design changes first, through the design cycle, then prompt 15. The primitive's folder or the tokens file changes in its own task; the features that use it follow without a change |
| A load, availability, RPO, RTO or data-residency NFR changed | Prompt 16 runs again. The change to `infra/` is its own task, and load, soak or failover tests prove the new numbers before it is released |

Moving code between folders is the one costly case, so merges and splits are best settled in step 4, before any code exists.

## Pitfalls

| Pitfall | Why it hurts | Instead |
| --- | --- | --- |
| Answering a question only in the chat | The answer is lost when the session ends | Record it as a decision (`D`) in the registry |
| Going through a one-way door in an ordinary pull request | Rolling the code back does not bring back the data, the old contract or the email sent | A decision with its way back first, and the one-way gate in CI |
| Fixing the same kind of mistake by hand again | Each fix depends on someone noticing, and the next session has forgotten the last one | Turn every correction into the cheapest check that would have caught it |
