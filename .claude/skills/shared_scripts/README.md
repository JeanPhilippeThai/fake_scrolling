# Shared scripts

Not a skill: the scripts that more than one shared skill runs, and the files that more than one follows, copied from workflow_claude by its sync with the skills, on one line of `.claude/skills/.workflow_claude`. They live here, not in one of the skills, so that an app that makes a skill its own still has what the other skills run and follow.

- `claude_sync.py`: the stamps of what claude.ai holds. Run by `pull-claude-files` and `publish-claude-design`.
- `do-a-docs-item.md`: how to do one item on the docs with the owner. Followed by the helper of `tackle-first-docs-prompt` and by `tackle-next-build-task`.
- `next-docs-prompts-list.md`: what the list of `what-are-the-next-docs-prompts` holds, and who changes what in it. Followed by that skill, `tackle-first-docs-prompt` and its helper, and `tackle-next-build-task`.

A file here names the skills that use it, and links to none of them: links go one way, from a skill to what it runs or follows (`tests/skill_links` checks it).

Change them in workflow_claude, never in the app: the next sync replaces them.
