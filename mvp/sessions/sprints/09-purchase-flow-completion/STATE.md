# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: DRAFT — plan revised against baseline; awaiting Owner approval (2026-12-06)

## Next action

Owner approves PLAN.md v2.0, then activate Slice 09A. Do not activate Sprint 09
before approval.

## Position in the build

- **LAUNCH-DOD step:** G. Post-launch hardening — purchase flow alignment.
- **Depends on:** Sprint 08 baseline locked at `3838edf`; no live walk occurred
  inside Sprint 08.
- **Feeds:** Public launch readiness.

## Current position

- PLAN.md v2.0 is revised from `BASELINE.md`; the prior draft is superseded.
- DevViewportToggle added to `PurchaseJourney` for dual-viewport testing.
- Engine proxy routes exist; live behaviour remains unverified.
- Legacy reference: `/home/evo/evolution/engine/website` (beat timing, modal shell, 4 NZTR declarations).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = rail, Steps 1–5 = modal/route).
- Visual polish (Impeccable pass) deferred to post-launch per founder review.
- Desktop: modal over horse page (`z-[10000]`, fixed 512×900, `inert` horse page).
- Mobile: full-screen `/invest` route (same step components).
- No artificial `MIN_BEAT_MS` hold by default; `DESIGN.md` Rule 24 governs.
- Auth inline via `EntryGateModal` / `open-entry-gate` with `next` return path.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md` (to be created per slice)
- Review: `REVIEW.md` (only when independent audit triggered)
- Evidence: `EVIDENCE.md` (accumulates across slices)

## Blockers

- None for approval review. Sprint 09 remains inactive.

