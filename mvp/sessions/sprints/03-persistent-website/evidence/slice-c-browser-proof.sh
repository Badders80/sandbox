#!/usr/bin/env bash
set -Eeuo pipefail

export TMPDIR=/tmp/agent-browser-tmp
export XDG_RUNTIME_DIR=/tmp/agent-browser-runtime
export AGENT_BROWSER_SOCKET_DIR=/tmp/agent-browser-socket

PREVIEW_URL='https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app'
INVEST_URL="${PREVIEW_URL}/marketplace/mulan-the-brave/invest"
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
SESSION=sprint03
HAR="$EVIDENCE_DIR/slice-c-invest-disabled.har"
REQUESTS="$EVIDENCE_DIR/slice-c-network-filter.txt"

agent-browser --session "$SESSION" network requests --clear
agent-browser --session "$SESSION" network har start "$HAR"
agent-browser --session "$SESSION" open "$INVEST_URL"
agent-browser --session "$SESSION" wait --load networkidle
agent-browser --session "$SESSION" eval "document.querySelector('[data-purchase-state]')?.getAttribute('data-purchase-state')"
agent-browser --session "$SESSION" get html body > "$EVIDENCE_DIR/slice-c-invest-disabled.html"
agent-browser --session "$SESSION" screenshot "$EVIDENCE_DIR/slice-c-invest-disabled.png"
agent-browser --session "$SESSION" network requests --filter '/api/purchase/' | tee "$REQUESTS"
agent-browser --session "$SESSION" network har stop
agent-browser --session "$SESSION" close

if [[ -s "$REQUESTS" ]] && ! rg -qi 'no requests|found 0 requests|0 requests' "$REQUESTS"; then
  printf 'PURCHASE NETWORK FILTER NON-EMPTY\n' >&2
  cat "$REQUESTS" >&2
  exit 1
fi

printf 'BROWSER_FAIL_CLOSED=PASS\n'
