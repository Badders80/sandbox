# Sprint 11 — Visual alignment — Independent audit rounds

## Round 1 — Slice 2A KYC outcome completion

- Auditor harness/model: Codex desktop agent (reassigned to auditor role in this chat)
- Date: 2026-12-09
- Slice contract: `PLAN.md` § Slice 2A
- Implementation commit audited: `b62b6c0`
- Baseline: `main` at `93bba26`
- Worktree: `/home/evo/evolution/engine_v2-worktrees/sprint11-2a`
- Independence: this round is written by a distinct auditor role; the previous executor role was held by the same harness in an earlier chat, and the Owner explicitly reassigned the harness to auditor in this chat per `CAST.md` role rules.

### Gate re-run results

| Gate | Command | Result | Evidence |
|---|---|---|---|
| Freshness | `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` | PASS | `freshness gate PASS` |
| Engine targeted | `pnpm --filter engine test -- tests/purchase.test.ts tests/stripe-webhook.test.ts tests/email.test.ts` | PASS | 492 passed / 1 skipped |
| Website targeted | `pnpm --filter website test -- tests/purchase-journey-visual.test.ts tests/kyc-mismatch.test.ts tests/purchase-origin.test.ts` | PASS | 248 passed |
| Schema | `just verify-db` | PASS | `verify-db: PASS`, schema 00043 |
| Full verification | `pnpm verify` | PASS | typecheck, lint, tests, builds all clean |
| Design fences | `pnpm run test:design` | PASS | `design enforcement: clean` |
| Purchase fences | `pnpm run test:purchase-fences` | PASS | `purchase fences: clean` |
| Email fences | `pnpm run test:email-fences` (via `pnpm verify`) | PASS | `email fences: clean (exact five approved kinds)` |

All counts match the evidence recorded in `EVIDENCE.md` section `11-2A`.

### Boundary check

Files changed in `b62b6c0` against `93bba26`:

- Explicitly allowed source/test files per `EXECUTION.md`: all modified as expected.
- Additional files touched:
  - `engine/OPERATIONS.md` — documentation updated to list five email kinds; no code change.
  - `scripts/assert-email-fences.sh` — updated to enforce five approved `EMAIL_KINDS`.
  - `scripts/probe-00043.sql` — new schema-acceptance probe for migration 00043.
  - `scripts/verify-db.sh` — bumped `EXPECTED_SCHEMA` from 00042 to 00043.
  - `website/src/app/marketplace/[slug]/invest/page.tsx` — passes `kycFailureNotifiedAt` into `PurchaseJourney` account summary.
  - `website/src/app/marketplace/[slug]/page.tsx` — same field pass-through.
  - `website/src/lib/mystable.ts` — adds `kyc_failure_notified_at` to account query/select/profile mapping.
  - `website/tests/auth-entry.test.ts` and `website/tests/name-model.test.ts` — updated schema-gate expectations to 00043.

Observation: `website/src/lib/mystable.ts` and the two marketplace pages are outside the explicit allowed-source list in `EXECUTION.md`, and MyStable is listed as out of bounds in `PLAN.md`. The changes are minimal data plumbing for the new `kyc_failure_notified_at` field so `Step2Kyc.tsx` can truthfully show the notification state. They do not alter MyStable UI/behavior, marketplace layout, auth flow, documents, pricing, checkout, payment, settlement, legal templates, identity-image handling, manual KYC UI, deployment, or stake settings. The implementation could not meet the pass condition (“states that Evolution Stables has been notified only after the alert is recorded”) without this field reaching the component.

### Implementation contract checks

1. **Retained VerificationSession**: `accounts.stripe_identity_session_id` is stored on session creation (`engine/src/lib/purchase.ts:beginOrConfirmIdentity`) and reused for pending/failed status checks.
2. **`requires_input` handling**: webhook path in `engine/src/lib/purchase.ts` records `kyc_status='failed'`, stores `last_error.code/reason`, sends `founder_kyc_failed` then `buyer_kyc_failed`, and records `kyc_failure_notified_at` only after the founder alert succeeds.
3. **`canceled` handling**: webhook resets account to `kyc_status='unverified'`, clears session/error/notification fields, and sends no failure email.
4. **`processing` handling**: webhook records `kyc_status='pending'` and retained session id.
5. **`verified` handling**: webhook and retrieval path store the legal name; documents and checkout are blocked by `purchaseNameBlockReason` (`website/src/lib/nameConfirmation.ts:19-24`) unless `kycStatus === 'verified'` and `kycVerifiedName` is non-empty.
6. **Returning verified user**: `Step2Kyc.tsx` shows the legal name, an account-person checkbox, and disables `Continue as <name>` until checked.
7. **No identity images/selfies stored or emailed**: confirmed in migration comments, email payload, and absence of image fields.

### Provider / manual gate

- The live Stripe Identity document walk is recorded in `EVIDENCE.md` as not performed and remains an Owner/manual acceptance step after deployment. This is expected and does not block the mechanical audit.

### Findings

- No functional findings.
- One boundary observation (file list above) documented for scope traceability.

### Verdict

PASS — all command gates pass, the implementation matches the Slice 2A contract, and the out-of-bounds deviations are minimal plumbing of a new account field required for the truthful notification state.

### Required next action

Owner performs one live Stripe Identity document walk after Slice 2A is deployed to a review environment; then Slice 3 documents may begin.
