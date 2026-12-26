#!/bin/sh
# proto-smoke helper — optional: ./smoke.sh [url] [expected_text]
set -e
URL=${1:-}
EXPECTED=${2:-}

if [ -f package.json ] && grep -qE '"build"[[:space:]]*:' package.json 2>/dev/null; then
  echo "build: npm run build"
  npm run build
else
  echo "build: N/A"
fi

if [ -z "$URL" ]; then
  echo "curl: skipped (no URL)"
  exit 0
fi

echo "curl: $URL"
BODY=$(curl -fsS "$URL") || { echo "curl failed" >&2; exit 1; }

if [ -n "$EXPECTED" ]; then
  if ! printf '%s' "$BODY" | grep -qF "$EXPECTED"; then
    echo "expected substring not found: $EXPECTED" >&2
    exit 1
  fi
  echo "curl: ok (matched expected text)"
else
  echo "curl: ok ($(printf '%s' "$BODY" | wc -c | tr -d ' ') bytes)"
fi