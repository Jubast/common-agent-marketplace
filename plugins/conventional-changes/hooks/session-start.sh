#!/usr/bin/env bash
# Injects the body of using-conventional-changes's SKILL.md as additionalContext at every session start.
set -euo pipefail

SKILL_FILE="${CLAUDE_PLUGIN_ROOT}/skills/using-conventional-changes/SKILL.md"
[ -f "$SKILL_FILE" ] || { echo '{}'; exit 0; }

# Single-pass bash substitutions - no python3/jq dependency, same approach as
# obra/superpowers's session-start hook.
escape_for_json() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

content=$(cat "$SKILL_FILE")
body="${content#---*$'\n---\n\n'}" # without the frontmatter
printf '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": "%s"}}\n' "$(escape_for_json "$body")"
