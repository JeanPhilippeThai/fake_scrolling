# Shared scripts

Not a skill: the scripts that more than one shared skill runs, and the files that more than one follows, copied from workflow_claude by its sync with the skills, on one line of `.claude/skills/.workflow_claude`. They live here, not in one of the skills, so that an app that makes a skill its own still has what the other skills run and follow.

- `claude_sync.py`: the stamps of what claude.ai holds. Run by `1-get-latest-design-and-docs` and `tool-send-design-to-claude-ai`.
- `do-one-docs-task.md`: how to do one task on the docs with the owner. Followed by the helper of `2-do-next-docs-task` and by `4-build-next-task`.
- `next-docs-tasks-list.md`: what the list of `2a-list-next-docs-tasks` holds, and who changes what in it. Followed by that skill, `2-do-next-docs-task` and its helper, and `4-build-next-task`.

A file here names the skills that use it, and links to none of them: links go one way, from a skill to what it runs or follows (`tests/skill_links` checks it).

Change them in workflow_claude, never in the app: the next sync replaces them.
