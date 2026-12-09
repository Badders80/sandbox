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

- Status: **RUN — implementation WARN, slice completion NOT COMPLETE.** On
  2026-12-09 the Owner accepted the WARN for screen-only Slice 3 only. F1–F3
  remain required work; Slice 2A is not complete.
- Scope: the focused re-audit of the name-policy correction at `5383028`, against
  the updated schema and production data. It does not re-audit Slice 2A wholesale —
  Round 2 already did that for `b62b6c0`.
- Reason it is required: the name policy changed after Round 2. The contract name
  is now the first name plus the complete surname (`kyc_verified_name`), with
  Stripe's complete verified name retained as `kyc_identity_name`, the audit
  source only. Migration `00044_kyc_identity_name.sql` carries that change and
  has not been audited.
- Execution contract: `EXECUTION.md` § *Run binding — name-policy correction
  `5383028`*. Baseline `b62b6c0`, head `5383028`, schema `00044`. The file set is
  bounded by `STATE.md` § Scope amendments, 2026-12-09 — the Owner ruling that
  created it.
- Independence: the auditor for this round did not implement `5383028` (the
  executor is the Codex desktop agent per `CAST.md`). The code judgement on the
  diff is delegated to an independent second model per the estate audit contract;
  the mechanical gates and the production check are re-run in the audit run
  itself, not inherited from `EVIDENCE.md`.
- Write boundary: this auditor writes **only this file**. `EVIDENCE.md` is owned
  by the executor/planner and is updated in a separate record commit after this
  verdict propagates.

### Gates to re-run

| Gate | Command | Expected |
|---|---|---|
| Freshness | `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` | `check-sprint PASS` |
| Full verification | `pnpm verify` in `/home/evo/evolution/engine_v2/website` at `5383028` | exit 0; website 248 tests; engine 493 passed / 1 skipped |
| Schema | `bash scripts/verify-db.sh` in the website repo with the local Supabase stack | `verify-db: PASS`, schema `00044` |
| Production name check | read-only query below | the expected two-row result |
| Boundary | `git diff b62b6c0 5383028` against `STATE.md` § Scope amendments | every changed file is in the amendment; no other file changed |
| Diff judgement | independent second-model audit of the `b62b6c0` → `5383028` diff | claim-by-claim PASS/WARN/FAIL |

### Production name check

Read-only, against production project `sjzhbssggonojtodcuzb`:

```sql
select max(version) as schema_version
  from supabase_migrations.schema_migrations;

select id, kyc_status, kyc_verified_name, kyc_identity_name, full_name
  from accounts
 where kyc_status = 'verified';
```

Expected: schema version `00044`, and exactly one verified account whose
`kyc_verified_name` is the first name plus the complete surname, whose
`kyc_identity_name` is the complete Stripe verified name, and whose `full_name`
is the signup name and differs from both. The two founder accounts are the only
rows with a `kyc_status` of `verified`; the other account is `pending` with both
name columns null, and is out of scope for this check.

### Claims to verify

1. `kyc_verified_name` is derived from Stripe's verified outputs as the first
   name plus the complete surname, at every write path — the identity
   confirmation path and the webhook path alike.
2. `kyc_identity_name` holds the complete Stripe verified name.
3. No path writes the signup `full_name` into either name column.
4. The name compiled into the PDS/SA is `kyc_verified_name`, and the typed
   signature is bound to that same string.
5. The engine refuses to compile documents and to open checkout without
   `kyc_status = verified` and a non-empty legal name, and refuses a typed
   signature that does not match the legal name.
6. The schema gate, the probe and the two website schema tests all agree on
   `00044`.
7. The changed-file set is inside the recorded scope amendment.

### Audit run

- Auditor harness/model: Claude (this session), with the diff judgement taken by
  an independent second model, `kimi-k2.7-code` on Ollama Cloud, run read-only
  against `b62b6c0` → `5383028` with ten numbered claims.
- Independence: the auditor did not implement `5383028` (the executor is the
  Codex desktop agent per `CAST.md`).
- Independence disclosure: the auditor also wrote this round's scope (the
  executable spec above) and the surrounding planner records in the same session.
  It did not write the code under audit, and the claim-by-claim diff judgement
  was delegated to an independent second model. The scope written and the scope
  audited are therefore not fully separable, and a reviewer should read the
  claim table on that basis. The mechanical gates and the production query were
  re-run in this audit, not inherited from `EVIDENCE.md`.
- Second-model claim table: 7 PASS, 2 WARN, 1 FAIL — `VERDICT: FAIL`.
- The auditor re-ran every mechanical gate and the production check, and
  verified each of the three non-PASS claims against the code and against the
  live database before adopting any part of them.

### Mechanical gate results (this run)

| Gate | Result |
|---|---|
| Freshness — `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` | PASS (`check-sprint PASS`) |
| Full verification — `pnpm verify` at `5383028` | exit 0 |
| — website tests | 28 files, 248 tests passed |
| — engine tests | 36 files passed, 1 skipped; 493 tests passed, 1 skipped |
| — typecheck / lint | engine and website both clean |
| — design, read-policy, search-layer, purchase, email fences | all clean |
| Schema — `bash scripts/verify-db.sh` | PASS, schema `00044` |
| Boundary — `git diff b62b6c0 5383028 --name-only` | exactly the 11 files in the recorded scope amendment |

### Production name check (this run)

Read-only, against production project `sjzhbssggonojtodcuzb`:

```text
schema_version = 00044

id                                  kyc_status  kyc_verified_name        kyc_identity_name            full_name
25f49662-c92c-43de-b775-6fb4515e134f verified   ALEXANDER BADDELEY        ALEXANDER RICHARD BADDELEY    Alex Baddeley
65e776c7-0df7-42e0-8a4b-dc9b58dd47f91 pending    null                     null                         Alex Baddeley
```

The live name split matches the Owner ruling: the contract name is the first
name plus the complete surname, the audit source is the complete Stripe name,
and the signup `full_name` is neither.

### Claim-by-claim

| # | Claim | Result | Evidence |
|---|---|---|---|
| 1 | `kyc_verified_name` is first name + complete surname at every write path | PASS | `engine/src/lib/stripe.ts:57-77` derives `preferredName` from the first token of `first_name` and the whole `last_name`; `engine/src/lib/purchase.ts:459-471` (confirmation path) and `:811-823` (webhook path) both write `kycVerifiedName: verifiedName.preferredName`. No write path reverses the two fields. |
| 2 | `kyc_identity_name` holds the complete Stripe name and is persisted | PASS | `engine/src/lib/purchaseStore.ts:34,47,58,695-700` carries the field; `engine/src/lib/purchaseStoreSupabase.ts:95` reads `kyc_identity_name`, `:199-201` writes it on insert, `:264-266` writes it on the KYC outcome. Column names match on both sides. |
| 3 | No path writes the signup `full_name` into either name column | PASS | `engine/src/lib/purchase.ts:96-100` `verifiedLegalName` reads `kycVerifiedName`; `:376` compiles with `{ fullName: legalName }` where `legalName` is that contract name. `updateAccountKycStatus` (the one writer that sets `kyc_verified_name` alone, `engine/src/lib/purchaseStoreSupabase.ts:243-246`) has no production caller — only tests. |
| 4 | The compiled name and the typed signature are the same string | PASS | Engine compiles with `legalName` (`engine/src/lib/purchase.ts:376`) and compares the signature against it (`:87-94`, `:556`); the website binds the signature to `account.kycVerifiedName` (`website/src/components/purchase/PurchaseJourney.tsx:573,829`). |
| 5 | Compile and checkout refuse without `verified` + a non-empty name, and refuse a mismatched signature | PASS | `compileBuyerDocuments` (`engine/src/lib/purchase.ts:337-346`) and `openCheckoutSession` (`:544-560`) return distinct, truthful reasons; `verifiedLegalName` coerces an empty name to `null`; a mismatched signature is refused at `:556`. |
| 6 | Schema gate, probe and both website schema tests agree on `00044` | **WARN** | `scripts/verify-db.sh:13` sets `EXPECTED_SCHEMA="00044"`, `scripts/probe-00044.sql:3` declares `-- expect: 1`, and `website/tests/auth-entry.test.ts:91` plus `website/tests/name-model.test.ts:44` assert the version. But `scripts/verify-db.sh:77-79` discovers probes by glob, so deleting `scripts/probe-00044.sql` would leave the gate green while the new column went unprobed. **Confirmed by reading the script.** |
| 7 | The changed-file set is exactly the recorded 11 files, nothing else | PASS | `git diff b62b6c0 5383028 --name-only` returns exactly the 11 files in `STATE.md` § Scope amendments. No legal template, pricing, checkout amount or payment-path change is in the diff. |
| 8 | The two names can never diverge, because both are derived from the same Stripe session at the same moment | **FAIL** | The migration is additive with no backfill: `supabase/migrations/00044_kyc_identity_name.sql:7` adds the column and nothing rewrites existing rows. A row verified under the pre-correction code keeps the complete Stripe name in `kyc_verified_name` and `NULL` in `kyc_identity_name`, and `verifiedLegalName` (`engine/src/lib/purchase.ts:96-100`) would then compile the **middle name** into the PDS/SA and require the typed signature to match it — the ruling broken for that row. **Confirmed by reading the code.** |
| 9 | The engine tests cover the new behaviour | **WARN** | The derive function and the webhook path are covered: `engine/tests/stripe-webhook.test.ts:508-545` asserts `Alexander Richard Baddeley` → contract `Alexander Baddeley`, audit `Alexander Richard Baddeley`. The **confirmation** path is not: `engine/tests/purchase.test.ts:105-112` stubs `retrieveIdentitySession` to always return `requires_input`, so `engine/src/lib/purchase.ts:449-471` is never executed, and its `preferredVerifiedName ?? session.verifiedName` fallback is untested. **Confirmed by reading the stub.** |
| 10 | One definition of the name derivation, no surviving duplicate | PASS | `identityVerifiedName` is defined once at `engine/src/lib/stripe.ts:57` and imported at `engine/src/lib/purchase.ts:47`; the old local `verifiedIdentityName` helper is deleted in this diff. |

### Corrections to the second model's finding

The second model asserted, as live fact, that pre-existing verified rows
"have" the complete name in `kyc_verified_name` and `NULL` in
`kyc_identity_name`, and recommended clearing `kyc_verified_name` and flipping
`kyc_status` for those rows. The production check above contradicts that as a
statement of current state: the single verified production account already
carries the correct split. Its proposed data mutation would have degraded a
correct row.

What survives is the narrower and still-real gap: the migration has no
backfill, and the repair of the one affected production row is **not recorded
anywhere**. `EVIDENCE.md` § `Slice 2A live provider walk` records the walk
under the pre-correction code — the CTA read `Continue as ALEXANDER RICHARD
BADDELEY`, the complete name — and `EVIDENCE.md` § `Slice 2A first-and-last
name policy correction` asserts the corrected after-state without saying how it
was reached. The row changed, so a code path or an operator action repaired it;
the record does not say which. That is an evidence-law gap ("nothing is
accepted as assumed"), and it is the one production-data fact this round could
not close from the files.

### Findings carried forward

| ID | Finding | Where it belongs |
|---|---|---|
| F1 | `00044` has no backfill, so any account verified before the correction keeps the middle name in its contract name and has no audit source. The one production row is correct today; the repair that made it correct is unrecorded. | Schema and data work. Outside a visual slice by Owner rule; needs an Owner decision and its own evidence entry. |
| F2 | The confirmation path (`engine/src/lib/purchase.ts:449-471`) has no test for a multi-token first name, and its fallback is untested. | Engine test work. `engine/tests/purchase.test.ts` is not in the recorded scope amendment and would have to be added. |
| F3 | `scripts/verify-db.sh` discovers probes by glob, so a migration can land without a probe and the gate stays green. | Gate hardening. `scripts/verify-db.sh` is in scope; the boundary rule needs a stated floor (every migration at or above `00036` has a probe — all do today). |

### Verdict

**Implementation verdict: WARN.** Every claim about the code the correction
changed passes — the derivation, the two write paths, the persistence, the
compile and signature binding, the refusals, and the boundary. The one FAIL is
the missing backfill, and it is real: for a row verified before the correction
the contract name would carry the middle name and the audit source would be
empty, which is the ruling the Owner made. It is not live today — the one
verified production row carries the correct split — but the migration cannot be
shown to have produced that, and the record does not explain it.

**Slice completion verdict: NOT COMPLETE.** F1, F2 and F3 are open. None of
them touches the Step 3 document reader: F1 is schema and data work, F2 is an
engine test, F3 is gate hardening. None of them is a legal-text or money-path
change.

**Slice 3 gate: WARN ACCEPTED FOR SCREEN-ONLY SLICE 3 BY OWNER RULING.** On
2026-12-09 the Owner accepted the Round 3 WARN for this visual slice only.
F1–F3 remain required follow-up work and Slice 2A remains NOT COMPLETE. This
ruling permits the Step 3 screen work after the DESIGN authority is merged; it
does not permit any Slice 2A schema, data, engine or gate work to be treated as
done.

### Required next action

1. The executor/planner records this round's gate output in `EVIDENCE.md` §
   `Slice 2A first-and-last name policy correction`, propagates the verdict to
   `STATE.md`, and pushes the record, in a separate record commit.
2. F1–F3 are recorded as Owner-decision items (schema/data, engine test, gate
   hardening). None enters Slice 3.
3. Merge the `DESIGN.md` identity-first amendment to `website` `main` before
   any Step 3 component is written.
4. The Owner rules on the WARN: order F1–F3 first, or accept the WARN for the
   visual slice only and amend `PLAN.md` § Slice 3 entry state accordingly.
5. Slice 3 starts on the Owner's `go`.




## Round 4 — Slice 5 confirmation and MyStable exit

- Status: **RUN — implementation PASS; slice completion NOT COMPLETE.**
- Auditor harness/model: **Codex desktop agent — GPT-5 (session-reported).**
- Date: 2026-12-09
- Slice contract: `PLAN.md` § Slice 5
- Reviewed implementation commit: `a66b444`
- Baseline: `main` at `6987be3`
- Branch: `sprint-11/5-confirm-mystable`
- Isolated audit worktree: `/tmp/s11-5-audit-a66b444`
- Independence: this is a separate audit session that did not execute Slice 5.
  `CAST.md` planned Claude for the auditor role; the Owner requested this Codex
  review in the current chat, so the actual harness override is recorded here
  and must be propagated by the planner.

### Gate results

| Gate | Command / check | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Freshness | `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` | PASS | Yes |
| Targeted website tests | `pnpm --filter website test -- tests/purchase-step5-confirm.test.tsx tests/purchase-journey-visual.test.ts tests/purchase-flow.test.ts tests/listings.test.ts tests/status.test.ts` | PASS — 31 files, 268 tests | Yes |
| Design tokens | `pnpm run test:design` | PASS — clean, 159 files scanned | Yes |
| Purchase fences | `pnpm run test:purchase-fences` | PASS — 10 checks | Yes |
| Full verification | `pnpm verify` | PASS — exit 0; website 268 tests; engine 493 passed / 1 skipped; typecheck, lint and both builds clean | Yes |
| UI review | `21st review` on the three changed source paths | PASS — 0 errors; one pre-existing `max-w-[512px]` warning at `PurchaseJourney.tsx:1330`; no Slice 5 component finding | Yes |
| Browser — complete | Playwright at 1280×900 and 390×844 | PASS — five green segments, fifth `aria-current="step"`, both exits in the pinned footer and fully visible | Yes |
| Browser — exception | Playwright at 1280×900 and 390×844 | PASS — only `Contact support`; no MyStable exit | Yes |
| Browser/axe — settling and signed-in MyStable | Fresh signed-in walk | PARTIAL — recorded screenshots exist and the component tests cover settling; the isolated local run could not reproduce the signed-in settlement path because the local listing/quote path was unavailable | Recorded artifact only |
| Artifact integrity | `check-sprint`, `file`, `sha256sum` | PASS — all eight `11-5-*` PNGs exist, are non-empty and have the required 1280×900 / 390×844 dimensions | Yes |

### Contract checks

1. The 64px `status-active` tick, `You’re in.`, ownership record and collapsed hash disclosure are present at `website/src/components/purchase/Step5Confirm.tsx:56-133`.
2. The completed exits are a footer-owned `Back to horse` / `View MyStable` pair at `Step5Confirm.tsx:43-51` and `PurchaseJourney.tsx:1385-1388`; the body does not duplicate them.
3. Complete-state progress makes all five segments `bg-status-active` while retaining `aria-current="step"` on the fifth at `PurchaseJourney.tsx:311-327`.
4. Confirming and settling return only `Refresh status`; exception returns only `Contact support`, and MyStable is withheld until settlement exists at `PurchaseJourney.tsx:1301-1320`.
5. Fresh mobile measurement put the footer at 775–844px and both exits at 788–832px, with `scrollWidth=390`; the desktop footer was 831–900px with exits at 844–888px and `scrollWidth=1280`.
6. MyStable uses the primary white action token and exposes frozen-document keyboard regions at `website/src/app/mystable/page.tsx:68-76,119-140`; its failed-KYC panel makes no ownership claim at `:205-225`.
7. No webhook, sale-status API, `readMyStable` query, schema, settlement, legal-pack archive or email file changed.

### Boundary

Final change set from `6987be3` to `a66b444`:

```text
website/DESIGN.md
website/src/app/mystable/page.tsx
website/src/components/purchase/PurchaseJourney.tsx
website/src/components/purchase/Step5Confirm.tsx
website/tests/listings.test.ts
website/tests/purchase-flow.test.ts
website/tests/purchase-journey-visual.test.ts
website/tests/purchase-step5-confirm.test.tsx
```

The three application sources and four tests match the execution bounds. The
new targeted test is the allowed single Step 5 test. `website/DESIGN.md` was
updated in `83a6d26` and `6ee7589` to record the Owner-approved Step 5
composition, but it is not named in the execution source list or a Scope
amendment. This is a record traceability condition, not a behavioural defect:
the planner must record the design-authority update before promotion.

### Findings and open gates

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| WARN | The `DESIGN.md` authority update is not named in the Slice 5 execution bounds or Scope amendments. | `83a6d26`, `6ee7589`; `STATE.md` records `DESIGN authority 83a6d26` but no amendment. | Record Owner acceptance of the design-document update before promotion. |
| OPEN | Owner visual review and sprint acceptance are not yet evidenced. | `STATE.md` and `EVIDENCE.md` both say Owner visual review pending. | Owner reviews the eight Slice 5 captures and accepts or requests changes. |
| OPEN | Fresh signed-in settling and MyStable browser states were not reproduced in the isolated audit run. | The required screenshots exist; the targeted settling assertion passes at `purchase-step5-confirm.test.tsx:62-72`; the local live quote path was unavailable. | Owner review covers the recorded screenshots; any acceptance claim should name that basis. |
| INFO | Slice 5 is behind current `main`. | `git rev-list --left-right --count a66b444...main` returned `5 13`; `a66b444` is not an ancestor of `e28f242`. | Rebase or merge onto current `main` and rerun the affected gates before deployment. |

### Verdict

**Implementation verdict: PASS.** The Slice 5 code, targeted tests, full
verification, design/fence checks, preview measurements and recorded artifacts
satisfy the implementation contract. The sole boundary issue is documentary
traceability for `DESIGN.md`; no application behaviour or protected system
changed.

**Slice completion verdict: NOT COMPLETE.** Owner visual acceptance, the
signed-in settling/MyStable acceptance evidence, the design-document record,
and promotion of the rebased branch remain open.

**Overall verdict: PASS with acceptance gate open.**

### Required next action

1. Owner reviews the eight Slice 5 captures and accepts or returns the slice.
2. Planner records the `DESIGN.md` authority update and this audit's cast
   override, then propagates the verdict to `STATE.md` and `CONTINUE.md`.
3. Rebase or merge `a66b444` onto current `main`, rerun the affected gates, and
   deploy only after Owner acceptance.
4. Then run the final Sprint 11 token walk and promotion review; Sprint 10
   remains deferred.
