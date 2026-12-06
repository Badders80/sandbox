# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: EXECUTING — Slice 09D (Executor: Codex / DeepSeek V4.1 Flash)

## Next action

Execute Slice 09D from `PLAN.md` v2.3 against implementation commit
`0fc3a90`: extract the Step 2 documents view, keep inline `NameConfirmation`
at the top of Step 2 with a presentation-aware `returnPath`, build the
sequential PDS → SA accordion, render the 4 canonical NZTR declarations, and
sign name-bound from the confirmed account name.

## Position in the build

- **LAUNCH-DOD step:** C/D/E/F purchase-flow completion (Sprint 08 Slice G transfer).
- **Depends on:** Slice 09A PASS at `d0aa2952969556406692a44f17e6c79231e719e1`.
- **Feeds:** Public launch readiness.

## Current position

- Slices 09A, 09B and 09C are complete and command-verified; the website build,
  tests, design fences, DB gate, and the desktop/mobile browser walks are green.
- Code branch `sprint-09-purchase-flow` is clean at `0fc3a90` and is four commits
  ahead of `origin/sprint-09-purchase-flow`.
- The purchase journey has one five-stage single-column tree, a unified
  `terms / accept / kyc / pay / confirm` vocabulary, and no retired
  `DevViewportToggle` or `view=verify` references.
- Steps 1–5 render in exactly one 512px column on both viewports, proved at
  1440×900 (512px shell, no sidebar, nothing outside the column) and 390×844
  (centred, no horizontal overflow), with Step 1 above the fold on both.
- The selected stake and the current step live in the URL on both entry paths
  and survive a refresh; Step 1 → Step 2 keeps the desktop buyer on the horse
  route (`?buy=1&view=accept&stake=…`).
- Step 0 → Step 1 is proved on both viewports: the desktop rail opens the
  `512px` modal over the horse page, the mobile bar routes to
  `/marketplace/[slug]/invest?view=terms`, and a signed-out buyer authenticates
  through the inline `EntryGateModal` and returns straight to Step 1.
- Every live entry path is seeded from the published listing; the fixture
  survives only on the explicit `?preview=1` route.
- Legacy reference: `/home/evo/evolution/engine/website` (4 NZTR declarations,
  sequential PDS→SA, asset story).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = offer rail, Steps 1–5 = single mobile-first `512px` column).
- Desktop (`≥1024px`): `PurchaseModalHost` portals the `512px` column over the horse page (`?buy=1`, `z-modal`, `inert`, scroll lock, focus trap).
- Mobile (`<1024px`): full-screen `/marketplace/[slug]/invest` route rendering the same step components.
- Auth is gated between Step 0 → Step 1 via inline `EntryGateModal` (`open-entry-gate`), keeping `/marketplace` public and returning straight to Step 1 with stake preserved; inline `NameConfirmation` sits at Step 2 before PDS/SA signing.
- Primary CTAs are white solid (`bg-heading text-on-light`, `.label-action`, never `bg-gold`), integrating `DESIGN.md` tokens/primitives throughout.
- No artificial `MIN_BEAT_MS=1400` step hold — the modal host no longer calls
  `holdBeat`; `REDIRECT_GRACE_MS=8000` remains a Step 4-only stalled-navigation
  fallback.
- White solid primary CTAs on every purchase entry (`bg-heading text-on-light`),
  with the rail label aligned to the live listing status and capacity.
- Both entry paths read `view`, `stake` and `session_id` from the URL, so the
  later slices can redirect into the right step without hard-coding a view.
- Steps 1–5 render in one single 512px column: no sidebar split, one sticky
  footer CTA inside the column, a compact five-segment progress track that
  keeps every stage label accessible, and a compact inline summary outside
  Step 1.
- The selected stake and the current step are written back to the URL on stake
  changes and on the Step 1 → Step 2 transition, on both entry paths.
- Visual polish (Impeccable pass) remains deferred to post-launch.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` (v2.3 — EXECUTING Slice 09D)
- Execution: `EXECUTION.md` (prepared for Slice 09D)
- Review: `REVIEW.md` (used when independent audit is triggered)
- Evidence: `EVIDENCE.md` (09A, 09B and 09C PASS blocks + raw artifacts)

## Blockers

- None for Slice 09D.
- Environment note (not a code blocker): the local Supabase API gateway's
  published `54421` host mapping is missing, so `website/.env.local` does not
  resolve locally. The gateway container is reachable on its container IP
  (`172.23.0.12:8000`) and the 09B walk used that.
