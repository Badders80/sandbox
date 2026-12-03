# Sprint execution — 07-security-cutover — Slice D

Status: active — 07C paused before the live walk; 07D account state in progress

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `b6cc97bc9ff58b118ab253353e786f958f88a036` (07B baseline)
- 07D implementation: `d0046acec81f87d1d1cad6e475d772032aefab5c` (engine_v2/website)
- Worktree: preserve unrelated `.gitignore`, `.21st/`, banner PDFs,
  `website/.gitignore` and `website/.impeccable/` files.
- Plan version: `PLAN.md` v1.5, approved 2026-12-03.
- Review verdict: Slice 07A Round 1 PASS (`a705c7e`); Slice 07B Round 2 PASS (`5e22d6f`).
- Cast: executor = Codex current chat; independent audit per executed slice.

## Slice contract

- Slice: `07D` — Account state before the live walk
- Contract: `PLAN.md` § Slice D
- Reference: `ACCOUNT-UX-REFERENCE.md` at commit `efe0585`.

## Run binding

- Implementation root: `/home/evo/evolution/engine_v2/website`.
- Production project: `evolution-3-0`, `prj_xxztNQporsqCJxd35MgrbaN7gqtB`.
- Current checkout link: `evolution-3-0-money-preview`, which is out of bounds for
  the production candidate.
- Current production deployment before 07B:
  `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`.
- Candidate/live pre-purchase deployment: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS` (READY).
- `www` now points to the candidate; apex redirects to `www`; `cutover` remains rollbackable.
- Candidate/live pre-purchase deployment: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS` (READY).
- `www` now points to the candidate; apex redirects to `www`; `cutover` remains rollbackable.
- Current `www` and apex aliases point to that deployment and must not move
  during 07D.
- Candidate must be deployed with `vercel deploy --prod --skip-domain`, or a
  dedicated no-alias project only if that flag is unavailable.
- Buying remains disabled throughout 07D.

## Bounds

- Allowed: account-state source, focused tests, no-domain Vercel candidate, staging
  alias rehearsal, browser evidence and governance records.
- Out of bounds: `www`/apex changes, buy enabled, live payment, Identity start,
  database migration or mutation, account deletion, auth-provider configuration,
  launch inventory edit and deletion of the prior deployment.

## Gates

- `pnpm verify` → exit 0.
- `bash scripts/assert-design-tokens.sh` → exit 0.
- Focused Vitest coverage for header state, dialog close/focus and auth errors →
  pass.
- Browser desktop/mobile walk for anonymous, signed-in, close paths, focus return
  and originating `next` path → pass with screenshots.
- New candidate inspection → READY, Production target and expected commit.
- `cutover` alias current → candidate → current rehearsal → pass; final pointer
  returns to the prior deployment.
- `www` and apex pointers remain unchanged.
- Evidence artifacts named in `PLAN.md` § Slice D.

## Audit binding

- Auditor re-runs every Slice D gate and checks the mergeable diff, browser states,
  account-name projection, auth error mapping and deployment boundary.
- Secret values must never be printed.
- Prior deployment, candidate deployment and final alias pointers must match the
  evidence byte-for-byte.

## Stop conditions

- Any `www`/apex alias movement or buy-flag change would occur.
- Candidate needs database mutation, auth-provider configuration or live payment.
- A required fix fails three times.
