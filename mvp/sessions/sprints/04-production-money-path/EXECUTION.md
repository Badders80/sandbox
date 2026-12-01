# Sprint execution — 04-production-money-path — Slice A

Status: EVIDENCE READY — Slice A complete with recorded restore-method deviation; audit pending

## Baseline

- Implementation: `purchase-journey-visual` at `1f620e8`.
- Launch pilot: `sjzhbssggonojtodcuzb`; read-only reference.
- Test target: `bnxytinikttypaxixemw`; currently inactive and not linked.
- Fly: `engine-curious-dew-5954`, Sydney, one 1 GB Machine, autostop.
- Accepted Sprint 03 preview: `evolution-3-0-preview`; do not modify.
- Plan: `PLAN.md` v1.2, Owner-accepted 2026-12-01.

## Slice contract

- **Slice:** A — Isolated hosted stack and service boundary.
- **Serves:** LAUNCH-DOD D environment groundwork.
- **Entry state:** Fly health route works; operator console is Basic-auth protected;
  pilot remains at 0 sales/full 5.00; test project is inactive; no Sprint 04 preview exists.
- **Build:** relink and guard the test project; verify and restore the accepted backup;
  add `ENGINE_INTERNAL_TOKEN` with server-only website forwarding; deploy tested Fly
  image against the test database; create a dedicated Preview-only Vercel project at
  `website` root with buy disabled.
- **Pass condition:** test stack and dedicated preview are healthy; operator/private
  APIs fail closed without the correct auth; internal-token purchase probe succeeds;
  pilot and Sprint 03 preview are unchanged.

## Guarded database sequence

1. Record `supabase projects list` before any change.
2. Resume/activate `bnxytinikttypaxixemw` only after exact-ref recording.
3. Link with `--project-ref bnxytinikttypaxixemw` and protected password; do not use
   a password in argv or output.
4. Re-run `supabase projects list`; test project must be linked, pilot must not.
5. Verify backup mode 0600, 424,577 bytes and SHA-256
   `c6581c2735233fe71983bfda73e8fffe9bde5a9e2290a40fdd57e8158764c66e`.
6. Verify `pg_restore --list` contains table data for horses, parties, party roles,
   DSLs, sales, checkout sessions and Auth users.
7. Restore only against the direct test host with protected test credentials.
8. Assert schema `00035`, 6 horses, 4 parties, 5 party roles, 1 DSL, 1 published DSL,
   0 sales, 0 checkouts, Mulan 5.00 / 5.00, 2 Auth users and 2 account rows.

## Auth contract

- `/api/health` — public.
- `/api/stripe/webhook` — middleware bypass; route must verify Stripe signature.
- Operator pages and private operator APIs — HTTP Basic Auth.
- `/api/purchase/quote|documents|identity|checkout` — bearer
  `ENGINE_INTERNAL_TOKEN` required.
- `/api/purchase/expire` — middleware must not consume the request; existing
  `ENGINE_EXPIRE_SECRET` guard remains authoritative.
- Website sends `WEBSITE_ENGINE_INTERNAL_TOKEN` only through server-side
  `engineClient.ts`.

## Gates

- `pnpm verify` from `/home/evo/evolution/engine_v2/website` → exit 0.
- Targeted engine/website auth tests → exit 0 and prove the route matrix above.
- `curl /api/health` → 200 unauthenticated.
- `curl /` → 401 unauthenticated and 200 with operator Basic Auth.
- Engine purchase probe → 401 without internal bearer, authorized request with it.
- Supabase project link gate and backup preflight → exact expected values.
- Test and pilot SQL guards → expected counts; pilot unchanged.
- Fly status → one Machine, 1/1 check.
- Vercel project inspection → root `website`, Node 22, Preview-only env, target preview.
- Dedicated preview `/`, `/marketplace`, Mulan and direct invest → expected HTTP;
  purchase remains disabled in Slice A.

## Evidence

Write `EVIDENCE.md` Slice A section with:

- `slice-a-env.log`
- `slice-a-auth.log`
- `slice-a-test-guard.tsv`
- `slice-a-pilot-guard.tsv`
- `slice-a-backup-preflight.txt`
- Fly deployment JSON
- Vercel project/deployment JSON
- authenticated operator screenshot

No secret, JWT, cookie, API key or password value may enter evidence.

## Out of bounds

- Stripe Identity or Checkout sessions; payments; sales.
- Any pilot write/reset/migration.
- Production project/aliases/DNS.
- Sprint 03 preview repoint or environment change.
- Credential rotation.
- Enabling website buying before Slice B.

## Stop conditions

- Test project cannot be activated or linked to the exact ref.
- Test and pilot link states cannot be proven before a linked command.
- Backup hash/list/content preflight differs.
- Restore/parity fails or the pilot changes.
- Internal-token route matrix cannot fail closed.
- Dedicated Vercel project cannot remain Preview-only with expected settings.
- Any operation would touch production, pilot or Sprint 03 preview.

## Completion state

The Owner approved pausing retired `evo-02-prod`. The test project is active, linked,
at schema `00035`, at exact app-data parity, and has two test Auth/account rows. Fly
release v6 points at the test target. Dedicated Preview deployment
`dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` is ready with buying disabled. All Slice A gates
passed, but the literal full-backup restore was blocked by managed event-trigger
ownership and rolled back. The target's existing accepted `00033` baseline was advanced
to `00035`, identities were recreated, and exact parity was proven. This method
deviation is for Auditor disposition.

## Standard handoff line

```text
Next: run the audit on Slice A from /home/evo/sandbox/mvp/sessions/sprints/04-production-money-path against the implementation commit and Fly/Vercel deployment IDs recorded in EVIDENCE.md.
```
