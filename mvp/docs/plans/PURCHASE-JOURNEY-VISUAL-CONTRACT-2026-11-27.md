# Purchase journey — visual and state contract

Status: visual shell complete; engine wiring pending

## Goal

Replace the current five-screen modal with one dedicated purchase route that a
buyer can understand, refresh, link to and resume. The target is the horse page
plus three investor stages and a clear post-payment return. The flow must display
the complete investment decision before any legal, identity or payment action.

The existing `BuyFlowModal.tsx` is implementation evidence, not the visual
target.

## Flow shape

| Stage | Screen | Purpose |
|---|---|---|
| 0 | Horse page offer | Explain the offer, availability, price basis, split and campaign term |
| 1 | Investment terms | Choose the stake and read the full quote and payment schedule |
| 2 | Verify and sign | Review the legal pack, record declarations/signature, complete KYC |
| 3 | Pay | Confirm the final amount and complete hosted Stripe Checkout |
| Return | Purchase status | Poll for the sale, show confirmation and link into MyStable |

Stages 2 and 3 may contain internal sub-steps, but they must remain one route and
one visual progression. Do not return to stacked popups.

## Route and shell

- Route: `/marketplace/[slug]/invest`.
- One page container using the existing `max-w-6xl` and design tokens.
- Desktop: main action area plus a sticky purchase-summary rail.
- Mobile: same information in one column with a compact sticky summary and a
  44px-or-larger primary action.
- Browser back, refresh and a shared URL must resolve to a truthful server
  state. No purchase-critical state may exist only inside a React modal.
- A compact stage indicator shows `Invest / Verify & sign / Pay`.

## Required information contract

Every stage must render from one server-owned purchase view model:

```ts
type PurchaseView = {
  horse: { slug: string; legalName: string }
  offer: {
    status: 'available' | 'coming_soon' | 'fully_allocated' | 'closed'
    listedStake: number
    remainingStake: number
    minimumStake: number
    step: number
    investorSplit: number
    termEnd: string
  }
  quote: {
    stake: number
    ratePerPercentMonth: number
    monthlyAmount: number
    initialPayment: number
    depositReserveMonths: number
    prepaidMonths: number
    paymentModel: 'subscription_float' | 'upfront'
    totalContractPayments: number | null
  }
  legal: {
    pdsVersion: string
    saVersion: string
    pdsHash: string
    saHash: string
    declarations: string[]
    acceptanceRecorded: boolean
  }
  account: {
    required: boolean
    fullName: string | null
    kycStatus: 'verified' | 'unverified' | 'pending' | 'failed'
  }
  payment: {
    state: 'not_started' | 'creating' | 'redirected' | 'returned' | 'failed'
    checkoutReference: string | null
  }
  outcome:
    | { state: 'pending' }
    | { state: 'completed'; saleId: string; contractId: string | null }
    | { state: 'exception'; code: string; message: string }
}
```

The final shape may use existing `Listing`, quote, acceptance and checkout
types, but one orchestration layer must compose them. UI components must not
call five unrelated endpoints directly from button handlers.

## Stage detail

### 0 — Horse page offer

Show the horse identity and published offer. The primary action is
`Continue to investment`, not an instant purchase. Unavailable states use the
same card with an honest status and alternative action.

Required states: available, coming soon, fully allocated, closed, loading,
read failure.

### 1 — Investment terms

Show:

- stake selector with minimum, step and remaining capacity;
- rate per 1% per month;
- monthly amount for the selected stake;
- initial payment with the five-month breakdown;
- payment model and monthly obligations;
- investor split and campaign end.

Remaining inventory is not shown as sold merely because a stake is selected;
only a created checkout hold reduces it.

Primary action: `Review and sign`.

### 2 — Verify and sign

This stage has two ordered sub-steps in one shell:

1. **Legal pack:** PDS, SA, declarations and typed legal name; acceptance is
   recorded only at the final signing action.
2. **Identity:** reuse a verified account or start Stripe Identity; show pending,
   failed, cancelled and retry states without losing the legal acceptance.

Primary action after both succeed: `Continue to payment`.

### 3 — Pay

Repeat only the final payment facts: stake, initial amount due now, monthly
amount, payment model, investor split and refund sentence. The persistent summary
remains visible. Primary action opens hosted Stripe Checkout.

Do not create a local payment form or collect card data.

### Return — Purchase status

Return to MyStable or a dedicated status route. Poll the sale state only from the
real checkout/session identifiers. Show pending, completed, paid-unfulfilled,
expired and failed states. Never infer a sale from browser return alone.

## State machine

| From | Event | To |
|---|---|---|
| Horse offer | Continue | Investment terms |
| Investment terms | Quote loaded | Investment terms |
| Investment terms | Review and sign | Verify and sign / legal |
| Legal | Final signature | Verify and sign / identity |
| Identity | Verified | Pay |
| Identity | Pending or failed | Verify and sign / recovery |
| Pay | Checkout created | Hosted Stripe |
| Hosted Stripe | Browser return | Purchase status / pending |
| Webhook | Sale written | Purchase status / completed |
| Webhook or sweep | Exception | Purchase status / exception |

The server is authoritative for offer status, quote, acceptance, inventory and
sale outcome. The client state machine is presentation only.

## Visual rules

- Use the locked `website/DESIGN.md` authority only.
- Keep one container, one focus ring and 44px minimum touch targets.
- Primary button is the white `solid` treatment; gold remains an accent.
- Use one persistent summary rather than repeating a long quote block.
- Use progressive disclosure for legal prose; signature and declarations still
  require explicit review.
- No horizontal scrolling for steps, tabs or summary rows.
- No page-level horizontal rules as separators.
- Reduced-motion users receive the same complete state changes.

## Build order

1. Build the route shell, summary rail and fixture-backed visual states.
2. Review desktop and mobile with the real Mulan content and terms.
3. Lock the information hierarchy, copy and state coverage.
4. Add a purchase adapter mapping engine responses to `PurchaseView`.
5. Wire vertical slices: quote, legal acceptance, identity, checkout, return.
6. Add failure, concurrency and recovery tests before production configuration.

## Acceptance evidence

- Screenshots at 1440×900 and 390×844 for every stage and major state.
- Keyboard-only walk and reduced-motion walk.
- Refresh at each stage returns a truthful state.
- Browser back does not erase a completed legal acceptance.
- Quote, inventory, identity and sale state agree with the engine and DB.
- The seven-step commercial walk and four refusals in `DOD.md` remain intact.

## Implementation checkpoint — 2026-11-27

The fixture-backed visual shell is implemented on branch
`purchase-journey-visual` at commit `bcbdae1`.

- Route: `/marketplace/mulan-the-brave/invest`.
- Source: `website/src/components/purchase/PurchaseJourney.tsx`.
- Fixture data: `website/src/lib/purchasePreview.ts`.
- Visual proof: `website/tests/purchase-journey-visual.test.ts`.
- Product context: `website/PRODUCT.md`.

The shell implements terms, legal review and declarations, identity states,
payment and declined/cancelled states, confirming, complete and exception
returns. A `preview=1` query renders the state selector;
`?view=terms|verify|kyc-pending|kyc-failed|pay|payment-declined|payment-cancelled|confirming|complete|exception`
opens a specific state without the selector.

Verified:

- `pnpm verify` passes with 434 engine tests / 1 skipped and 78 website tests.
- Both production builds compile.
- Desktop 1440×900 and mobile 390×844 renders have no horizontal overflow.
- Mobile hides the full summary rail and keeps the persistent bottom action.
- All purchase controls remain inside 44px touch targets.
- The Impeccable detector returns no findings.

Not yet wired:

- No engine quote, document, identity or checkout request is made from this route.
- The fixture stake amounts are preview data and must be replaced by the engine
  quote adapter before any purchase action is exposed.

## Reference review — rebuild and audit

The rebuild flow mockups and audit reports were reviewed as evidence, not as a
visual authority.

Carry forward:

- explicit KYC states: redirecting, verifying, processing, failed, cancelled,
  retry and return;
- explicit checkout states: creating, redirecting, declined, cancelled, success
  returned and retry;
- explicit sale-finalisation states: webhook pending, sale written, duplicate
  callback and paid-but-unfulfilled exception;
- MyStable grouping for active, pending and completed holdings;
- a persistent desktop summary and mobile action surface;
- legal acceptance evidence that records the legal name, declarations,
  document hashes and timestamp;
- idempotent return handling and recovery when the browser return arrives before
  the webhook.

Do not carry:

- the modal/drawer as the primary purchase shell;
- the old five-step screen split;
- the old token palette or type rules in `sandbox/rebuild`;
- banned copy such as `tokenize`, `subscription`, crypto or ownership-solicitation
  language;
- hardcoded reservation durations or client-side assumptions about inventory;
- dev annotations and mock branches as production states.

The old `sandbox/rebuild` files and `evo/audit` reports remain reference-only.
The live authorities are `website/DESIGN.md`, the engine contracts and this
document.

## Out of scope

- Rewriting the engine purchase endpoints.
- Live Stripe or production KYC configuration.
- Additional horses or operator breadth.
- Automated billing, payouts or tax workflows.
