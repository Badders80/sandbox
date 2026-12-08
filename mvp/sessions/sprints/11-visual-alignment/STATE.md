# Sprint 11 — Visual alignment

Status: EVIDENCE READY — Slice 0 implemented at `86be6fd`; Claude-side audit pending.

## Next action

Claude audits Slice 0 against `86be6fd`, `EVIDENCE.md`, the three screenshots and
the Slice 0 contract. Owner either accepts the slice and authorizes Slice 1 or
returns concrete visual fixes. Codex does not start Slice 1.

## Position in the build

- **Scope source (sprint or BACKLOG row):** `BACKLOG.md` "Deferred to Sprint 11".
- **Depends on:** Owner/auditor acceptance of Slice 0.
- **Feeds:** Slice 1 pinned sheet and Step 1 terms.

## Current position

- Slice 0 implementation committed at `86be6fd`.
- Horse rail now uses the DESIGN 340px composition, dual panel/bevel shadow and
  existing campaign term.
- `GET STARTED` opens account creation; anonymous purchase entry remains sign-in.
- Full `pnpm verify`, design enforcement, purchase fences and browser checks pass.
- No backend, API, schema, legal-content or money-path change was made.
- Owner-authorized latency remediation committed separately at `a46631d`:
  Vercel functions move to `syd1`, Fly keeps one machine warm, and the initial
  quote prewarms near the purchase CTA. Production is live on the corrected
  Vercel deployment `dpl_F9op8MzmxBsyy2narqJEGsSiWQ3v`; Fly machine version 32
  is warm in `syd`.
- Owner walked the production purchase flow after deployment and accepted the
  speed improvement — 2026-12-08.

## Decisions

- Visual pass is executed in six reviewable slices matching Steps 0–5 — Owner
  direction, 2026-12-08.
- Each slice stops for Owner visual review before the next slice — Owner
  direction, 2026-12-08.
- Backend, API, schema, legal-content and money-path work requires an explicit
  Owner decision before it enters a slice — Owner direction, 2026-12-08.
- Sprint 11 supports `subscription_float` only; `upfront` copy remains deferred
  — Owner ruling, 2026-12-08.
- Codex executes; Claude holds the Owner/planner/auditor role in a separate
  chat/tab — Owner, 2026-12-08.
- Slice 0 includes narrow `NavBar.tsx` event-mode wiring so `GET STARTED` opens
  sign-up without changing auth behaviour — execution-plan clarification,
  2026-12-08.
- PDS/SA pre-purchase links are deferred because the existing listing projection
  has no document URLs and adding them would require backend scope — Slice 0
  execution decision, 2026-12-08.
- Owner authorized a separate purchase-latency remediation after Slice 0:
  move Vercel functions to `syd1`, keep one Fly engine machine warm, and prewarm
  the initial quote near the purchase CTA. Slice 0 remains auditable at
  `86be6fd`; the remediation must use separate commits — Owner, 2026-12-08.
- Sprint 10 execution is deferred until after go-live and removed from Sprint 11's
  critical path — Owner, 2026-12-08.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Evidence: `EVIDENCE.md`
- Screenshots: `evidence/11-0-desktop.png`, `evidence/11-0-mobile.png`,
  `evidence/11-0-entry-signup.png`

## Blockers

- Claude-side audit and Owner acceptance of Slice 0.
- No deployment blocker. Slice 0 visual audit remains the current sprint gate.
