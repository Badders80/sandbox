# Sprint execution — 04-production-money-path — Slice C

Status: STEP 1 COMPLETE — Slice B PASS Owner-accepted 2026-12-02

## Baseline

- Branch: `purchase-journey-visual`.
- Implementation: `purchase-journey-visual` at `3a47db6`
  (`3a47db6e027f8b6b561c770a81bbd11b02c75394`).
- Worktree: clean except the documented untracked banner PDFs and
  `website/.impeccable/`.
- Plan: `PLAN.md` v1.5; Slice B audit PASS independently recorded in `REVIEW.md`.
- Review verdict: Slice B `PASS`; Owner accepted 2026-12-02.
- Fly: `engine-curious-dew-5954`, current Slice C setup release v8,
  Machine `8d9269be215098`, Sydney.
- Test target: `bnxytinikttypaxixemw`, schema `00035`, 0 checkouts, 0 sales,
  Mulan inventory `5.00 / 5.00`, 2 test Auth users/accounts.
- Dedicated Vercel project: `evolution-3-0-money-preview`
  (`prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`).
- Current Preview: `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib` with
  `WEBSITE_BUY_ENABLED=true` in Preview scope.
- Rollback pointer: `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` with buying disabled.
- Accepted Sprint 03 preview: `evolution-3-0-preview`; do not change.
- Entry Stripe state: no hosted webhook registered. Step 1 has since registered
  `we_1UhxLEJ2fl0Q0SxY7Ayt3114` and deployed the Stripe/webhook secrets on Fly.

## Slice contract (copied from `PLAN.md`)

- **Slice:** C — Real hosted Identity and Checkout handoff.
- **Serves:** LAUNCH-DOD D step 11 and the Identity half of step 10.
- **Entry state:** Slice B PASS; test DB has 0 checkouts and 0 sales; no hosted
  webhook registered.
- **Build:** register the hosted Stripe test webhook and set its signing secret on
  Fly; prove a real Stripe Identity test session starts, returns through the website
  and state moves through pending/requires-input/verified or failed/cancelled as
  delivered by Stripe; add the server-owned exact-website-origin allowlist for Identity
  return and Checkout success/cancel URLs with refusal tests; prove checkout is refused
  until the account is verified and acceptance is complete; create one real test
  Checkout session with matching amount/stake/currency and one open inventory hold;
  create a second and complete it with a declined test card; require the Stripe-signed
  `payment_intent.payment_failed` hosted webhook with HTTP 2xx, no sale and no
  success/email side effect; expire/release the failed-payment hold exactly once; then
  cancel/expire the first checkout and prove that hold releases exactly once.
- **Pass condition:** Stripe-signed hosted webhooks resolve the Identity, successful
  Checkout-creation, declined-payment and cancellation/expiry lifecycles. A valid test
  buyer reaches hosted Checkout; declined payment writes no sale; both failed and
  cancelled holds return inventory exactly once; no sale exists yet.
- **Hands to next slice:** hosted Identity, signed webhook and checkout reservation
  are proven.

## Implementation bounds

- Likely engine source: `engine/src/lib/purchase.ts`, `engine/src/lib/stripe.ts`,
  purchase API routes and `engine/src/app/api/stripe/webhook/route.ts` as needed.
- Likely website source: `website/src/app/api/purchase/identity/route.ts`,
  `website/src/app/api/purchase/checkout/route.ts` and related payment-flow components
  only as needed.
- Tests allowed: focused updates in `engine/tests` and `website/tests` that cover the
  redirect-origin refusals, hosted-webhook handling and state transitions.

## Out of bounds

- Completing payment, writing a sale, live mode, fixture-based KYC.
- Pilot state, production aliases, Sprint 03 preview state.
- Credential rotation.

## Gates

- `pnpm verify` from `/home/evo/evolution/engine_v2/website` → exit 0.
- Redirect-origin gate → cross-origin return/success/cancel attempts and
  forwarded-host substitution are rejected before any Stripe object is created.
- Stripe webhook delivery log → 2xx for required signed events; 4xx for a bad
  signature.
- Identity lifecycle walk → expected state transitions recorded.
- Declined-payment walk → signed `payment_intent.payment_failed` delivered with 2xx;
  checkout not completed; 0 sales; no success/email side effect.
- Test DB guard → two terminal checkout attempts, both holds returned once, 0 sales,
  Mulan inventory restored to `5.00 / 5.00`.
- Browser screenshots of identity states, hosted Checkout redirect, declined-payment
  return/retry state and cancellation state.
- Sprint artifacts → `just -f sessions/sprints/justfile check-sprint
  04-production-money-path` PASS.

## Evidence

Required Slice C artifacts include:

- `slice-c-webhook.log`
- `slice-c-identity.log`
- `slice-c-checkout.log`
- `slice-c-payment-failure.log`
- `slice-c-payment-failure.png`
- Stripe event JSON with secrets removed
- browser evidence for identity states, hosted Checkout redirect, declined return
  state and cancellation state
- test DB guards/hold-release evidence
- final `pnpm verify`, `check-sprint` and diff checks

No secret key, webhook signing secret, cookie value or token may enter evidence.
Stripe event IDs and test-mode object IDs are required.

## Stop conditions

- The exact test database guard fails or any pilot write occurs.
- The return/success/cancel URL is derived from an untrusted browser-supplied origin.
- A required Stripe event is substituted by a fixture or unsigned request.
- The declined-payment `payment_intent.payment_failed` event is not delivered to the
  hosted webhook with HTTP 2xx.
- Inventory is returned more than once or a sale is written before Slice E.
- Any credential, cookie value, JWT or signing secret enters evidence.

## Standard handoff line

```text
Next: run the audit on Slice C from /home/evo/sandbox/mvp/sessions/sprints/04-production-money-path against the implementation commit, Fly release and Vercel deployment IDs recorded in EVIDENCE.md.
```
