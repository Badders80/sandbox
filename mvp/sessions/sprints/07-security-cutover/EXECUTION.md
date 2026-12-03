# Sprint execution — 07-security-cutover — Slice C

Status: blocked — 07C public cutover PASS; Google OAuth callback and Owner-approved live walk pending

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `b6cc97bc9ff58b118ab253353e786f958f88a036`
- Worktree: preserve unrelated `.gitignore`, `.21st/`, banner PDFs,
  `website/.gitignore` and `website/.impeccable/` files.
- Plan version: `PLAN.md` v1.4, approved 2026-12-03.
- Review verdict: Slice 07A Round 1 PASS (`a705c7e`); Slice 07B Round 2 PASS (`5e22d6f`).
- Cast: executor = Codex current chat; independent audit per executed slice.

## Slice contract

- Slice: `07C` — Public cutover, launch walk and handoff
- Contract: `PLAN.md` § Slice C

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
  during 07B.
- Candidate must be deployed with `vercel deploy --prod --skip-domain`, or a
  dedicated no-alias project only if that flag is unavailable.
- Buying remains disabled throughout 07B.

## Bounds

- Allowed: Vercel Production environment on `evolution-3-0`, candidate deployment,
  staging alias rehearsal and evidence capture.
- Out of bounds: `www`/apex changes, buy enabled, live payment, Identity start,
  database mutation, launch inventory edit and deletion of the prior deployment.

## Gates

- Owner confirms launch database and Stripe mode before the candidate build.
- `pnpm verify` → exit 0.
- `vercel env ls production` on `evolution-3-0` → only the approved v1.4 names,
  all Production-scoped.
- Candidate inspection → READY, Production target and expected commit.
- Public routes → `200`; invest page disabled; all four purchase proxies locked
  `503`.
- Candidate website-to-engine quote probe with both auth layers → application
  validation, not auth failure.
- `www` and apex aliases remain unchanged.
- Staging alias current → candidate → current; final pointer returns to the prior
  deployment.
- Evidence artifacts named in `PLAN.md` § Slice B.

## Audit binding

- Auditor re-runs every Slice B gate and checks the deployment/environment
  boundary. Secret values must never be printed.
- Prior deployment, candidate deployment and final alias pointers must match the
  evidence byte-for-byte.

## Stop conditions

- Launch database or Stripe mode is unconfirmed or contradictory.
- Any `www`/apex alias movement or buy-flag change would occur.
- Candidate needs database mutation or live payment.
- A required fix fails three times.
