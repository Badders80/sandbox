# Sprint execution — 09-purchase-flow-completion — Slice 09B

Status: PREPARED — Slice 09B (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `d0aa2952969556406692a44f17e6c79231e719e1` (Slice 09A PASS)
- Worktree: clean
- Plan version/commit: `PLAN.md` v2.2
- Review verdict: N/A (command-gated slice)
- Cast (`CAST.md`): Executor bound; Auditor bind only if triggered

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and the latest relevant `REVIEW.md` only
  when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (`§ Slice 09B`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the modal, focus, motion, and CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09B` — Step 0: rail, modal shell, mobile route, inline auth
- Contract: `PLAN.md` § Slice 09B

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @
  `d0aa2952969556406692a44f17e6c79231e719e1`
- Environment: existing local test Supabase credentials for browser verification;
  no new schema or external provider configuration
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser checks:
  - Desktop `1440×900`: rail → auth → Step 1 in the `512px` modal
  - Mobile `390×844`: rail → auth → Step 1 on `/marketplace/[slug]/invest`

## Target boundaries

Expected source surfaces, subject to the final 09B contract:

- `website/src/components/HorseConversion.tsx`
- `website/src/components/purchase/PurchaseModalTrigger.tsx` (`PurchaseModalTrigger` and `PurchaseModalHost`)
- `website/src/components/auth/EntryGateModal.tsx` (only if CTA/focus/return adjustments are needed)
- `website/src/app/marketplace/[slug]/page.tsx`
- `website/src/app/marketplace/[slug]/invest/page.tsx`
- `website/src/lib/purchasePreview.ts` (shared live-listing seed helper replacing hardcoded `MULAN_PURCHASE_PREVIEW` pricing on both live entry paths)
- `website/src/components/purchase/PurchaseJourney.tsx` (only if needed to pass `initialSessionId` / clamp single-entry quote index)
- `website/tests/**` for the affected 09B contracts (including `purchase-modal.test.ts`, `entry-gate.test.ts`, `horse-cta.test.ts`, `purchase-flow.test.ts`)

Out of bounds:

- Step 2–5 legal, KYC, Checkout, or confirmation logic
- API proxies, `engine/`, database schema, or external Stripe/Identity submission
- `website/src/components/BuyFlowModal.tsx` deletion or refund-copy changes

## Implementation contract

- Keep `/marketplace` and horse pages public and searchable.
- Unsigned Step 0 → Step 1 clicks dispatch the existing `open-entry-gate` with a
  valid return path and selected stake:
  - desktop return: `/marketplace/[slug]?buy=1`
  - mobile return: `/marketplace/[slug]/invest?view=terms`
- Both desktop modal (`marketplace/[slug]/page.tsx` → `PurchaseModalHost`) and mobile route (`invest/page.tsx`) must read `view`, `stake`, and `session_id` from URL search params (and wire `duration-modal-enter` on `PurchaseModalHost` + clean `useEffect` dependency array on `open-purchase-modal`). Remove default-only view/stake behavior that would break later redirects.
- Remove fixture trainer/pricing from live paths (including `MULAN_PURCHASE_PREVIEW` spread in `purchasePreviewForListing` and `invest/page.tsx`'s `slug !== MULAN_PURCHASE_PREVIEW.horse.slug` gate); use one shared live listing seed via `getListingsBySlug(slug)` while keeping `preview=1` mode explicit.
- Use white solid primary CTAs (`bg-heading text-on-light`, `.label-action`,
  `min-h-11`) and `DESIGN.md` modal/motion/focus primitives.
- Remove unused `holdBeat` / `MIN_BEAT_MS=1400`; no artificial step hold.
- Preserve the existing engine proxy calls and the Slice 09A state machine.

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Browser check: desktop and mobile rail → auth → Step 1
- Token/fence check: no `bg-gold` primary CTA, raw colours, arbitrary modal
  `z-[...]`, or non-token motion values in touched purchase UI

## Evidence

Create and record:

- `evidence/09B-verify.txt`
- `evidence/09B-desktop-modal.png`
- `evidence/09B-mobile-invest.png`
- `evidence/09B-auth-return.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into 09C+ legal/KYC/Checkout behavior.
- A target file materially diverges from `d0aa295` without an explained branch state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09C`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09B gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09C, commit implementation and record paths separately,
and stop at the Slice 09B boundary.
