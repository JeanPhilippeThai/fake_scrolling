# The list file

`claude_skills_output/what_are_the_next_docs_prompts_output.md`, the list, is built by `what-are-the-next-docs-prompts`, then changed by other skills as they work through it. This file is the one place that says what the list holds and who changes what in it. A skill changes only what its row of "Who changes it" says.

## What it holds

- **Two header lines**, always first:

  ```
  <YYYY-MM-DD> · commit <short HEAD>
  Changes read up to: commit <commit>
  ```

  The next list reads the changes from the `Changes read up to` commit. `tackle-first-docs-prompt` rebuilds the list at the start of each run, so no one checks whether it is outdated.
- **A verdict line**: `The docs are not clean: …`, `Doc tests: all passed. The docs are at step …`, or `The docs are clean: …`. The words `The docs are clean` never change: `autopilot.sh`, the manager and the helper of `tackle-first-docs-prompt`, and `tackle-next-build-task` look for them.
- **The items**, taken in this order: `## Fix first`, `## Changes to follow`, `## Next prompts`. Each is a numbered list of 5 items at most, except "Changes to follow".
- **`## For the build`**: lines `- <changed ID> → <reaches>: <name> (<path>)`, for the code, never taken as docs items.
- **For the owner only**: `## Doc tests` and `## Where the docs are`.
- **Under an item**, at most one line `Blocked: <what>, <who>. Done so far: <what>.`: the item waits for the owner, and is skipped until the line is gone.

The exact shape of each case is in `what-are-the-next-docs-prompts`, which writes it.

## Who changes it

| Who | What it changes |
| --- | --- |
| `what-are-the-next-docs-prompts` | The whole file, rewritten. It keeps from the old file the `Blocked:` lines of the items still there, the "Changes to follow" items and "For the build" lines not done yet, and reads the changes from its `Changes read up to` commit |
| The helper of `tackle-first-docs-prompt` | Deletes the item it did and renumbers its section; puts the redraw item first when its work calls for one; adds a `Blocked:` line under an item it cannot finish |
| The manager of `tackle-first-docs-prompt` | Deletes a `Blocked:` line once the owner says what it waits for is done |
| `tackle-next-build-task` | Deletes the "For the build" lines it turned into a task, in that task's pull request |

Nothing else changes the list. `autopilot.sh` only reads it: it stops when the list says the docs are clean.
