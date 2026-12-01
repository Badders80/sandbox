# Sprint execution — 03-persistent-website — Slice E

Status: EVIDENCE READY — Slice E complete; Sprint closure audit pending

## Baseline

- Implementation branch: `purchase-journey-visual`
- Implementation commit: `1a34b78`
- Cloud schema: `00035`
- Current audited preview: `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`
- Previous known-good preview: `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq`
- Vercel project: `evolution-3-0-preview`
- Plan: `PLAN.md` version 8
- Review: Slice D Round 6 PASS accepted by Owner Evo on 2026-12-01
- Rollback result: current → previous → current completed on the dedicated preview alias
- Local result: Mulan served locally; `.env.local` unchanged; `just verify-db` PASS
- Cloud result: schema/count/inventory/Auth/account guard unchanged

## Slice contract

- Slice name: E — Rollback exercise and Sprint closure
- Serves: LAUNCH-DOD B step 6
- Entry state: Slices A–D PASS; no stable preview alias exists; local env unchanged
- Build: use a dedicated Sprint 03 preview alias as the rollback pointer; assign it
  to current, previous and current again; exercise local website against local
  Supabase; recheck cloud data; update closure records
- Pass condition: previous preview and current preview both render expected content;
  current preview is restored; local Mulan renders; cloud counts remain unchanged;
  production aliases/project are untouched
- Evidence: `evidence/slice-e-rollback.log`, alias/deployment JSON, preview HTML/logs,
  local browser evidence and cloud guard output

## Preview alias rollback

Use only this dedicated preview alias:

```text
evolution-3-0-preview-rollback.vercel.app
```

1. Assign the alias to current deployment
   `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj` and verify `/`, `/marketplace` and Mulan 200.
2. Re-point the alias to previous known-good
   `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq` and verify the same pages.
3. Re-point the alias back to current and verify all pages plus the authenticated
   preview cookie still uses the current deployment URL.
4. Record assignment timestamps and `vercel alias list` results.

Do not call `vercel rollback`, `vercel promote`, or `vercel alias set` against any
production project or production alias.

## Local-development guard

Before starting processes, record the SHA-256 and mtime of `website/.env.local`; after
the walk prove they are unchanged. Confirm local Supabase is healthy, start the built
website locally if port 3000 is free, and verify:

- `http://127.0.0.1:3000/marketplace/mulan-the-brave` → 200 and Mulan content.
- `just verify-db` from the implementation root → PASS.

Do not edit `.env.local`, reset local Supabase or invoke the purchase flow.

## Cloud data guard

Use the protected project password file and the PostgreSQL 17 container to run the same
read-only guard as Slice B. Expected:

```text
00035 6 4 5 1 1 0 0 5.00 5.00
```

Save before/after rollback results. No Auth user, account, sale or checkout may change.

## Code and governance gates

From `/home/evo/evolution/engine_v2/website`:

- `pnpm -C website test` → exit 0
- `pnpm -C website build` → exit 0
- `pnpm verify` → exit 0
- `git diff --check` → exit 0

From `/home/evo/sandbox/mvp`:

- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` → exit 0

## Evidence

Append Slice E to `EVIDENCE.md` with alias assignments, deployment IDs, public HTTP
results, local env hash/mtime, local page result, `verify-db`, cloud guard and code
gates. No credentials, cookie values or production alias changes.

## Stop conditions

- Alias assignment would affect the production project or production aliases.
- Previous or current preview fails public checks.
- Local `.env.local` changes.
- Cloud counts or inventory change unexpectedly.
- Any purchase, payment or Auth-user mutation is required.

## Standard handoff line

```text
Next: run Sprint 03 closure audit on Slice E from /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website against the restored current preview and evidence/slice-e-rollback.log (see AUDITOR-PROMPT.md).
```
