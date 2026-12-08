# Sprint execution — Sprint 11 — Slice 2A

Status: EVIDENCE READY

## Baseline

- Branch: `sprint-11/2a-kyc-outcomes`
- Commit: `93bba266e014cede9985880d9b349f66f7d83af5` (`main`, production)
- Worktree: `/home/evo/evolution/engine_v2-worktrees/sprint11-2a`
- Plan version/commit: record `441857f`
- Review verdict: Slice 2A accepted by Owner in chat, 2026-12-09
- Implementation commit: `b62b6c0`
- Cast (`CAST.md`): executor = Codex desktop agent; auditor = Claude in the
  Owner's separate chat/tab

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `sessions/sprints/11-visual-alignment/CAST.md`
- `sessions/sprints/11-visual-alignment/STATE.md`
- `sessions/sprints/11-visual-alignment/PLAN.md` § Slice 2A
- This file

## Slice contract

- Slice: `11-2A` — KYC outcome completion and founder lead alert
- Contract: `PLAN.md` § Slice 2A

## Run binding

- Executor: Codex desktop agent
- Worktree: `/home/evo/evolution/engine_v2-worktrees/sprint11-2a`
- Baseline: `main` / `93bba26`
- Environment: local engine, website and Supabase; no production migration or
  deploy until slice gates and Owner acceptance pass
- Commands to reproduce: see Gates below

## Bounds

- Allowed source:
  - `supabase/migrations/00043_kyc_outcomes.sql`
  - `engine/src/lib/stripe.ts`
  - `engine/src/lib/purchase.ts`
  - `engine/src/lib/purchaseStore.ts`
  - `engine/src/lib/purchaseStoreSupabase.ts`
  - `engine/src/lib/email.ts`
  - `engine/src/app/api/purchase/identity/route.ts`
  - `website/src/app/api/purchase/identity/route.ts`
  - `website/src/lib/engineClient.ts`
  - `website/src/lib/purchasePreview.ts`
  - `website/src/components/purchase/Step2Kyc.tsx`
  - `website/src/components/purchase/PurchaseJourney.tsx`
- Allowed tests:
  - `engine/tests/purchase.test.ts`
  - `engine/tests/stripe-webhook.test.ts`
  - `engine/tests/email.test.ts`
  - `website/tests/purchase-journey-visual.test.ts`
  - `website/tests/kyc-mismatch.test.ts`
  - `website/tests/purchase-origin.test.ts`
  - one new targeted Step 2 outcome test if needed
- Explicitly out of bounds: documents, pricing, checkout, payment, settlement,
  auth entry, legal templates, MyStable, identity-document storage, manual KYC
  approval UI, deployment and the temporary `0.01% / 0.50%` rollback.

## Implementation contract

- Preserve: signed-in account binding, browser never supplies account id,
  returning verified legal-name flow, documents/payment gates, quote and stake.
- Provider authority: Stripe Identity status and `last_error` are authoritative.
- Data authority: `accounts.kyc_status` and `accounts.kyc_verified_name`; no
  identity image, document or selfie data enters this system.
- Placeholder policy: every screenshot state is fixture/test-derived except the
  one final Owner live Identity walk.
- Prohibited shortcuts: no signup-name substitution, no checkbox bypass, no
  automatic manual verification, no direct browser-to-engine call.

## Gates

- RED/GREEN tracer: `pnpm --filter engine test -- tests/stripe-webhook.test.ts`
  (the Vitest script runs the engine suite; the named file is the target).
- Full targeted engine: `pnpm --filter engine test -- tests/purchase.test.ts tests/stripe-webhook.test.ts tests/email.test.ts`
- Full targeted website: `pnpm --filter website test -- tests/purchase-journey-visual.test.ts tests/kyc-mismatch.test.ts tests/purchase-origin.test.ts`
- Database/schema: `just verify-db` with the locally running Supabase stack.
- Full gate: `pnpm verify`
- Freshness: `just -f sessions/sprints/justfile check-sprint 11-visual-alignment`
- Browser: desktop 1280×900 and mobile 390×844 for unverified, pending, verified,
  missing-name, requires-input and canceled states.
- Provider: one Owner live Stripe Identity document walk after the deployment
  decision. No live card charge in this slice.

## Evidence

Update `sessions/sprints/11-visual-alignment/EVIDENCE.md` section `11-2A` with
raw gate output, screenshots, migration/schema evidence, redacted buyer/founder
email content and the provider result or explicit blocked-path evidence.

## Stop conditions

- Any required gate fails after three focused fixes.
- A provider/account-state operation cannot be represented without faking state.
- Work would cross into documents, payment, manual approval UI or production
  deployment without a new Owner decision.
- The local database or shared worktree is already materially dirty.


## Completion state

Implemented and mechanically verified. Evidence is recorded under `11-2A` in
`EVIDENCE.md`. The live Stripe Identity document walk is not performed and remains
an Owner/manual acceptance gate. No merge or deployment has occurred.
