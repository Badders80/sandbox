# Sprint 07 — Security cutover

Status: BLOCKED — 07B migration, engine repoint and candidate PASS; cutover DNS and rollback rehearsal pending (2026-12-03)

## Next action

Owner adds the staging DNS record:

```text
Type: A
Name: cutover
Target: 76.76.21.21
Proxy: DNS only
```

Then run the `cutover.evolutionstables.nz` alias rehearsal:
prior production → candidate `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS` → prior
production, and verify `www` and apex never move.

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
- `cutover.evolutionstables.nz` is NXDOMAIN, so the staging alias and rollback
  rehearsal cannot run yet.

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

- Owner adds `cutover` A record `76.76.21.21`, DNS only.
- Alias current → candidate → current rehearsal remains.
