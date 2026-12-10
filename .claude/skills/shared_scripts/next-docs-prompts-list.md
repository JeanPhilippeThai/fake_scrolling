# The list file

`claude_skills_output/what_are_the_next_docs_prompts_output.md`, the list, is built by [what-are-the-next-docs-prompts](../what-are-the-next-docs-prompts/SKILL.md), then changed by other skills as they work through it. This file is the one place that says what the list holds and who changes what in it. A skill changes only what its row of "Who changes it" says. It lives in `shared_scripts/`, not in one of those skills, so that an app that makes one of them its own still has it for the others.

## What it holds

- **Two header lines**, always first:

  ```
  <YYYY-MM-DD> · commit <short HEAD> · fingerprint <fingerprint>
  Changes read up to: commit <commit>
  ```

  The fingerprint is what [docs_fingerprint.sh](docs_fingerprint.sh) printed when the list matched the docs: when the script prints something else, the list is outdated. Only the script writes it there: see [When the fingerprint is replaced](#when-the-fingerprint-is-replaced). The next list reads the changes from the `Changes read up to` commit.
- **A verdict line**: `The docs are not clean: …`, `Doc tests: all passed. The docs are at step …`, or `The docs are clean: …`. The words `The docs are clean` never change: `autopilot.sh`, the manager and the helper of `tackle-first-docs-prompt`, and `tackle-next-build-task` look for them.
- **The items**, taken in this order: `## Fix first`, `## Changes to follow`, `## Next prompts`. Each is a numbered list of 5 items at most, except "Changes to follow".
- **`## For the build`**: lines `- <changed ID> → <reaches>: <name> (<path>)`, for the code, never taken as docs items.
- **For the owner only**: `## Doc tests` and `## Where the docs are`.
- **Under an item**, at most one line `Blocked: <what>, <who>. Done so far: <what>.`: the item waits for the owner, and is skipped until the line is gone.

The exact shape of each case is in [A test failed](../what-are-the-next-docs-prompts/SKILL.md#4-a-test-failed-write-this-then-stop), [Find the step](../what-are-the-next-docs-prompts/SKILL.md#5-find-the-step) and [List the next prompts](../what-are-the-next-docs-prompts/SKILL.md#6-list-the-next-prompts).

## Who changes it

| Who | What it changes | How |
| --- | --- | --- |
| `what-are-the-next-docs-prompts` | The whole file, rewritten. It keeps from the old file the `Blocked:` lines of the items still there, the "Changes to follow" items and "For the build" lines not done yet, and reads the changes from its `Changes read up to` commit | [SKILL.md](../what-are-the-next-docs-prompts/SKILL.md) |
| The helper of `tackle-first-docs-prompt` | Deletes the item it did and renumbers its section; puts the redraw item first when its work calls for one; adds a `Blocked:` line under an item it cannot finish; replaces the fingerprint | [Strike it off](../tackle-first-docs-prompt/helper.md#4-strike-it-off), [Do it with the owner](../tackle-first-docs-prompt/helper.md#3-do-it-with-the-owner) |
| The manager of `tackle-first-docs-prompt` | Deletes a `Blocked:` line once the owner says what it waits for is done; its refresh subagent replaces the fingerprint | [Check the list](../tackle-first-docs-prompt/SKILL.md#1-check-the-list), [Refresh the repo's copy of the Claude Docs](../tackle-first-docs-prompt/SKILL.md#refresh-the-repos-copy-of-the-claude-docs) |
| `tackle-next-build-task` | Deletes the "For the build" lines it turned into a task, in that task's pull request | [Find the next item](../tackle-next-build-task/SKILL.md#2-find-the-next-item) |

Nothing else changes the list. `autopilot.sh` only reads it: it stops when the list says the docs are clean, or when a run leaves the list and `HEAD` as they were.

## When the fingerprint is replaced

Doing an item changes the docs, so the fingerprint stops matching, and the next helper would rebuild the list for nothing. So the helper replaces the fingerprint after its own changes, and the refresh subagent does the same after an import that brought only the changes of the helper it follows. Any other change to the docs leaves the fingerprint as it was, and the list is rebuilt.

Neither replaces it by hand. `what-are-the-next-docs-prompts` writes the list with `docs_fingerprint.sh stamp`, which also keeps the hash of each file the fingerprint covers in `claude_skills_output/docs_fingerprint_files.txt`, next to the list. A writer then runs `docs_fingerprint.sh restamp <the files or folders it changed>`: the script replaces the fingerprint only when every file that changed since the stamp is among them, and otherwise changes nothing and names the others. So an edit someone else made meanwhile, in any other file, always makes the list outdated. Within the files a writer names, it still has to judge: the refresh subagent names a doc only when every change the import brought to it is the helper's.

`docs_fingerprint.sh` ignores one change by itself: a decision marked reviewed (`statut: a_revoir` to `revue`), which `review-auto-decisions` makes and nothing in the list depends on.
