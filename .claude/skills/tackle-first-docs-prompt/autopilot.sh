#!/usr/bin/env bash
# Run tackle-first-docs-prompt on autopilot: one fresh Claude session per run of up to 5 items, until the docs are
# clean, a run leaves the list as it was (every item left is blocked, or the session was refused a tool it needs), a
# run fails (a usage limit, for example), or the number of runs is reached. Each run updates the review doc of
# review-auto-decisions, where the owner reviews the choices.
#
# The session cannot ask for a permission, and a refused tool does not make it fail: pass every one the runs need.
# After each run, this script names the tools the session was refused.
#
# From the app repo: bash .claude/skills/tackle-first-docs-prompt/autopilot.sh [runs, default 20] [claude options]
# e.g.               bash .claude/skills/tackle-first-docs-prompt/autopilot.sh 10 --permission-mode acceptEdits \
#                      --allowedTools "Bash(git:*)" "Bash(gh:*)" "Bash(python3:*)" "Bash(bash:*)" "mcp__claude_ai_Claude_Docs__*"
set -uo pipefail

cd "$(git rev-parse --show-toplevel)" || exit 2
list=claude_skills_output/what_are_the_next_docs_prompts_output.md
runs=20
if [[ ${1:-} =~ ^[0-9]+$ ]]; then
  runs=$1
  shift
fi
out=$(mktemp)
trap 'rm -f "$out"' EXIT

state() { cat "$list" 2>/dev/null; git rev-parse HEAD; }

# The session's JSON result: "result" prints its last message, "denied" the tools it was refused, one per line, as
# --allowedTools takes them. Output that is not JSON is printed as it is.
read_result() {
  python3 - "$out" "$1" <<'EOF'
import json, sys
text = open(sys.argv[1], encoding="utf-8", errors="replace").read()
try:
    r = json.loads(text)
except ValueError:
    r = {"result": text.rstrip("\n")}
if sys.argv[2] == "result":
    print(r.get("result") or "")
else:
    names = set()
    for d in r.get("permission_denials") or []:
        name, command = d.get("tool_name") or "?", (d.get("tool_input") or {}).get("command")
        names.add(f"{name}({command.split()[0]}:*)" if name == "Bash" and command and command.split() else name)
    print("\n".join(sorted(names)))
EOF
}

for ((run = 1; run <= runs; run++)); do
  if [[ -f $list ]] && grep -q "The docs are clean" "$list"; then
    echo "The docs are clean. Next: review the decisions in the review doc (/review-auto-decisions), then /tackle-next-build-task."
    exit 0
  fi
  before=$(state)
  echo "=== Autopilot run $run of $runs ==="
  claude -p "/tackle-first-docs-prompt autopilot" "$@" --output-format json >"$out"
  code=$?
  read_result result
  denied=$(read_result denied)
  if [[ -n $denied ]]; then
    echo "The session was refused these tools (allow them with --allowedTools if the run needs them):"
    echo "$denied" | sed 's/^/  /'
  fi
  if ((code != 0)); then
    echo "Run $run failed: stopping. The next run, or /tackle-first-docs-prompt, picks up from the list."
    exit 1
  fi
  if [[ $(state) == "$before" ]]; then
    if [[ -n $denied ]]; then
      echo "Run $run left the list as it was, and was refused the tools above: allow them, then run again. Stopping."
      exit 1
    fi
    echo "Run $run left the list as it was: every item left is blocked, or waits for the owner. Stopping."
    exit 0
  fi
done
echo "Made $runs runs. Run it again to go on."
