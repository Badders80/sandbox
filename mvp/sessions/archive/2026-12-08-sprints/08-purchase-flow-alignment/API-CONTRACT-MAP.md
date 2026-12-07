# Sprint 08 — API Contract & Flow Map

**Purpose:** Zero-assumption mapping of every API, hook, and flow needed for the locked 6-step purchase flow. Maps V2 frontend → Engine APIs → Legacy behavioural reference.

---

## 1. API Inventory (V2 Frontend → Engine)

| Step | V2 Frontend Call | Engine Endpoint | Legacy Reference | Purpose |
|------|------------------|-----------------|------------------|---------|
| **0 (Rail)** | `fetch('/api/purchase/quote', { dslId })` | `GET /api/purchase/quote` | `horses-data.ts:getCampaignPricing()` + `computeDslPricing()` | Live quote for min stake |
| **0 (Rail)** | `fetch('/api/purchase/quote', { dslId, stake })` | `POST /api/purchase/quote` | Same | Quote updates on stepper change |
| **1 (Terms)** | Same as Step 0 | Same | Same | Real-time pricing for stepper |
| **2 (Docs)** | `fetch('/api/purchase/documents', { dslId, stake })` | `POST /api/purchase/documents` | `legal_engine:compileLegalPack()` + `horses-data.ts:getCompiledLegalPackForCampaign()` | Compile PDS/SA for stake |
| **3 (KYC)** | `fetch('/api/purchase/identity', { acceptance, returnPath })` | `POST /api/purchase/identity` | `kyc/create-session/route.ts:createVerificationSession()` | Start Stripe Identity |
| **3 (KYC)** | `fetch('/api/purchase/identity', GET)` | `GET /api/purchase/identity` | `kyc/create-session/route.ts:hasPassedIdentityVerification()` | Poll/recheck KYC status |
| **4 (Pay)** | `fetch('/api/purchase/checkout', { dslId, stake, acceptance, successUrl, cancelUrl })` | `POST /api/purchase/checkout` | `checkout/create-session/route.ts` | Create Stripe Checkout session |
| **5 (Confirm)** | Poll `/api/purchase/identity` + webhook | Engine webhook → DB | `webhooks/stripe/route.ts` | Confirm payment, write sale |

---

## 2. Engine API Contracts (Exact Shapes)

### 2.1 Quote API — `/api/purchase/quote`

**Request:**
```ts
// Initial (min stake)
{ dslId: string }
// On stake change
{ dslId: string; stake: number }
```

**Response (EnginePurchaseQuote):**
```ts
{
  dslId: string
  horseLegalName: string
  paymentModel: 'subscription_float' | 'upfront'
  stake: number                 // investor-facing %
  effectiveMinStake: number     // %
  maxStake: number              // %
  step: number                  // %
  initialPaymentNzd: number     // join float + 2 months
  monthlyPaymentNzd: number     // per month thereafter
  termStart: string             // ISO date
  endDate: string               // ISO date
  termMonths: number
  investorSplit: number         // %
  refundSentence: string        // fixed sentence from OUTCOME.md
}
```

**Legacy equivalent:** `horses-data.ts:getCampaignPricing(campaign, stakePct)` → `computeDslPricing(wholesaleMonthlyNzd, stakePct)`

**Legacy pricing math:**
- `monthlyLeasePaymentUnitNzd` = wholesaleMonthlyNzd × stakePct
- `joinFloatUnitNzd` = 3 × monthlyLeasePaymentUnitNzd (3-month deposit reserve)
- `initialPaymentNzd` = joinFloatUnitNzd + 2 × monthlyLeasePaymentUnitNzd

---

### 2.2 Documents API — `/api/purchase/documents`

**Request:**
```ts
{
  dslId: string
  accountId: string
  stake: number
  executedDate?: string  // today's ISO date for SA execution block
}
```

**Response (EngineCompiledDocuments):**
```ts
{
  account: { id: string; fullName: string; email: string; kycStatus: string }
  quote: EnginePurchaseQuote
  pack: {
    pds: { markdown: string; hash: string }  // SHA-256 of markdown
    sa: { markdown: string; hash: string }   // SHA-256 of markdown (stake-specific)
    version: string
  }
  declarations: readonly string[]  // BUY_FLOW_SA_DECLARATIONS (7 items)
}
```

**Legacy equivalent:** `legal_engine:compileLegalPack()` + `horses-data.ts:getCompiledLegalPackForCampaign(campaign, stakePct, execution)`

**Key legacy behaviours:**
- PDS = offer document (same for all investors at default 1.0% stake)
- SA = investor-specific (includes execution block: investorName + executionDate)
- SHA-256 of markdown MUST match what investor ticked (webhook recompiles and compares)
- `shareCount` = totalSyndicateStakePct / stakeStepPct (locked share math)

---

### 2.3 Identity (KYC) API — `/api/purchase/identity`

**Request (POST — start):**
```ts
{
  accountId: string
  acceptance: {
    pdsAccepted: boolean
    saAccepted: boolean
    declarationsAccepted: readonly string[]
    typedSignature: string
  }
  confirmedFullName?: string
  returnUrl: string  // where Stripe redirects after KYC
}
```

**Response (EngineIdentityOutcome):**
```ts
// Success — verification required
{ status: 'verification_required'; verificationSessionId: string; verificationUrl: string }
// Success — already verified
{ status: 'verified'; fullName: string; stripeIdentityId: string | null }
```

**Request (GET — recheck):**
```ts
GET /api/purchase/identity
```

**Response (GET):**
```ts
{ ok: true; kycStatus: AccountKycSummary; kycVerifiedName: string | null }
```

**Legacy equivalent:** `kyc/create-session/route.ts:createVerificationSession(userId, returnUrl, { slug })`

**Legacy behaviours:**
- Checks `profiles.kyc_status` and `stripe_verification_session_id` before creating new session
- If `kyc_status === 'verified'` or prior session passed → returns `{ alreadyVerified: true }`
- Writes `stripe_verification_session_id` + `kyc_status = 'pending'` to profile
- Return URL = `${origin}/marketplace/${horseSlug}?kyc=return` (modal can trigger checkout after)

---

### 2.4 Checkout API — `/api/purchase/checkout`

**Request:**
```ts
{
  dslId: string
  accountId: string
  stake: number
  acceptance: {
    pdsAccepted: boolean
    saAccepted: boolean
    declarationsAccepted: readonly string[]
    typedSignature: string
  }
  stripeIdentityId?: string | null
  successUrl: string
  cancelUrl: string
}
```

**Response (EngineCheckoutSession):**
```ts
{
  checkoutSessionId: string
  checkoutUrl: string
  quote: EnginePurchaseQuote
}
```

**Legacy equivalent:** `checkout/create-session/route.ts`

**Legacy behaviours (critical):**
1. **KYC gate first** — rejects with `KYC_REQUIRED` if `kyc_status !== 'verified'`
2. **Reservation (inventory lock)** — calls `reserve_campaign_shares` RPC:
   - Converts `%` → step-units via `stakePctToStepUnits(stakePct, stepPct)`
   - TTL = `RESERVATION_TTL_MINUTES` (60 min)
   - Re-hold if < `HOLD_REUSE_HEADROOM_MINUTES` left
3. **Legal hash validation** — `assertAcceptedDocsUnchanged(userId, horseSlug, units, execution)` compares acceptance row hashes to current compile
4. **Stripe session** — `buildSubscriptionCheckoutParams` with metadata:
   - `pds_hash`, `sa_hash`, `investor_name`, `execution_date`
   - `expires_at` = `checkoutSessionExpiresAtUnix()` (buyer's clock, min 30 min)
5. **Link reservation → session** — `linkReservationToSession(reservationId, session.id)`
6. **Extend reservation** — `extendReservation(reservationId, RESERVATION_TTL_MINUTES)` so hold follows session
7. **Expire superseded session** — only ONE payable session per investor
8. **On any error after reservation** — `releaseReservation({ reservationId, reason })`

**Error codes (legacy → investor copy):**
| Code | Investor Copy |
|------|---------------|
| `KYC_REQUIRED` | "Identity verification is required before checkout. This is a one-time check under New Zealand law." |
| `INVALID_STAKE` | "Stake must be a multiple of {step}%" |
| `RESERVE_FAILED` | "That stake was just acquired by another co-owner. Available stake is now {max}%." |
| `STRIPE_DECLINE` | "Your payment could not be processed by your card provider. Please try a different card, or contact your bank." |
| `STRIPE_CONFIG_ERROR` | "We could not start the payment step just now. Nothing has been charged. Please try again shortly." |
| `ACCEPTED_SA_SUPERSEDED` | "The Syndicate Agreement has been updated since you accepted it. Please review and accept the current version before paying." |
| `ACCEPTED_PDS_SUPERSEDED` | "The Product Disclosure Statement has been updated since you accepted it. Please review and accept the current version before paying." |
| `ACCEPTANCE_REQUIRED` | "Review and accept the Product Disclosure Statement and the Syndicate Agreement before paying." |
| `ALREADY_HELD` | "You already hold a stake in this thoroughbred." |

---

## 3. Modal / Container Architecture

### 3.1 Current V2 Structure

**PurchaseJourney.tsx** — accepts `presentation: 'page' | 'modal'` prop
- `presentation='modal'` → renders in `PurchaseModalHost` portal
- `presentation='page'` → renders at `/marketplace/[slug]/invest` route

**PurchaseModalHost.tsx** — modal shell:
- Portal to `document.body`
- Fixed inset backdrop (`bg-canvas/95 backdrop-blur-md`)
- `role="dialog" aria-modal="true"`
- Focus trap (`FOCUSABLE_SELECTOR`)
- Escape key closes
- Backdrop click closes
- Body scroll lock (`overflow: hidden`)
- `#horse-page-content` set `inert` when open
- Focus restoration on close

**Mobile route:** `/marketplace/[slug]/invest?view=<stage>&stake=<value>`
- Deep-linkable
- Uses same `PurchaseJourney` with `presentation='page'`

### 3.2 Locked Spec Requirements

| Aspect | Locked Spec | V2 Current | Gap |
|--------|-------------|------------|-----|
| **Desktop Steps 1–5** | Single modal shell over horse page | ✅ Single modal shell exists | Need consistent header (back, close, progress bar) across all steps |
| **Mobile Steps 1–5** | Full-screen `/invest` route | ✅ Route exists | Need progress bar in header |
| **Step 0 (Rail)** | Sticky 300px desktop, conversion bar mobile | `HorseConversion` / `HorseOfferRail` | Missing: price per 1%, stepper, 4-row summary, governance card |
| **Step 1 (Terms)** | Stepper, 4-row summary, governance card | `TermsStep` has stepper + summary | Missing: governance card, progress bar (3-stage vs 5-segment) |
| **Step 2 (Docs)** | Accordion PDS/SA, name-bound signing | `VerifyStep` uses `<details>` + checkboxes | Missing: accordion, name-bound "I [First] [Last]", declarations select-all, SA locked until PDS |
| **Step 3 (KYC)** | Dedicated screen, landing gate, QR, return-to-origin | Inline in `VerifyStep` | **Major gap** — no dedicated KYC screen, no landing gate, no QR, no return-to-origin |
| **Step 4 (Pay)** | Commitment card, Stripe badge, explicit retry | `PayStep` has summary + error | Missing: commitment card, Stripe trust badge, "Try again" / "Contact" / "Back" |
| **Step 5 (Confirm)** | Celebration, ownership record, 2 exits | `OutcomeStep` operational | Missing: celebration, "Welcome to Ownership", two exits (Marketplace / MyStable) |

---

## 4. Auth / Redirect Flow (Not Signed In)

### 4.1 Locked Spec
> "Auth gate: if not signed in → redirect to create account (same as 'Get Started'). After creation → return to Step 2."

### 4.2 V2 Current (PurchaseJourney.tsx:1010-1017, 1289-1302)
```ts
// Deep link entry without signedIn
window.dispatchEvent(new CustomEvent('open-entry-gate', { detail: { returnPath } }))

// Review and Sign CTA (Terms → Verify)
function handleReviewAndSign() {
  const next = verifyReturnPath()  // `/marketplace/[slug]/invest?view=verify&stake=X`
  if (!signedIn) {
    window.dispatchEvent(new CustomEvent('open-entry-gate', { detail: { returnPath: next } }))
    return
  }
  window.history.replaceState(null, '', next)
  setView('verify')
}
```

### 4.3 EntryGateModal (Sprint 06) — Return Path Handling
- Opens on `open-entry-gate` event
- `returnPath` passed through `detail`
- After sign-in/sign-up → redirects to `returnPath`
- Focus restoration to trigger button

### 4.4 Gap for Sprint 08
- **Return to Step 2 specifically** — current `verifyReturnPath()` returns `view=verify` (Step 2), which is correct
- **Preserve stake through auth flow** — `returnPath` includes `stake=` param, which `PurchaseJourney` reads via `initialStakeValue` and `initialView`
- **Need to verify**: After account creation, does `returnPath` survive the Supabase email confirmation redirect?

---

## 5. Name Flow (Signup → PDS/SA)

### 5.1 Locked Spec
> "PDS section: shows 'I [FirstName] [LastName]...' with approve/edit name. Tick to sign → SA opens automatically... SA section: name signing tick (uses PDS name)"

### 5.2 V2 Current Account Data
```ts
// PurchaseJourneyProps
accountSummary?: PurchaseAccountSummary | null
// PurchaseAccountSummary
{
  id: string
  firstName: string
  lastName: string
  fullName: string
  legalNameConfirmedAt: string | null
  kycVerifiedName: string | null
  kycStatus: AccountKycSummary
}
```

### 5.3 Sprint 06 Account Display
- `accountDisplayName.ts:resolveAccountFirstName()` uses `accounts.first_name` → first token of `full_name`
- `AccountNavBar` shows `Hi, <FirstName>` + Sign Out
- `NameConfirmation` component handles legal name confirmation sub-gate

### 5.4 Gap for Sprint 08
- **PDS name binding** — Need to pass `accountSummary.firstName` + `lastName` to `VerifyStep` for "I [First] [Last]" display
- **SA name reuse** — SA should use the PDS-confirmed name (not re-prompt)
- **Legal name confirmation** — Sprint 06 moves confirmation to Step 2; need to ensure `legalNameConfirmedAt` is set at PDS tick, not signup

---

## 6. Inventory / Reservation (Oversell Guard)

### 6.1 Legacy Flow (Critical Path)
```
1. Checkout API called
2. assertCheckoutCampaign() — validates campaign exists, price set, legal docs approved
3. pricingForUnits() — computes pricing
4. resolveLegalHashes() — compiles PDS/SA for stake
5. assertAcceptedDocsUnchanged() — compares acceptance row to current compile
6. reserve_campaign_shares RPC:
   - Input: inventoryId, userId, stepUnits, TTL (60 min)
   - Converts % → step-units (0.5% or 0.10% steps)
   - Returns reservationId + expiresAt
7. Stripe Checkout session created with expires_at
8. linkReservationToSession(reservationId, session.id)
9. extendReservation(reservationId, TTL) — hold follows session
10. On error after reservation: releaseReservation()
11. On superseded session: expireCheckoutSession(oldSessionId)
```

### 6.2 Stripe Session Expiry
- `checkoutSessionExpiresAtUnix()` — buyer's clock
- Stripe minimum: 30 minutes
- Reservation TTL: 60 minutes (longer than session)
- `HOLD_REUSE_HEADROOM_MINUTES` — re-hold if hold too near expiry

### 6.3 V2 Gap
- V2 `PurchaseJourney` calls `/api/purchase/checkout` which should replicate this
- **Need to verify** Engine `/api/purchase/checkout` implements identical reservation logic
- **No client-side inventory check** — server is authority (correct)

---

## 7. KYC / Stripe Identity Flow

### 7.1 Legacy Flow
```
1. POST /api/kyc/create-session { horseSlug }
2. Checks profile.kyc_status + prior stripe_verification_session_id
3. If verified → { alreadyVerified: true }
4. Creates Stripe Identity session with returnUrl = /marketplace/[slug]?kyc=return
5. Writes profile: stripe_verification_session_id, kyc_status='pending'
6. Returns { url: session.url, sessionId: session.id }
7. Frontend: window.location.assign(url)
8. Stripe redirects to returnUrl
9. Frontend detects ?kyc=return → polls /api/kyc/create-session (GET) or webhook fires
10. Webhook: stripe_identity.verification_session.verified → updates profile kyc_status='verified'
```

### 7.2 V2 Current (PurchaseJourney.tsx:1116-1159)
```ts
async function startIdentity() {
  const response = await fetch('/api/purchase/identity', {
    method: 'POST',
    body: JSON.stringify({
      slug: preview.horse.slug,
      returnPath: `/marketplace/${preview.horse.slug}/invest?view=verify&stake=${quote.stake}`,
      acceptance: { pdsAccepted, saAccepted, declarationsAccepted, typedSignature }
    })
  })
  // outcome: { status: 'verification_required', verificationUrl } or { status: 'verified' }
  if (data.outcome.status === 'verification_required') {
    setKycOverride(KYC_PENDING)
    window.location.assign(data.outcome.verificationUrl)  // Full page redirect
  }
}
```

### 7.3 Gaps for Sprint 08
| Locked Spec | V2 Current | Gap |
|-------------|------------|-----|
| **Landing gate** — explanation + CTA before redirect | Direct redirect from `VerifyStep` | Need dedicated KYC screen with landing gate |
| **QR handoff** (desktop → mobile) | None | Need QR code component |
| **Return-to-origin** (desktop returns to desktop) | `returnPath` includes `view=verify` | Need device detection + origin tracking |
| **Returning investor** — "Confirm this is [Name]" checkbox | Shows "Identity complete" passive text | Need active confirmation checkbox |
| **Failed KYC** — amber, operator contact, retry | Shows error text | Need dedicated failed state with options |

---

## 8. Acceptance / Signature Flow

### 8.1 Legacy (Locked Spec)
1. **PDS** — scroll to end → "Accept & Complete" → "I [FirstName] [LastName]..." → tick → SA opens
2. **SA** — locked until PDS done → scroll to end → declarations (with select-all) → name tick (uses PDS name) → "Signed ✓"
3. **Both "Signed ✓"** → CTA "CONTINUE TO VERIFICATION" enables
4. **Acceptance recorded ONCE at checkout** (not at Step 2)

### 8.2 V2 Current (PurchaseJourney.tsx:684-755)
- Uses `<details>` for PDS/SA (not accordion)
- Checkboxes: "I have read and accept the PDS/SA" (generic, not name-bound)
- Declarations: individual checkboxes, no select-all
- Typed signature: "Type your full legal name to sign" (matches fullName)
- Acceptance persisted to `sessionStorage` keyed by `dslId` + stake + hashes

### 8.3 Gaps for Sprint 08
| Locked Spec | V2 Current | Gap |
|-------------|------------|-----|
| Accordion (one open, max space) | `<details>` (both can be open) | Need accordion component |
| Name-bound "I [First] [Last]" | Generic "I have read and accept" | Need name injection from account |
| SA locked until PDS complete | Both visible | Need conditional render |
| Declarations select-all | Individual only | Need select-all toggle |
| SA uses PDS name | Separate typed signature | SA should reuse PDS name |
| Acceptance at checkout only | Persisted in sessionStorage per step | Move persistence to checkout |

---

## 9. Payment Gate (Step 4)

### 9.1 Locked Spec
- Landing: "Next we'll take you to Stripe to pay"
- Commitment card: horse, stake, initial (large), monthly, term end
- Stripe trust badge: "Secure Checkout by Stripe" + 256-bit encrypted
- CTA: "🔒 Pay $XX with Stripe →" (nothing leaves until pressed)
- Declined: "Payment Cancelled/Failed" + "Nothing charged" + 3 options: Try again / Contact / Back

### 9.2 V2 Current (PayStep.tsx:820-900)
- Has settlement breakdown (dl with stake, initial, monthly, campaign end, investor split)
- Has LockIcon + "Card details entered on Stripe's secure page"
- Error states for declined/cancelled with copy
- **Missing**: Commitment card (large initial), Stripe trust badge, explicit "Try again" button (only shows error), "Contact Evolution" option

---

## 10. Confirmation (Step 5)

### 10.1 Locked Spec
- Celebration halo + green checkmark
- "Welcome to Ownership"
- Ownership record: Contract Ref, Syndicate ID, Identity ✓, Payment ●, Status ●
- Two exits: "Return to marketplace" + "View MyStable →"

### 10.2 V2 Current (OutcomeStep.tsx:902-957)
- `complete` state: "Your stake is recorded" (operational, not celebratory)
- Shows Contract Ref, Investor Pack, Proof of address
- Single exit: MyStable link (via `action.href = '/mystable'`)
- **Missing**: Celebration, "Welcome to Ownership", two exits

---

## 11. Sprint 08 Execution Gates (Per Slice)

### Slice A — Right Rail (Step 0)
- [ ] Rail shows $65/month per 1%, AVAILABLE green badge, "Become an Owner" CTA
- [ ] CTA opens modal (desktop) / `/invest` route (mobile)
- [ ] Sticky 300px desktop, conversion bar mobile
- [ ] `pnpm verify` + `just verify-db` PASS

### Slice B — Terms & Container (Step 1)
- [ ] Desktop: modal over horse page, horse page visible, body scroll locked
- [ ] Mobile: full-screen `/invest` route
- [ ] Consistent modal shell: header (back, close, 5-segment progress bar), content, footer (CTA)
- [ ] Stepper: −/+, editable field, live pricing
- [ ] 4-row summary + governance card
- [ ] CTA "INVESTMENT TERMS & CONDITIONS" → Step 2

### Slice C — Documents (Step 2)
- [ ] Auth gate: not signed in → redirect to create account → return to Step 2
- [ ] Accordion: PDS + SA, one open at a time
- [ ] PDS: scroll-to-end → "I [FirstName] [LastName]..." approve/edit → tick → auto-open SA
- [ ] SA: locked until PDS done → scroll-to-end → declarations + select-all → name tick (uses PDS name)
- [ ] CTA "CONTINUE TO VERIFICATION" disabled until both "Signed ✓"
- [ ] Acceptance recorded at checkout only

### Slice D — KYC (Step 3)
- [ ] Dedicated KYC screen (not inline)
- [ ] Landing gate: explanation + "Verify with Stripe Identity" CTA
- [ ] QR handoff (desktop → mobile) with return-to-origin
- [ ] Returning investor: active "Confirm this is [Name]" checkbox
- [ ] Failed: amber, operator contact, retry/contact/exit options

### Slice E — Payment (Step 4)
- [ ] Landing gate: commitment card + Stripe trust badge
- [ ] CTA "🔒 Pay $XX with Stripe →" (nothing leaves until pressed)
- [ ] Declined: 3 recovery options (Try again / Contact / Back to marketplace)

### Slice F — Confirmation + Walk (Step 5)
- [ ] Celebration, "Welcome to Ownership", ownership record, 2 exits
- [ ] Full 6-step live walk: sale/ledger/pack/recovery/rollback evidence
- [ ] Kimi audit

---

## 12. Dependencies & Prerequisites

| Dependency | Status | Notes |
|------------|--------|-------|
| Sprint 07 complete | ✅ | Live walk done, Google OAuth working |
| Engine APIs deployed | ⚠️ | Verify `/api/purchase/*` endpoints match contracts above |
| Stripe Identity test mode | ⚠️ | Need test webhook endpoint |
| Google OAuth (07E) | ✅ | Production client configured |
| V2 modal shell exists | ✅ | `PurchaseModalHost` — needs header progress bar |
| V2 `PurchaseJourney` exists | ✅ | Needs refactor for accordion, KYC screen, payment gate, confirmation |

---

## 13. Risk Register

| Risk | Impact | Mitigation |
|------|--------|------------|
| Engine API contracts diverge from legacy | HIGH | Verify each endpoint against legacy in Slice A before proceeding |
| Stripe Identity test webhook not configured | MEDIUM | Owner to confirm test endpoint in Slice D manual step |
| `returnPath` breaks after email confirmation | MEDIUM | Test auth flow end-to-end in Slice C |
| Name split (first/last) not in account | LOW | Sprint 06 stores `first_name`/`last_name`; fallback to `full_name` split |
| Modal focus/accessibility regressions | MEDIUM | Use existing `PurchaseModalHost` focus trap; test with axe |
| Inventory reservation race conditions | LOW | Server-side only; Engine handles |

---

*Generated 2026-12-04. This map is the authoritative reference for Sprint 08 execution. Update if Engine API contracts change.*