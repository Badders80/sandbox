#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_URL='https://sjzhbssggonojtodcuzb.supabase.co'
PROJECT_REF='sjzhbssggonojtodcuzb'
CRED_FILE=/home/evo/.supabase/pilots/sprint03-auth.env
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence

source "$CRED_FILE"
SERVICE_KEY="$(supabase projects api-keys --project-ref "$PROJECT_REF" --reveal --output json 2>/dev/null \
  | jq -r '.[] | select(.type=="secret" and .name=="default") | .api_key' | head -1)"
[[ -n "$SERVICE_KEY" ]]

api_get_users() {
  curl -sS "$PROJECT_URL/auth/v1/admin/users?page=1&per_page=200" \
    -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY"
}

create_or_update_user() {
  local email=$1 password=$2 full_name=$3 existing_json user_id body code response
  existing_json="$(api_get_users)"
  user_id="$(jq -r --arg email "$email" '.users[]? | select(.email==$email) | .id' <<<"$existing_json" | head -1)"
  body="$(jq -n --arg email "$email" --arg password "$password" --arg full_name "$full_name" \
    '{email:$email,password:$password,email_confirm:true,user_metadata:{full_name:$full_name}}')"

  if [[ -n "$user_id" ]]; then
    code="$(curl -sS -o /tmp/slice-d-auth-user.json -w '%{http_code}' -X PUT \
      "$PROJECT_URL/auth/v1/admin/users/$user_id" \
      -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
      -H 'Content-Type: application/json' --data-binary "$body")"
  else
    code="$(curl -sS -o /tmp/slice-d-auth-user.json -w '%{http_code}' -X POST \
      "$PROJECT_URL/auth/v1/admin/users" \
      -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
      -H 'Content-Type: application/json' --data-binary "$body")"
  fi

  [[ "$code" == 200 || "$code" == 201 ]]
  response="$(cat /tmp/slice-d-auth-user.json)"
  user_id="$(jq -r '.id // .user.id // empty' <<<"$response")"
  [[ -n "$user_id" ]]
  printf '%s' "$user_id"
}

OWNER_ID="$(create_or_update_user "$SPRINT03_OWNER_EMAIL" "$SPRINT03_OWNER_PASSWORD" 'Sprint 03 Owner Test')"
OTHER_ID="$(create_or_update_user "$SPRINT03_OTHER_EMAIL" "$SPRINT03_OTHER_PASSWORD" 'Sprint 03 Other Test')"

mask_email() {
  local email=$1 localpart=${1%%@*} domain=${1#*@}
  printf '%s***@%s\n' "${localpart:0:1}" "$domain"
}

sed -i '/^SPRINT03_.*_ID=/d' "$CRED_FILE"
printf 'SPRINT03_OWNER_ID=%s\nSPRINT03_OTHER_ID=%s\n' "$OWNER_ID" "$OTHER_ID" >> "$CRED_FILE"
chmod 600 "$CRED_FILE"

curl -sS "$PROJECT_URL/rest/v1/accounts?select=id,full_name,email" \
  -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
  > /tmp/slice-d-accounts-admin.json
TOTAL_USERS="$(api_get_users | jq '.users | length')"

jq -n \
  --arg owner_id "$OWNER_ID" \
  --arg owner_email "$(mask_email "$SPRINT03_OWNER_EMAIL")" \
  --arg other_id "$OTHER_ID" \
  --arg other_email "$(mask_email "$SPRINT03_OTHER_EMAIL")" \
  --argjson total_users "$TOTAL_USERS" \
  --argjson accounts "$(cat /tmp/slice-d-accounts-admin.json)" \
  '{owner:{id:$owner_id,email:$owner_email},other:{id:$other_id,email:$other_email},total_auth_users:$total_users,account_rows:[$accounts[]|{id,full_name,email:((.email[0:1])+"***@"+(.email|split("@")[1]))}]}' \
  > "$EVIDENCE_DIR/slice-d-auth-users.json"

jq . "$EVIDENCE_DIR/slice-d-auth-users.json"
unset SERVICE_KEY SPRINT03_OWNER_PASSWORD SPRINT03_OTHER_PASSWORD
