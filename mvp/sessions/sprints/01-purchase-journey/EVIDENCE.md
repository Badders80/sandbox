# Sprint 01 evidence

Status: no accepted slice evidence; failed attempt rejected

## Failed attempt — 2026-11-27

- Attempt source: uncommitted Gemma3 changes on `purchase-journey-visual`.
- Review verdict: `FAIL` in `REVIEW.md`.
- `pnpm -C website test`: failed 4 of 5 purchase visual tests.
- `pnpm -C website build`: failed on incorrect route imports and a truncated
  `PurchaseJourney.tsx`.
- This attempt is not accepted evidence and must not be extended.

Replace the table rows only after a clean slice passes. Every row needs a live
result.

| Gate | Evidence | Result |
|---|---|---|
| Email signup and legal name | | |
| Google OAuth and legal-name confirmation | | |
| Safe return to purchase stage | | |
| Real engine quote | | |
| PDS/SA document review gate | | |
| Seven declarations and signature | | |
| Stripe Identity start and return | | |
| KYC pending/failed/verified | | |
| Stripe Checkout redirect | | |
| No sale or MyStable mutation | | |
| `pnpm verify` | | |
| Desktop and mobile smoke | | |
