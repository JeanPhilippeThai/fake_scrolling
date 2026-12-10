#!/usr/bin/env bash
# The fingerprint of the app's design, docs and method files, committed or not: 12 characters that say whether the
# list of what-are-the-next-docs-prompts still matches the docs.
#
#   docs_fingerprint.sh                print the fingerprint
#   docs_fingerprint.sh stamp          print it, and write the hash of each file it covers next to the list, in
#                                      claude_skills_output/docs_fingerprint_files.txt: what the list was made from
#   docs_fingerprint.sh restamp PATH…  for a writer of the list that just changed PATH… (files, or folders): if every
#                                      file that changed since the stamp is one of them, put the new fingerprint in
#                                      the list's header, write the hashes again, and print it. Otherwise change
#                                      nothing, name the other files that changed, and exit 1: the list stays
#                                      outdated, and is rebuilt. With no stamp, or a header the stamp does not
#                                      match, it refuses too.
#
# Same files with the same content give the same fingerprint; any edit, addition or removal changes it, except one:
# a decision's autopilot marker going from `statut: a_revoir` to `statut: revue` (review-auto-decisions marking it
# reviewed). That changes nothing the list depends on, so it must not make the list look outdated.
set -eu
cd "$(git rev-parse --show-toplevel)"
list=claude_skills_output/what_are_the_next_docs_prompts_output.md
stamped=claude_skills_output/docs_fingerprint_files.txt

# Reads `statut: revue` as `statut: a_revoir` inside an `auto:` block (block or inline form), and nothing else.
same_as_waiting() {
  awk '
    in_auto { match($0, /^[ \t]*/); if ($0 !~ /^[ \t]*$/ && RLENGTH <= indent) in_auto = 0 }
    in_auto || /^[ \t]*auto:[ \t]*\{/ { sub(/statut:[ \t]*revue/, "statut: a_revoir") }
    /^[ \t]*auto:[ \t]*(#.*)?$/ { match($0, /^[ \t]*/); indent = RLENGTH; in_auto = 1 }
    { print }
  ' "$1"
}

# One line per file covered, `<sha1>  <path>`, in a fixed order: the fingerprint is the start of their own sha1.
hashes() {
  git ls-files -z -c -o --exclude-standard -- docs design claude_docs claude_design workflow_docs \
    | sort -z -u \
    | while IFS= read -r -d '' f; do
        [ -f "$f" ] || continue
        if grep -qE 'statut:[[:space:]]*(a_revoir|revue)' "$f"; then
          printf '%s  %s\n' "$(same_as_waiting "$f" | sha1sum | cut -c1-40)" "$f"
        else
          sha1sum "$f"
        fi
      done
}

fingerprint_of() { sha1sum <"$1" | cut -c1-12; }

now=$(mktemp)
trap 'rm -f "$now"' EXIT
hashes >"$now"

case ${1:-} in
  "")
    fingerprint_of "$now"
    ;;
  stamp)
    mkdir -p "$(dirname "$stamped")"
    cp "$now" "$stamped"
    fingerprint_of "$now"
    ;;
  restamp)
    shift
    if [ ! -f "$list" ] || [ ! -f "$stamped" ]; then
      echo "No stamp of what the list was made from ($stamped): the list is rebuilt." >&2
      exit 1
    fi
    old=$(grep -o -m1 'fingerprint [0-9a-f]\{12\}' "$list" | cut -d' ' -f2 || true)
    if [ "$old" != "$(fingerprint_of "$stamped")" ]; then
      echo "The list's header does not match its stamp ($stamped): the list is rebuilt." >&2
      exit 1
    fi
    # The files whose hash changed, appeared or went, minus those under a PATH given.
    others=$(LC_ALL=C comm -3 <(LC_ALL=C sort "$stamped") <(LC_ALL=C sort "$now") \
      | sed 's/^\t//' | cut -c43- | LC_ALL=C sort -u \
      | awk -v given="$(printf '%s\n' "$@" | sed -e 's#^\./##' -e 's#/*$##')" '
          BEGIN { n = split(given, g, "\n") }
          { for (i = 1; i <= n; i++) if (g[i] != "" && ($0 == g[i] || index($0, g[i] "/") == 1)) next; print }')
    if [ -n "$others" ]; then
      echo "Changed since the list was made, and not by you: the list is rebuilt." >&2
      printf '%s\n' "$others" | sed 's/^/  /' >&2
      exit 1
    fi
    new=$(fingerprint_of "$now")
    awk -v old="fingerprint $old" -v new="fingerprint $new" \
      '!done && index($0, old) { sub(old, new); done = 1 } { print }' "$list" >"$list.tmp"
    mv "$list.tmp" "$list"
    cp "$now" "$stamped"
    echo "$new"
    ;;
  *)
    echo "usage: docs_fingerprint.sh [stamp | restamp PATH…]" >&2
    exit 2
    ;;
esac
