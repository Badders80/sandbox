# Sprint 04 — Production money path

Status: BLOCKED — Slice A service boundary deployed; Supabase test project cannot activate

## Goal

Prove payment, identity and inventory under a production-equivalent hosted
configuration, including one complete test-mode purchase and all four
commercial refusals, without mutating the accepted launch pilot.

## Next action

Owner decision required: either upgrade the Supabase organization or pause/delete an
active non-launch project to free one of the two Free-plan active-project slots. Then
resume Slice A at the guarded test-project restore; do not substitute the launch pilot.

## Position in the build

- **LAUNCH-DOD step:** D. Production money path, steps 10–12.
- **Depends on:** Sprint 01 purchase journey; Sprint 02 sale/MyStable; Sprint 03
  persistent website, Auth, RLS and rollback.
- **Feeds:** Sprint 05 recovery and launch assurance.

## Current position

- Sprint 03 is COMPLETE after Round 7 audit PASS and Owner acceptance.
- Round 1 plan review audited PLAN v1 at commit `ecf8900` and returned WARN for a
  missing hosted PaymentIntent-failure proof, with two low handoff/preview-timing
  findings. PLAN v1.1 resolves all three findings.
- The Owner accepted PLAN v1.2 on 2026-12-01 and directed Slice A execution. The
  Slice A review corrections are incorporated: Supabase relink/ref gate, backup
  integrity preflight, internal-token env/tests, and exact Vercel monorepo settings.
- Slice A service authentication is implemented and deployed at implementation
  commit `3a47db6`, Fly release v6. Health, operator Basic Auth, internal bearer,
  route-guarded expiry and unsigned-webhook behavior pass hosted probes.
- Slice A database/Vercel preparation is blocked: Supabase Management API returned
  `entitlement_required/free_project_limit` HTTP 403. Free permits two active
  projects; launch pilot `sjzhbssggonojtodcuzb` and `evo-02-prod` currently occupy
  both slots. Test project `bnxytinikttypaxixemw` remains inactive and unlinked.
- Implementation is `purchase-journey-visual` at `1f620e8`; it includes the
  Fly container, public health route and protected operator console.
- Fly app `engine-curious-dew-5954` is deployed in Sydney on one shared-cpu-1x
  Machine with 1 GB RAM and autostop/autostart enabled.
- Fly account `baddeley0@gmail.com` is on the Free plan and in good standing. The
  Machine is listed as deployed and `/api/health` returns 200.
- The operator console is protected by HTTP Basic Auth. `/api/health` is public;
  the Stripe webhook remains public only with signature verification.
- Fly currently holds the accepted cloud pilot URL and service-role secret for
  read-only operator access. Slice A must repoint it to the isolated test target
  before any purchase test.
- Cloud pilot `sjzhbssggonojtodcuzb` remains at schema `00035`, 6 horses, 4
  parties, 5 roles, 1 published DSL, 0 sales, 0 checkouts and full 5.00 stake.
- The accepted Sprint 03 Vercel preview remains untouched and fail-closed.
- No Sprint 04 slice has started; the Sprint 04 test database has not been resumed
  or restored and no purchase/provider walk has run.

## Decisions

- All exposed and test credentials are rotated at the end of the work stream,
  before the Sprint 06 cutover. Rotation is mandatory but not a Sprint 04 entry
  blocker.
- Sprint 04 runs Stripe in test mode only. It never uses live keys or takes a
  real payment.
- The disposable Supabase project `bnxytinikttypaxixemw`, after an exact project
  ref guard, is the only permitted purchase-test database reset/restore target.
- The Sprint 04 website uses a separate Vercel preview project/environment. The
  Sprint 03 preview is not repointed.
- The launch pilot and production aliases are read-only reference data during
  Sprint 04. They are never the purchase-test target.
- Waitlist intent is non-binding interest only: no priority, queue position,
  inventory hold or ownership claim.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Review: `REVIEW.md` (Auditor creates)
- Execution: `EXECUTION.md` (created only for an approved slice)
- Evidence: `EVIDENCE.md` (created by the Executor after plan approval)
- External operator credentials:
  `/home/evo/.config/fly/engine-curious-dew-5954/operator.env` (mode 0600)

## Blockers

- Slice A execution is authorized. A Slice A audit PASS and Owner acceptance are
  required before Slice B.
- Supabase organization upgrade or an Owner-approved pause of another active project
  is required before the test target can be activated. The launch pilot and
  `evo-02-prod` are not authorized for mutation by this chat.
