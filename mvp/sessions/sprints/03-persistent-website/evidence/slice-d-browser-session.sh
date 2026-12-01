#!/usr/bin/env bash
set -Eeuo pipefail

export TMPDIR=/tmp/agent-browser-tmp
export XDG_RUNTIME_DIR=/tmp/agent-browser-runtime
export AGENT_BROWSER_SOCKET_DIR=/tmp/agent-browser-socket

PREVIEW='https://evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app'
CRED_FILE=/home/evo/.supabase/pilots/sprint03-auth.env
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
SESSION=sprint03-auth

source "$CRED_FILE"

agent-browser --session "$SESSION" set viewport 1440 900
agent-browser --session "$SESSION" open "$PREVIEW/login?next=/mystable"
agent-browser --session "$SESSION" wait '#email'
agent-browser --session "$SESSION" screenshot "$EVIDENCE_DIR/slice-d-login-form.png"
agent-browser --session "$SESSION" fill '#email' "$SPRINT03_OWNER_EMAIL"
agent-browser --session "$SESSION" fill '#password' "$SPRINT03_OWNER_PASSWORD"
agent-browser --session "$SESSION" click 'button[type="submit"]'
agent-browser --session "$SESSION" wait --fn "location.pathname === '/mystable'"
agent-browser --session "$SESSION" wait --load networkidle
agent-browser --session "$SESSION" get url > "$EVIDENCE_DIR/slice-d-login-url.txt"
agent-browser --session "$SESSION" get text body > "$EVIDENCE_DIR/slice-d-authenticated.txt"
agent-browser --session "$SESSION" screenshot "$EVIDENCE_DIR/slice-d-authenticated.png"

agent-browser --session "$SESSION" --json cookies get > /tmp/slice-d-cookies.json
jq '.data.cookies | map({name,domain,path,httpOnly,secure,sameSite,expires})' /tmp/slice-d-cookies.json \
  > "$EVIDENCE_DIR/slice-d-cookie-metadata.json"
COOKIES_BEFORE="$(jq 'length' "$EVIDENCE_DIR/slice-d-cookie-metadata.json")"

agent-browser --session "$SESSION" reload
agent-browser --session "$SESSION" wait --load networkidle
agent-browser --session "$SESSION" get url > "$EVIDENCE_DIR/slice-d-refresh-url.txt"
agent-browser --session "$SESSION" get text body > "$EVIDENCE_DIR/slice-d-refreshed.txt"
agent-browser --session "$SESSION" screenshot "$EVIDENCE_DIR/slice-d-refreshed.png"

agent-browser --session "$SESSION" --json cookies get > /tmp/slice-d-cookies-refresh.json
jq '.data.cookies | map({name,domain,path,httpOnly,secure,sameSite,expires})' /tmp/slice-d-cookies-refresh.json \
  > "$EVIDENCE_DIR/slice-d-cookie-metadata-refresh.json"
COOKIES_AFTER="$(jq 'length' "$EVIDENCE_DIR/slice-d-cookie-metadata-refresh.json")"

agent-browser --session "$SESSION" close
rm -f -- /tmp/slice-d-cookies.json /tmp/slice-d-cookies-refresh.json

LOGIN_URL="$(cat "$EVIDENCE_DIR/slice-d-login-url.txt")"
REFRESH_URL="$(cat "$EVIDENCE_DIR/slice-d-refresh-url.txt")"
printf 'login_url=%s\nrefresh_url=%s\ncookies_before=%s\ncookies_after=%s\n' \
  "$LOGIN_URL" "$REFRESH_URL" "$COOKIES_BEFORE" "$COOKIES_AFTER"
jq . "$EVIDENCE_DIR/slice-d-cookie-metadata.json"

[[ "$LOGIN_URL" == *'/mystable'* ]]
[[ "$REFRESH_URL" == *'/mystable'* ]]
[[ "$COOKIES_BEFORE" -gt 0 ]]
[[ "$COOKIES_AFTER" -gt 0 ]]
jq -e 'any(.[]; (.name | startswith("sb-")) and .httpOnly == true and .secure == true)' \
  "$EVIDENCE_DIR/slice-d-cookie-metadata.json" >/dev/null
jq -e 'any(.[]; (.name | startswith("sb-")) and .httpOnly == true and .secure == true)' \
  "$EVIDENCE_DIR/slice-d-cookie-metadata-refresh.json" >/dev/null
rg -q 'MyStable' "$EVIDENCE_DIR/slice-d-authenticated.txt"
rg -q 'MyStable' "$EVIDENCE_DIR/slice-d-refreshed.txt"

unset SPRINT03_OWNER_PASSWORD
printf 'BROWSER_SESSION_REFRESH=PASS\n'
