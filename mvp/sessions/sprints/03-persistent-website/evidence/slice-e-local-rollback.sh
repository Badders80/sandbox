#!/usr/bin/env bash
set -Eeuo pipefail

export TMPDIR=/tmp/agent-browser-tmp
export XDG_RUNTIME_DIR=/tmp/agent-browser-runtime
export AGENT_BROWSER_SOCKET_DIR=/tmp/agent-browser-socket

IMPL_ROOT=/home/evo/evolution/engine_v2/website
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
ENV_FILE="$IMPL_ROOT/website/.env.local"
LOCAL_URL=http://127.0.0.1:3000/marketplace/mulan-the-brave
SESSION=sprint03-rollback

before_stat="$(stat -c '%y %s' "$ENV_FILE")"
before_hash="$(sha256sum "$ENV_FILE" | awk '{print $1}')"

url="$(sed -n 's/^WEBSITE_SUPABASE_URL=//p' "$ENV_FILE" | head -1)"
engine_url="$(sed -n 's/^WEBSITE_ENGINE_URL=//p' "$ENV_FILE" | head -1)"
case "$url" in *127.0.0.1*|*localhost*) ;; *) printf 'LOCAL SUPABASE URL MISMATCH\n' >&2; exit 1;; esac
case "$engine_url" in *127.0.0.1*|*localhost*) ;; *) printf 'LOCAL ENGINE URL MISMATCH\n' >&2; exit 1;; esac

code="$(curl -sS -L -o "$EVIDENCE_DIR/slice-e-local-mulan.html" -w '%{http_code}' "$LOCAL_URL")"
printf 'local_mulan_http=%s\n' "$code"
[[ "$code" == 200 ]]
rg -q 'Mulan The Brave' "$EVIDENCE_DIR/slice-e-local-mulan.html"

agent-browser --session "$SESSION" set viewport 1440 900
agent-browser --session "$SESSION" open "$LOCAL_URL"
agent-browser --session "$SESSION" wait --load networkidle
agent-browser --session "$SESSION" get text body > "$EVIDENCE_DIR/slice-e-local-mulan.txt"
agent-browser --session "$SESSION" screenshot "$EVIDENCE_DIR/slice-e-local-mulan.png"
agent-browser --session "$SESSION" close
rg -q 'Mulan The Brave' "$EVIDENCE_DIR/slice-e-local-mulan.txt"

after_stat="$(stat -c '%y %s' "$ENV_FILE")"
after_hash="$(sha256sum "$ENV_FILE" | awk '{print $1}')"
printf 'env_mtime_before=%s\nenv_mtime_after=%s\nenv_sha256_before=%s\nenv_sha256_after=%s\n' \
  "$before_stat" "$after_stat" "$before_hash" "$after_hash"
[[ "$before_stat" == "$after_stat" ]]
[[ "$before_hash" == "$after_hash" ]]

printf 'LOCAL_DEVELOPMENT_ROLLBACK=PASS\n'
