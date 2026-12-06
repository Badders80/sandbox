# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: DRAFT — starting point locked; plan requires revision (2026-12-06)

## Next action

Revise the Sprint 09 slices from `BASELINE.md` and the existing DoDs. Do not
activate Sprint 09 until the revised plan is approved.

## Position in the build

- **LAUNCH-DOD step:** G. Post-launch hardening — purchase flow alignment.
- **Depends on:** Sprint 08 baseline locked at `3838edf`; no live walk occurred
  inside Sprint 08.
- **Feeds:** Public launch readiness.

## Current position

- PLAN.md v1.0 is preserved as a draft but is superseded and requires revision.
- DevViewportToggle added to `PurchaseJourney` for dual-viewport testing.
- Engine APIs complete: `/api/purchase/quote`, `/api/purchase/documents`, `/api/purchase/identity`, `/api/purchase/checkout`.
- Legacy reference: `/home/evo/evolution/engine/website` (beat timing, modal shell, 4 NZTR declarations).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = rail, Steps 1–5 = modal/route).
- Visual polish (Impeccable pass) deferred to post-launch per founder review.
- Desktop: modal over horse page (`z-[10000]`, fixed 512×900, `inert` horse page).
- Mobile: full-screen `/invest` route (same step components).
- Beat machine: `MIN_BEAT_MS=1400`, `REDIRECT_GRACE_MS=8000ms` on every transition.
- Auth inline via `AuthCardDialog` with `next` return path.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md` (to be created per slice)
- Review: `REVIEW.md` (only when independent audit triggered)
- Evidence: `EVIDENCE.md` (accumulates across slices)

## Blockers

- None for plan revision. Sprint 09 remains inactive.

