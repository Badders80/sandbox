# Sprint 11 — Visual alignment

Scope source: `BACKLOG.md` "Deferred to Sprint 11". Code repo:
`/home/evo/evolution/engine_v2/website`. Record repo: `/home/evo/sandbox/mvp`.

## Goal

Re-compose the live V2 purchase experience so Steps 0–5 match the visual language
of the landing page and marketplace, using the legacy modal and HTML prototype only
as layout and pacing references. The purchase transaction, legal content and money
path remain unchanged.

## Source inputs

- `sessions/sprints/reviews/purchase-flow-three-way-audit.md` supplies the
  three-way gap analysis, protected V2 mechanics, per-step drift and exact source
  references used by the slice contracts.
- `sessions/sprints/reviews/purchase-flow-simplest-update-path.md` supplies the
  re-compose-in-place sequence, zero-backend-risk boundary and the detailed Step 2
  correction that defines the current slice order.
- `website/DESIGN.md` §§7–8 and Rules 28–31 are the visual authority. The legacy
  modal and HTML prototype remain composition references only.
- Stripe Identity outcome guidance, checked 2026-12-09:
  `https://docs.stripe.com/identity/handle-verification-outcomes` and
  `https://docs.stripe.com/identity/verification-sessions`. `requires_input` is a
  recoverable check failure with `last_error.code` and `last_error.reason`;
  `processing` remains pending; `canceled` is not a failed identity check; and a
  retry uses the retained VerificationSession and a freshly retrieved URL.

## Authority and boundaries

- `website/DESIGN.md` §7–§8 and Rules 28–31 are the visual authority. The locked
  purchase-sheet amendment is commit `245a65e`; the sheet contract every step
  inherits (title, eyebrow labels, one back control, definite shell height, pane
  gutters, currency unit, Step 1 fine print) is the amendment Slice 1 carries at
  `08ee746`.
- V2 remains the behavioural authority: engine quote, KYC legal-name capture,
  legal-pack compilation, URL and session state, checkout and settlement.
- Owner side quest, 2026-12-08: purchase order is Terms → Identity → Documents →
  Payment → Confirmation. `accounts.full_name` remains the signup/system name;
  `accounts.kyc_verified_name` is the only legal name used to compile and sign the
  PDS/SA.
- Allowed changes are component composition, CSS classes using existing tokens,
  client-only presentation state and tests that assert the new composition.
- No API route, engine, database, migration, provider, legal-template, pricing or
  money-path change is allowed without an explicit Owner decision recorded in
  `STATE.md` before the edit.
- Do not port legacy or HTML implementation. Do not copy its data, palette,
  typography, radii, shadows or timings.
- Owner ruling, 2026-12-08: Sprint 11 supports the `subscription_float` payment
  model only. The `upfront` public-copy branch is deferred and must not be added
  to any slice. Current Mulan `subscription_float` copy remains authoritative and
  truthful.
- Owner scope expansion, 2026-12-09: add Slice 2A for KYC outcome completion and
  founder lead alerts. This is the only approved exception to the visual-only
  boundary in this sprint; it may change the identity API/webhook, account KYC
  persistence, transactional email and Step 2 presentation. Documents, pricing,
  checkout and settlement remain out of bounds.

## Step-by-step review model

Execute one slice at a time in this order: 0 → 1 → 2 → 2A → 3 → 4 → 5. Each slice
ends with desktop and 390px captures, current gate output, an implementation
commit and an updated `STATE.md`. Stop there for Owner review before the next
slice. Step 2 is the identity gate that settles the legal name before the pack
exists; Slice 2A completes its provider outcomes and lead capture before
Documents.

If a slice exposes a required backend or data change, stop, record the exact
dependency in `STATE.md`, and report it to the Owner. Do not solve it inside this
sprint.

## Common gates

Run these in `/home/evo/evolution/engine_v2/website` for every slice:

- The slice's targeted tests with `pnpm --filter website test -- <test paths>` → exit 0.
- `pnpm run test:design` → clean token result.
- `pnpm run test:purchase-fences` → PASS.
- `pnpm verify` before slice handoff → exit 0.
- `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` in
  `/home/evo/sandbox/mvp` → PASS.
- Capture the named 1280×900 desktop and 390×844 mobile screenshots in this
  sprint's `evidence/` directory. A screenshot is evidence only when it was taken
  from the implementation commit under review.

## Slice 0 — Horse page and entry gate

- Serves: Step 0 visual alignment and the listed `EntryGateModal` entry defect.
- Entry state: code `main` at `245a65e` or later; design token gate clean; no Sprint
  10 dependency.
- Build: `website/src/components/HorseConversion.tsx`,
  `website/src/components/auth/EntryGateModal.tsx`,
  `website/src/components/NavBar.tsx`, and the minimum existing wiring in
  `website/src/components/purchase/PurchaseModalTrigger.tsx` or the horse page.
  Align the rail with the DESIGN.md sticky offer composition, use the bevel shadow,
  restore PDS/SA trust links from existing listing/document data when available,
  and make the `GET STARTED` path open account creation while returning entry
  paths retain sign-in. NavBar changes are limited to carrying the requested entry
  mode to the existing dialog. Tests may update
  `website/tests/purchase-modal.test.ts`, `website/tests/auth-entry.test.ts` and
  `website/tests/entry-gate.test.ts`.
- Pass condition: the horse rail reads as the same product as marketplace/landing;
  the primary CTA is white solid; new-buyer entry opens sign-up; signed-in purchase
  entry still goes directly to the journey; no auth or data mutation changes.
- Gates: common gates plus targeted purchase-modal and auth-entry tests; Step 0
  desktop/mobile captures; capture the entry gate in sign-up mode.
- Evidence artifact: `EVIDENCE.md` section `11-0` with commit SHA, command output
  and `evidence/11-0-desktop.png`, `evidence/11-0-mobile.png`,
  `evidence/11-0-entry-signup.png`.
- Manual or external step: Owner visual review after the slice. If PDS/SA link data
  is absent from the live listing projection, stop and report the dependency;
  do not add a backend field in this sprint.
- Out of bounds: authentication logic, account schema, document APIs, purchase
  shell, Steps 1–5, other horse-page layout.
- Hands to next slice: stable horse-page triggers and entry-gate states for the
  sheet refactor.

## Slice 1 — Pinned sheet and Step 1 terms

- Serves: shared modal anatomy and Step 1 terms composition.
- Entry state: Slice 0 accepted by the Owner and committed with current evidence.
- Build: `website/src/components/purchase/PurchaseModalTrigger.tsx`,
  `PurchaseJourney.tsx`, `Step1Terms.tsx` and `purchaseUi.tsx` where needed.
  Implement the pinned `m-head` / scrolling pane / `m-foot` sheet, compact header,
  5-segment progress track and one primary footer CTA. Remove the page-scale
  heading, duplicate Back control and persistent `PurchaseSummary` from Steps 2–5.
  Recompose Step 1 as the 2-up Price/Your stake cards, accessible steppers, four-row
  summary and governance card. Update `website/tests/purchase-modal.test.ts` and
  `website/tests/purchase-journey-visual.test.ts` for the new composition.
- Pass condition: only the pane scrolls; header and footer stay pinned on desktop
  and 390px; Stage 1 content fits the intended density; the footer owns one primary
  action; V2 navigation, quote selection and URL state behave unchanged.
- Gates: common gates plus targeted modal/journey tests; Step 1 desktop/mobile
  captures; open/close and long-content containment check.
- Evidence artifact: `EVIDENCE.md` section `11-1` with commit SHA, command output
  and `evidence/11-1-desktop.png`, `evidence/11-1-mobile.png`.
- Manual or external step: Owner visual review after the slice. The Owner has
  ruled that `upfront` stays deferred; preserve the existing
  `subscription_float` copy and add no `upfront` branch, wording or payment-state
  behaviour.
- Out of bounds: Step 2 identity behaviour, Step 3–5 internals, API calls,
  settlement state, pricing formulas.
- Hands to next slice: a stable sheet whose body pane can host the Step 2 identity
  gate.

## Slice 2 — Identity gate

- Serves: Step 2 identity presentation, legal-name capture and failed-KYC recovery.
- Entry state: Slice 1 accepted by the Owner and committed with current evidence;
  side-quest identity-first implementation `e759296` integrated.
- Build: `Step2Kyc.tsx` plus the Step 2 action/exit wiring in `PurchaseJourney.tsx`.
  Use the centered gate and compact raised summary card; remove marketplace
  `StatusBadge` from KYC; use amber `status-pending` for failure; expose Contact and
  Back exits; keep the single primary identity action in the sheet footer. Show the
  KYC-verified legal name in the verified state. Do not add a QR dependency in this
  slice; omit QR if no compatible utility exists. Update
  `purchase-journey-visual.test.ts`.
- Pass condition: landing, pending, verified and failed states are visually distinct
  without red blame; verified identity shows the legal name that Step 3 will use;
  failed KYC offers calm recovery; no listing badges appear; identity polling,
  return URL and provider handoff remain unchanged.
- Gates: common gates plus targeted journey tests; captures of landing, pending,
  verified and failed states at desktop and 390px.
- Evidence artifact: `EVIDENCE.md` section `11-2` with commit SHA, command output
  and `evidence/11-2-{desktop,mobile}-{landing,pending,verified,failed}.png`.
- Manual or external step: Owner visual review. Any provider/API change needed to
  support the desired state stops the slice and is reported.
- Out of bounds: Stripe Identity route/webhook/provider logic, auth, payment,
  documents and later steps.
- Hands to next slice: a stable, calm identity gate with the verified legal name
  available to the document compiler.

## Slice 2A — KYC outcome completion and founder lead alert

- Status: PLANNED — Owner `go` required. No implementation has started.
- Serves: complete Step 2 KYC outcome matrix for new, returning, pending,
  recoverable-failure and abandoned users, while ensuring a potential investor is
  never lost silently.
- Entry state: production `main` at `93bba26`; Step 2 identity-first flow live;
  Stripe Identity outcomes currently collapse `requires_input` and `canceled` into
  `failed`, and no founder KYC alert exists. Branch from the latest `main` after
  Owner acceptance of this plan.
- Build:
  - `supabase/migrations/00043_kyc_outcomes.sql`: add the active Stripe Identity
    session id and the latest error code/reason to `accounts`; add the notification
    timestamp needed to make the buyer's “Evolution Stables has been notified”
    statement truthful. No identity-document image or selfie data is stored.
  - `engine/src/lib/stripe.ts`, `engine/src/lib/purchaseStore.ts`,
    `engine/src/lib/purchaseStoreSupabase.ts`: retain/retrieve the current
    VerificationSession, expose `last_error` and refresh the hosted URL instead of
    creating an unnecessary second session.
  - `engine/src/lib/purchase.ts` and the identity webhook: map `processing` to
    pending, `requires_input` to a retryable failed/review state with Stripe's
    reason, `canceled` to unverified/restartable, and `verified` to the stored
    legal name. Pending and failed accounts remain blocked from Documents and
    Checkout.
  - `engine/src/lib/email.ts`: add one founder KYC lead email. It carries account
    name/email/id, horse, stake, stage, Stripe session id, failure code/reason,
    timestamp and Stripe dashboard reference. It never carries identity images or
    selfie data. Keep the existing buyer failure email.
  - `website/src/components/purchase/Step2Kyc.tsx` and narrow wiring in
    `PurchaseJourney.tsx`: unverified starts/resumes Identity; return the
    VerificationSession URL for a retry; pending checks status; verified with a
    legal name shows the confirmation checkbox and footer CTA; verified without a
    legal name shows recovery; requires-input shows the calm failure state, states
    that Evolution Stables has been notified only after the alert is recorded, and
    ends at **Return to Marketplace**. Do not add an account-holder tick as a
    substitute for a legal name.
  - Update `website/src/app/api/purchase/identity/route.ts` and
    `website/src/lib/engineClient.ts` only for the outcome fields the Step 2 view
    needs. No new browser-supplied account id or return URL.
- Pass condition:
  - A new user completes document verification, matching biometric selfie and
    legal-name capture.
  - A verified returning user confirms the stored legal name and continues without
    another Stripe session.
  - Pending resumes the retained session or reports truthful still-processing
    state.
  - A recoverable failure sends one redacted founder lead email and one buyer
    failure email; the buyer sees the minimal failure screen and can return.
  - A canceled session returns to a restartable state and is not reported to the
    buyer as fraud.
  - Documents and payment remain impossible until `kyc_status='verified'` and
    `kyc_verified_name` is present.
- Gates:
  - Targeted engine tests: purchase, Stripe webhook and email.
  - Targeted website tests: purchase journey and KYC mismatch; add a Step 2 outcome
    test for unverified, pending, verified, missing-name, requires-input and
    canceled.
  - `pnpm verify`, `pnpm run test:design`, `pnpm run test:purchase-fences`, local
    schema/migration check and `just -f sessions/sprints/justfile check-sprint
    11-visual-alignment`.
  - Desktop 1280×900 and 390×844 captures for unverified, pending, verified,
    requires-input and canceled states.
  - Provider evidence: current mocked webhook output plus one Owner live Stripe
    Identity walk after deployment. No live card charge is part of this slice.
- Evidence artifact: `EVIDENCE.md` section `11-2A` with implementation SHA,
  migration/schema output, exact gate output, redacted buyer/founder email content,
  screenshot paths and the live Identity walk result.
- Manual or external step: Owner performs one live Stripe Identity document walk
  and accepts the provider result. If Stripe returns no legal name, stop and report
  the provider result; do not substitute the signup name.
- Out of bounds:
  - Manual KYC approval UI or an automatic manual-verification bypass. The founder
    alert is the trigger for out-of-band follow-up in this slice.
  - Document reading/compilation, pricing, checkout, payment, settlement, auth
    entry, listing copy, legal templates and MyStable.
  - Storing or emailing identity images, documents or selfies.
  - Automatic retry loops or unlimited submissions. Stripe recommends limiting
    attempts; attempt limits, if needed, are a later ruling.
  - Restoring Mulan to `1.00% / 0.50%`; that remains the post-testing operational
    step and is not part of Slice 2A.
- Hands to next slice: stable, truthful KYC outcomes; a founder lead alert with a
  recoverable reference; a verified legal name for Slice 3 documents; and no
  change to the money path.

## Slice 3 — Investor Pack documents

- Serves: the major Step 3 visual and interaction correction.
- Entry state: Slice 2 accepted by the Owner; KYC legal name present.
- Build: `website/src/components/purchase/Step3Documents.tsx` and the narrow Step 3
  wiring in `PurchaseJourney.tsx`. Add a local safe renderer for the compiled PDS/SA
  Markdown under the purchase component tree; render headings, paragraphs,
  emphasis, lists and legal tables without raw Markdown or unsanitised HTML. Start
  with both panels closed; show the KYC-verified legal name as read-only context;
  hide the asset intro while a document is open; let the active `.legal-doc`
  flex-fill the pane; add the Scroll to read bar; move declarations inside SA; use
  name-bound acceptance copy; auto-advance PDS → SA. Add or update
  `website/tests/purchase-step3-documents.test.ts`,
  `website/tests/kyc-mismatch.test.ts` and `purchase-journey-visual.test.ts`.
- Pass condition: no `##` or pipe-table syntax appears in rendered output; only one
  document is expanded; scroll-to-read visibly unlocks the correct tick; the KYC
  legal name is read-only and matches the signature; declarations and acceptance
  follow the document flow; PDS acceptance advances to SA; all server gates remain
  intact.
- Gates: common gates plus targeted Step 3 tests; captures of the landing, PDS
  open, SA open, declarations and 390px states.
- Evidence artifact: `EVIDENCE.md` section `11-3` with commit SHA, parser/test
  output, fresh acceptance walk output and
  `evidence/11-3-{desktop,mobile}-{landing,pds,sa,declarations}.png`.
- Manual or external step: Owner reviews Step 3 specifically and may request
  density/copy refinements. The compiled legal payload remains the authority; if
  it lacks structure the renderer needs, stop and report the data gap rather than
  rewriting legal content.
- Out of bounds: legal generation/compilation, API routes, legal-template text,
  account mutation, KYC, payment and settlement.
- Hands to next slice: a verified document flow that preserves all existing
  acceptance evidence and state transitions.

## Slice 4 — Checkout gate

- Serves: Step 4 visual composition and declined/cancelled recovery.
- Entry state: Slice 3 accepted by the Owner and committed with current evidence.
- Build: `Step4Checkout.tsx` plus the Step 4 footer/action wiring in
  `PurchaseJourney.tsx`. Use the centered gate, compact commitment card, Stripe
  trust card, inline Try again on declined/cancelled, and move the primary Pay CTA
  into the shared pinned footer. Keep stalled-session recovery and existing figures.
  Update `purchase-journey-visual.test.ts`.
- Pass condition: Step 4 reads as a commitment gate, not another page card; the
  pinned footer owns Pay; declined/cancelled expose Try again without losing the
  other exits; quote totals and checkout initiation remain unchanged.
- Gates: common gates plus targeted journey tests; captures of ready, declined,
  cancelled and stalled states at desktop and 390px.
- Evidence artifact: `EVIDENCE.md` section `11-4` with commit SHA, command output
  and `evidence/11-4-{desktop,mobile}-{ready,declined,cancelled,stalled}.png`.
- Manual or external step: Owner visual review. Do not perform a live charge to
  create evidence; use the existing preview/state fixtures. Any missing fixture is
  reported as a gate gap.
- Out of bounds: `/api/purchase/checkout`, Stripe configuration, quote/money logic,
  sale creation, confirmation and MyStable.
- Hands to next slice: a stable checkout gate with the shared footer contract.

## Slice 5 — Confirmation and MyStable exit

- Serves: Step 5 celebration, 390px-safe ownership record and post-purchase surface.
- Entry state: Slice 4 accepted by the Owner and committed with current evidence.
- Build: `Step5Confirm.tsx`, Step 5 footer/exit wiring in `PurchaseJourney.tsx`, and
  `website/src/app/mystable/page.tsx`. Add the centered celebration seal, concise
  Ownership Record, collapsed SHA-256 details, ranked Back/MyStable exits and a
  settling state without MyStable. On MyStable, align the Investor Pack action with
  current tokens and add the KYC-failed/post-purchase presentation using only data
  already returned by `readMyStable`. Remove duplicate footer exits. Update
  `purchase-journey-visual.test.ts` and `purchase-flow.test.ts`.
- Pass condition: complete, settling and exception states are scannable at 390px;
  hashes do not wrap in primary rows; one ranked exit pair exists; settling cannot
  link to an unwritten holding; MyStable reflects the same ownership record and one
  primary action without changing data access.
- Gates: common gates plus targeted purchase/MyStable tests; captures of complete,
  settling and exception at desktop and 390px, plus MyStable desktop/mobile.
- Evidence artifact: `EVIDENCE.md` section `11-5` with commit SHA, command output
  and `evidence/11-5-{desktop,mobile}-{complete,settling,exception}.png` plus
  `evidence/11-5-mystable-{desktop,mobile}.png`.
- Manual or external step: Owner visual review and sprint acceptance. If the
  existing MyStable record lacks the KYC-failure signal or greeting data, stop and
  report the data dependency; do not add schema or query scope to this sprint.
- Out of bounds: webhook, sale-status API, `readMyStable` query semantics, database,
  settlement logic, legal-pack archive and email delivery.
- Hands to next: Sprint 11 is ready for final token walk and the promotion decision;
  Sprint 10 remains parked for the later operator rehearsal.

## Exit

All seven slices (0–5 plus 2A) have current evidence, acceptance where required and Owner review;
`pnpm verify` is green at the final commit; no backend or money-path file changed
without a recorded Owner decision. Move Sprint 11 to the archive with an `INDEX.md`
line only after the final audit.
