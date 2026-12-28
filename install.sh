#!/bin/sh
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$(pwd)"

if [ "${1:-}" = "--uninstall" ]; then
  removed=0
  for base in .agents/skills .cursor/skills .claude/skills; do
    dir="$TARGET_DIR/$base"
    [ -d "$dir" ] || continue
    for link in "$dir"/*; do
      [ -e "$link" ] || [ -L "$link" ] || continue
      [ -L "$link" ] || continue
      target=$(readlink "$link" 2>/dev/null) || continue
      case "$target" in
        "$REPO_DIR"/skills/*)
          rm -f "$link"
          removed=$((removed + 1))
          ;;
      esac
    done
    rmdir "$dir" 2>/dev/null || true
  done
  echo "Removed $removed protostack skill symlink(s). Optional: rm -rf .protostack"
  exit 0
fi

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