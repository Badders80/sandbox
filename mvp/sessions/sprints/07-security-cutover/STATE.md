# Sprint 07 — Security cutover

Status: COMPLETE — Launch Phase F live cutover & Owner purchase walk (`ES-DSL-2026-900020`, `$33`) PASSED 2026-12-07; R2 archive + Resend pack delivery recorded 2026-12-08 (see CONTINUE.md)

## Next action

None — Sprint 07 / Phase F cutover is complete on `https://www.evolutionstables.nz` (sections below preserve the 2026-12-03 pre-Sprint-09 historical record).

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, step 18.
- **Depends on:** Sprint 05, Sprint 06, Slice 07A and Slice 07B, all complete and
  accepted.
- **Feeds:** production launch acceptance and the operating handoff.

## Current position

- Slice 07A audit PASS Round 1 (`0f59933`, record `a705c7e`).
- Slice 07B audit PASS Round 2 (`b6cc97b`, record `5e22d6f`); Owner accepted the
  handoff.
- Slice 07C resumed after public cutover, Google sign-in route verification and
  rollback rehearsal; the live purchase walk has not occurred.
- Slice 07D was accepted from `ACCOUNT-UX-REFERENCE.md` commit `efe0585`: signed-in
  header state and reference account-dialog behaviour before the live walk.
- 07D implementation: `e363b59` (engine_v2/website branch `purchase-journey-visual`).
- 07D implementation SHA: `e363b593fbbbc87297f344b7af5f34167353adb2`.
- 07D record SHA: `bd8e0d6`.
- 07D final candidate: `dpl_8sStaf9xSzijajzP2cbDp7AxVejz` (READY, production target).
- 07D independent audit: PASS Round 3; Owner resumed Slice C on 2026-12-03.
- Slice 07E added by the Owner on 2026-12-03 and placed before the 07C resume:
  Google sign-in moves to the website origin so the consent screen names
  `evolutionstables.nz`. Plan v1.6.
- 07E implementation: `35e1f98dab6f449ccc2d48205c6d8da2391c6c32`.
- 07E candidate: `dpl_4ad1GeAMBVQ4gbgE4kQZk3o9cwyT`.
- 07E record SHA: `feb2a28`.
- 07E pre-walk capture: `9ce9639`.
- Launch database `sjzhbssggonojtodcuzb` is at schema `00039`; launch baseline is
  4 accounts (2 synthetic + 2 approved Google), 6 horses, 1 DSL, 5.00 inventory,
  0 sales and 0 checkouts.
- Fresh pre-cutover backup: 489,492 bytes, mode `0600`, SHA-256
  `98b730135a35b23758b0d1412b61259bd7240f2c97bd7827c95b5a128387a299`.
- Public `www.evolutionstables.nz` now points to the audited 07D candidate
  `dpl_4LgM414gYupLnTe65xNmUMQrXjw9` at commit `d0046ac`; the `e363b59`
  candidate is `dpl_8sStaf9xSzijajzP2cbDp7AxVejz`.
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
- **Branded Google sign-in (2026-12-03):** 07E runs before 07C resumes. Port the
  legacy app-mediated route rather than rewriting it in the browser, and do not
  adopt a Supabase custom domain. The live walk must cross the branded consent
  screen.
- **Minimum stake (2026-12-03):** Mulan `min_stake` and `step` set to 0.10% on
  the launch database (`sjzh…`) and locally; listed stake 5.00%, remaining
  5.00% on launch. The step change is required: the engine rejects a stake
  that is not a multiple of the step.
- Public traffic moved with buying disabled; this is intentional pre-live state.
- Live Stripe keys and the buy flip are held until the Owner-approved buyer is
  ready for the walk.
- Keep the two synthetic `example.com` accounts until after the live walk.
- Launch baseline reconciled to four accounts: the two synthetic accounts plus the
  two approved Google identities created during the 07C sign-in check.
- `cutover.evolutionstables.nz` remains available as the rollback alias.

## Artifacts

- Plan: `PLAN.md` v1.6 — 07E branded Google sign-in added
- Execution: `EXECUTION.md` — 07D run binding
- Evidence: `EVIDENCE.md` — 07D account state artifacts (local)
- Evidence: `EVIDENCE.md` — 07A/07B PASS and 07C pre-live evidence
- Review: `REVIEW.md` — Rounds 1–3 PASS
- Production candidate: `dpl_8sStaf9xSzijajzP2cbDp7AxVejz`

## Blockers

- Live Stripe key/webhook configuration and the buy-enabled walk for
  `baddeley0@gmail.com`.
- The local Stripe CLI has no usable live profile; Fly still holds test-mode
  Stripe secrets.
- No live Stripe secret key exists in any repository env file. The only live key
  on disk is a restricted key ending `wNku` with unverified permissions; the Owner
  deferred its rotation until the launch work is complete.
- The launch browser has no authenticated Google session; the synthetic email
  account is not present in the launch database and user creation is out of bounds.
- Google rejects `https://cutover.evolutionstables.nz/api/auth/google/callback`
  with `redirect_uri_mismatch`; the redirect URIs are not registered.
