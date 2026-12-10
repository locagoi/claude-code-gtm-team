#!/usr/bin/env bash
# PreToolUse hook (Bash): asks before third-party code is installed or cloned,
# and points to the skill security-gate. No hard block, only a confirmation prompt.
# Works with and without jq. Without jq, the raw input is searched.
eingabe=$(cat)
if command -v jq >/dev/null 2>&1; then
  cmd=$(printf '%s' "$eingabe" | jq -r '.tool_input.command // empty' 2>/dev/null) || cmd="$eingabe"
else
  cmd="$eingabe"
fi
[ -z "$cmd" ] && exit 0
RE='(pipx|pip3?)[[:space:]]+install|npm[[:space:]]+(i|install)([[:space:]]|$|")|claude[[:space:]]+plugin[[:space:]]+(install|marketplace[[:space:]]+add)|curl[^|]*\|[[:space:]]*(ba)?sh|git[[:space:]]+clone|cargo[[:space:]]+install'
if printf '%s' "$cmd" | grep -Eq "$RE"; then
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"Third-party code: run /security-gate first and store the verdict in ops/security/, then install."}}'
fi
exit 0
