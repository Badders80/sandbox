# Sprint 04 — Production money path

Status: COMPLETE — Final Slice E audit PASS; Owner accepted 2026-12-02 (see CONTINUE.md)

## Goal

Prove payment, identity and inventory under a production-equivalent hosted
configuration, including one complete test-mode purchase and all four
commercial refusals, without mutating the accepted launch pilot.

## Next action

Slice C Step 1 is complete: hosted test webhook
`we_1UhxLEJ2fl0Q0SxY7Ayt3114` is registered and Fly release v8 deploys
`STRIPE_SECRET_KEY` plus its signing secret. Next, add the exact website-origin
allowlist and refusal tests before any real Identity or Checkout walk.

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
- The Owner approved pausing retired `evo-02-prod`. Test project
  `bnxytinikttypaxixemw` is active and linked; the launch pilot is active and no longer
  linked. Migrations `00034`/`00035` are applied and the test guard is `00035` with
  exact app-data parity and two test Auth users/accounts.
- **Recorded deviation for audit:** the literal full custom-backup restore could not
  drop the managed `pgrst_drop_watch` event trigger as the non-owner restore role and
  rolled back transactionally. The test project already held the accepted `00033`
  baseline, so execution applied only `00034`/`00035`, recreated the two protected test
  identities, and proved exact selected-column parity against the pilot. The auditor
  must decide whether this satisfies PLAN v1.2's restore intent.
- Dedicated Vercel project `evolution-3-0-money-preview` now runs Preview
  `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib`; its six runtime variables remain Preview-only.
  The prior disabled deployment `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` is the rollback
  pointer.
- The independent Slice A audit returned PASS and the Owner accepted it by directing
  Slice B. The audit's low process notes and accepted restore-method deviation are
  recorded in `REVIEW.md`.
- The independent Slice B audit returned PASS at `daa6a40`; the Owner accepted it on
  2026-12-02 and authorized Slice C.
- Implementation is `purchase-journey-visual` at `3a47db6`; it includes the Fly
  container, public health route, protected operator console and server-only internal
  bearer between the website and engine.
- Fly app `engine-curious-dew-5954` is deployed in Sydney on one shared-cpu-1x
  Machine with 1 GB RAM and autostop/autostart enabled.
- Fly account `baddeley0@gmail.com` is on the Free plan and in good standing. The
  Machine is listed as deployed and `/api/health` returns 200.
- The operator console is protected by HTTP Basic Auth. `/api/health` is public;
  the Stripe webhook remains public only with signature verification.
- Fly points at the isolated test target. Its health, operator, internal-token, expiry
  and webhook boundaries passed the Slice B warm-up matrix.
- Cloud pilot `sjzhbssggonojtodcuzb` remains at schema `00035`, 6 horses, 4
  parties, 5 roles, 1 published DSL, 0 sales, 0 checkouts and full 5.00 stake.
- The accepted Sprint 03 Vercel preview remains untouched and fail-closed.
- Slice B ran against the isolated test target: real quote and compiled legal pack,
  all nine acceptance controls checked, and the flow correctly blocked at
  Identity-required. No Identity, checkout or sale request was made. Test guard remains
  `00035`, 0 checkouts, 0 sales, 5.00 remaining.
- Browser network diagnostics exposed the protected test login password in raw
  `postData`. The raw HAR was deleted and retained evidence was sanitized. Mandatory
  end-of-stream credential rotation remains recorded in `EVIDENCE.md`.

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

- No Sprint 04 blocker remains for Slice C. Hosted Stripe setup is Slice C Step 1.
