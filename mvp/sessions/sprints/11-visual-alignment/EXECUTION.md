# Sprint execution — Sprint 11 — Slice 2A

Status: EVIDENCE READY

This file carries two run bindings: the original Slice 2A implementation, and the
later name-policy correction at `5383028`, which is the subject of `REVIEW.md`
Round 3. Round 3 is an audit of the second binding.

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


## Run binding — name-policy correction `5383028`

This binding was created on 2026-12-09, after the Slice 2A binding above was
already implemented, verified and deployed. The name policy changed after the
Slice 2A audit, so the correction needs its own binding and its own audit.

- Slice: `11-2A` — first-and-last name policy correction
- Contract: `PLAN.md` § Slice 2A entry state, and the Owner ruling recorded in
  `STATE.md` § Decisions, 2026-12-09
- Baseline: `b62b6c0` (the audited Slice 2A implementation)
- Implementation commit: `5383028`
- Schema: `00044_kyc_identity_name.sql`; local and production schema `00044`
- Environment: local engine, website and Supabase stack; production Supabase
  project `sjzhbssggonojtodcuzb` for the read-only name check
- Cast (`CAST.md`): executor = Codex desktop agent; auditor = the session that
  did not implement the correction
- Scope amendment: `STATE.md` § Scope amendments, 2026-12-09 — name-policy
  correction file set

### Bounds

- Allowed source:
  - `supabase/migrations/00044_kyc_identity_name.sql`
  - `engine/src/lib/stripe.ts`
  - `engine/src/lib/purchase.ts`
  - `engine/src/lib/purchaseStore.ts`
  - `engine/src/lib/purchaseStoreSupabase.ts`
  - `scripts/probe-00044.sql`
  - `scripts/verify-db.sh`
- Allowed tests:
  - `engine/tests/stripe-webhook.test.ts`
  - `engine/tests/email.test.ts`
  - `website/tests/auth-entry.test.ts`
  - `website/tests/name-model.test.ts`
- Out of bounds: legal templates, document compilation output, pricing, checkout,
  payment, settlement, MyStable, the name policy itself beyond first-name-plus-
  complete-surname, and any further schema change.

### Gates

- Full gate: `pnpm verify` at `5383028`
- Database/schema: `bash scripts/verify-db.sh` with the local Supabase stack;
  expected schema `00044`
- Production name check: read-only query against project `sjzhbssggonojtodcuzb`,
  named in `REVIEW.md` § Round 3
- Freshness: `just -f sessions/sprints/justfile check-sprint 11-visual-alignment`

### Evidence

`EVIDENCE.md` § `Slice 2A first-and-last name policy correction`. The auditor
writes only `REVIEW.md`; this section is owned by the executor/planner.

### Stop conditions

- Any gate fails after three focused fixes.
- The production account does not carry the expected name split.
- The auditor would have to write outside `REVIEW.md`.

## Completion state

Implemented and mechanically verified. Evidence is recorded under `11-2A` in
`EVIDENCE.md`. The live Stripe Identity document walk is not performed and remains
an Owner/manual acceptance gate. No merge or deployment has occurred.
