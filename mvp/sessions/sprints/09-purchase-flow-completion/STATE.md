# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: EXECUTING — Slice 09B (Executor: Codex / DeepSeek V4.1 Flash)

## Next action

Execute Slice 09B from `PLAN.md` v2.2 against implementation commit
`d0aa2952969556406692a44f17e6c79231e719e1`: wire the Step 0 rail, desktop modal
shell, mobile `/invest` route, inline auth return, URL state, and remove the
remaining artificial beat hold.

## Position in the build

- **LAUNCH-DOD step:** C/D/E/F purchase-flow completion (Sprint 08 Slice G transfer).
- **Depends on:** Slice 09A PASS at `d0aa2952969556406692a44f17e6c79231e719e1`.
- **Feeds:** Public launch readiness.

## Current position

- Slice 09A is complete and command-verified; the website build, tests, design
  fences, and DB gate are green.
- Code branch `sprint-09-purchase-flow` is clean at `d0aa295` and is two commits
  ahead of `origin/sprint-09-purchase-flow`.
- The purchase journey now has one five-stage single-column tree, a unified
  `terms / accept / kyc / pay / confirm` vocabulary, and no retired
  `DevViewportToggle` or `view=verify` references.
- Legacy reference: `/home/evo/evolution/engine/website` (4 NZTR declarations,
  sequential PDS→SA, asset story).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = offer rail, Steps 1–5 = single mobile-first `512px` column).
- Desktop (`≥1024px`): `PurchaseModalHost` portals the `512px` column over the horse page (`?buy=1`, `z-modal`, `inert`, scroll lock, focus trap).
- Mobile (`<1024px`): full-screen `/marketplace/[slug]/invest` route rendering the same step components.
- Auth is gated between Step 0 → Step 1 via inline `EntryGateModal` (`open-entry-gate`), keeping `/marketplace` public and returning straight to Step 1 with stake preserved; inline `NameConfirmation` sits at Step 2 before PDS/SA signing.
- Primary CTAs are white solid (`bg-heading text-on-light`, `.label-action`, never `bg-gold`), integrating `DESIGN.md` tokens/primitives throughout.
- No artificial `MIN_BEAT_MS=1400` step hold; `REDIRECT_GRACE_MS=8000` remains a Step 4-only stalled-navigation fallback.
- Visual polish (Impeccable pass) remains deferred to post-launch.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` (v2.2 — EXECUTING Slice 09B)
- Execution: `EXECUTION.md` (prepared for Slice 09B)
- Review: `REVIEW.md` (used when independent audit is triggered)
- Evidence: `EVIDENCE.md` (09A PASS block + raw artifacts)

## Blockers

- None. Slice 09B waits only on explicit execution.
