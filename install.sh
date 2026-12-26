#!/bin/sh
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$(pwd)"
SKILLS="proto-scope proto-slice proto-smoke proto-handoff proto-graduate"
for base in .agents/skills .cursor/skills .claude/skills; do
  mkdir -p "$TARGET_DIR/$base"
  for name in $SKILLS; do
    ln -sfn "$REPO_DIR/skills/$name" "$TARGET_DIR/$base/$name"
  done
done