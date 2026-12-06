# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: EXECUTING — Slice 09A (Executor: Codex / DeepSeek V4.1 Flash)

## Next action

Confirm `CAST.md` seats (`Owner / Planner`, `Executor`, `Auditor`) when the
execution chat begins, set `Status:` to `EXECUTING`, run
`just -f sessions/sprints/justfile check-sprint 09-purchase-flow-completion`, and
execute Slice 09A.

## Position in the build

- **LAUNCH-DOD step:** C/D/E/F purchase-flow completion (Sprint 08 Slice G transfer).
- **Depends on:** Sprint 08 baseline locked at `3838edfa9794d727ca6104c7d6fc32fc30dc2460`;
  no live walk occurred inside Sprint 08.
- **Feeds:** Public launch readiness.

## Current position

- `PLAN.md` v2.2 is approved and armed for Slice 09A (`a1c73aa` pre-09A legal/4-declaration lockstep commit landed on `sprint-09-purchase-flow`; Neon audit fixes folded into `09A`, `09B`, `09D`, `09F`, `09G`).
- Code branch `sprint-09-purchase-flow` sits clean at `a1c73aa` (built on `3838edf`); remaining baseline failures (`pnpm --filter website typecheck` 7 errors, `assert-design-tokens.sh` 2 errors, `pnpm --filter website test` 11 fails) are all scoped to Slice 09A.
- `EXECUTION.md` is staged for Slice 09A; `EVIDENCE.md` is reset clean for `09A`–`09H`.
- Legacy reference: `/home/evo/evolution/engine/website` (4 NZTR declarations, sequential PDS→SA, asset story).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = offer rail, Steps 1–5 = single mobile-first `512px` column).
- Desktop (`≥1024px`): `PurchaseModalHost` portals the `512px` column over the horse page (`?buy=1`, `z-modal`, `inert`, scroll lock, focus trap).
- Mobile (`<1024px`): full-screen `/marketplace/[slug]/invest` route rendering the same step components.
- `DevViewportToggle` and duplicated JSX render trees are removed in Slice 09A.
- Auth is gated between Step 0 → Step 1 via inline `EntryGateModal` (`open-entry-gate`), keeping `/marketplace` public and returning straight to Step 1 with stake preserved; inline `NameConfirmation` sits at Step 2 before PDS/SA signing.
- Primary CTAs are white solid (`bg-heading text-on-light`, `.label-action`, never `bg-gold`), integrating `DESIGN.md` tokens/primitives throughout so `assert-design-tokens.sh` passes without a separate polish pass.
- No artificial `MIN_BEAT_MS=1400` step hold (`DESIGN.md` Rule 24; `duration-step` 220ms CSS transition + real API wait); `REDIRECT_GRACE_MS=8000` is kept solely as a stalled-Stripe timeout fallback in Step 4.
- Visual polish (Impeccable pass) remains deferred to post-launch.

## Artifacts

- Cast: `CAST.md` (awaiting execution sign-off)
- Plan: `PLAN.md` (v2.2 — EXECUTING Slice 09A)
- Execution: `EXECUTION.md` (staged for Slice 09A)
- Review: `REVIEW.md` (used when independent audit is triggered)
- Evidence: `EVIDENCE.md` (clean log ready for Slice 09A)

## Blockers

- None for starting Slice 09A once `CAST.md` is confirmed at execution start.
