#!/usr/bin/env bash
# Shows the state of the board: count per status, waiting for the human, overdue deadlines,
# due review dates and tasks whose file has been unchanged for more than 48 hours.
#
# Usage:
#   ops/scripts/board-status.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BOARD="$ROOT/ops/board.md"
heute="$(date +%F)"
jetzt="$(date +%s)"

# Table rows: | ID | Task | Owner | Reviewer | Status | Deadline | Review date | File |
zeilen() { awk -F'|' '/^\| *[0-9]+ *\|/' "$BOARD"; }
feld() { awk -F'|' -v n="$1" '{ s = $n; gsub(/^ +| +$/, "", s); print s }'; }

echo "Board $heute"
echo
echo "Status:"
zeilen | feld 6 | sort | uniq -c | sort -rn | awk '{ printf "  %-20s %s\n", $2, $1 }'

echo
echo "Waiting for the human:"
zeilen | awk -F'|' '{ for (i = 2; i <= 9; i++) gsub(/^ +| +$/, "", $i) } $6 == "wartet-auf-mensch" { printf "  %s %s (%s)\n", $2, $3, $4 }' || true

echo
echo "Deadline passed (not done):"
zeilen | awk -F'|' -v h="$heute" '{ for (i = 2; i <= 9; i++) gsub(/^ +| +$/, "", $i) }
  $7 ~ /^[0-9]{4}-[0-9]{2}-[0-9]{2}$/ && $7 < h && $6 !~ /^(fertig|gemessen)$/ { printf "  %s %s · deadline %s · %s\n", $2, $3, $7, $4 }'

echo
echo "Review date reached (done, not measured yet):"
zeilen | awk -F'|' -v h="$heute" '{ for (i = 2; i <= 9; i++) gsub(/^ +| +$/, "", $i) }
  $8 ~ /^[0-9]{4}-[0-9]{2}-[0-9]{2}$/ && $8 <= h && $6 == "fertig" { printf "  %s %s · review date %s\n", $2, $3, $8 }'

echo
echo "Stalled (in-arbeit, file unchanged for over 48 h):"
zeilen | awk -F'|' '{ for (i = 2; i <= 9; i++) gsub(/^ +| +$/, "", $i) } $6 == "in-arbeit" { print $2 "|" $3 "|" $4 "|" $9 }' |
while IFS='|' read -r id aufgabe owner datei; do
  pfad="$ROOT/$datei"
  [ -f "$pfad" ] || { echo "  $id $aufgabe · file missing: $datei"; continue; }
  mtime="$(stat -c %Y "$pfad" 2>/dev/null || stat -f %m "$pfad")"
  stunden=$(( (jetzt - mtime) / 3600 ))
  [ "$stunden" -gt 48 ] && echo "  $id $aufgabe · $owner · for ${stunden} h"
done || true
