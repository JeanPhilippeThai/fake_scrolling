#!/usr/bin/env bash
# Print a 12-character fingerprint of the app's design, docs and method files, committed or not.
# Same files with the same content give the same fingerprint; any edit, addition or removal changes it, except one:
# a decision's autopilot marker going from `statut: a_revoir` to `statut: revue` (review-auto-decisions marking it
# reviewed). That changes nothing the list depends on, so it must not make the list look outdated.
set -eu
cd "$(git rev-parse --show-toplevel)"

# Reads `statut: revue` as `statut: a_revoir` inside an `auto:` block (block or inline form), and nothing else.
same_as_waiting() {
  awk '
    in_auto { match($0, /^[ \t]*/); if ($0 !~ /^[ \t]*$/ && RLENGTH <= indent) in_auto = 0 }
    in_auto || /^[ \t]*auto:[ \t]*\{/ { sub(/statut:[ \t]*revue/, "statut: a_revoir") }
    /^[ \t]*auto:[ \t]*(#.*)?$/ { match($0, /^[ \t]*/); indent = RLENGTH; in_auto = 1 }
    { print }
  ' "$1"
}

git ls-files -z -c -o --exclude-standard -- docs design claude_docs claude_design workflow_docs \
  | sort -z -u \
  | while IFS= read -r -d '' f; do
      [ -f "$f" ] || continue
      if grep -qE 'statut:[[:space:]]*(a_revoir|revue)' "$f"; then
        printf '%s  %s\n' "$(same_as_waiting "$f" | sha1sum | cut -c1-40)" "$f"
      else
        sha1sum "$f"
      fi
    done \
  | sha1sum | cut -c1-12
