# Sprint 11 — Visual alignment

Status: AUDIT PASS — Slice 5 and the Sprint 11 promotion are live; Owner final live review pending.

## Next action

Owner performs the final live visual review of Slice 5 at
`https://www.evolutionstables.nz`. The protected PR, full gate, production
deployment and scripted desktop/mobile token walk are complete. After acceptance,
archive Sprint 11. F1–F3 remain separate required work.

- Separate workstream: the founder visual review is open at
  `../reviews/founder-visual-review.md` — D1/A1 locked, T1–T21 recorded, and an
  execution-readiness brief added 2026-12-10. No code changed. It feeds planning;
  it does not alter this sprint's promotion gate.


## Position in the build

- **Scope source (sprint or BACKLOG row):** `BACKLOG.md` "Deferred to Sprint 11".
- **Depends on:** Owner/auditor acceptance of Slice 1.
- **Feeds:** Slice 4 checkout gate after Owner acceptance of the Slice 3 document reader.

## Current position

- Slice 0 accepted by the Owner and locked (`86be6fd`).
- Slice 1 implementation committed at `08ee746` on branch `sprint-11/slice-1-sheet` (base `86be6fd`).
- The sheet is now one template for all five steps: pinned header, one scrolling pane, pinned footer, one back control, one close control.
- Step 1 is the two-up Price / Your stake card grid, the four-row figure list with its currency as a unit element, and the Syndicate Governance card.
- The page-scale heading, the duplicate Back row and the persistent horse/pricing card are gone.
- Every figure still comes from the engine quote; the reference sheet's stale numbers were not copied.
- `pnpm verify` exit 0 (website 240 tests, engine 490 passed / 1 skipped), design enforcement clean, purchase fences PASS.
- Identity-first side quest committed on `main` at `e759296`: Step 2 is KYC, Step 3
  is documents, and the KYC-verified legal name is the only name compiled into and
  signed on the PDS/SA. The signup `full_name` remains the system name.
- `pnpm verify` passes after the side quest (website 237 tests, engine 492 passed /
  1 skipped).
- Integration branch `sprint-11/integration` merges `main` (`e759296`) and approved
  Slice 1 (`08ee746`) at merge commit `bcebcbb`.
- Full combined gate passes: website 242 tests, engine 492 passed / 1 skipped,
  typecheck, lint, all fences and both builds clean.
- Integrated preview confirms pinned Step 1 sheet, Step 2 KYC with verified legal
  name, Step 3 documents, and no 390px horizontal overflow.
- Independent review remediation committed at `bc5a0f6`: verified accounts with
  no captured legal name can re-run Identity; purchase entry returns to Terms;
  retired confirm-name routing removed from the active purchase entry.
- Review correction: Stripe document verification has no `options[document][name]`
  parameter. First/last names are automatic verified outputs for supported document
  checks; the code retrieves them with `expand[]=verified_outputs`.
- `93bba26` merges the green integration into `main`, adds the complete
  cent-level stake ladder, and sets the temporary `0.01%` Mulan test
  granularity. Production Vercel is `dpl_X1ejSxF3i1MjPCuxtNznFFgQUqub`
  (`syd1`) and Fly Engine is `v33` (`syd`).
- Production Supabase Mulan is `0.01%` min/step with `4.89%` remaining. Only the
  two commercial controls changed; remaining inventory and all other fields are
  unchanged.
- Slice 2A was implemented on `sprint-11/2a-kyc-outcomes` at `b62b6c0` in
  `/home/evo/evolution/engine_v2-worktrees/sprint11-2a`. Migration `00043` was
  applied locally at that point; production came later, as recorded below.
- Slice 2A is live on production. Code `main` at `5383028`; migration
  `00044_kyc_identity_name.sql`; Fly engine `v35` healthy in `syd`. Production
  account: `kyc_status = verified`, `kyc_identity_name = ALEXANDER RICHARD
  BADDELEY` (Stripe audit source), `kyc_verified_name = ALEXANDER BADDELEY`
  (contract name — first name plus complete surname).
- The Owner live Stripe Identity walk passed on production and is recorded in
  `EVIDENCE.md` § Slice 2A.
- Slice 3 is implemented on `sprint-11/3-documents` at `e3b34ac`: the safe screen
  Markdown renderer, compact PDS/SA disclosures, keyboard-scrollable read-to-end
  gate, declarations inside the SA, and name-bound acceptance. The corrective
  commit raises the legal read-bar contrast to `text-legal-ink` and adds a
  regression assertion. `pnpm verify` and axe pass; desktop/mobile captures and
  browser measurements are in `EVIDENCE.md` § `11-3`. The Owner accepted Slice 3
  on 2026-12-09.
- The Slice 3 contract was corrected on 2026-12-09 after an external review of
  `0383f4e`, and the corrections are in `PLAN.md` § Slice 3:
  - The entry gate now says the focused re-audit of `5383028` is PENDING and
    gates Slice 3, and `REVIEW.md` § Round 3 carries the result. The earlier
    wording claimed the re-audit had passed; it had not, and no `REVIEW.md`
    entry existed for `5383028`.
  - PDF/screen parity is removed from Slice 3. The screen renderer is tested and
    reviewed directly; making the delivered PDF preserve the reader's structure
    and punctuation is deferred to the execution-record work. `render-legal-pdf.py`
    remains a separate renderer with a cover page, ordered-list and em-dash
    differences, so no parity claim belongs in this visual slice.
  - The read-to-end mechanism is now one named, testable definition: the
    `.legal-doc` container is focusable and keyboard-scrollable, the sentinel is
    the last child inside it, an `IntersectionObserver` rooted at that container
    unlocks the tick when the sentinel becomes visible, a short document unlocks
    immediately, a changed hash re-locks, and the state is announced through a
    `role="status"` region referenced by `aria-describedby`. The earlier wording
    left the container unnamed and had no reset rule, and the current
    implementation's scroller has no `tabindex`, so a keyboard buyer can never
    reach the tick. PDS and SA use compact summary rows; an inactive panel is
    conditionally rendered or `hidden`/`inert`, so clipped content is never
    keyboard-focusable.
  - `STATE.md` no longer says Slice 2A is local-only at `b62b6c0`; that line
    contradicted the live `5383028` entry below it.
- `website/DESIGN.md` is now identity-first on code `main` at `939188b`: Step 2
  is the identity gate, Step 3 is documents, the eyebrow order is corrected, the
  removed name-edit control is gone, and the remaining step references are aligned.

## Decisions

- Visual pass is executed in six reviewable slices matching Steps 0–5 — Owner direction, 2026-12-08.
- Each slice stops for Owner visual review before the next slice — Owner direction, 2026-12-08.
- Backend, API, schema, legal-content and money-path work requires an explicit Owner decision before it enters a slice — Owner direction, 2026-12-08.
- Sprint 11 supports `subscription_float` only; `upfront` copy remains deferred — Owner ruling, 2026-12-08.
- Codex executes; Claude holds the Owner/planner/auditor role in a separate chat/tab — Owner, 2026-12-08.
- Slice 0 includes narrow `NavBar.tsx` event-mode wiring so `GET STARTED` opens sign-up without changing auth behaviour — execution-plan clarification, 2026-12-08.
- PDS/SA pre-purchase links are deferred because the existing listing projection has no document URLs and adding them would require backend scope — Slice 0 execution decision, 2026-12-08.
- Sprint 10 execution is deferred until after go-live and removed from Sprint 11's critical path — Owner, 2026-12-08.
- Slice 0 accepted and locked by the Owner, 2026-12-08.
- Slice 1 accepted by the Owner after the repaired local walk, 2026-12-08.
- The reference sheet is a style guide with stale data: layout, wording and density are adopted; its figures are not — Owner, 2026-12-08.
- The sheet contract (title, eyebrow labels, one back control, sign out, definite shell height, pane gutters, currency unit, no number roll, Step 1 fine print) is locked in `website/DESIGN.md` — Owner, 2026-12-08.
- `website/tests/listings.test.ts` gained a scoped exemption for the two `status-active` uses DESIGN.md prescribes for the sheet; every other status key stays fenced out — Slice 1 execution decision, 2026-12-08.
- Slice 1 was built in an isolated worktree rather than the shared checkout, because a live agent session was editing the same two purchase files — Slice 1 execution decision, 2026-12-08.
- Owner side quest: swap identity and documents so KYC captures the legal name before document compilation. `full_name` remains the signup/system name; `kyc_verified_name` is the legal contract name. No inline purchase name confirmation remains — Owner, 2026-12-08.
- Owner authorized production deployment and a temporary `0.01%` minimum and
  increment for low-value testing. Restore to `1.00%` minimum and `0.50%`
  increments after testing — Owner, 2026-12-09. Superseded 2026-12-10: Mulan
  remains at `0.01% / 0.01%` as the current Owner-ruled commercial setting.
- Owner ruling, 2026-12-10: keep Mulan at `0.01%` minimum and `0.01%`
  increments. The visual fixture must use the same cent-level controls and
  generate quotes in cents so the first row is `$4` initial / `$1` monthly, not
  `$0`.
- Owner approved planning one additional sprint slice for KYC outcomes: returning
  users confirm the KYC-linked legal name; failed users receive a minimal failure
  screen; the founder receives the lead and Stripe failure reason; manual KYC
  approval is an out-of-band follow-up, not an automatic override — Owner,
  2026-12-09.
- Stripe Identity provider status is authoritative: `processing` is pending,
  `requires_input` is a recoverable check failure with `last_error`, `canceled` is
  restartable rather than fraud, and retries should reuse the retained session and
  its refreshed URL — Stripe Identity guidance checked 2026-12-09.
- Round 2 independent audit (`d748756`) accepts the Slice 2A implementation and
  mechanical gates. Slice 2A remains at `AUDIT PASS`, not `COMPLETE`, until the
  live Identity walk is evidenced — Owner direction, 2026-12-09.
- Owner ruling, 2026-12-09: use the first name plus the complete surname as the
  contract name on the UI, the PDS/SA and the signature; retain Stripe's complete
  verified name as the audit source only. Implemented at `5383028` with migration
  `00044`.
- Owner ruling, 2026-12-09: Slice 3 is a visual slice only. Acceptance is
  recorded at checkout as it is today; no per-document acceptance record, pack
  freeze or legal-text edit enters this slice.
- Owner ruling, 2026-12-09: the execution-record work — accepted bytes equal to
  executed bytes, one immutable acceptance record per document, an executed-PDF
  signatory block rendered from that record, and closing the SA's "Application
  Form" gap — is deferred beyond Sprint 11 and recorded in `PLAN.md` § Deferred
  beyond Sprint 11. Each item needs its own Owner decision before any edit.
- Owner ruling, 2026-12-09: the four NZTR declarations are ticked individually
  and the bulk "Select all" control is removed, so each statutory declaration is
  separately affirmed.
- Owner ruling, 2026-12-09: the buyer does not retype the legal name. Stripe
  Identity verifies it against the identity document, and the KYC-linked name
  compiles into and signs the PDS/SA, so the buyer is never asked to re-enter a
  name that was already verified. `e759296` is not reopened.
- Owner ruling, 2026-12-09: Slice 3 is screen-only. PDF/screen rendering
  equivalence is removed as a Slice 3 gate and recorded as required deferred work
  in `PLAN.md` § Deferred beyond Sprint 11. The deferred pass must cover the
  reader/PDF differences in ordered-list numbering, spaced em dashes, cover and
  contents page treatment, and the PDF renderer's H1 requirement.
- Owner clarification, 2026-12-09: PDS and SA are compact summary rows that open
  and close independently, with only one document open at a time. The four
  declarations remain inside the expanded SA and are not a separate accordion.
  Collapsed content must not be keyboard-focusable.
- Owner direction, 2026-12-09: Slice 4 restores a Stripe payment-provider trust
  signal using the official unmodified Stripe wordmark inside the existing trust
  block. Do not add Stripe purple as a global token or purple UI styling, do not
  claim partnership, and do not restore the legacy shield badge or “256-bit”
  encryption claim.
- Owner direction, 2026-12-09: Slice 4 exposes a support-contact enquiry for
  buyers who have payment trouble, including ready, checkout-error, stalled,
  cancelled and fixture-only declined states. It does not capture card data,
  promise manual or alternative payment, claim a founder notification, or add an
  automatic decline/cancel alert. Those would be separate backend/email work.
- Owner approval, 2026-12-09: Slice 3 is accepted at `e3b34ac`, and the rewritten
  Slice 4 contract is approved. The non-completed-payment panel uses amber,
  `Payment wasn’t completed`, `No payment was taken.`, a footer `Try again`,
  secondary contact and tertiary return to marketplace. Slice 4 is ready to start.
- Slice 4 execution decision, 2026-12-09: `Step4Checkout.tsx` is the only new
  component allowed to name `border-status-pending/40` and `text-status-pending`;
  the listings fence strips exactly those two values for that file and remains
  closed to every other status key.
- Owner direction, 2026-12-09: Slice 5 uses the legacy completion tick as its visual
  reference and puts the ranked Completed exits in the pinned footer. The pair must
  be visible at 390×844 without scrolling and must not duplicate in the body.
- Owner ruling, 2026-12-09: accept the Round 3 WARN for the screen-only Slice 3
  only. F1 (the `00044` backfill and repair record), F2 (the confirmation-path
  test) and F3 (probe-manifest hardening) remain required outside Slice 3.
- Owner direction, 2026-12-09: email signup collects no name. `kyc_verified_name`
  remains the only legal contract name; a Google profile name is display-only and
  MyStable uses a neutral fallback when no display name exists.
- Owner direction, 2026-12-09: sign-in and account creation are always a centred
  overlay over the current screen, never a second `/login` page or a full-screen
  mobile sheet. The Google CTA restores the legacy dark treatment with the official
  four-colour Google mark.
- Owner acceptance, 2026-12-09: Slice 5 is accepted at `a66b444`. The completion
  tick, `You’re in.`, collapsed hash record, footer-owned exits and MyStable
  treatment are approved, including the `website/DESIGN.md` updates at `83a6d26`
  and `6ee7589`. Round 4's `DESIGN.md` traceability WARN is closed by this
  acceptance and the Scope amendment below.
- Cast override, 2026-12-09: Round 4 (Slice 5) was audited by a Codex desktop
  agent in a separate audit session, not by the planned Claude auditor. Recorded
  in `CAST.md` § Slice 5 audit override.
- Focused re-audit of the name-policy correction `5383028`, 2026-12-09:
  implementation WARN, slice completion NOT COMPLETE. The correction's code is
  correct on every path it changed — derivation, both write paths, persistence,
  the compile and signature binding, the refusals, and the diff boundary. The
  one failing claim is that `00044` adds `kyc_identity_name` without a backfill,
  so a row verified under the pre-correction code keeps the middle name in its
  contract name. The single verified production row is correct today and the
  audit confirmed it by direct query; what the record cannot show is what
  repaired it. F1–F3 are carried as Owner-decision items, not Slice 3 scope.
  The independent second-model diff audit (`kimi-k2.7-code`, ten claims) returned
  seven PASS, two WARN and one FAIL; the auditor re-ran every mechanical gate and
  the production check, verified each non-PASS claim against the code, and
  corrected the model's assertion about live production state — its proposed data
  mutation would have degraded a correct row.
- Slice 5 independent audit, Round 4 (`REVIEW.md`): implementation PASS, slice
  NOT COMPLETE pending Owner acceptance. The `DESIGN.md` authority update was a
  record-traceability WARN; the signed-in settling/MyStable states were covered
  by recorded captures and component tests rather than a fresh audit run; the
  branch was 5 ahead / 13 behind `main`.
- The Owner accepted Slice 5 at `a66b444` on 2026-12-09. The design-authority
  amendment is recorded in § Scope amendments; promotion review remains.


## Scope amendments

- Slice 2A boundary amendment accepted by the Owner, 2026-12-09. The following
  files are allowed only for the stated plumbing/documentation:
  `website/src/lib/mystable.ts` and the two marketplace route pages for carrying
  `kyc_failure_notified_at`; `engine/OPERATIONS.md` for the fifth email kind;
  `scripts/assert-email-fences.sh`, `scripts/verify-db.sh` and
  `scripts/probe-00043.sql` for the five-kind/schema-00043 gates; and
  `website/tests/auth-entry.test.ts` plus `website/tests/name-model.test.ts` for
  the schema expectation. MyStable UI, marketplace behaviour and every other
  out-of-bounds surface remain excluded.
- Name-policy correction boundary amendment accepted by the Owner, 2026-12-09,
  under the Owner ruling recorded in § Decisions. The correction at `5383028`
  changes which name is the contract name, so it needs a file set of its own.
  Allowed only for that correction:
  `supabase/migrations/00044_kyc_identity_name.sql` for the new column;
  `engine/src/lib/stripe.ts` for deriving the first-name-plus-complete-surname
  contract name from Stripe's verified outputs while keeping the complete
  verified name as the audit source; `engine/src/lib/purchase.ts`,
  `engine/src/lib/purchaseStore.ts` and `engine/src/lib/purchaseStoreSupabase.ts`
  for reading and writing the two name fields;
  `scripts/probe-00044.sql` and `scripts/verify-db.sh` for the schema-`00044`
  gate; and `engine/tests/stripe-webhook.test.ts`, `engine/tests/email.test.ts`,
  `website/tests/auth-entry.test.ts` and `website/tests/name-model.test.ts` for
  the schema expectation and the name split. The name policy itself, legal
  templates, document compilation, pricing, checkout, payment, settlement and
  MyStable remain excluded.
- Slice 5 design-authority amendment accepted by the Owner, 2026-12-09:
  `website/DESIGN.md` may record the approved Step 5 composition (`83a6d26`,
  `6ee7589`) — legacy completion tick, footer-owned ranked exits, collapsed hash
  record, no MyStable before settlement. No other design token or rule changed.


## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Evidence: `EVIDENCE.md`
- Screenshots: `evidence/11-0-*.png`, `evidence/11-1-*.png`, `evidence/11-2a-*.png`

## Blockers

- Slice 2A is live on production at `www.evolutionstables.nz`; migrations `00043`
  and `00044` are applied to the production Supabase pilot and Fly engine `v35` is
  healthy.
- Owner live Stripe Identity walk passed: production account is `verified` and
  Stripe returned the legal name. The name policy is settled and implemented, and
  the production row carries the correct split — contract name
  `ALEXANDER BADDELEY`, audit source `ALEXANDER RICHARD BADDELEY`, signup name
  `Alex Baddeley`.
- The focused re-audit of `5383028` is **run** (`REVIEW.md` § Round 3):
  implementation WARN, slice completion NOT COMPLETE. Three findings are open,
  and each needs its own Owner decision rather than Slice 3 scope:
  - **F1** — `00044` has no backfill, so an account verified before the
    correction keeps the middle name in its contract name and has no audit
    source. No production row is in that state today, but the record does not
    say what repaired the one affected row. Schema and data work.
  - **F2** — the identity-confirmation write path
    (`engine/src/lib/purchase.ts:449-471`) has no test for a multi-token first
    name, and its fallback is untested. Engine test work;
    `engine/tests/purchase.test.ts` is not in the recorded scope amendment.
  - **F3** — `scripts/verify-db.sh` discovers probes by glob, so a migration can
    land without a probe and the gate stays green. Gate hardening.
- The `website/DESIGN.md` identity-first amendment is merged to `main` at
  `939188b`; Slice 3 was implemented against that authority.
- The Round 3 WARN is accepted for screen-only Slice 3 by Owner ruling. F1–F3
  remain open required work; acceptance does not complete Slice 2A.
- Slice 3 is live on production at code `main` `e3b34ac`, Vercel
  `dpl_9Ba8EAUtKFFF8BieiZgSzPQCS5sZ`, aliased to `www.evolutionstables.nz`.
  The Owner accepted Slice 3 on 2026-12-09.
- Slice 4 is live on production at code `main` `6987be3`, Vercel
  `dpl_9K5SzEukkmVAdXQJVC9szCNVD7ph`, aliased to `www.evolutionstables.nz`: centered
  commitment gate, official Stripe provider wordmark, footer-owned Pay/Try again,
  amber non-completed-payment recovery, support and marketplace exits. `pnpm verify`
  and axe pass; all 12 state captures and provenance are in `EVIDENCE.md` § `11-4`.
- Slice 5 is accepted by the Owner at `a66b444` and promoted through PR #5.
  Merge commit `1562681` is live on `main`; Vercel
  `dpl_6fvcQwJFAkV5GQruHrSaBABVFKBM` is Ready and aliased.
- Production token walk passed on desktop 1280×900 and mobile 390×844: terms,
  pending identity, `Pay $4`, complete footer exits, exception, and MyStable all
  returned 200 with no page errors or horizontal overflow. The remaining gate is
  the Owner's final live visual acceptance.
- Auth-entry side quest is live on production at code `main` `a379af0`, Vercel
  `dpl_As1taK4m7wSvPToqi5rJ6JRKANe1`, aliased to `www.evolutionstables.nz`.
  Email signup no longer collects a name; account entry is one centred global
  overlay; Google uses the approved four-colour mark. `pnpm verify` exits 0 and
  live desktop/mobile overlay checks pass.
- Slice 5 is implemented on `sprint-11/5-confirm-mystable` at `a66b444`: legacy
  completion tick, `You’re in.`, collapsed hash record, footer-owned ranked exits,
  no MyStable before settlement, and MyStable identity-attention/primary-action
  treatment. `pnpm verify` and axe pass; all eight captures are in `EVIDENCE.md`
  § `11-5`. The Owner accepted it on 2026-12-09.
- Mulan is live at the Owner-ruled `0.01% / 0.01%`; production quote at the first
  step returns `$4` initial / `$1` monthly. No rollback to `1.00% / 0.50%` is
  pending.
- The Step 3 hash shown to the buyer is the preview pack's hash, whose contract id
  still reads `DRAFT — NOT ASSIGNED`; it does not equal the executed hash shown at
  Step 5. This is owned and deferred to the execution-record work, and the reader
  must not present the preview hash as the hash of the sale.
