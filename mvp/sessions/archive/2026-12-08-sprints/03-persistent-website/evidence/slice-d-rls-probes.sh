#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_URL='https://sjzhbssggonojtodcuzb.supabase.co'
PROJECT_REF='sjzhbssggonojtodcuzb'
CRED_FILE=/home/evo/.supabase/pilots/sprint03-auth.env
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence

source "$CRED_FILE"
PUBLISHABLE_KEY="$(supabase projects api-keys --project-ref "$PROJECT_REF" --reveal --output json 2>/dev/null \
  | jq -r '.[] | select(.type=="publishable" and .name=="default") | .api_key' | head -1)"
[[ -n "$PUBLISHABLE_KEY" ]]

login() {
  local email=$1 password=$2 outfile=$3 body
  body="$(jq -n --arg email "$email" --arg password "$password" '{email:$email,password:$password}')"
  curl -sS "$PROJECT_URL/auth/v1/token?grant_type=password" \
    -H "apikey: $PUBLISHABLE_KEY" -H 'Content-Type: application/json' \
    --data-binary "$body" -o "$outfile"
  jq -e '.access_token and .refresh_token and .user.id' "$outfile" >/dev/null
}

rest_get() {
  local token=$1 path=$2 outfile=$3 code
  if [[ -n "$token" ]]; then
    code="$(curl -sS -o "$outfile" -w '%{http_code}' \
      "$PROJECT_URL/rest/v1/$path" \
      -H "apikey: $PUBLISHABLE_KEY" -H "Authorization: Bearer $token")"
  else
    code="$(curl -sS -o "$outfile" -w '%{http_code}' \
      "$PROJECT_URL/rest/v1/$path" -H "apikey: $PUBLISHABLE_KEY")"
  fi
  printf '%s' "$code"
}

login "$SPRINT03_OWNER_EMAIL" "$SPRINT03_OWNER_PASSWORD" /tmp/slice-d-owner-session.json
login "$SPRINT03_OTHER_EMAIL" "$SPRINT03_OTHER_PASSWORD" /tmp/slice-d-other-session.json
OWNER_TOKEN="$(jq -r '.access_token' /tmp/slice-d-owner-session.json)"
OTHER_TOKEN="$(jq -r '.access_token' /tmp/slice-d-other-session.json)"

own_code="$(rest_get "$OWNER_TOKEN" \
  "accounts?select=id,full_name,email&id=eq.$SPRINT03_OWNER_ID" \
  "$EVIDENCE_DIR/slice-d-rls-own.json")"
jq 'map(if has("email") then .email = ((.email[0:1]) + "***@" + (.email | split("@")[1])) else . end)' \
  "$EVIDENCE_DIR/slice-d-rls-own.json" > /tmp/slice-d-rls-own-redacted.json
mv /tmp/slice-d-rls-own-redacted.json "$EVIDENCE_DIR/slice-d-rls-own.json"
cross_code="$(rest_get "$OWNER_TOKEN" \
  "accounts?select=id,full_name,email&id=eq.$SPRINT03_OTHER_ID" \
  "$EVIDENCE_DIR/slice-d-rls-cross-user.json")"
anonymous_code="$(rest_get '' \
  'accounts?select=id,full_name,email' \
  "$EVIDENCE_DIR/slice-d-rls-anonymous-private.json")"
public_code="$(rest_get '' \
  'dsls?select=id,listed_stake,stake_remaining,published&published=eq.true' \
  "$EVIDENCE_DIR/slice-d-rls-public.json")"

printf 'own status=%s rows=%s\n' "$own_code" "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-own.json")"
printf 'cross-user status=%s rows=%s\n' "$cross_code" "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-cross-user.json")"
printf 'anonymous-private status=%s rows=%s\n' "$anonymous_code" "$(jq 'if type=="array" then length else -1 end' "$EVIDENCE_DIR/slice-d-rls-anonymous-private.json")"
printf 'public-dsl status=%s rows=%s\n' "$public_code" "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-public.json")"

[[ "$own_code" == 200 ]]
[[ "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-own.json")" == 1 ]]
[[ "$(jq -r '.[0].id' "$EVIDENCE_DIR/slice-d-rls-own.json")" == "$SPRINT03_OWNER_ID" ]]
[[ "$cross_code" == 200 ]]
[[ "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-cross-user.json")" == 0 ]]
[[ "$anonymous_code" == 200 || "$anonymous_code" == 401 || "$anonymous_code" == 403 ]]
[[ "$(jq 'if type=="array" then length else 0 end' "$EVIDENCE_DIR/slice-d-rls-anonymous-private.json")" == 0 ]]
[[ "$public_code" == 200 ]]
[[ "$(jq 'length' "$EVIDENCE_DIR/slice-d-rls-public.json")" == 1 ]]

unset OWNER_TOKEN OTHER_TOKEN PUBLISHABLE_KEY SPRINT03_OWNER_PASSWORD SPRINT03_OTHER_PASSWORD
printf 'RLS_MATRIX=PASS\n'
