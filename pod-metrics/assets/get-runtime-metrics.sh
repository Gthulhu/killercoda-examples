#!/usr/bin/env bash
# Log in to the Gthulhu manager and query the runtime metrics endpoint.
set -euo pipefail

API_HOST="${API_HOST:-http://localhost:8080}"
USERNAME="${USERNAME:-admin@example.com}"
PASSWORD="${PASSWORD:-your-password-here}"

TOKEN=$(curl -s -X POST "$API_HOST/api/v1/auth/login" \
  -H 'Content-Type: application/json' \
  -d "{\"username\":\"${USERNAME}\",\"password\":\"${PASSWORD}\"}" | jq -r '.data.token // .data.accessToken // .token // .accessToken // empty')

if [ -z "$TOKEN" ]; then
  echo "Failed to log in to Gthulhu manager." >&2
  exit 1
fi

curl -s -H "Authorization: Bearer $TOKEN" \
  "$API_HOST/api/v1/pod-scheduling-metrics/runtime" | jq .