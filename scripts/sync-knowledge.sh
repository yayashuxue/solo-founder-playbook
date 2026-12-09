#!/usr/bin/env bash
# Copy the shared knowledge/ files into every skill folder.
# Skills ship real copies (no symlinks) so they work in every agent and in plugin directories.
# Usage: bash scripts/sync-knowledge.sh          # write copies
#        bash scripts/sync-knowledge.sh --check  # exit 1 if any copy is out of date
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
status=0
for s in "$ROOT"/skills/*/; do
  mkdir -p "$s/knowledge"
  for f in patterns.json insights.md; do
    if [[ "${1:-}" == "--check" ]]; then
      cmp -s "$ROOT/knowledge/$f" "$s/knowledge/$f" || { echo "out of date: $s/knowledge/$f"; status=1; }
    else
      cp "$ROOT/knowledge/$f" "$s/knowledge/$f"
    fi
  done
done
exit $status
