#!/bin/sh
# Usage: readonly-subagent.sh <tool-or-command-name>
set -u
CMD=${1:?command required}

[ "${PROTO_SUBAGENT:-0}" = 1 ] || exit 0

case $CMD in
  git|git\ commit|git\ push|Write|StrReplace|ApplyPatch|apply_patch|Edit|Delete|NotebookEdit)
    echo "BLOCKED: Noise-Only subagent rule (read-only)" >&2
    exit 2
    ;;
esac

case $CMD in
  *commit*|*Write*|*Edit*|*patch*|*Delete*)
    echo "BLOCKED: Noise-Only subagent rule (read-only)" >&2
    exit 2
    ;;
esac

exit 0