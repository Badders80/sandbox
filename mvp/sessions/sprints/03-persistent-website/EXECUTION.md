# Sprint execution — 03-persistent-website — Slice B

Status: EVIDENCE READY — Slice B complete; independent audit pending

## Baseline

- Implementation branch: `purchase-journey-visual`
- Slice A implementation commit: `1b48d35`
- Slice B starting commit: `1b48d35`
- Plan: `PLAN.md` version 5
- Plan approval state: approved for Slice B; credential rotation deferred by Owner
- Review: Slice A Round 3 PASS accepted on 2026-12-01
- Cast: Planner/Executor = Codex in this chat; Slice B Auditor = separate chat required
- Cloud result: schema `00035`; 6 horses, 4 parties, 5 party roles, 1 DSL,
  1 published DSL, 0 sales, 0 checkouts, Mulan 5.00 listed / 5.00 remaining

## Read first

- `/home/evo/sandbox/mvp/LAUNCH-DOD.md`
- `/home/evo/sandbox/mvp/DOD.md`
- `/home/evo/sandbox/mvp/CONTINUE.md`
- `/home/evo/sandbox/mvp/sessions/sprints/README.md`
- This sprint's `CAST.md`, `STATE.md`, `PLAN.md`, `REVIEW.md` and `EVIDENCE.md`
- `supabase/migrations/00034_legal_name_confirmation.sql` in full
- `supabase/migrations/00035_executed_pack.sql` in full

## Slice contract

- Slice name: B — Cloud schema and inventory baseline
- Serves: LAUNCH-DOD B steps 4–5
- Entry state: Slice A PASS; cloud linked at `00033`; `00034`/`00035` local-only;
  no preview deployment
- Build: verify protected credential; take a custom logical backup; verify backup hash
  and readability; run exact preflight; migrate; prove `00035`; rerun exact postflight;
  run code gates and record evidence
- Pass condition: remote schema `00035`; horses 6, parties 4, party roles 5, DSLs 1,
  published DSLs 1, sales 0, checkouts 0; Mulan listed/remaining stake both 5.00
- Evidence artifact: `evidence/slice-b-cloud-schema.log`
- Hands to next slice: cloud pilot at `00035` with a verified full-stake, zero-sale baseline

## Bounds

- Source files allowed: no source changes expected; a minimal read-only verifier may be
  added only if the exact commands below cannot be recorded reliably
- Tests allowed: targeted test for any new verifier only
- Files explicitly out of bounds: app code, website runtime, seeds, content, auth users,
  local Supabase, preview deployment, purchase/payment paths and `.env.local`
- Cloud writes allowed: only migrations `00034` and `00035`, performed by the Supabase
  migration runner

## Credential handling

Use only the mode-0600 file
`/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass`. Never print the password or
the constructed URL. Do not run `supabase db dump --linked --dry-run`; it prints the
password. This Slice B is proceeding before rotation only because the Owner accepted
that risk and requires a final all-password rotation.

## Exact backup and preflight

From `/home/evo/evolution/engine_v2/website`, do not enable shell tracing:

```bash
DB_PASS_FILE=/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass
DB_PASS="$(tr -d '\r\n' < "$DB_PASS_FILE")"
DB_PASS_ENC="$(printf '%s' "$DB_PASS" | jq -sRr @uri)"
CLOUD_DB_URL="postgresql://postgres:${DB_PASS_ENC}@db.sjzhbssggonojtodcuzb.supabase.co:5432/postgres"
export PGPASSWORD="$DB_PASS"
export PGCONNECT_TIMEOUT=10 PGSSLMODE=require
unset DB_PASS DB_PASS_ENC
```

Capture the exact preflight using the SQL in `PLAN.md` § Slice B. Record the output,
but no credential. Back up with custom format:

```bash
BACKUP_FILE="/home/evo/.supabase/pilots/backups/sjzhbssggonojtodcuzb-$(date -u +%Y%m%dT%H%M%SZ).dump"
pg_dump "$CLOUD_DB_URL" --format=custom --no-owner --no-privileges --file "$BACKUP_FILE"
chmod 600 "$BACKUP_FILE"
sha256sum "$BACKUP_FILE"
pg_restore --list "$BACKUP_FILE" | rg 'TABLE DATA public (dsls|horses|sales|checkout_sessions)'
```

The backup must be non-empty, mode 0600, hash-recorded and readable by `pg_restore`.
Stop if any condition fails.

## Migration and postflight

Only after the backup and preflight pass:

```bash
supabase db push --db-url "$CLOUD_DB_URL" --dry-run
supabase db push --db-url "$CLOUD_DB_URL" --yes
supabase migration list --db-url "$CLOUD_DB_URL"
```

The dry-run must show only `00034` and `00035`; the final migration list must show both
as remote. Re-run the exact preflight and require schema `00035` with every other value
unchanged.

## Code gates

From `/home/evo/evolution/engine_v2/website`:

- `pnpm -C website test` → exit 0
- `pnpm -C website build` → exit 0
- `pnpm verify` → exit 0
- `git diff --check` → exit 0

From `/home/evo/sandbox/mvp`:

- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` → exit 0

## Evidence and stop conditions

`EVIDENCE.md` must add Slice B with the backup path, size and hash; migration dry-run;
pre/post schema/count/inventory output; code gate results; and the unchanged-data
assertions. Redact all credentials and connection strings.

Stop on any unexpected preflight value, backup failure, migration list difference,
postflight count change, or data write outside the two migrations. Do not attempt a
cloud reset or seed.

## Standard handoff line

```text
Next: run the audit on Slice B from /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website against cloud schema 00035 and evidence/slice-b-cloud-schema.log (see AUDITOR-PROMPT.md).
```
