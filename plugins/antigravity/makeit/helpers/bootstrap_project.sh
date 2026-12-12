#!/usr/bin/env bash
# MakeIt thin project bootstrapper (for local Antigravity projects).
# Adds a thin AGENTS.md pointer + local-only .git/info/exclude rules without copying CORE.md.
# Usage: bash bootstrap_project.sh /path/to/project-dir
set -euo pipefail

TARGET="${1:-.}"
MAKEIT_ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
MAKEIT_CORE="$MAKEIT_ROOT/kit/CORE.md"

if [ ! -d "$TARGET" ]; then
  echo "ERROR: Directory does not exist: $TARGET" >&2
  exit 1
fi

if [ ! -f "$TARGET/AGENTS.md" ]; then
  cat > "$TARGET/AGENTS.md" <<EOF
# MakeIt Project Pointer
This project uses the MakeIt plugin. Read $MAKEIT_CORE for standing rules.
Read docs/anchor.md and docs/handoff.md (if present) and verify them against real project state before acting.
EOF
  echo "Created thin AGENTS.md pointer in $TARGET"
else
  echo "Skipped AGENTS.md (already exists in $TARGET)"
fi

if [ -d "$TARGET/.git/info" ]; then
  EXCLUDE="$TARGET/.git/info/exclude"
  touch "$EXCLUDE"
  for pattern in /AGENTS.md /CLAUDE.md .agents/ .makeit-git.conf docs/anchor.md docs/vision.md docs/v1-contract.md docs/handoff.md docs/worklog.md docs/backlog.md docs/state.json scripts/codex_review.sh; do
    if ! grep -qxF "$pattern" "$EXCLUDE"; then
      echo "$pattern" >> "$EXCLUDE"
    fi
  done
  echo "Updated $EXCLUDE to keep MakeIt workflow notes local-only."
fi
