# Sprint 07 — Security cutover

Status: ACTIVE — 07C paused before the live walk; 07D account state in progress (2026-12-03)

## Next action

Implement and independently audit Slice 07D account state, then deploy it as a
no-domain candidate while keeping `www` and the apex unchanged.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, step 18.
- **Depends on:** Sprint 05, Sprint 06, Slice 07A and Slice 07B, all complete and
  accepted.
- **Feeds:** production launch acceptance and the operating handoff.

## Current position

- Slice 07A audit PASS Round 1 (`0f59933`, record `a705c7e`).
- Slice 07B audit PASS Round 2 (`b6cc97b`, record `5e22d6f`); Owner accepted the
  handoff.
- Slice 07C is paused after public cutover, Google sign-in route verification and
  rollback rehearsal; the live purchase walk has not occurred.
- Slice 07D was accepted from `ACCOUNT-UX-REFERENCE.md` commit `efe0585`: signed-in
  header state and reference account-dialog behaviour before the live walk.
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

- **Account state before live walk (2026-12-03):** 07D runs before Slice 07C
  resumes. It uses `accounts.first_name`, then the first token of
  `accounts.full_name`; it never renders the email address as the display name.
- Cosmetic sign-up polish remains post-launch. The live-walk buyer is
  `baddeley0@gmail.com`.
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

- Plan: `PLAN.md` v1.5 — 07D accepted
- Execution: `EXECUTION.md` — 07D run binding
- Evidence: `EVIDENCE.md` — 07A/07B PASS and 07C pre-live evidence
- Review: `REVIEW.md` — Round 1 and Round 2 PASS
- Production candidate: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`

## Blockers

- Slice 07D independent audit and Owner acceptance.
- Then live Stripe key/webhook configuration and the buy-enabled walk for
  `baddeley0@gmail.com`.
