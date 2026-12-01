#!/usr/bin/env bash
set -Eeuo pipefail

BASE='https://evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app'
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence

for path in / /marketplace /marketplace/mulan-the-brave /login; do
  file="slice-d-page-$(printf '%s' "$path" | tr '/?' '--').html"
  code="$(curl -sS -L -o "$EVIDENCE_DIR/$file" -w '%{http_code}' "$BASE$path")"
  printf '%s %s\n' "$path" "$code"
  [[ "$code" == 200 ]]
done

rg -q 'Mulan The Brave' "$EVIDENCE_DIR/slice-d-page--marketplace-mulan-the-brave.html"
if rg -q 'localhost|127\.0\.0\.1' "$EVIDENCE_DIR"/slice-d-page-*.html; then
  printf 'LOCALHOST REFERENCE PRESENT\n' >&2
  exit 1
fi

printf 'PUBLIC_REGRESSION=PASS\n'
