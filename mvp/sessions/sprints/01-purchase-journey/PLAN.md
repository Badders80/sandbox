# Sprint 01 — Purchase journey execution plan

Plan version: 1
Plan status: approved
Execution status: blocked — Slice A failed review; see `REVIEW.md` and `EXECUTION.md`

Parent: `../../../LAUNCH-DOD.md`

## One-sentence outcome

An authenticated investor with a confirmed full legal name can move from the
published Mulan terms through real engine documents and Stripe Identity to a
Stripe Checkout handoff without creating a sale or touching MyStable.

## Scope

In:

- account creation, email sign-in and Google sign-in;
- confirmed full legal name before document compilation;
- authenticated return to the same purchase stage;
- real engine quote for stake changes;
- PDS and SA loading and review;
- seven SA declarations and typed signature;
- Stripe Identity start, pending, return, failed and verified states;
- Stripe Checkout session creation and redirect;
- failure and recovery states for the above.

Out:

- webhook sale write;
- executed Investor Pack persistence;
- MyStable holding and PDF download;
- manual welcome email and proof-of-address follow-up;
- cloud website deployment;
- production Stripe configuration.

## Locked decisions

1. Terms are reviewable before login.
2. Authentication is required before entering Verify and Sign.
3. Email signup requires a full legal name.
4. Google sign-in requires a separate legal-name confirmation.
5. The name used for document compilation is the account's confirmed full legal
   name.
6. PDS and SA each require the investor to reach the end before acceptance is
   enabled. A document shorter than the viewport starts unlocked.
7. A KYC legal-name mismatch blocks automatic checkout and becomes an operator
   exception.
8. The website remains a client of the engine and keeps no pricing or legal
   compilation authority.

## State machine

```text
terms
  └─ review-and-sign
       ├─ auth-required → login/signup/OAuth → return
       ├─ documents-loading
       ├─ documents-review
       ├─ acceptance-complete
       ├─ identity-required
       ├─ identity-pending
       ├─ identity-failed → retry or operator exception
       ├─ identity-verified
       └─ checkout-creating → Stripe Checkout
```

The server owns account identity, quote, document versions, inventory and KYC
status. Client state is presentation and navigation only.

## Vertical slices

### A. Auth and legal-name entry

Build:

- a server-side Supabase session path suitable for the website;
- email signup and sign-in actions;
- Google OAuth start and callback;
- safe `next` handling back into `/marketplace/[slug]/invest`;
- full legal name at email signup;
- a legal-name confirmation surface for Google users and any account missing a
  usable name;
- sign-out;
- an invest-route guard at the transition to Verify and Sign.

Gate:

- email account creates one `accounts` row with `full_name`;
- Google account cannot enter Verify and Sign until a full legal name is saved;
- sign-in returns to the same horse, stage and selected stake;
- unauthenticated terms remain readable.

### B. Real quote adapter

Build:

- replace fixture quotes with `/api/purchase/quote`;
- load the initial engine quote for the published DSL;
- update the quote when the stake changes;
- validate the stake against engine minimum, maximum and step;
- handle loading, engine unavailable, listing unavailable and insufficient
  remaining stake;
- keep the persistent summary and mobile action synchronized with the server
  quote.

Gate:

- every displayed financial figure comes from the engine;
- selecting another stake issues one quote request and renders its result;
- fixture price data is no longer used by the active flow;
- no local pricing formula exists in `website/src`.

### C. Documents and acceptance

Build:

- fetch compiled PDS and SA through `/api/purchase/documents` after auth;
- render the complete returned Markdown inside `.legal-doc`;
- track document-scroll completion per PDS and SA;
- enable acceptance only after the investor reaches the end;
- show all seven canonical SA declarations;
- collect typed full legal name and compare it to the account name;
- preserve acceptance through identity redirects and browser back;
- show stale, expired or recompile-required states.

Gate:

- both acceptance boxes remain disabled until their documents are fully read;
- all seven declarations are required;
- signature must match the confirmed account full name;
- no acceptance is described as recorded until the engine confirms it;
- document text and hashes come from the engine response.

### D. Stripe Identity

Build:

- read the account KYC status before rendering identity;
- start Stripe Identity through `/api/purchase/identity`;
- redirect to Stripe and return to the purchase route;
- render pending, failed, cancelled and verified states;
- refresh status without losing the current stake or legal review state;
- block checkout while KYC is not verified;
- flag a legal-name mismatch as a manual exception.

Gate:

- a verified account can continue after confirming the account name;
- an unverified account receives a Stripe Identity redirect;
- pending and failed states explain recovery;
- no checkout can be created while KYC is pending or failed.

### E. Checkout handoff

Build:

- create checkout only after legal acceptance and verified identity;
- send the engine the selected stake, acceptance and success/cancel URLs;
- handle inventory loss, expired quote, stale documents, engine failure and
  repeated submission;
- redirect to hosted Stripe Checkout;
- leave no local success claim; Sprint 2 owns the return and sale.

Gate:

- checkout amount, stake and currency match the last engine quote;
- repeated activation cannot create two visible checkout attempts from one
  click;
- Stripe is the only card-entry surface;
- redirect target is the engine-provided hosted Checkout URL.

## Test plan

Unit and contract tests:

- auth validation, return-path sanitization and legal-name confirmation;
- quote loading and unavailable/error states;
- document scroll gating, including short documents and keyboard/reduced-motion;
- acceptance completeness and full-name matching;
- KYC state projection and mismatch handling;
- checkout button state and duplicate-submit guard;
- no fixture values on the active engine-backed path.

Browser checks:

- email signup → confirm name → terms → documents → KYC gate;
- existing verified investor → terms → documents → checkout;
- unauthenticated deep link to Verify and Sign → auth → same stage;
- Google user without legal name → confirmation → documents;
- PDS/SA incomplete → acceptance disabled;
- KYC pending/failed → checkout blocked;
- engine unavailable → recoverable screen;
- desktop 1440×900 and mobile 390×844 with no horizontal overflow.

## Dependencies

Required before the full browser walk:

- local Supabase and engine running;
- Google OAuth provider configured for local redirect;
- Stripe test secret available;
- `STRIPE_WEBHOOK_SECRET` configured for Identity callbacks;
- Stripe Identity enabled for the test account;
- one test investor and one verified-identity path.

Current local evidence:

- `STRIPE_SECRET_KEY` is present in the engine environment.
- `STRIPE_WEBHOOK_SECRET` is not present.
- Google OAuth is not configured in local Supabase.
- Existing login UI and helpers are not connected to routes.

## Main risks

| Risk | Control |
|---|---|
| Auth creates session state differently from the accepted SSR approach | Build auth on one server-client path and prove cookie refresh before engine calls |
| Google profile name differs from legal name | Require explicit legal-name confirmation before document compile |
| Document scroll gating becomes inaccessible | Treat short docs as read; support keyboard and reduced motion |
| Acceptance is lost across KYC redirects | Persist server-side where possible and return to a reconstructed stage |
| Client caches an old quote | Re-fetch quote before checkout and reject stale or mismatched amounts |
| Identity is pending when the user returns | Show polling/refresh state and never create checkout early |
| Fixture path remains reachable in production | Remove fixture selection from the active flow and test that engine calls are required |

## Evidence to keep

- route and commit;
- test output;
- desktop/mobile screenshots for each stage;
- one email login walk;
- one Google login/legal-name walk;
- one existing-verified identity walk;
- one KYC pending/failed walk;
- Stripe Checkout redirect URL and amount evidence;
- explicit confirmation that no sale or MyStable mutation happened.

## Definition of done

- An authenticated email investor and an authenticated Google investor can
  establish a confirmed full legal name.
- The real Mulan quote is loaded from the engine and changes with stake.
- The engine's PDS and SA are rendered in full.
- The investor cannot accept either document before reaching its end.
- All seven declarations and the matching typed legal name are required.
- Stripe Identity can be started, returned from and resolved into verified,
  pending or failed UI states.
- A verified investor reaches the hosted Stripe Checkout URL with the matching
  quote and acceptance.
- `pnpm verify` passes, desktop/mobile browser checks pass, and no purchase sale
  is written in this sprint.

## First action

Implement vertical slice A: auth and legal-name entry. Do not start quote wiring
until the authenticated account and return path are proven.
