# Sprint 09 — Purchase Flow Completion (6 Beats, Steps 0–5)

**Plan version:** 2.3 (2026-12-07)
**Plan status:** EXECUTING — Slice 09C (v2.3: single-column 512px shell + compact stepper + modal URL stake sync added to 09C after 09B screenshot review)
**Owner:** Evo
**Executor:** Codex — DeepSeek V4.1 Flash (Ollama Cloud) (bound in `CAST.md`)
**Auditor:** Owner-managed independent `kimi-k2.7-code` auditor; assigned per audited slice in `CAST.md`

**Code branch:** `sprint-09-purchase-flow`
**Code baseline:** `a1c73aae3a7db90f7cd953e8fa82665865c31a2c` (`sprint-08-baseline` `3838edf` + pre-09A legal/4-declaration lockstep commit `a1c73aa`)
**Record branch:** `sprint-09-planning`
**Record baseline:** `sessions/sprints/08-purchase-flow-alignment/BASELINE.md`
**Starting pointer:** `sessions/sprints/09-purchase-flow-completion/START.md`

**Unchanged authorities:**

- Commercial trust floor: `/home/evo/sandbox/mvp/DOD.md`
- Production handoff: `/home/evo/sandbox/mvp/LAUNCH-DOD.md`
- Design authority: `/home/evo/evolution/engine_v2/website/website/DESIGN.md`

---

## One-sentence outcome

One genuine six-beat purchase journey, Steps 0–5, works without dead ends on
desktop and mobile, uses the existing V2 auth, engine contracts, and `DESIGN.md`
tokens/primitives, and is proved by current evidence against the unchanged DoDs.

## Baseline facts

- `pnpm verify` FAIL at website typecheck (`3838edf`).
- `just verify-db` PASS.
- No live walk occurred inside Sprint 08.
- Historical Sprint 08 A–F PASS claims are not current proof.
- Pre-09A legal baseline `a1c73aa` already updated `SA.template.md`, `PDS.template.md`, `SHA256SUMS`, `engine/src/lib/purchase.ts`, `scripts/assert-investor-pack-layout.py`, and `website/src/lib/engineClient.ts` in lockstep (Clause 7.1 `Subject to Clause 6`, Clause 7.6 Authorised Representative, non-voting line, Regulatory Forfeiture in SA 8.2 / PDS 6.2, NZTR privacy consent in PDS 19.5, and the 4 canonical NZTR Schedule 2 declarations). `assert-legal-templates.sh`, `assert-purchase-fences.sh`, `pnpm --filter engine typecheck`, `pnpm --filter engine test` (482 pass / 1 skip), and `tests/purchase-flow.test.ts` (11/11) all PASS at `a1c73aa`.
- The website baseline still contains `DevViewportToggle` + a duplicated render branch
  in `PurchaseJourney.tsx`, mixed `verify`/`accept`/`kyc` state vocabulary, an
  incomplete resolved-offer shape, an invalid `view=verify` KYC return path,
  `bg-gold` primary buttons, and an unused `REDIRECT_GRACE_MS` constant.

## Design-authority & UX decisions (locked 2026-12-06)

1. **Step timing & redirect grace (`DESIGN.md` Rule 24):** Sprint 09 runs with
   **no artificial `MIN_BEAT_MS=1400` step hold**. Step transitions use
   `duration-step` (`220ms`) CSS transitions + real API wait times.
   `REDIRECT_GRACE_MS=8000` is kept solely as a stalled-Stripe navigation
   timeout fallback in Step 4 (never a minimum hold).
2. **Primary CTAs & `DESIGN.md` token integration:** Functional delivery comes
   first, but all new/touched purchase UI uses `DESIGN.md` tokens and locked
   primitives so `assert-design-tokens.sh` passes without a separate polish pass:
   white solid primary CTAs (`bg-heading text-on-light hover:bg-hover`,
   `.label-action` — never `bg-gold`), ghost secondary buttons
   (`.label-eyebrow`), `min-h-11` (44px) tap targets, `scale-press` (`0.98`),
   `opacity-45` disabled, `z-modal`, `StatusBadge`, `font-mono` figures, white
   `.legal-doc` document container, and CSS-first `grid-template-rows`
   (`duration-collapse` 300ms) for the sequential PDS→SA accordion.
3. **Inline auth between Step 0 → Step 1 & Step 2 name guard:** `/marketplace`
   and horse pages stay public and searchable. Clicking **Become an Owner**
   gates unsigned buyers between Step 0 and Step 1 via the existing inline
   `EntryGateModal` (`open-entry-gate` with `returnPath` to `?buy=1` on desktop
   and `/marketplace/[slug]/invest?view=terms` on mobile). Inline
   `NameConfirmation` remains at the top of Step 2 before PDS/SA signing for
   Google OAuth accounts or KYC name mismatches.
4. **Single mobile-first `512px` column & shell split:** Step 0 lives in the
   horse-page rail (`HorseOfferRail` / `HorseMobileBar`). Steps 1–5 are
   strictly **one single mobile-first `512px` column** (`Step1Terms`–`Step5Confirm`)
   on BOTH mobile full-screen (`/marketplace/[slug]/invest`, centered
   `max-w-[512px]`) and desktop (`PurchaseModalHost` centered `sm:max-w-[512px]`
   dialog over the horse page) — zero `lg:grid-cols-[...]` two-column sidebar
   splits, one sticky single-column footer CTA (no `lg:hidden` / desktop-sidebar
   duplication), and a compact 5-segment progress track so Step 1 fits cleanly
   above the fold on `390×844` and `1440×900`. `DevViewportToggle` and the
   duplicated JSX tree were removed in Slice 09A.

## Scope lock

**In:**

- Repair the purchase-flow build, state machine, and `DevViewportToggle`
  duplication.
- Complete Steps 0–5 with the existing auth, modal host, mobile route, engine
  proxies, and `DESIGN.md` tokens/white primary CTAs.
- Use the existing `EntryGateModal` / `open-entry-gate` auth path between
  Step 0 and Step 1, plus inline `NameConfirmation` at Step 2.
- Preserve refresh-safe URL state and inline return paths.
- Produce current desktop/mobile and test-mode evidence.

**Out:**

- Visual restyle or post-launch Impeccable polish pass.
- A new DoD or any change to `DOD.md` / `LAUNCH-DOD.md`.
- Real payment, KYC submission, rollback, or external transaction by the agent.
- Reopening Sprint 08 implementation.
- Executing Slice 09A before `CAST.md` sign-off and `check-sprint` pass.

---

## Slice plan

### Slice 09A — Build repair and state-machine consolidation

- **Serves:** `LAUNCH-DOD.md` Phase C/F — restores a build-verified purchase
  foundation before functional slice work.
- **Entry state:** Clean `sprint-09-purchase-flow` at `a1c73aae3a7db90f7cd953e8fa82665865c31a2c`.
- **Build:**
  1. Fix the website typecheck failures in `website/src/components/purchase/PurchaseJourney.tsx`
     and related purchase helpers/tests (`website/src/lib/purchasePreview.ts`).
  2. Remove `DevViewportToggle` (and its `z-[9999]` / raw colour / `shadow-[...]` classes) and
     collapse the duplicated `Shell`/JSX render branches into one single-column
     render tree.
  3. Align `PurchasePreviewState`, `currentStage`, `currentKyc`, and
     `resolvedOffer` on one vocabulary, and eliminate all `view=verify`
     references with the exact split:
     - **Step 2 (`view=accept`):** `PurchaseJourney.tsx` Step 1→2 transition
       (`verifyReturnPath`, `setView`, document-load effect, and stage branches),
       `investVerifyPath` in `website/src/app/login/actions.ts`, and
       `website/tests/auth-entry.test.ts`. When `presentation === 'modal'`,
       `handleReviewAndSign` must not overwrite the horse page URL with
       `/invest?view=accept` (update `?buy=1&view=accept&stake=...` or local
       view state without leaving the horse route).
     - **Step 3 (`view=kyc`):** `startIdentity` returnPath in
       `PurchaseJourney.tsx` and fixtures in `website/tests/purchase-origin.test.ts`.
  4. Align the progress indicator with the five active purchase stages (Steps 1–5)
     and scope `website/tests/purchase-journey-visual.test.ts` to the `09A`
     foundation surface (later step assertions are re-added slice-by-slice in
     `09C`–`09G` against the extracted step components).
  5. Keep existing engine proxies, auth flow behaviour, and `BuyFlowModal.tsx`
     (`assert-purchase-fences.sh` checks `BUY_FLOW_REFUND_SENTENCE` in it) unchanged.
- **Pass condition:**
  - `pnpm verify` exits 0 (including website typecheck and `assert-design-tokens.sh`).
  - `just verify-db` passes.
  - Zero `view=verify` or `DevViewportToggle` references remain in the purchase flow.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
- **Evidence artifact:** `evidence/09A-verify.txt` and `evidence/09A-state-machine.txt`
  recorded in `EVIDENCE.md` with implementation commit SHA.
- **Manual or external step:** None.
- **Out of bounds:** No rail, modal host, auth-gate UI, KYC, checkout, or
  copy/visual restyle changes outside `PurchaseJourney.tsx`, `purchasePreview.ts`,
  `website/src/app/login/actions.ts` (`investVerifyPath` only), and `website/tests/**`.
- **Hands to next slice:** 09B assumes a green `pnpm verify` build and a single
  clean `PurchaseJourney` render tree with unified view/stage types.

---

### Slice 09B — Step 0: rail, modal shell, mobile route, inline auth

- **Serves:** `LAUNCH-DOD.md` Phase C (Step 0 → Step 1 entry) & `founder-review`
  entry-gate direction.
- **Entry state:** Slice 09A committed and verified on `sprint-09-purchase-flow`.
- **Build:**
  1. Keep rail price, availability, and CTA aligned with the live engine listing
     across `website/src/components/HorseConversion.tsx` AND
     `website/src/app/marketplace/[slug]/page.tsx` (`renderPurchaseControl`);
     flip primary rail/modal trigger CTAs from `bg-gold` to white solid
     (`bg-heading text-on-light`, `.label-action`, `min-h-11`).
  2. Desktop (`≥1024px`) opens `PurchaseModalHost` (`sm:max-w-[512px]`, `z-modal`,
     `duration-modal-enter`/`duration-modal-exit`, `inert`, scroll lock, focus
     trap, Escape/backdrop close, focus restoration) over the horse page (`?buy=1`).
     Wire BOTH `marketplace/[slug]/page.tsx` (`PurchaseModalHost`) and
     `marketplace/[slug]/invest/page.tsx` to read `view`, `stake`, and
     `session_id` from URL search params (removing `initialView="terms"` and
     default-only `initialStakeValue` hard-coding so 09D–09G redirects return
     to the right step and stake on desktop and mobile).
  3. Mobile (`<1024px`) routes via `/marketplace/[slug]/invest`. Replace the
     hardcoded `MULAN_PURCHASE_PREVIEW` spread in BOTH `marketplace/[slug]/page.tsx`
     (`purchasePreviewForListing`) and `marketplace/[slug]/invest/page.tsx` with a
     shared live engine-listing seed builder (no fixture trainer or client-computed
     pricing on live paths), rendering the same single-column `PurchaseJourney`.
  4. Gate unsigned buyers between Step 0 and Step 1 through the existing
     `EntryGateModal` (`open-entry-gate`) on BOTH desktop and mobile — update
     `PurchaseModalTrigger` + `marketplace/[slug]/page.tsx` so unsigned mobile
     clicks dispatch `open-entry-gate` with `returnPath: /marketplace/[slug]/invest?view=terms`
     instead of pushing `/login?next=...` (returning to the exact horse,
     `view=terms`, and `stake`: `?buy=1` on desktop; `/marketplace/[slug]/invest?view=terms` on mobile).
  5. Remove unused `holdBeat` / `MIN_BEAT_MS=1400` step-hold call in
     `PurchaseModalHost` per `DESIGN.md` Rule 24.
- **Pass condition:**
  - Desktop and mobile both reach Step 1 from the rail (`512px` modal on desktop,
    full-screen `/invest` on mobile).
  - Unsigned buyers authenticate via inline `EntryGateModal` and return straight
    to Step 1 with stake preserved.
  - All primary CTAs use white solid `DESIGN.md` styling (`bg-heading text-on-light`).
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Browser check: desktop (`1440×900`) and mobile (`390×844`) rail → auth → Step 1 walk
- **Evidence artifact:** `evidence/09B-verify.txt`, `evidence/09B-desktop-modal.png`,
  `evidence/09B-mobile-invest.png`, `evidence/09B-auth-return.txt` in `EVIDENCE.md`.
- **Manual or external step:** Owner / Playwright browser verification using
  existing test Supabase credentials (no new user schema changes).
- **Out of bounds:** No Step 2–5 Terms/Documents/KYC/Checkout logic changes.
- **Hands to next slice:** 09C assumes Step 0 → Step 1 works on desktop and mobile
  with signed-in session and selected stake preserved.

---

### Slice 09C — Step 1: Terms and live quote

- **Serves:** `DOD.md` Act 2 (stake, price, split match engine) & `LAUNCH-DOD.md` C.
- **Entry state:** Slice 09B committed and verified.
- **Build:**
  1. Remove the leftover `lg:grid-cols-[minmax(0,1fr)_340px]` two-column sidebar
     and `lg:hidden` / `lg:block` CTA split in `PurchaseJourney.tsx` so Steps 1–5
     render strictly in **one single `512px` column** on both desktop modal
     (`sm:max-w-[512px]`) and mobile `/invest` (`max-w-[512px]` centered), with
     one sticky single-column footer CTA and a compact 5-segment `StageProgress`
     (keeping all five stage labels accessible) plus compact inline
     `PurchaseSummary` outside Step 1 (`stage !== 'terms'`).
  2. Extract/render pure Step 1 Terms view (`website/src/components/purchase/Step1Terms.tsx`)
     with engine-authoritative quote (`/api/purchase/quote`), stake stepper,
     4-row summary (`font-mono` figures via `DESIGN.md` tokens), and governance card.
  3. Keep pricing exclusively engine-authoritative (never fixture pricing on live paths).
  4. Preserve selected `stake` in URL state on BOTH desktop modal
     (`?buy=1&view=...&stake=...` without leaving the horse route) and mobile
     (`/marketplace/[slug]/invest?view=...&stake=...`) across stake changes,
     refresh, and advancing to Step 2 (`view=accept`) with `duration-step`
     (`220ms`) transition and white primary CTA.
- **Pass condition:**
  - Desktop `1440×900` modal (`512px`) and mobile `390×844` `/invest` both
    render cleanly as one single column with zero clipping/squishing and Step 1
    above the fold.
  - Stake stepper updates live quote and 4-row summary accurately.
  - URL preserves `stake` across refresh and step transition into Step 2 on both
    desktop modal and mobile route.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Browser check: desktop & mobile quote update + refresh persistence
- **Evidence artifact:** `evidence/09C-verify.txt`, `evidence/09C-terms-desktop.png`,
  `evidence/09C-terms-mobile.png` in `EVIDENCE.md`.
- **Manual or external step:** None beyond local/test engine server running.
- **Out of bounds:** No document signing, KYC, or checkout changes.
- **Hands to next slice:** 09D assumes Step 1 hands a live engine quote and URL
  `stake` to Step 2 (`view=accept`).

---

### Slice 09D — Step 2: Documents, 4 NZTR declarations, and name-bound signing

- **Serves:** `LAUNCH-DOD.md` Phase C (legal acceptance) & `DOD.md` pack integrity.
- **Entry state:** Slice 09C committed and verified.
- **Build:**
  1. Extract/render Step 2 Documents (`Step2Documents`) with the horse asset story.
  2. Keep inline `NameConfirmation` at the top of Step 2 showing the logged-in
     investor's signup name (Google or email) so they can approve or edit their
     legal name before it populates the PDS/SA, with `returnPath` preserving
     desktop modal (`/marketplace/${slug}?buy=1&view=accept&stake=...`) vs
     mobile `/invest` so confirming a name never ejects desktop buyers out of
     the modal.
  3. Build sequential PDS → SA accordion using CSS `grid-template-rows`
     (`duration-collapse` 300ms) and white `.legal-doc` reader surface: PDS
     scroll-to-end + tick unlocks SA.
  4. Render the **4 canonical NZTR declarations** already locked in pre-09A
     commit `a1c73aa` (`documents.declarations` / `NZTR_DECLARATIONS` in
     `engineClient.ts`, in lockstep with `engine/src/lib/purchase.ts` and
     `SA.template.md` Schedule 2) + select-all — no `engine/` or `SHA256SUMS`
     edits needed in 09D.
  5. Compile documents via `/api/purchase/documents`, use confirmed-account
     name-bound attestation on **Accept & Complete** (no separate re-type-name
     input — once `NameConfirmation` is confirmed, persist `account.fullName` as
     `typedSignature` in `window.sessionStorage` (`purchase-acceptance:${dslId}`)
     keyed by stake and document hashes, and submit it to `/api/purchase/checkout`
     at Step 4).
- **Pass condition:**
  - SA remains locked until PDS is scrolled and ticked.
  - Submit CTA remains disabled (`opacity-45`) until legal name is confirmed via
    `NameConfirmation`, both documents are accepted, and all 4 NZTR declarations
    are ticked.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Browser check: sequential PDS→SA unlock, 4-declaration select-all, name-bound sign
- **Evidence artifact:** `evidence/09D-verify.txt`, `evidence/09D-documents.png`,
  `evidence/09D-signing.txt` in `EVIDENCE.md`.
- **Manual or external step:** None.
- **Out of bounds:** No KYC or Stripe Checkout changes.
- **Hands to next slice:** 09E assumes signed acceptance snapshot and document hashes
  are persisted for the selected stake.

---

### Slice 09E — Step 3: KYC identity gate

- **Serves:** `LAUNCH-DOD.md` Phase C/D (identity verification before payment).
- **Entry state:** Slice 09D committed and verified.
- **Build:**
  1. Extract/render Step 3 KYC gate (`Step3Kyc`) with landing, QR handoff,
     returning-investor, and failed states using `StatusBadge` and `DESIGN.md` tokens.
  2. Start Stripe Identity exclusively via `/api/purchase/identity`.
  3. Fix identity return path to land on `view=kyc` (never `view=verify`) with
     selected `stake` and modal/route context preserved, updating
     `website/src/lib/purchaseOrigins.ts` (`resolvePurchaseReturnPath`) to allow
     safe desktop modal return (`/marketplace/${slug}?buy=1&view=kyc...`) in
     addition to mobile `/marketplace/${slug}/invest?view=kyc...`.
  4. Recheck KYC status without losing document acceptance.
- **Pass condition:**
  - No external redirect occurs before the buyer clicks the landing CTA.
  - Return-to-origin lands on `view=kyc` with `stake` intact.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Browser/integration check: KYC states + return URL verification
- **Evidence artifact:** `evidence/09E-verify.txt`, `evidence/09E-kyc-states.png`,
  `evidence/09E-return-path.txt` in `EVIDENCE.md`.
- **Manual or external step:** Real Stripe Identity document submission is not
  automated by the agent; test-mode session URL construction + mocked/verified
  status states prove UI/proxy behaviour; Owner performs any live test ID walk in 09H.
- **Out of bounds:** No real KYC submission by agent and no checkout changes.
- **Hands to next slice:** 09F assumes verified KYC state advances cleanly to Step 4 (`view=pay`).

---

### Slice 09F — Step 4: Checkout gate

- **Serves:** `DOD.md` Act 3 (checkout reservation) & `LAUNCH-DOD.md` Phase D.
- **Entry state:** Slice 09E committed and verified.
- **Build:**
  1. Extract/render Step 4 Checkout gate (`Step4Checkout`) with commitment card,
     `font-mono` figures, Stripe trust badge, and white primary CTA.
  2. Start hosted Stripe Checkout exclusively through `/api/purchase/checkout`,
     passing a validated `cancelPath` (via `resolvePurchaseReturnPath`) so
     Stripe Checkout cancel lands on `view=payment-cancelled` with `stake` and
     desktop modal (`?buy=1&view=payment-cancelled&stake=...`) vs mobile
     (`/marketplace/[slug]/invest?view=payment-cancelled&stake=...`) preserved.
  3. Handle `payment-cancelled` and `payment-declined` return states without dead ends.
  4. Wire `REDIRECT_GRACE_MS=8000` strictly as a stalled-navigation timeout
     fallback (retry/fallback UI if Stripe redirect stalls past 8s), with zero
     artificial hold on normal transitions.
- **Pass condition:**
  - No payment or Checkout navigation fires before the buyer clicks the CTA.
  - Cancel returns to `view=pay` / `payment-cancelled` with stake intact; stalled
    redirect surfaces the 8s retry fallback.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Browser/test check: checkout gate, cancel return, and 8s stall fallback
- **Evidence artifact:** `evidence/09F-verify.txt`, `evidence/09F-checkout-gate.png`,
  `evidence/09F-redirect-grace.txt` in `EVIDENCE.md`.
- **Manual or external step:** Test-card Stripe Checkout completion is executed
  in test mode (or Owner-authorized 09H walk); agent never submits real payments.
- **Out of bounds:** No real payment by the agent and no schema changes.
- **Hands to next slice:** 09G assumes Checkout session creation and cancel/stall
  states are wired cleanly.

---

### Slice 09G — Step 5: In-flow confirmation and MyStable agreement

- **Serves:** `DOD.md` Acts 4–7 & `LAUNCH-DOD.md` Phase E (confirmation, MyStable,
  ledger, and executed Investor Pack).
- **Entry state:** Slice 09F committed and verified.
- **Build:**
  1. Extract/render Step 5 confirmation (`Step5Confirm`) with `confirming`,
     `complete`, `pending`, and `exception` states, ownership record (`font-mono`),
     and two clear exits (`MyStable` + `Back to horse`).
  2. Fix live Stripe Checkout `successUrl` (`api/purchase/checkout/route.ts`) using
     a validated `successPath` (via `resolvePurchaseReturnPath`) so successful
     return lands inside Step 5 in-flow confirmation (desktop
     `?buy=1&view=confirming&session_id={CHECKOUT_SESSION_ID}` or mobile
     `/marketplace/[slug]/invest?view=confirming&session_id={CHECKOUT_SESSION_ID}`),
     reusing the `view`, `stake`, and `session_id` URL plumbing established in
     Slice 09B so Step 5 opens directly and checks settlement for that session.
  3. Read live settlement for `session_id` via `website/src/lib/mystable.ts`
     (`readMyStable`) — either server-passed into `PurchaseJourney` with
     `router.refresh()` for **Refresh status** and/or via a thin authenticated
     `GET /api/purchase/status?session_id=...` delegating exclusively to
     `readMyStable` (keeping `assert-purchase-fences.sh` green) — ensuring
     `pending` never claims ownership until webhook/ledger settlement, and
     confirming MyStable + operator ledger + executed Investor Pack agree with
     the sale.
- **Pass condition:**
  - Live Stripe test-mode success reaches Step 5 confirmation without dead ends.
  - Pending state never asserts ownership; completed sale, MyStable holding,
    ledger totals, and Investor Pack hash all match.
- **Gates:**
  - `pnpm --filter website test` → all pass
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Integration/test-mode check: checkout return → Step 5 → MyStable & ledger check
- **Evidence artifact:** `evidence/09G-verify.txt`, `evidence/09G-confirm.png`,
  `evidence/09G-ledger-pack.txt` in `EVIDENCE.md`.
- **Manual or external step:** If live Stripe webhook settlement requires test
  CLI / Owner Stripe test-card walk, record test-mode trigger + fallback clearly.
- **Out of bounds:** No visual polish pass and no database schema changes.
- **Hands to next slice:** 09H assumes Steps 0–5 are wired end-to-end and passing CI.

---

### Slice 09H — End-to-end evidence and Owner live walk

- **Serves:** `DOD.md` full walk + `LAUNCH-DOD.md` launch readiness sign-off.
- **Entry state:** Slices 09A–09G committed and verified on `sprint-09-purchase-flow`.
- **Build:** No code edits.
- **Pass condition:**
  - Full 6-beat journey (Steps 0–5) passes on desktop (`1440×900` modal) and
    mobile (`390×844` `/invest`) in test mode.
  - Independent `kimi-k2.7-code` auditor issues PASS in `REVIEW.md` against the
    final implementation commit SHA.
  - Owner accepts the live result.
- **Gates:**
  - `pnpm verify` → exit 0
  - `just verify-db` → PASS
  - Desktop + mobile E2E walk captures + ledger/Investor Pack SHA-256 verification
  - Independent audit (`REVIEW.md` PASS)
- **Evidence artifact:** `evidence/09H-*` (desktop & mobile screenshots, auth,
  quote, documents, KYC return, checkout return, Step 5 confirmation, MyStable,
  ledger export, executed pack SHA-256, command logs, and commit SHAs).
- **Manual or external step:** Owner executes or signs off any live external
  Stripe/Identity walk step; agent never submits real payments or KYC.
- **Out of bounds:** No code changes in this slice.
- **Hands to next slice:** Sprint 09 close (`STATE.md` → `COMPLETE`).

---

## Cross-slice hard stops

- Any use of fixture pricing in a live path.
- Any return to `view=verify` or `DevViewportToggle`.
- Deleting `website/src/components/BuyFlowModal.tsx` without updating `scripts/assert-purchase-fences.sh`.
- Any gold primary CTA (`bg-gold`) or un-tokenized class failing `assert-design-tokens.sh`.
- Any payment or KYC submission by the agent.
- Any new DoD or design-authority amendment without Owner approval.
- Any required gate failure left unresolved after three focused fixes.

## Sprint close gate

Slices 09A–09H pass required gates and independent audit (`REVIEW.md`) where
triggered, plus Owner acceptance. Current `pnpm verify`, `just verify-db`, and
evidence checks pass. Only then may `STATE.md` become `COMPLETE`.
