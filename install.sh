#!/usr/bin/env bash
# Chisel installer — symlinks skills into ~/.claude/skills/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

echo "Chisel installer"
echo "================"
echo ""

mkdir -p "$SKILLS_DIR"

for skill in chisel-spec chisel-prd chisel-stories; do
  src="$SCRIPT_DIR/skills/$skill"
  dst="$SKILLS_DIR/$skill"

  if [ -L "$dst" ] || [ -e "$dst" ]; then
    echo "  - $skill: removing existing entry"
    rm -rf "$dst"
  fi

  ln -s "$src" "$dst"
  echo "  ✓ $skill -> $dst"
done

echo ""
echo "Done. Restart Claude Code (or open a new session) and try:"
echo "  /chisel-spec \"your idea here\""
