#!/bin/sh
# Usage: 3-strike-guard.sh <key> <pass|fail>
set -u
KEY=${1:?key required}
STATUS=${2:?status required}
DIR=/tmp/protostack-strikes
mkdir -p "$DIR"
SAFE=$(printf '%s' "$KEY" | tr '/: %' '____')
FILE="$DIR/$SAFE"

case $STATUS in
  pass|PASS)
    printf '0' > "$FILE"
    exit 0
    ;;
  fail|FAIL)
    COUNT=0
    [ -f "$FILE" ] && COUNT=$(cat "$FILE" 2>/dev/null || echo 0)
    COUNT=$((COUNT + 1))
    printf '%s' "$COUNT" > "$FILE"
    if [ "$COUNT" -ge 3 ]; then
      echo "3-STRIKE CIRCUIT BREAKER: stop and ask the user" >&2
      exit 2
    fi
    exit 0
    ;;
  *)
    echo "3-strike-guard: status must be pass or fail" >&2
    exit 1
    ;;
esac