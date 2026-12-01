#!/usr/bin/env bash
set -Eeuo pipefail

IMPLEMENTATION_ROOT=/home/evo/evolution/engine_v2/website
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
BACKUP_DIR=/home/evo/.supabase/pilots/backups
DB_PASS_FILE=/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass
PROJECT_REF=sjzhbssggonojtodcuzb

DB_PASS="$(tr -d '\r\n' < "$DB_PASS_FILE")"
export PGPASSWORD="$DB_PASS"
DB_HOST="db.${PROJECT_REF}.supabase.co"
DB_USER=postgres
DB_NAME=postgres
PG_IMAGE=public.ecr.aws/supabase/postgres:17.12.0.000

mkdir -p "$EVIDENCE_DIR" "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"
created_at="$(date -u +%Y%m%dT%H%M%SZ)"
backup_file="$BACKUP_DIR/${PROJECT_REF}-${created_at}.dump"

cd "$IMPLEMENTATION_ROOT"
docker run --rm --network host -e PGPASSWORD "$PG_IMAGE" \
  psql -h "$DB_HOST" -p 5432 -U "$DB_USER" -d "$DB_NAME" \
  -X -v ON_ERROR_STOP=1 -Atqc "select current_user, current_database(), current_setting('server_version')"

docker run --rm --network host -e PGPASSWORD "$PG_IMAGE" \
  pg_dump -h "$DB_HOST" -p 5432 -U "$DB_USER" -d "$DB_NAME" \
  --format=custom --no-owner --no-privileges > "$backup_file"
chmod 600 "$backup_file"
backup_sha="$(sha256sum "$backup_file" | awk '{print $1}')"
backup_bytes="$(stat -c '%s' "$backup_file")"
docker run -i --rm --network host "$PG_IMAGE" pg_restore --list < "$backup_file" \
  > "$EVIDENCE_DIR/slice-b-backup-contents.txt"
rg 'TABLE DATA public .*(dsls|horses|sales|checkout_sessions)' \
  "$EVIDENCE_DIR/slice-b-backup-contents.txt"
jq -n \
  --arg project_ref "$PROJECT_REF" \
  --arg path "$backup_file" \
  --arg sha256 "$backup_sha" \
  --argjson bytes "$backup_bytes" \
  --arg created_at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '{project_ref:$project_ref,path:$path,sha256:$sha256,bytes:$bytes,created_at:$created_at,format:"custom"}' \
  > "$EVIDENCE_DIR/slice-b-backup-manifest.json"

sql="select
  (select max(version) from supabase_migrations.schema_migrations) as schema_version,
  (select count(*) from public.horses) as horses,
  (select count(*) from public.parties) as parties,
  (select count(*) from public.party_roles) as party_roles,
  (select count(*) from public.dsls) as dsls,
  (select count(*) from public.dsls where published) as published_dsls,
  (select count(*) from public.sales) as sales,
  (select count(*) from public.checkout_sessions) as checkouts,
  d.listed_stake,
  d.stake_remaining
from public.dsls d
join public.horses h on h.id = d.horse_id
where h.slug = 'mulan-the-brave' and d.published;"

actual="$(docker run --rm --network host -e PGPASSWORD "$PG_IMAGE" \
  psql -h "$DB_HOST" -p 5432 -U "$DB_USER" -d "$DB_NAME" \
  -X -v ON_ERROR_STOP=1 -AtF $'\t' -c "$sql")"
printf '%s\n' "$actual" | tee "$EVIDENCE_DIR/slice-b-preflight.tsv"
expected=$'00033\t6\t4\t5\t1\t1\t0\t0\t5.00\t5.00'
if [[ "$actual" != "$expected" ]]; then
  printf 'PREFLIGHT MISMATCH\nexpected: %s\nactual: %s\n' "$expected" "$actual" >&2
  exit 1
fi

printf 'BACKUP_PATH=%s\nBACKUP_BYTES=%s\nBACKUP_SHA256=%s\nPREFLIGHT=PASS\n' \
  "$backup_file" "$backup_bytes" "$backup_sha"
unset DB_PASS PGPASSWORD
