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

## Round 2 — Slice 2A KYC outcome completion (independent audit, Owner-ordered)

- Auditor harness/model: Codex desktop agent — new session, explicitly appointed by the Owner in this chat as the independent auditor. `CAST.md` names Codex as executor and Claude as the planned auditor; the Owner overrode that cast for this round and instructed this Codex session to perform the audit. I am not the prior executor session.
- Date: 2026-12-09
- Slice contract: `PLAN.md` § Slice 2A
- Implementation commit audited: `b62b6c0`
- Baseline: `main` at `93bba26`
- Worktree: `/home/evo/evolution/engine_v2-worktrees/sprint11-2a`
- Branch: `sprint-11/2a-kyc-outcomes`
- Record repo: `/home/evo/sandbox/mvp`
- Round 1 (`83e7863`) status: not accepted as independent per Owner declaration; Round 2 supersedes it for scope and independence.

### Gate re-run results (fresh, in this run)

| Gate | Command | Result | Evidence |
|---|---|---|---|
| Freshness | `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` | PASS | `freshness gate PASS (11-visual-alignment)` |
| Engine targeted | `pnpm --filter engine test -- tests/purchase.test.ts tests/stripe-webhook.test.ts tests/email.test.ts` | PASS | Test Files 36 passed \| 1 skipped; Tests 492 passed \| 1 skipped |
| Website targeted | `pnpm --filter website test -- tests/purchase-journey-visual.test.ts tests/kyc-mismatch.test.ts tests/purchase-origin.test.ts` | PASS | Test Files 28 passed; Tests 248 passed |
| Schema | `just verify-db` | PASS | `verify-db: PASS` (schema 00043) |
| Full verification | `pnpm verify` | PASS | typecheck, lint, all assertion scripts, tests, builds clean |

All counts match `EVIDENCE.md` section `11-2A`.

### Fences (via `pnpm verify`)

- `test:design`: `design enforcement: clean`
- `test:purchase-fences`: `purchase fences: clean`
- `test:email-fences`: `email fences: clean (exact five approved kinds)`
- `EMAIL_KINDS` contains exactly: `buyer_sale_written`, `buyer_kyc_failed`, `founder_sale_succeeded`, `founder_kyc_failed`, `founder_our_fault_failure`

### Boundary check with Owner amendment

Files changed in `b62b6c0` against `93bba26`:

1. **Admitted by Owner amendment 2026-12-09** and verified to contain only the allowed scope:
   - `website/src/lib/mystable.ts` — adds `kyc_failure_notified_at` to `AccountWireRow`, `AccountProfile`, `ACCOUNT_SELECT`, and `toAccountProfile`. No other MyStable behavior/UI changed.
   - `website/src/app/marketplace/[slug]/page.tsx` — passes `kycFailureNotifiedAt` into the `PurchaseJourney` account summary.
   - `website/src/app/marketplace/[slug]/invest/page.tsx` — same field pass-through (live and preview fixture branch).
   - `engine/OPERATIONS.md` — documents the five email kinds and the updated identity route contract.
   - `scripts/assert-email-fences.sh` — enforces five approved `EMAIL_KINDS` and no sixth.
   - `scripts/verify-db.sh` — advances `EXPECTED_SCHEMA` from `00042` to `00043`.
   - `scripts/probe-00043.sql` — new acceptance probe for the four new `accounts` columns.
   - `website/tests/auth-entry.test.ts` — updates schema-gate expectation to `00043`.
   - `website/tests/name-model.test.ts` — same schema-gate update.

2. **Explicitly allowed source/test files per `EXECUTION.md`**: all modified as expected.

3. **No other files touched** in the diff. No document, pricing, checkout, payment, settlement, auth-entry, legal-template, MyStable UI, identity-image-storage, manual-approval-UI, deployment, or stake-rollback changes.

### Specific contract verification

1. **Retained Stripe VerificationSession and refreshed URL**
   - `beginOrConfirmIdentity` stores `stripeIdentitySessionId` on creation (`engine/src/lib/purchase.ts`).
   - For `pending`/`failed` accounts with a retained session, it calls `stripe.retrieveIdentitySession(sessionId)` and returns the refreshed `verificationUrl` rather than creating a new session.
   - Engine test `purchase.test.ts` asserts `stripe.identityCalls` stays at 1 when a pending account reuses the session, and `stripeIdentityRetrievals` increments.

2. **Outcome mappings**
   - `processing` → `kycStatus='pending'` with retained session id.
   - `requires_input` → `kycStatus='failed'` with `kycLastErrorCode`/`kycLastErrorReason`, then founder alert, then buyer failure email, then `kycFailureNotifiedAt` timestamp.
   - `canceled` → `kycStatus='unverified'` with session/error/notification fields cleared; no failure email.
   - `verified` → `kycStatus='verified'` with `kycVerifiedName` populated from `verified_outputs` or a retrieval fallback.
   - Confirmed by `engine/tests/email.test.ts` around line 374 and `engine/tests/stripe-webhook.test.ts` around line 449.

3. **Founder-before-buyer notification sequence and truthful timestamp**
   - `recordWebhookEvent` on `requires_input` first sends `founder_kyc_failed`, then `buyer_kyc_failed`, then writes `kycFailureNotifiedAt`.
   - `Step2Kyc.tsx` renders “Evolution Stables has been notified” only when `failureNotified` (from `account.kycFailureNotifiedAt`) is truthy.

4. **No identity images/documents/selfies stored or emailed**
   - Migration comment explicitly excludes identity-document image/selfie data.
   - `buildFounderKycFailedEmail` includes text: “No identity document, image or selfie data is included in this email.”
   - No file/image/selfie fields appear in `email.ts`, `purchase.ts`, or `stripe.ts` payloads.

5. **Returning-user checkbox enables legal-name CTA**
   - `Step2Kyc.tsx` renders the checkbox only when a non-empty `legalName` is present.
   - `PurchaseJourney.tsx` disables the `Continue as ${confirmedFullName}` footer CTA while `!identityConfirmed`.
   - Website test `purchase-journey-visual.test.ts` asserts `identityConfirmed` and `disabled: !identityConfirmed`.

6. **Documents and payment remain blocked without verified legal name**
   - `website/src/lib/nameConfirmation.ts:19-24` returns a block reason unless `kycStatus === 'verified'` and `kycVerifiedName` is non-empty.
   - The documents route (`/api/purchase/documents`) and checkout route (`/api/purchase/checkout`) both call `purchaseNameBlockReason` and return 403 if blocked.
   - Engine `openCheckoutSession` requires `account.kycStatus === 'verified'` (`engine/src/lib/purchase.ts`).

### Artifact verification

- All ten `11-2a-*` screenshot files listed in `EVIDENCE.md` exist, are non-empty, and have matching SHA-256 hashes in the `evidence/` directory.
- Screenshot hashes show `desktop-cancelled` and `desktop-unverified` are identical, and `mobile-cancelled` and `mobile-unverified` are identical, consistent with the cancelled state being a restartable reset that presents the same landing view as unverified.

### Provider / manual gate

- The Owner live Stripe Identity document walk is not performed in this run and remains an explicit manual acceptance step after deployment to a review environment. This is recorded in `EVIDENCE.md` and does not affect the mechanical/implementation audit result.

### Verdict

PASS for implementation and mechanical gates — the Slice 2A contract is satisfied, all command gates pass, boundary changes are limited to the Owner-amended plumbing, and no identity images/selfies are stored or emailed.

Slice 2A is **not fully complete** because the Owner live Stripe Identity document walk has not yet been performed and evidenced. Per the Owner verdict rule, I do not issue a “clear to start Slice 3” handoff.

### Required next action

1. Deploy the `sprint-11/2a-kyc-outcomes` branch (commit `b62b6c0`) to a review environment and apply migration `00043`.
2. Owner performs one live Stripe Identity document walk and records the result in `EVIDENCE.md` section `11-2A`.
3. Only after the live walk is evidenced may Slice 3 (documents) begin.

## Round 3 — Focused re-audit of the Slice 2A name-policy correction (`5383028`)

- Status: **PENDING — not run.** This section is the gate for Slice 3. Slice 3 does
  not start until this section records a `PASS`.
- Scope: the focused re-audit of the name-policy correction at `5383028`, against
  the updated schema and production data. It does not re-audit Slice 2A wholesale —
  Round 2 already did that for `b62b6c0`.
- Reason it is required: the name policy changed after Round 2. The contract name
  is now the first name plus the complete surname (`kyc_verified_name`), with
  Stripe's complete verified name retained as `kyc_identity_name`, the audit
  source only. Migration `00044_kyc_identity_name.sql` carries that change and
  has not been audited.

### What this round must verify

1. Migration `00044` is applied on the production pilot and the live schema is at
   `00044`; the `00043` → `00044` migration path is recorded in `EVIDENCE.md`.
2. `kyc_verified_name` is derived from Stripe's verified outputs as first name plus
   complete surname, and `kyc_identity_name` holds the complete Stripe verified
   name — no path writes the signup `full_name` into either column.
3. The name compiled into the PDS/SA and carried by the typed signature is
   `kyc_verified_name`; the signup `full_name` remains the system name only.
4. The engine refuses to compile documents or open checkout without
   `kyc_status = verified` and a non-empty legal name.
5. The command gates re-run clean against `5383028`: `pnpm verify`, the purchase
   fences, the design fences and `just verify-db`.

### Verdict

_PENDING._ No verdict is issued in this file until this round is run.

### Required next action

1. Run the focused re-audit and record the result here, in this section.
2. Record the gate output in `EVIDENCE.md` § `Slice 2A first-and-last name policy correction`.
3. Only on a `PASS` here may Slice 3 (documents) begin. A failure returns to
   Slice 2A.
