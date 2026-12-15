# The list file

`claude_skills_output/2a-list-next-docs-tasks.md`, the list, is built by `2a-list-next-docs-tasks`, then changed by other skills as they work through it. This file is the one place that says what the list holds and who changes what in it. A skill changes only what its row of "Who changes it" says.

## What it holds

- **Two header lines**, always first:

  ```
  <YYYY-MM-DD> · commit <short HEAD>
  Changes read up to: commit <commit>
  ```

  The next list reads the changes from the `Changes read up to` commit. `2-do-next-docs-task` rebuilds the list at the start of each run, so no one checks whether it is outdated.
- **A verdict line**: `The docs are not clean: …`, `Doc tests: all passed. The docs are at step …`, or `The docs are clean: …`. The words `The docs are clean` never change: `autopilot.sh`, the manager and the helper of `2-do-next-docs-task`, and `4-build-next-task` look for them.
- **The tasks**, taken in this order: `## Fix first`, `## Changes to follow`, `## Next prompts`. Each is a numbered list of 5 tasks at most, except "Changes to follow".
- **`## For the build`**: lines `- <changed ID> → <reaches>: <name> (<path>)`, for the code, never taken as docs tasks.
- **For the owner only**: `## Doc tests` and `## Where the docs are`.
- **Under a task**, at most one line `Blocked: <what>, <who>. Done so far: <what>.`: the task waits for the owner, and is skipped until the line is gone.

The exact shape of each case is in `2a-list-next-docs-tasks`, which writes it.

## Who changes it

| Who | What it changes |
| --- | --- |
| `2a-list-next-docs-tasks` | The whole file, rewritten. It keeps from the old file the `Blocked:` lines of the tasks still there, the "Changes to follow" tasks and "For the build" lines not done yet, and reads the changes from its `Changes read up to` commit |
| The helper of `2-do-next-docs-task` | Deletes the task it did and renumbers its section; adds a `Blocked:` line under a task it cannot finish |
| The manager of `2-do-next-docs-task` | Deletes a `Blocked:` line once the owner says what it waits for is done |
| `4-build-next-task` | Deletes the "For the build" lines it turned into a task, in that task's pull request |

Nothing else changes the list. `autopilot.sh` only reads it: it stops when the list says the docs are clean.
