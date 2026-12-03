# Sprint 07 — Security cutover

Status: BLOCKED — 07C public cutover and Google sign-in route PASS; Owner-approved live walk pending (2026-12-03)

## Next action

Confirm the live cutover window and approved buyer for the final purchase walk.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, step 18.
- **Depends on:** Sprint 05, Sprint 06, Slice 07A and Slice 07B, all complete and
  accepted.
- **Feeds:** production launch acceptance and the operating handoff.

## Current position

- Slice 07A audit PASS Round 1 (`0f59933`, record `a705c7e`).
- Slice 07B audit PASS Round 2 (`b6cc97b`, record `5e22d6f`); Owner accepted the
  handoff.
- Launch database `sjzhbssggonojtodcuzb` is at schema `00039`; launch baseline is
  2 synthetic users, 6 horses, 1 DSL, 5.00 inventory, 0 sales and 0 checkouts.
- Fresh pre-cutover backup: 489,492 bytes, mode `0600`, SHA-256
  `98b730135a35b23758b0d1412b61259bd7240f2c97bd7827c95b5a128387a299`.
- Public `www.evolutionstables.nz` now points to candidate
  `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS` at commit `b6cc97b`.
- Public routes return `200`; invest state is disabled; all four purchase proxies
  return `503`; apex redirects `307` to `www`; `cutover` remains on the prior
  deployment for rollback.
- Google sign-in completes through the hosted Supabase callback; PKCE token
  exchange returns `200` and `/mystable` loads. Two Google identities exist with
  distinct emails; no duplicate-email identity. Reopening the raw callback URL
  without fresh state/code correctly falls back to `/login`.
- Public rollback rehearsal passed candidate → prior → candidate.
- Engine uses `sjzhbssggonojtodcuzb` and Stripe `test`; Access boundary probes pass.
- No sale, ledger row, purchase attempt, live payment or Identity walk has occurred
  in this slice.

## Decisions

- **Minimum stake (2026-12-03):** Mulan `min_stake` and `step` set to 0.10% on
  the launch database (`sjzh…`) and locally; listed stake 5.00%, remaining
  5.00% on launch. The step change is required: the engine rejects a stake
  that is not a multiple of the step.
- Public traffic moved with buying disabled; this is intentional pre-live state.
- Live Stripe keys and the buy flip are held until the Owner-approved buyer is
  ready for the walk.
- Keep the two synthetic `example.com` accounts until after the live walk.
- `cutover.evolutionstables.nz` remains available as the rollback alias.

## Artifacts

- Plan: `PLAN.md` v1.4 — approved
- Execution: `EXECUTION.md` — 07C run binding
- Evidence: `EVIDENCE.md` — 07A/07B PASS and 07C pre-live evidence
- Review: `REVIEW.md` — Round 1 and Round 2 PASS
- Production candidate: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`

## Blockers

- Owner-approved live buyer and cutover-window go-ahead.
- Then live Stripe key/webhook configuration and the buy-enabled walk.
