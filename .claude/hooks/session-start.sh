#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

SKILL_DIR="${HOME}/.claude/skills/skill-scout"

if [ ! -d "$SKILL_DIR" ]; then
  echo "Installing skill-scout..."
  git clone https://github.com/Brain-ai-biz/skill-scout "$SKILL_DIR" || {
    echo "Warning: skill-scout installation failed. Will retry on next session." >&2
    exit 0
  }
else
  git -C "$SKILL_DIR" pull --ff-only 2>/dev/null || true
fi

echo "skill-scout is ready at $SKILL_DIR"
