#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_REF=sjzhbssggonojtodcuzb
DB_HOST="db.${PROJECT_REF}.supabase.co"
DB_PASS_FILE="/home/evo/.supabase/pilots/${PROJECT_REF}.dbpass"
PG_IMAGE=public.ecr.aws/supabase/postgres:17.12.0.000
EVIDENCE_DIR=/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence

DB_PASS="$(tr -d '\r\n' < "$DB_PASS_FILE")"
export PGPASSWORD="$DB_PASS"
unset DB_PASS

sql="select
  (select max(version) from supabase_migrations.schema_migrations),
  (select count(*) from public.horses),
  (select count(*) from public.parties),
  (select count(*) from public.party_roles),
  (select count(*) from public.dsls),
  (select count(*) from public.dsls where published),
  (select count(*) from public.sales),
  (select count(*) from public.checkout_sessions),
  d.listed_stake,
  d.stake_remaining,
  (select count(*) from auth.users),
  (select count(*) from public.accounts)
from public.dsls d
join public.horses h on h.id = d.horse_id
where h.slug = 'mulan-the-brave' and d.published;"

actual="$(docker run --rm --network host -e PGPASSWORD "$PG_IMAGE" \
  psql -h "$DB_HOST" -p 5432 -U postgres -d postgres \
  -X -v ON_ERROR_STOP=1 -AtF $'\t' -c "$sql")"
printf '%s\n' "$actual" | tee "$EVIDENCE_DIR/slice-e-cloud-guard.tsv"
expected=$'00035\t6\t4\t5\t1\t1\t0\t0\t5.00\t5.00\t2\t2'
[[ "$actual" == "$expected" ]]

unset PGPASSWORD
printf 'CLOUD_GUARD=PASS\n'
