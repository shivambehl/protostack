#!/bin/sh
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$(pwd)"
for base in .agents/skills .cursor/skills .claude/skills; do
  mkdir -p "$TARGET_DIR/$base"
  for skill in "$REPO_DIR"/skills/*/; do
    [ -d "$skill" ] || continue
    name=$(basename "$skill")
    [ -f "$skill/SKILL.md" ] || continue
    ln -sfn "$REPO_DIR/skills/$name" "$TARGET_DIR/$base/$name"
  done
done
echo "proto-audit: $REPO_DIR/bin/proto-audit"