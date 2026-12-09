#!/usr/bin/env bash
# Installs the 6 skills as plain Agent Skills folders.
# Default target: ~/.agents/skills (read by Codex, Gemini CLI, OpenCode, VS Code/Copilot and others).
# Pass another skills directory as the first argument to install elsewhere, e.g. ~/.cursor/skills.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${1:-$HOME/.agents/skills}"
mkdir -p "$DEST"
for s in "$HERE"/skills/*/; do
  name="$(basename "$s")"
  rm -rf "$DEST/$name"
  cp -R "$s" "$DEST/$name"
  echo "installed: $DEST/$name"
done
echo
echo "Done. Restart your agent to pick up all 6 skills."
