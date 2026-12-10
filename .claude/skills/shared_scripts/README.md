# Shared scripts

Not a skill: the scripts that more than one shared skill runs, copied from workflow_claude by its sync with the skills, on one line of `.claude/skills/.workflow_claude`. They live here, not in one of the skills, so that an app that makes a skill its own still has the scripts the other skills run.

- `claude_sync.py`: the stamps of what claude.ai holds. Run by `import-design-and-docs-artifact`, `compare-newest-current-claude-files`, `promote-newest-claude-files` and `publish-claude-design`.
- `diff_report.py`: the raw diff between the current design and docs and the newest import. Run by `compare-newest-current-claude-files` and `promote-newest-claude-files`.
- `docs_fingerprint.sh`: the fingerprint that says whether the list of `what-are-the-next-docs-prompts` is outdated. Run by that skill and by `tackle-first-docs-prompt`.

Change them in workflow_claude, never in the app: the next sync replaces them.
