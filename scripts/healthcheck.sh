#!/usr/bin/env bash
set -euo pipefail

TARGET_URL="${1:-http://localhost:8080}"

HTTP_CODE=$(curl -sS -o /dev/null -w "\%{http_code}" --max-time 5 "${TARGET_URL}" || echo "000")

if [ "${HTTP_CODE}" -eq 200 ]; then
  echo "OK: ${TARGET_URL} returned HTTP${HTTP_CODE}"
  exit 0
else
  echo "FAIL: ${TARGET_URL} returned HTTP${HTTP_CODE}" >&2
  exit 1
fi
