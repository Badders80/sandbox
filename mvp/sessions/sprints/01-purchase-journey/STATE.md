# Sprint 01 — Purchase journey

Status: active — plan ready, execution not started

## Current state

- Fixture-backed visual shell exists at
  `/marketplace/mulan-the-brave/invest`.
- The three investor stages and major states are implemented.
- No purchase data or action is wired to the engine.
- The execution contract is `PLAN.md` in this folder.

## Next action

Implement vertical slice A: authenticated account with a confirmed full legal
name and safe return to the purchase journey.

## Decisions

- Auth is required before documents are compiled.
- Terms may be reviewed before auth.
- Google users must confirm their full legal name.
- PDS and SA require end-of-document review before acceptance.
- A KYC legal-name mismatch blocks automatic checkout and becomes an operator
  exception.

## Blockers

- Google OAuth provider configuration is not present locally.
- `STRIPE_WEBHOOK_SECRET` is not present in `engine/.env.local`.
- Stripe Identity test access must be confirmed.
