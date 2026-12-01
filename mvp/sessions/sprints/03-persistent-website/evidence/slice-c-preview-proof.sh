#!/usr/bin/env bash
set -Eeuo pipefail

BASE='https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app'
DEPLOYMENT='dpl_CLg6xKSyDbZ971KLmra6DPaskYaq'
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
APP_DIR=/home/evo/evolution/engine_v2/website/website

fetch_page() {
  local path=$1 file=$2
  local code
  code="$(curl -sS -L -o "$EVIDENCE_DIR/$file" -w '%{http_code}' "$BASE$path")"
  printf '%s %s\n' "$path" "$code"
  [[ "$code" == 200 ]]
}

fetch_page '/' 'slice-c-home.html'
fetch_page '/marketplace' 'slice-c-marketplace.html'
fetch_page '/marketplace/mulan-the-brave' 'slice-c-mulan.html'
fetch_page '/marketplace/mulan-the-brave/invest' 'slice-c-invest.html'

rg -q 'Mulan The Brave' "$EVIDENCE_DIR/slice-c-marketplace.html"
rg -q 'Mulan The Brave' "$EVIDENCE_DIR/slice-c-mulan.html"
rg -q 'data-purchase-state="disabled"' "$EVIDENCE_DIR/slice-c-invest.html"
if rg -q '>Buy Now<' "$EVIDENCE_DIR/slice-c-mulan.html"; then
  printf 'BUY NOW CONTROL PRESENT\n' >&2
  exit 1
fi
if rg -q 'localhost|127\.0\.0\.1' \
  "$EVIDENCE_DIR/slice-c-home.html" \
  "$EVIDENCE_DIR/slice-c-marketplace.html" \
  "$EVIDENCE_DIR/slice-c-mulan.html" \
  "$EVIDENCE_DIR/slice-c-invest.html"; then
  printf 'LOCALHOST REFERENCE PRESENT\n' >&2
  exit 1
fi

cd "$APP_DIR"
vercel inspect "$DEPLOYMENT" --format=json > "$EVIDENCE_DIR/slice-c-deployment.json"
jq '{id,url,target,readyState}' "$EVIDENCE_DIR/slice-c-deployment.json"
vercel env ls preview > "$EVIDENCE_DIR/slice-c-preview-env.txt"
vercel project protection evolution-3-0-preview --format=json > "$EVIDENCE_DIR/slice-c-protection.json"
jq '{projectId,name,ssoProtection}' "$EVIDENCE_DIR/slice-c-protection.json"

printf 'PREVIEW_PUBLIC_READS=PASS\nFAIL_CLOSED_PAGE=PASS\nNO_BUY_CONTROL=PASS\nNO_LOCALHOST=PASS\n'
