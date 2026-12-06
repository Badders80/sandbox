# Sprint execution — 09-purchase-flow-completion — Slice 09C

Status: PREPARED — Slice 09C (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `8917776` (Slice 09B PASS; built on 09A `d0aa295`)
- Worktree: clean
- Plan version/commit: `PLAN.md` v2.3
- Review verdict: N/A (command-gated slice)
- Cast (`CAST.md`): Executor bound; Auditor bind only if triggered

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and the latest relevant `REVIEW.md` only
  when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (`§ Slice 09C`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the step transitions, stake stepper,
  figures, and CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09C` — Step 1: Terms and live quote
- Contract: `PLAN.md` § Slice 09C

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `8917776`
- Environment: the local stack as configured for the 09B walk — the Supabase API
  gateway on its container IP, the engine on `127.0.0.1:3001`, and
  `WEBSITE_BUY_ENABLED=true`. No new schema, credential, or provider setup.
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser checks:
  - Desktop `1440×900`: Step 1 quote updates with the stake stepper
  - Mobile `390×844`: the same, on `/marketplace/[slug]/invest`
  - Refresh and Step 1 → Step 2 keep the selected stake

## Target boundaries

Expected source surfaces, subject to the final 09C contract:

- `website/src/components/purchase/PurchaseJourney.tsx` (enforce single `512px`
  column by removing `lg:grid-cols-[minmax(0,1fr)_340px]` and `lg:block`/`lg:hidden`
  CTA split, compact 5-segment `StageProgress`, single sticky footer CTA, compact
  inline `PurchaseSummary` for `stage !== 'terms'`, and URL `stake` sync on both
  desktop modal and mobile route)
- `website/src/components/purchase/Step1Terms.tsx` (extracted pure Step 1 Terms
  view: stake stepper, 4-row summary, governance card)
- `website/src/lib/purchasePreview.ts` (only if the Step 1 preview shape needs to
  move; the live seed builder is already shared by both entry paths)
- `website/tests/**` for the affected 09C contracts, including
  `purchase-journey-visual.test.ts` (re-add the Step 1 assertions and single-column
  layout checks) and `purchase-flow.test.ts`

Out of bounds:

- Step 2–5 legal, KYC, Checkout, or confirmation logic
- API proxies, `engine/`, database schema, and external Stripe/Identity calls
- `website/src/components/BuyFlowModal.tsx`
- The 09B Step 0 entry wiring, unless a Step 1 change requires it

## Implementation contract

- Enforce the single `512px` column contract across Steps 1–5 on BOTH desktop
  modal (`sm:max-w-[512px]`) and mobile `/invest` (`max-w-[512px]` centered):
  remove `lg:grid-cols-[minmax(0,1fr)_340px]`, the `lg:block` desktop sidebar
  `<aside>`, and the `lg:hidden` mobile-only split; use one single-column sticky
  footer CTA (`sticky bottom-0` inside the `512px` column, never full-viewport
  `fixed inset-x-0` bleeding outside the modal), a compact 5-segment horizontal
  `StageProgress` (preserving all 5 stage labels accessibly), and a compact
  inline `PurchaseSummary` strip outside Step 1 (`stage !== 'terms'`).
- Pricing is engine-authoritative. The Step 1 quote comes from
  `/api/purchase/quote`; no client-side price math, no fixture ladder on a live
  path, and no fallback to `preview.quotes`.
- Extract a pure Step 1 Terms view (`Step1Terms.tsx`: stake stepper, 4-row summary,
  governance card) so it can be asserted independently, following the Step 2–5
  extraction pattern the later slices will reuse.
- Figures use the `font-mono` role and `DESIGN.md` tokens; the primary CTA is
  white solid (`bg-heading text-on-light`, `.label-action`, `min-h-11`).
- Sync selected `stake` into the URL on BOTH desktop modal
  (`?buy=1&view=...&stake=...` via `replaceState` on the horse route) and mobile
  (`/marketplace/[slug]/invest?view=...&stake=...`) when changing stake and when
  advancing Step 1 → Step 2 (`view=accept`), using the `duration-step` (220ms)
  transition — no artificial hold.
- A refresh or a redirect must restore the selected stake from the URL on both
  desktop modal and mobile route.
- Preserve the 09A state machine and the 09B entry contract: one five-stage
  single-column tree, `view`/`stake`/`session_id` read from the URL, and the
  inline `EntryGateModal` gating unsigned buyers.

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Browser check: desktop and mobile quote update, refresh persistence, and the
  Step 1 → Step 2 transition
- Token/fence check: no `bg-gold` primary CTA, no raw colours, no arbitrary
  modal `z-[...]`, and no non-token motion values in the touched purchase UI

## Evidence

Create and record:

- `evidence/09C-verify.txt`
- `evidence/09C-terms-desktop.png`
- `evidence/09C-terms-mobile.png`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into 09D+ legal/KYC/Checkout behaviour.
- A target file materially diverges from `8917776` without an explained branch
  state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09D`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09C gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09D, commit implementation and record paths separately,
and stop at the Slice 09C boundary.
