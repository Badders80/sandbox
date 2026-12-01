#!/usr/bin/env bash
set -Eeuo pipefail

CURRENT=dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj
PREVIOUS=dpl_CLg6xKSyDbZ971KLmra6DPaskYaq
ALIAS=evolution-3-0-preview-rollback.vercel.app
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence

verify_alias() {
  local label=$1 file=$2
  local base="https://${ALIAS}"
  for pair in '/:home' '/marketplace:marketplace' '/marketplace/mulan-the-brave:mulan'; do
    local path=${pair%%:*} name=${pair##*:}
    local code
    code="$(curl -sS -L -o "$EVIDENCE_DIR/${file}-${name}.html" -w '%{http_code}' "$base$path")"
    printf '%s %s %s\n' "$label" "$path" "$code"
    [[ "$code" == 200 ]]
  done
  rg -q 'Mulan The Brave' "$EVIDENCE_DIR/${file}-marketplace.html"
  rg -q 'Mulan The Brave' "$EVIDENCE_DIR/${file}-mulan.html"
  if rg -q 'localhost|127\.0\.0\.1' "$EVIDENCE_DIR/${file}-"*.html; then
    printf 'LOCALHOST REFERENCE PRESENT FOR %s\n' "$label" >&2
    exit 1
  fi
}

assign_alias() {
  local deployment=$1 label=$2
  date -u +"${label} %Y-%m-%dT%H:%M:%SZ"
  vercel alias set "$deployment" "$ALIAS"
  vercel alias ls | rg "$ALIAS" | tee "$EVIDENCE_DIR/slice-e-alias-${label}.txt"
}

assign_alias "$CURRENT" current-before
verify_alias current-before slice-e-current-before

assign_alias "$PREVIOUS" previous
verify_alias previous slice-e-previous

assign_alias "$CURRENT" current-restored
verify_alias current-restored slice-e-current-restored

printf 'PREVIEW_ROLLBACK=PASS\nCURRENT_RESTORED=%s\n' "$CURRENT"
