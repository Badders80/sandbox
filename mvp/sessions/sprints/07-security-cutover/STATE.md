# Sprint 07 — Security cutover

Status: BLOCKED — 07A PASS Round 1; 07B stopped before candidate for Owner launch database/Stripe confirmation (2026-12-03)

## Next action

Owner confirms the launch database and Stripe mode. The planned launch database is
Supabase `sjzhbssggonojtodcuzb`; the deployed engine currently reads
`bnxytinikttypaxixemw` and uses Stripe test mode. After confirmation, configure the
Production environment on Vercel project `evolution-3-0` and build the 07B
candidate without moving aliases.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, step 18 precondition.
- **Depends on:** Sprint 05, Sprint 06 and Slice 07A, all complete and accepted.
- **Feeds:** Slice 07C, production launch acceptance and the operating handoff.

## Current position

- Slice 07A passed independent audit Round 1 at implementation commit `0f59933`;
  `REVIEW.md` is committed as `a705c7e`. The Owner accepted the PASS handoff,
  including the separate-chat Codex auditor instead of the cast's
  `kimi-k2.7-code` harness.
- The production Vercel project is `evolution-3-0`
  (`prj_xxztNQporsqCJxd35MgrbaN7gqtB`). Its current production deployment is
  `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`, serving both `www.evolutionstables.nz` and
  the apex.
- The checkout is currently linked to `evolution-3-0-money-preview`
  (`prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`). That project must not be used as the 07B
  production target.
- The `evolution-3-0` Production env inventory does not match the v1.4 contract:
  it contains legacy names and lacks `WEBSITE_ENGINE_ACCESS_CLIENT_ID`,
  `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`, `WEBSITE_PURCHASE_ALLOWED_ORIGINS` and
  `WEBSITE_BUY_ENABLED`. No production env value or alias has been changed yet.
- The deployed Fly engine currently reports Supabase project
  `bnxytinikttypaxixemw` and Stripe `test` mode. This conflicts with the planned
  launch database and live launch-walk requirement, so 07B cannot build a valid
  production candidate until the Owner decides.
- No database write, live payment, sale, buy-flag change or public alias move has
  occurred.

## Decisions

- Owner accepted `PLAN.md` v1.4 and authorised one slice at a time.
- Owner accepted the Slice 07A independent audit Round 1 PASS and its
  auditor-harness caveat.
- 07B must target Vercel project `evolution-3-0`; the linked money-preview project
  is not the production candidate project.
- The launch database and Stripe mode are Owner decisions. No environment or
  traffic change will be made from the currently observed `bnxytinikttypaxixemw`
  + Stripe test state without explicit confirmation.
- Public traffic remains on the prior deployment and buying remains disabled.

## Artifacts

- Cast: `CAST.md` — current chat confirmed
- Plan: `PLAN.md` v1.4 — approved
- Execution: `EXECUTION.md` — 07B preflight binding, blocked
- Evidence: `EVIDENCE.md` — 07A PASS evidence retained; 07B preflight recorded
- Review: `REVIEW.md` — Round 1 PASS

## Blockers

- Owner confirmation of the launch database and Stripe mode.
- Production Vercel environment must be configured on `evolution-3-0` after that
  decision; public aliases must remain unchanged.
