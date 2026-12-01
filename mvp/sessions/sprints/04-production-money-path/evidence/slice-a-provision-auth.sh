#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_REF=bnxytinikttypaxixemw
PROJECT_URL="https://${PROJECT_REF}.supabase.co"
SOURCE_CRED_FILE=/home/evo/.supabase/pilots/sprint03-auth.env
DEST_CRED_FILE=/home/evo/.supabase/pilots/sprint04-auth.env
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/04-production-money-path/evidence

source "$SOURCE_CRED_FILE"
SERVICE_KEY="$(supabase projects api-keys --project-ref "$PROJECT_REF" \
  | jq -r '.keys[] | select(.type=="legacy" and .name=="service_role") | .api_key' \
  | head -1)"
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
    code="$(curl -sS -o /tmp/slice-a-auth-user.json -w '%{http_code}' -X PUT \
      "$PROJECT_URL/auth/v1/admin/users/$user_id" \
      -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
      -H 'Content-Type: application/json' --data-binary "$body")"
  else
    code="$(curl -sS -o /tmp/slice-a-auth-user.json -w '%{http_code}' -X POST \
      "$PROJECT_URL/auth/v1/admin/users" \
      -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
      -H 'Content-Type: application/json' --data-binary "$body")"
  fi

  [[ "$code" == 200 || "$code" == 201 ]]
  response="$(cat /tmp/slice-a-auth-user.json)"
  user_id="$(jq -r '.id // .user.id // empty' <<<"$response")"
  [[ -n "$user_id" ]]
  printf '%s' "$user_id"
}

OWNER_ID="$(create_or_update_user "$SPRINT03_OWNER_EMAIL" "$SPRINT03_OWNER_PASSWORD" 'Sprint 04 Owner Test')"
OTHER_ID="$(create_or_update_user "$SPRINT03_OTHER_EMAIL" "$SPRINT03_OTHER_PASSWORD" 'Sprint 04 Other Test')"

umask 077
cat > "$DEST_CRED_FILE" <<EOF
SPRINT04_OWNER_EMAIL=$SPRINT03_OWNER_EMAIL
SPRINT04_OWNER_PASSWORD=$SPRINT03_OWNER_PASSWORD
SPRINT04_OTHER_EMAIL=$SPRINT03_OTHER_EMAIL
SPRINT04_OTHER_PASSWORD=$SPRINT03_OTHER_PASSWORD
SPRINT04_OWNER_ID=$OWNER_ID
SPRINT04_OTHER_ID=$OTHER_ID
EOF
chmod 600 "$DEST_CRED_FILE"

curl -sS "$PROJECT_URL/rest/v1/accounts?select=id,full_name,email" \
  -H "apikey: $SERVICE_KEY" -H "Authorization: Bearer $SERVICE_KEY" \
  > /tmp/slice-a-accounts-admin.json
TOTAL_USERS="$(api_get_users | jq '.users | length')"

mask_email() {
  local email=$1 localpart=${1%%@*} domain=${1#*@}
  printf '%s***@%s\n' "${localpart:0:1}" "$domain"
}

jq -n \
  --arg owner_id "$OWNER_ID" \
  --arg owner_email "$(mask_email "$SPRINT03_OWNER_EMAIL")" \
  --arg other_id "$OTHER_ID" \
  --arg other_email "$(mask_email "$SPRINT03_OTHER_EMAIL")" \
  --argjson total_users "$TOTAL_USERS" \
  --argjson accounts "$(cat /tmp/slice-a-accounts-admin.json)" \
  '{owner:{id:$owner_id,email:$owner_email},other:{id:$other_id,email:$other_email},total_auth_users:$total_users,account_rows:[$accounts[]|{id,full_name,email:((.email[0:1])+"***@"+(.email|split("@")[1]))}]}' \
  > "$EVIDENCE_DIR/slice-a-auth-users.json"

jq . "$EVIDENCE_DIR/slice-a-auth-users.json"
unset SERVICE_KEY SPRINT03_OWNER_PASSWORD SPRINT03_OTHER_PASSWORD
