#!/usr/bin/env bash
# export-session.sh — render the latest Claude Code session transcript to a
# text file under the vault log archive.
#
# Usage: export-session.sh [topic]
#   topic: short kebab-case label used in the file name (default: session)
#
# Output: $VAULT_LOG_DIR/<YYYY-MM-DD-HHMM>-<topic>.txt
# Set VAULT_LOG_DIR to your log archive, e.g.
#   <repo-root>/docs-myself/artifacts/claude-code-session
# The raw JSONL under ~/.claude/projects/ remains the source of truth.

set -u

topic="${1:-session}"
topic="$(printf '%s' "$topic" | tr ' /_' '---' | tr -cd 'A-Za-z0-9.-')"
[ -z "$topic" ] && topic="session"

dest_root="${VAULT_LOG_DIR:?ERROR: set VAULT_LOG_DIR to the vault log archive directory}"
stamp="$(date +%Y-%m-%d-%H%M)"
dest="$dest_root/${stamp}-${topic}.txt"
mkdir -p "$dest_root"

# Most recently modified transcript = the active session.
src="$(ls -t "$HOME"/.claude/projects/*/*.jsonl 2>/dev/null | head -1)"
if [ -z "$src" ]; then
  echo "ERROR: no session transcript found under ~/.claude/projects/" >&2
  exit 1
fi

if command -v jq >/dev/null 2>&1; then
  if ! jq -r '
    select(.type == "user" or .type == "assistant") |
    (.message // {}) as $m |
    "── " + (($m.role // .type) | ascii_upcase) + " " + ("─" * 50),
    (($m.content // []) |
      if type == "array" then
        map(
          if .type == "text" then .text
          elif .type == "tool_use" then "[tool_use] " + (.name // "?")
          elif .type == "tool_result" then "[tool_result]"
          else empty
          end
        ) | join("\n")
      else tostring
      end),
    ""
  ' "$src" > "$dest" 2>/dev/null; then
    cp "$src" "$dest"
  fi
else
  cp "$src" "$dest"
fi

echo "exported: $dest"
echo "source:   $src"
