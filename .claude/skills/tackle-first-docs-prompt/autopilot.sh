#!/usr/bin/env bash
# Run tackle-first-docs-prompt on autopilot: one fresh Claude session per run of up to 5 items, until the docs are
# clean, a run leaves the list as it was (every item left is blocked), a run fails (a usage limit, for example), or
# the number of runs is reached. Each run updates the review doc of review-auto-decisions, where the owner reviews
# the choices. The session asks no permission: pass the ones the items need, the Claude Docs tools included.
#
# From the app repo: bash .claude/skills/tackle-first-docs-prompt/autopilot.sh [runs, default 20] [claude options]
# e.g.               bash .claude/skills/tackle-first-docs-prompt/autopilot.sh 10 --permission-mode acceptEdits
set -uo pipefail

cd "$(git rev-parse --show-toplevel)" || exit 2
list=claude_skills_output/what_are_the_next_docs_prompts_output.md
runs=20
if [[ ${1:-} =~ ^[0-9]+$ ]]; then
  runs=$1
  shift
fi

state() { cat "$list" 2>/dev/null; git rev-parse HEAD; }

for ((run = 1; run <= runs; run++)); do
  if [[ -f $list ]] && grep -q "The docs are clean" "$list"; then
    echo "The docs are clean. Next: review the decisions in the review doc (/review-auto-decisions), then /tackle-next-build-task."
    exit 0
  fi
  before=$(state)
  echo "=== Autopilot run $run of $runs ==="
  if ! claude -p "/tackle-first-docs-prompt autopilot" "$@"; then
    echo "Run $run failed: stopping. The next run, or /tackle-first-docs-prompt, picks up from the list."
    exit 1
  fi
  if [[ $(state) == "$before" ]]; then
    echo "Run $run left the list as it was: every item left is blocked, or waits for the owner. Stopping."
    exit 0
  fi
done
echo "Made $runs runs. Run it again to go on."
