# Sprint execution — 09-purchase-flow-completion — Slice 09E

Status: PREPARED — Slice 09E (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `3417451` (Slice 09D PASS; built on 09C `0fc3a90`, 09B `8917776`,
  09A `d0aa295`)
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

- This sprint's `PLAN.md` (`§ Slice 09E`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the status badges, identity surfaces,
  and the CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09E` — Step 3: KYC identity gate
- Contract: `PLAN.md` § Slice 09E

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `3417451`
- Environment: the local stack as configured for the 09D walk — the Supabase API
  gateway on its container IP, the engine on `127.0.0.1:3001`, and
  `WEBSITE_BUY_ENABLED=true`. No new schema, credential, or provider setup.
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser check: the KYC states on desktop `1440×900` and mobile `390×844`, plus
  the identity return URL

## Target boundaries

Expected source surfaces, subject to the final 09E contract:

- `website/src/components/purchase/PurchaseJourney.tsx` (extract and render
  Step 3, start Stripe Identity from the landing CTA only, and recheck KYC
  status without losing the signed acceptance)
- `website/src/components/purchase/Step3Kyc.tsx` (extracted Step 3 KYC gate:
  landing, QR handoff, returning-investor and failed states)
- `website/src/lib/purchaseOrigins.ts` (`resolvePurchaseReturnPath` must allow the
  desktop modal return `/marketplace/[slug]?buy=1&view=kyc…` beside the mobile
  `/marketplace/[slug]/invest?view=kyc…`)
- `website/src/components/purchase/IdentityGate.tsx` (only if the identity gate
  leaves `PurchaseJourney.tsx` as its own file)
- `website/tests/**` for the affected 09E contracts, including
  `purchase-journey-visual.test.ts` (re-add the Step 3 assertions) and
  `purchase-origin.test.ts` (the `view=kyc` return paths)

Out of bounds:

- Step 4 Checkout and Step 5 confirmation logic
- API proxies, `engine/`, `SHA256SUMS`, database schema, and external
  Stripe/Identity submission by the agent
- `website/src/components/BuyFlowModal.tsx`
- The 09C single-column shell and the 09D Step 2 acceptance rules

## Implementation contract

- Extract a pure `Step3Kyc.tsx` with the four states: landing, QR handoff,
  returning investor (already verified), and failed. Use `StatusBadge` and
  `DESIGN.md` tokens; the states stay in the one 512px column.
- No external redirect may happen before the buyer clicks the landing CTA.
  Stripe Identity starts only through `/api/purchase/identity`.
- The identity return path lands on `view=kyc` with the selected `stake` and the
  modal/route context preserved. Extend `resolvePurchaseReturnPath` to accept
  the desktop modal return; never reintroduce `view=verify`.
- Rechecking KYC status AND returning via full-page reload onto `view=kyc` (or
  `view=pay`) must not clear or fail to hydrate the signed acceptance: widen the
  document-load effect in `PurchaseJourney.tsx` (currently `view !== 'accept'`)
  to run on `stage === 'accept' || stage === 'kyc' || stage === 'pay'` so
  `loadDocuments(stake)` compiles hashes and restores the persisted
  `purchase-acceptance:${dslId}` snapshot (stake, document hashes, 4
  declarations, and confirmed-name attestation) after a Stripe Identity redirect
  or reload.
- The acceptance evidence stays name-bound: the attestation submitted to the
  engine is the confirmed account name.
- Preserve the 09A state machine, the 09B entry contract, the 09C URL state
  and the 09D Step 2 acceptance gate.

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Browser check: the KYC states and the identity return URL on desktop and mobile
- Token/fence check: no `bg-gold` primary CTA, no raw colours, no arbitrary
  `z-[...]`, and no non-token motion values in the touched purchase UI

## Evidence

Create and record:

- `evidence/09E-verify.txt`
- `evidence/09E-kyc-states.png`
- `evidence/09E-return-path.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into 09F+ Checkout behaviour.
- A target file materially diverges from `3417451` without an explained branch
  state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09F`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09E gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09F, commit implementation and record paths separately,
and stop at the Slice 09E boundary.
