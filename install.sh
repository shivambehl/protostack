#!/bin/sh
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS="proto-scope proto-slice proto-smoke proto-handoff"
for base in .agents/skills .cursor/skills .claude/skills; do
  mkdir -p "$REPO_DIR/$base"
  for name in $SKILLS; do
    ln -sfn "$REPO_DIR/skills/$name" "$REPO_DIR/$base/$name"
  done
done