#!/usr/bin/env bash
set -Eeuo pipefail

BASE='https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app'
EXPECTED='{"ok":false,"reason":"purchase is disabled in this environment"}'

probe_post() {
  local path=$1 code body
  body="$(mktemp /tmp/slice-c-route.XXXXXX)"
  code="$(curl -sS -o "$body" -w '%{http_code}' -X POST \
    -H 'Content-Type: application/json' --data '{}' "$BASE$path")"
  printf 'POST %s %s %s\n' "$path" "$code" "$(cat "$body")"
  [[ "$code" == 503 && "$(cat "$body")" == "$EXPECTED" ]]
  rm -f -- "$body"
}

probe_get() {
  local path=$1 code body
  body="$(mktemp /tmp/slice-c-route.XXXXXX)"
  code="$(curl -sS -o "$body" -w '%{http_code}' "$BASE$path")"
  printf 'GET %s %s %s\n' "$path" "$code" "$(cat "$body")"
  [[ "$code" == 503 && "$(cat "$body")" == "$EXPECTED" ]]
  rm -f -- "$body"
}

probe_post /api/purchase/quote
probe_post /api/purchase/documents
probe_post /api/purchase/identity
probe_post /api/purchase/checkout
probe_get /api/purchase/identity

printf 'PURCHASE_ROUTE_PROBES=PASS\n'
