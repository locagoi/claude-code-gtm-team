#!/usr/bin/env bash
# Creates a new task: a file in ops/tasks/ from the template plus a row on ops/board.md.
#
# Usage:
#   ops/scripts/neue-aufgabe.sh <short-name> <owner> <reviewer> [deadline YYYY-MM-DD] [review-date YYYY-MM-DD] ["Description"]
# Example:
#   ops/scripts/neue-aufgabe.sh placement-b outbound-zustellung kontrolle-review 2026-11-15 2026-11-22 "Placement test variant B"
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BOARD="$ROOT/ops/board.md"
VORLAGE="$ROOT/ops/tasks/VORLAGE.md"
AGENTS="$ROOT/.claude/agents"

if [ $# -lt 3 ]; then
  sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'
  exit 1
fi

name="$1"; owner="$2"; pruefer="$3"
frist="${4:-}"; pruefdatum="${5:-}"; beschreibung="${6:-$name}"

if ! printf '%s' "$name" | grep -Eq '^[a-z0-9-]+$'; then
  echo "Error: the short name may contain only lowercase letters, digits and hyphens." >&2; exit 1
fi
for a in "$owner" "$pruefer"; do
  if [ ! -f "$AGENTS/$a.md" ]; then
    echo "Error: agent '$a' does not exist in .claude/agents/." >&2; exit 1
  fi
done
if [ "$owner" = "$pruefer" ]; then
  echo "Error: owner and reviewer must be different. Nobody reviews their own work." >&2; exit 1
fi
if [ "$beschreibung" != "${beschreibung//|/}" ]; then
  echo "Error: the description must not contain '|' (table separator)." >&2; exit 1
fi

datum="$(date +%F)"
datei="ops/tasks/$datum-$name.md"
if [ -e "$ROOT/$datei" ]; then
  echo "Error: $datei already exists." >&2; exit 1
fi

# Next ID: highest three-digit ID in the first column plus one.
letzte="$(awk -F'|' '/^\| *[0-9]+ *\|/ { gsub(/ /, "", $2); if ($2 + 0 > max) max = $2 + 0 } END { print max + 0 }' "$BOARD")"
id="$(printf '%03d' $((10#$letzte + 1)))"

# Escape special characters like / & \ in the description for sed.
besch_sed="$(printf '%s' "$beschreibung" | sed -e 's/[\/&]/\\&/g')"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
sed -e "s/^# Task: <short-name>/# Task: $name ($id)/" \
    -e "s/^Status: neu · Owner: <agent> · Reviewer: <other agent> · Deadline: <date> · Review date: <date>/Status: neu · Owner: $owner · Reviewer: $pruefer · Deadline: ${frist:-open} · Review date: ${pruefdatum:-open}/" \
    -e "s/^<what exactly, result format>/$besch_sed/" \
    "$VORLAGE" > "$tmp"
cat "$tmp" > "$ROOT/$datei"

printf '| %s | %s | %s | %s | neu | %s | %s | %s |\n' \
  "$id" "$beschreibung" "$owner" "$pruefer" "$frist" "$pruefdatum" "$datei" >> "$BOARD"

echo "Created: $id · $datei · owner $owner · reviewer $pruefer"
