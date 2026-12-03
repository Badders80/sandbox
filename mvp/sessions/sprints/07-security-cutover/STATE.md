# Sprint 07 — Security cutover

Status: EVIDENCE READY — 07B all gates PASS at implementation commit b6cc97b; independent audit pending (2026-12-03)

## Next action

Run the independent Slice 07B audit against implementation commit `b6cc97b`.
The candidate is `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`; the cutover alias was
rehearsed prior → candidate → prior and now points back to the prior deployment.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, step 18 precondition.
- **Depends on:** Sprint 05, Sprint 06 and Slice 07A, all complete and accepted.
- **Feeds:** Slice 07C, production launch acceptance and the operating handoff.

## Current position

- Slice 07A passed audit Round 1 at `0f59933`; audit record `a705c7e`.
- The launch database `sjzhbssggonojtodcuzb` was backed up before migration:
  `ccdd63ad76d0c713b64dd4b4738506bf1191f243ad54ac579908f5e2a04c2cfe`.
- Migrations `00036–00038` were applied, then source migration `00039` hardened
  inherited broad grants. Schema is `00039`; both `probe-00038` and `probe-00039`
  pass remotely. Sales/checkouts remain `0/0`, inventory remains `5.00`, and the
  two synthetic `example.com` users remain as directed.
- Fly now points to `sjzhbssggonojtodcuzb`; Stripe remains in `test` mode. Direct
  health is `200`, anonymous Access probes redirect, Access-only returns `401`,
  and both auth layers reach application validation `400`.
- Production Vercel project `evolution-3-0` now has exactly the nine approved
  Production env names. Its root/build settings match the working preview.
- Candidate `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS` is READY at implementation commit
  `b6cc97b`. Candidate routes return `200` through Vercel protection; the invest
  page is `data-purchase-state="disabled"` and all four purchase proxies return
  `503`.
- HAR capture covers 88 requests. Service-role, Stripe secret, engine bearer and
  Access client secret values are absent.
- `www` and apex still point to prior deployment
  `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`.
- `cutover.evolutionstables.nz` resolves to Vercel; the alias rehearsal passed
  prior → candidate → prior and final pointer is back on the prior deployment.

## Decisions

- Use `sjzhbssggonojtodcuzb` as launch; keep `bnx…` as test.
- 07B remains Stripe test mode and buying disabled; live Stripe is 07C only.
- Keep the two synthetic `example.com` accounts until after the 07C launch walk.
- Add `00039` because `sjzh` inherited legacy broad grants that exposed private
  party columns despite RLS.
- Public cutover has not occurred; `www`/apex remain on the prior deployment.

## Artifacts

- Plan: `PLAN.md` v1.4 — approved
- Execution: `EXECUTION.md` — 07B run binding
- Evidence: `EVIDENCE.md` — 07A PASS and 07B candidate evidence
- Review: `REVIEW.md` — Round 1 PASS
- Candidate: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`

## Blockers

- Independent Slice 07B audit.
