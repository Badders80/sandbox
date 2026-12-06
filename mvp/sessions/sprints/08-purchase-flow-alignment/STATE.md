# Sprint 08 — Purchase flow alignment (Legacy Beats)

Status: COMPLETE — baseline locked; Slice G transferred to Sprint 09 (2026-12-06)

## Next action

Revise Sprint 09 against `BASELINE.md`. Do not activate Sprint 09 yet.

## Baseline lock

- Implementation baseline: `3838edfa9794d727ca6104c7d6fc32fc30dc2460`
  on `purchase-journey-visual`.
- `pnpm verify` FAIL (website typecheck); `just verify-db` PASS.
- No live walk, real payment, KYC submission, rollback, or external transaction
  occurred inside Sprint 08.
- The six-beat matrix, preserved dirty files, defects, and 08G transfer are in
  `BASELINE.md`.
- Historical A–F PASS claims below are retained as history, not current proof.

## Position in the build

- **LAUNCH-DOD step:** G. Post-launch hardening — purchase flow alignment.
- **Depends on:** Sprint 07 (complete — live walk done, sale/ledger/pack/recovery/rollback evidence captured).
- **Feeds:** Public launch readiness.

## Current position

- Sprint 07 closed: 07A–07E all PASS. Live walk sale `72749bcf-8185-49a6-8d37-6c25d4dd3e93`.
- Legacy reference: `/home/evo/evolution/engine/website` (source of truth — beat timing, asset story, 4 NZTR declarations, modal shell, redirect grace).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html` (design tokens, animations).
- V2 gap analysis rewritten: legacy beats now the target (beat timing, asset story, 4 NZTR declarations, modal shell, redirect grace).
- PLAN.md v2.0 complete with 7 slice contracts (A–G) matching legacy beats.
- CAST.md, EXECUTION.md, REVIEW.md, EVIDENCE.md scaffolded.
- Slice A: PASS — Rail updated (price per 1%, AVAILABLE badge, BECOME AN OWNER), modal opens with beat hold (MIN_BEAT_MS=1400), mobile `/invest` route works. pnpm verify PASS, just verify-db PASS.
- Slice B: PASS — "Your Investment Explained" eyebrow + horse name (22px), stake stepper (▲/▼, editable, 0.10% steps, live pricing), 4-row summary (Initial Payment, Monthly thereafter, Lease Term, Distribution GREEN), governance card, CTA "INVESTMENT TERMS & CONDITIONS". Beat hold on entry and CTA click (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS.
- Slice C: PASS — Asset story (Zone 3/4), PDS/SA accordion with scroll-to-end unlock, 4 NZTR declarations with select-all, name-bound signing ("I [FirstName] [LastName]..."), SA locked until PDS done, auto-advance PDS→SA, CTA "Next (KYC)" gated. Beat hold on entry (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS.
- Slice D: PASS — KYC landing gate, QR handoff + return-to-origin, returning investor confirmation, failed state. Beat hold on entry (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS.
- Slice E: PASS — Payment gate with commitment card, Stripe badge, 3 recovery options, REDIRECT_GRACE_MS=8000ms. pnpm verify PASS, just verify-db PASS.
- Slice F: PASS — Celebration, ownership record, 2 exits, pending state. pnpm verify PASS, just verify-db PASS.

## Decisions

- Legacy beats are the target — beat timing (MIN_BEAT_MS=1400, holdBeat), asset story in Step 3, 4 NZTR declarations with select-all, modal over horse page (desktop), full-screen route (mobile), REDIRECT_GRACE_MS=8000ms.
- Desktop: modal over horse page (horse page visible, inert, scroll-locked). Mobile: full-screen `/invest` route.
- Auth inline via AuthCardDialog / EntryGateModal with `next` return path — no side-quest login.
- Sprint covers both UI/UX alignment AND backend function verification per step.
- Beat state 'pending' renamed to 'awaiting' to avoid vocabulary collision.

## Blockers

- None.
