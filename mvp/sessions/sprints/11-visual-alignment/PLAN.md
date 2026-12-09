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
Documents; Slice 3 makes the documents readable. The execution-record work that
would make accepted bytes equal executed bytes is deferred beyond this sprint —
see § Deferred beyond Sprint 11.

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

- Status: ACCEPTED — Owner visual review passed on 2026-12-09; implementation `e3b34ac`.
- Serves: the Step 3 correction. The buyer reads the compiled PDS and SA as
  documents, not as Markdown source, and signs one document at a time.
- Entry state:
  - Slice 2A is live on production `main` at `5383028`, schema `00044`, Fly `v35`.
  - The focused re-audit of the Slice 2A name-policy correction at `5383028`
    returned implementation WARN, slice completion NOT COMPLETE. On 2026-12-09
    the Owner accepted that WARN for this screen-only visual slice and carried
    F1–F3 as separate required work. This exception opens Slice 3 only; it does
    not mark Slice 2A complete or waive its remaining schema, test and gate work.
  - The buyer account carries `kyc_status = verified`,
    `kyc_verified_name = ALEXANDER BADDELEY` (contract name: first name plus
    complete surname) and `kyc_identity_name = ALEXANDER RICHARD BADDELEY`
    (complete Stripe verified name, audit source only).
  - The pinned sheet from Slice 1 (`08ee746`) is accepted and unchanged.
  - `website/DESIGN.md` has been amended and renumbered in its own documentation
    commit before this slice starts: §7–8 and Rules 29–31 still describe the
    pre-identity-first order (`Step 2 — Documents`, `Step 3 — Identity gate`, the
    eyebrow list `Investment terms, Verify & sign, Identity check`, the removed
    name-confirmation `Edit` toggle, and `Step3Kyc` in Rule 30's drift note).
    The authority must describe Step 2 identity and Step 3 documents before any
    component is written against it.
- Build:
  - `website/src/components/purchase/legalMarkdown.tsx` (new): a local safe
    renderer that turns the compiled PDS/SA Markdown into React elements. It emits
    no HTML string, uses no `dangerouslySetInnerHTML`, adds no dependency and
    sanitises nothing, because there is nothing to sanitise. Supported syntax,
    bounded by what the corpus actually contains: `#`/`##`/`###` headings,
    paragraphs, `**bold**`, unordered lists with one nested level, ordered lists,
    pipe tables of two or three columns with the `:---` alignment row dropped,
    `---` horizontal rules, and hard breaks from two trailing spaces. Any other
    construct renders as literal text — never silently dropped.
  - `website/src/components/purchase/Step3Documents.tsx`: recompose around that
    renderer. The PDS and SA each use a compact summary row and start closed. The
    KYC contract name is read-only context above the panels. The asset intro is
    hidden while a document is open, and the active `.legal-doc` flex-fills the
    pane. An inactive panel must be conditionally rendered or made `hidden`/`inert`
    so its controls and document region are absent from the tab order; clipping a
    panel with CSS or setting `aria-hidden` alone is not sufficient. A
    `bg-legal-surface-alt` Scroll to read
    bar sits at the foot of the paper and the tick unlocks only once the buyer has
    reached the end of that document's rendered content, under the read-to-end
    mechanism defined below. The four NZTR declarations live inside the SA panel,
    before the final bound-by sentence, and are ticked individually — there is no
    bulk "Select all". Acceptance copy is name-bound
    (`I, <contract name>, agree to be bound by this document`). Accepting the PDS
    advances to the SA.
  - Read-to-end mechanism — one definition, named and testable:
    - **Scroll container:** the `.legal-doc` element itself. It carries
      `tabIndex={0}`, `role="region"` and an `aria-label` naming the document, so
      it is focusable and keyboard-scrollable. A container that cannot be focused
      cannot be scrolled by keyboard, and a keyboard buyer would then never be
      able to unlock the tick.
    - **Sentinel:** a zero-height element rendered as the last child *inside* the
      scroll container, after all rendered document content, carrying
      `data-testid="legal-read-end"` and `aria-hidden="true"`.
    - **Unlock rule:** the tick for a document unlocks when that document's
      sentinel is visible inside the scroll container's scrollport. The
      implementation is an `IntersectionObserver` whose `root` is the scroll
      container element and whose target is the sentinel. Because the sentinel is
      the last content, "sentinel visible" is exactly "the buyer has reached the
      end of this document".
    - **Short documents:** a document that does not overflow the container has its
      sentinel visible from the first observation, so the observer fires on mount
      and the tick unlocks immediately. No scroll is required and none is asked
      for.
    - **Reset:** read state is keyed by the document's `hash`. Changing the hash —
      a recompiled pack — re-locks the tick; opening the other document does not
      affect the first document's state.
    - **Zoom and reflow:** the mechanism is geometric, not a pixel count, so
      browser zoom, font-size changes and viewport resizing do not break it. There
      is no scroll-threshold constant to drift out of date.
    - **Assistive technology:** the tick keeps `disabled={!read}` and gains
      `aria-describedby` pointing at a `role="status"` live region that reads
      "Scroll to the end of this document to enable acceptance." and changes to
      "You have reached the end of this document." when the sentinel becomes
      visible. The state is announced, not only implied by a greyed box.
  - `website/src/components/purchase/PurchaseJourney.tsx`: narrow wiring only.
    Remove `onSelectAllDeclarations` and `selectAllDeclarations`. Keep the
    `legalComplete` gate and the existing acceptance snapshot untouched — the
    snapshot stays client-side and the server still records acceptance at
    checkout, which is the Owner-confirmed position for this slice.
  - Tests: new `website/tests/purchase-step3-documents.test.ts`; update
    `website/tests/kyc-mismatch.test.ts`; update the `09D — Step 3 documents
    contract` block in `website/tests/purchase-journey-visual.test.ts`, which today
    asserts that `Select all` and `onSelectAllDeclarations` exist. The Step 3 test
    must prove that a collapsed panel exposes no focusable descendant and that its
    reader/acceptance controls become available only when that panel is open.
- Pass condition:
  - No `##`, `|---|`, `**` or other Markdown token appears in the rendered output
    of either document.
  - The screen renderer implements the supported syntax directly, and tests assert
    the rendered heading levels, two-level list depth, ordered-list numbering,
    table shape, bold runs, hard breaks and literal fallback. This is a screen-only
    gate. It makes no parity claim about `engine/scripts/render-legal-pdf.py`;
    restoring reader/PDF rendering equivalence is deferred below.
  - Only one document is expanded at a time; accepting the PDS opens the SA; the
    SA stays locked until the PDS is read and accepted. A collapsed panel has no
    focusable descendants, so keyboard traversal never enters clipped content.
  - The Scroll to read bar is visible for an unread document, and the tick it
    unlocks is the tick for that document. The unlock follows the read-to-end
    mechanism above: the `.legal-doc` container is focusable and keyboard
    scrollable, the sentinel is the last child inside it, an
    `IntersectionObserver` rooted at that container unlocks the tick when the
    sentinel becomes visible, a document shorter than the container unlocks
    immediately, a changed hash re-locks it, and the state is announced through
    a `role="status"` region referenced by the tick's `aria-describedby`.
  - The four declarations are inside the SA, each ticked individually, and no bulk
    select control exists.
  - The name shown as read-only context is the contract name, and it is the same
    string that compiles into the SA signatory row.
  - The `Accept & Complete` CTA stays disabled until both documents and all four
    declarations are accepted, and every server-side gate still holds.
- Gates: common gates plus the targeted Step 3, KYC-mismatch and journey-visual
  tests; captures of the landing, PDS open, SA open, declarations and 390px states.
- Evidence artifact: `EVIDENCE.md` section `11-3` with implementation SHA,
  renderer and test output, the fresh acceptance walk output and
  `evidence/11-3-{desktop,mobile}-{landing,pds,sa,declarations}.png`.
- PDF comparison is not a Slice 3 gate. The existing PDF renderer produces a
  separate document with a cover and contents page and has known differences from
  the reader, including ordered-list numbering and a spaced em dash. Slice 3 tests
  and Owner review apply only to the on-screen PDS/SA. Making the delivered PDF
  preserve the reader's structure and punctuation is deferred below.
- Manual or external step: Owner reviews Step 3 visually and may request
  density or copy refinements. The compiled legal payload remains the authority; if
  it lacks structure the renderer needs, stop and report the data gap rather than
  rewriting legal content.
- Known limitation in this slice, owned and deferred: the hash shown at Step 3 is
  the hash of the preview pack, whose contract id still reads `DRAFT — NOT
  ASSIGNED`. It does not equal the executed hash shown at Step 5, because the pack
  is recompiled with a contract id at checkout. The reader must state the hash as
  the hash of the document on screen and never as the hash of the sale. Closing
  that gap is the deferred execution-record work below.
- Out of bounds: legal generation and compilation, engine, database, migrations,
  API routes, legal-template text, the legal-pack version, account mutation, KYC,
  payment, settlement, and the deferred execution-record work.
- Hands to next slice: a document flow the buyer can actually read, with every
  existing acceptance state transition and server gate preserved.

## Deferred beyond Sprint 11 — execution record

Owner-decided on 2026-12-09 and deliberately outside the visual boundary. Each
item needs an Owner decision recorded in `STATE.md` before any edit, and each is
engine, database or legal-text work.

- Accepted bytes must equal executed bytes. Allocate the contract id at the first
  pack compile, pin the execution date, compile once and persist the Markdown and
  hashes, then reuse those bytes at checkout. Today the preview compiles with
  `contract.id = DRAFT — NOT ASSIGNED` and the checkout recompiles with a real id,
  so the hash the buyer accepts is not the hash that executes. The contract id
  belongs to the purchase attempt, not to each pack, so a stake change does not
  mint a new one; abandoned attempts orphan ids, so the allocator must scan
  reservations as well as sales.
- One immutable acceptance record per document, written at the moment of
  acceptance: account, dsl, stake, contract id, document hash, accepted_at. Today
  acceptance is recorded once at checkout-open and a buyer who accepts then
  abandons leaves no server-side trace. `checkout_sessions` cannot hold this
  record, because the checkout row does not exist yet at Step 3. The read-to-end
  state is never sent to the server and stays a UX affordance, not evidence.
- The executed PDF's signatory block should be rendered from that acceptance
  record — name, real timestamp, document hash — rather than compiler-populated,
  so the delivered document carries evidence of a person rather than a filled-in
  field.
- The SA refers to "the Application Form" in §3 and in Execution, and no such
  document exists in this product; PDS §19 correctly says "by executing this
  agreement online". Cheapest closure is to name the online acceptance record as
  the Application Form, which makes the SA sentence true without editing legal
  prose. Amending the SA instead costs a legal-pack version bump, a
  `SHA256SUMS` re-pin and a `PINNED_HISTORICAL_PACK_FILES` entry for `1.0.5`.
  The same pass should reconcile PDS §19's seven confirmations with the four
  ticked declarations.
- `MODEL.md` requires a local private vault for accepted declarations and
  executed packs. The R2 pack archive exists; the declarations half does not. The
  acceptance record lands in Supabase, which `MODEL.md` accepts as operational
  authority, but the vault half is unimplemented and the Owner must decide whether
  it stays that way.
- **Reader/PDF rendering equivalence — required follow-up, not a Slice 3 gate.**
  The on-screen reader and `engine/scripts/render-legal-pdf.py` are separate
  renderers. The PDF rewrites spaced em dashes to commas; the current draft
  contract id therefore reads `DRAFT — NOT ASSIGNED` on screen and
  `DRAFT, NOT ASSIGNED` in the PDF. The PDF also turns ordered-list items into
  bullets, prepends its own cover and contents page, and requires each legal
  document to begin with an H1 or ReportLab raises a `ValueError`. The deferred
  pass must define one intended document structure, make the delivered PDF
  preserve it, and add structural regression tests for heading levels, ordered
  and unordered list depth, tables, bold runs, hard breaks and punctuation.
  Until that pass is accepted, no screen/PDF parity claim may be made and the
  reader must not be described as rendering the executed Investor Pack.

## Slice 4 — Checkout gate and Stripe trust

- Status: EVIDENCE READY — implementation `6987be3`; Owner visual review pending.
- Serves: Step 4 visual composition, Stripe payment-provider attribution and
  non-completed-payment recovery.
- Entry state: Slice 3 accepted by the Owner and committed with current evidence;
  code `main` contains the approved Step 3 reader and the current checkout contract.
- Build:
  - `website/src/components/purchase/Step4Checkout.tsx`: recompose Step 4 as the
    centered commitment gate. Keep the compact settlement card and engine-quoted
    figures. Put one Stripe trust block below the commitment card; remove the
    duplicate “Secure Checkout by Stripe” eyebrow and the second lock/card-detail
    paragraph. Keep the stalled-session recovery.
  - `website/src/components/purchase/PurchaseJourney.tsx`: narrow Step 4 wiring so
    the shared pinned footer owns `Pay <amount>` in the ready state and becomes the
    single primary `Try again` action in recovery states. Contact and Back/Return
    exits remain secondary/tertiary in the Step 4 pane.
  - `website/public/brand/providers/stripe-wordmark.svg` (new): the official,
    unmodified Stripe wordmark asset. Record its source URL, retrieval date,
    selected variant and SHA-256 in `evidence/11-4-stripe-wordmark-source.txt`.
    The mark is factual provider attribution, never a partnership or
    endorsement badge. If adjacent text already names Stripe, expose the image as
    decorative (`alt=""` / `aria-hidden`); otherwise give it the accessible name
    `Stripe`.
  - One trust block, using the official asset and factual copy:
    - `Payments processed by Stripe`
    - `Card details are entered on Stripe’s hosted checkout. Evolution Stables
      does not receive or store them.`
  - Preserve the official wordmark colour/variant and clear space. Do not recolor
    it gold or with theme text tokens. Do not add Stripe purple theme tokens, purple
    surfaces, borders, glows or pills. The only Stripe colour permitted is that
    contained inside the approved official asset.
  - Keep the generic lock icon only as a small supporting glyph if it improves
    scanning. Do not restore the legacy custom shield badge, “256-BIT ENCRYPTED,”
    “Pay with Stripe” CTA, or any “partner” claim.
  - Beat model: preserve the legacy human payment gate and recovery shape without
    pretending V2 receives events it does not. `ready` is the pre-Stripe gate;
    clicking Pay enters `opening`, which owns `Opening checkout…`; `stalled` is the
    existing no-navigation rescue after `REDIRECT_GRACE_MS`; `checkout_error` is a
    session-creation/API failure on the Step 4 page; `cancelled` is the real
    `cancel_url` return. A card decline normally remains inside Stripe Checkout,
    where Stripe shows the error and permits another card. The `declined` Step 4
    visual is a fixture-only recovery surface unless a later Owner-approved backend
    slice adds a real decline return. Do not describe it as live.
  - Non-completed-payment recovery: `checkout_error`, `stalled`, `cancelled` and
    fixture-only `declined` use a calm amber recovery panel, never destructive red:
    - Heading: `Payment wasn’t completed`
    - Required line: `No payment was taken.`
    - Supporting line: `You can try again, or contact Evolution Stables for help.`
    - Pinned footer primary action: `Try again`
    - Secondary action: `Contact Evolution Stables`
    - Tertiary action: `Return to Marketplace`
    Keep the settlement figures and single Stripe trust block visible. Accepted
    payments do not show this panel; Stripe’s success return advances to Step 5.
  - Recovery/contact action: the support action uses the existing support contact.
    It is available on the ready gate and recovery states (`checkout_error`,
    `stalled`, `cancelled`, fixture-only `declined`) but never during `opening`. It
    must not collect card details, promise manual payment, claim Evolution has been
    notified, or initiate an alternative payment path. Any automatic founder alert
    for declines/cancels is a separate backend/email decision and is out of this
    slice.
  - Tests: update `website/tests/purchase-journey-visual.test.ts`; add
    `website/tests/purchase-step4-checkout.test.tsx` for the trust block, beat copy,
    fixture-only decline treatment, contact action and accessible wordmark treatment.
    Update `website/tests/listings.test.ts` only for the exact two Step 4 amber class
    names (`border-status-pending/40` and `text-status-pending`) required by this
    contract; every other status key remains fenced.
- Pass condition:
  - Step 4 reads as a commitment gate, not another page card; the pinned footer owns
    the primary `Pay <amount>` action.
  - Exactly one Stripe trust block appears. It contains the official unmodified
    wordmark, the factual hosted-checkout attribution and no unsupported security
    or partnership claim.
  - No Stripe purple token or purple UI treatment is introduced. The asset remains
    unmodified and does not wrap or crowd the copy at 390px.
  - Ready, opening, checkout-error, cancelled and stalled states remain visually
    distinct; the fixture-only declined treatment is labelled as such in tests and
    evidence. The pinned footer owns the single primary `Try again` action without
    losing the contact or Back/Return exits; quote totals and checkout initiation
    remain unchanged.
  - The non-completed-payment panel uses the approved amber treatment and exact copy
    above. `Try again` is the only primary action; contact and return remain
    secondary/tertiary.
  - The contact action is a support enquiry only. It does not collect payment data,
    send a founder alert, promise an off-platform payment method, or change the
    money path.
- Gates: common gates plus the targeted Step 4/journey tests; captures of ready,
  opening, checkout-error, cancelled, stalled and `declined-fixture` states at
  desktop 1280×900 and mobile 390×844; `21st review` on the changed Step 4 paths;
  assert the Stripe asset exists and is non-empty; assert no `--color-stripe-*`
  token is added.
- Evidence artifact: `EVIDENCE.md` section `11-4` with implementation SHA,
  `evidence/11-4-stripe-wordmark-source.txt`, command output and
  `evidence/11-4-{desktop,mobile}-{ready,opening,checkout-error,cancelled,stalled,declined-fixture}.png`.
- Manual or external step: Owner visual review. Do not perform a live charge to
  create evidence; use the existing preview/state fixtures. Any missing fixture is
  reported as a gate gap.
- Out of bounds: `/api/purchase/checkout`, Stripe configuration, automatic decline
  or cancel notifications, email delivery, quote/money logic, sale creation,
  confirmation, MyStable, Step 2 Identity branding, any alternative-payment path,
  and any Stripe API or payment-flow change.
- Hands to next slice: a stable checkout gate with one accurate Stripe trust signal
  and the shared footer contract.

## Slice 5 — Confirmation and MyStable exit

- Status: EVIDENCE READY — implementation `a66b444`; Owner visual review pending.
- Serves: Step 5 celebration, 390px-safe ownership record and post-purchase surface.
- Entry state: Slice 4 accepted by the Owner and committed with current evidence.
- Build:
  - `website/src/components/purchase/Step5Confirm.tsx`: add a centered `64px`
    `status-active` completion tick with `shadow-glow-success`; heading `You’re in.`;
    concise `Ownership Record`; and document hashes collapsed behind a disclosure.
    Remove all in-body exit pairs. Complete state must not duplicate the footer CTA.
  - `website/src/components/purchase/PurchaseJourney.tsx`: extend the shared pinned
    footer for Step 5. Complete state owns the ranked pair there: `View MyStable`
    primary, `Back to horse` secondary. Confirming/settling states expose only
    `Refresh status`; exception exposes only `Contact support`. `View MyStable` is
    impossible until the sale row exists. Ensure both completed exits are fully
    visible at 390×844 without scrolling.
  - `website/src/app/mystable/page.tsx`: align the Investor Pack action with the
    primary white button token; replace the gold CTA. Add a KYC-failed /
    post-purchase context using only data already returned by `readMyStable`: when
    the account requires identity attention, show a concise status panel and support
    route without claiming a sale or ownership. Remove duplicate exits.
  - Tests: update `website/tests/purchase-journey-visual.test.ts` and
    `website/tests/purchase-flow.test.ts`; add
    `website/tests/purchase-step5-confirm.test.tsx` for the completion tick, footer
    ranking and no-MyStable-before-complete rule. Update `website/tests/listings.test.ts`
    only for the exact two Step 5 success classes (`border-status-active` and
    `text-status-active`) required by the tick.
- Pass condition:
  - Complete state shows a centered 64px success tick, a concise ownership record and
    one ranked `View MyStable` / `Back to horse` pair in the pinned footer.
  - At Step 5 all five progress-track segments are green, including the current final
    segment, while `aria-current="step"` remains on the fifth segment.
  - Both exits are visible at 390×844 without scrolling and do not duplicate in the
    body.
  - Hashes do not wrap in primary rows; they live behind a disclosure.
  - Confirming/settling cannot link to an unwritten holding. Exception offers support
    only.
  - MyStable reflects the same ownership record and one primary Investor Pack action
    without changing data access. A KYC-attention account gets truthful status copy
    but no invented sale.
- Gates: common gates plus targeted purchase/MyStable tests; captures of complete,
  settling and exception at desktop 1280×900 and mobile 390×844, plus MyStable
  desktop/mobile.
- Evidence artifact: `EVIDENCE.md` section `11-5` with implementation SHA, command
  output and
  `evidence/11-5-{desktop,mobile}-{complete,settling,exception}.png` plus
  `evidence/11-5-mystable-{desktop,mobile}.png`.
- Manual or external step: Owner visual review and sprint acceptance. If the existing
  MyStable record lacks the KYC-failure signal or greeting data, stop and report the
  data dependency; do not add schema or query scope to this sprint.
- Out of bounds: webhook, sale-status API, `readMyStable` query semantics, database,
  settlement logic, legal-pack archive and email delivery.
- Hands to next: Sprint 11 is ready for final token walk and the promotion decision;
  Sprint 10 remains parked for the later operator rehearsal.

## Exit

All seven slices (0–5 plus 2A) have current evidence, acceptance where required and Owner review;
`pnpm verify` is green at the final commit; no backend or money-path file changed
without a recorded Owner decision. Move Sprint 11 to the archive with an `INDEX.md`
line only after the final audit.
