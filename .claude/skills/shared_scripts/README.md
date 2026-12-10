# Shared scripts

Not a skill: the scripts that more than one shared skill runs, and the files that more than one follows, copied from workflow_claude by its sync with the skills, on one line of `.claude/skills/.workflow_claude`. They live here, not in one of the skills, so that an app that makes a skill its own still has what the other skills run and follow.

- `claude_sync.py`: the stamps of what claude.ai holds. Run by `import-design-and-docs-artifact`, `compare-newest-current-claude-files`, `promote-newest-claude-files` and `publish-claude-design`.
- `diff_report.py`: the raw diff between the current design and docs and the newest import. Run by `compare-newest-current-claude-files` and `promote-newest-claude-files`.
- `docs_fingerprint.sh`: the fingerprint that says whether the list of `what-are-the-next-docs-prompts` is outdated. Run by that skill, which stamps it with the hash of each file, and by `tackle-first-docs-prompt` and its helper, which restamp it only for their own changes.
- `do-a-docs-item.md`: how to do one item on the docs with the owner. Followed by the helper of `tackle-first-docs-prompt` and by `tackle-next-build-task`.
- `next-docs-prompts-list.md`: what the list of `what-are-the-next-docs-prompts` holds, and who changes what in it. Followed by that skill, `tackle-first-docs-prompt` and its helper, and `tackle-next-build-task`.

Change them in workflow_claude, never in the app: the next sync replaces them.
