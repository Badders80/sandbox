#!/usr/bin/env bash
set -Eeuo pipefail

IMPLEMENTATION_ROOT=/home/evo/evolution/engine_v2/website
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence
DB_PASS_FILE=/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass
PROJECT_REF=sjzhbssggonojtodcuzb
PG_IMAGE=public.ecr.aws/supabase/postgres:17.12.0.000
DB_HOST="db.${PROJECT_REF}.supabase.co"

DB_PASS="$(tr -d '\r\n' < "$DB_PASS_FILE")"
DB_PASS_ENC="$(printf '%s' "$DB_PASS" | jq -sRr @uri)"
CLOUD_DB_URL="postgresql://postgres:${DB_PASS_ENC}@${DB_HOST}:5432/postgres"
export PGPASSWORD="$DB_PASS"
unset DB_PASS DB_PASS_ENC

cd "$IMPLEMENTATION_ROOT"

supabase db push --db-url "$CLOUD_DB_URL" --dry-run \
  | tee "$EVIDENCE_DIR/slice-b-migration-dry-run.txt"
rg -q '00034' "$EVIDENCE_DIR/slice-b-migration-dry-run.txt"
rg -q '00035' "$EVIDENCE_DIR/slice-b-migration-dry-run.txt"
if rg -q '000(0[1-9]|[12][0-9]|3[0-3])' "$EVIDENCE_DIR/slice-b-migration-dry-run.txt"; then
  printf 'MIGRATION DRY-RUN CONTAINS A PREVIOUSLY APPLIED MIGRATION\n' >&2
  exit 1
fi

supabase db push --db-url "$CLOUD_DB_URL" --yes

supabase migration list --db-url "$CLOUD_DB_URL" \
  | tee "$EVIDENCE_DIR/slice-b-migration-list.txt"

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
  psql -h "$DB_HOST" -p 5432 -U postgres -d postgres \
  -X -v ON_ERROR_STOP=1 -AtF $'\t' -c "$sql")"
printf '%s\n' "$actual" | tee "$EVIDENCE_DIR/slice-b-postflight.tsv"
expected=$'00035\t6\t4\t5\t1\t1\t0\t0\t5.00\t5.00'
if [[ "$actual" != "$expected" ]]; then
  printf 'POSTFLIGHT MISMATCH\nexpected: %s\nactual: %s\n' "$expected" "$actual" >&2
  exit 1
fi

printf 'MIGRATION=PASS\nPOSTFLIGHT=PASS\n'
unset PGPASSWORD CLOUD_DB_URL
