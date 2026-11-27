# Launch DoD — V2 production handoff

Status: active

This is the production-launch plan for the one-horse V2 pilot. It does not
replace [`DOD.md`](DOD.md). The commercial trust floor proves that one real
purchase can be completed and proved. This document proves that the same path
can run persistently, safely and recoverably in production.

## Definition of done

A stranger can discover the published Mulan offer, complete the redesigned
purchase journey, pass identity verification, pay, receive and recover the
executed Investor Pack, and see the same purchase in MyStable and the operator
ledger. The website, engine and cloud database use one accepted configuration,
the path survives the documented failure states, and rollback and security
controls have evidence.

## Current position

| Phase | State |
|---|---|
| A. Engine and visual baseline | Complete locally; release push pending |
| B. Persistent website plumbing | Started as uncommitted SSR/middleware work |
| C. Purchase-journey redesign | Next visual contract |
| D. Production money path | Not started |
| E. Post-sale legal and recovery | Partially built; production proof outstanding |
| F. Security cutover | Not started |

## Work plan

### A. Release the accepted baseline

1. Review and push the four verified commits ahead of `origin/dsl-sidequest`.
2. Preserve the current SSR/middleware work separately from the release commits.
3. Record the reviewed commit and gate evidence in `CONTINUE.md`.

Exit gate: the accepted engine/cloud/website baseline exists on the remote,
and the remaining work is represented by a clean local work state.

### B. Promote persistent website integration

4. Promote `@supabase/ssr`, middleware, server/client helpers and cookie
   handling behind the existing website behaviour.
5. Point the persistent website configuration at the accepted cloud pilot,
   without changing the local-development path.
6. Add deployment configuration, environment documentation and a cloud/local
   rollback procedure.

Exit gate: a preview deployment proves public reads, login/session cookies,
RLS visibility, private-row denial and rollback using the accepted cloud
project.

### C. Design and build the purchase journey

7. Lock the purchase-flow state machine, information contract and screen
   structure before wiring endpoints.
8. Build the visual flow with real Mulan values, legal versions and all loading,
   error, identity, inventory and return states.
9. Wire the flow in vertical slices: quote, legal acceptance, identity, checkout
   and sale return.

Exit gate: the local end-to-end purchase walk passes against the real engine
contract and the four commercial refusals remain intact.

### D. Production money path

10. Configure live or production-equivalent Stripe checkout and webhooks.
11. Finalise KYC-provider configuration, failure, cancellation and
    reverification states.
12. Harden inventory allocation for concurrent purchasers, stale sessions,
    waitlist intent and oversubscription protection.

Exit gate: one complete purchase and its refusal matrix pass with production
configuration, with no duplicate sale and no negative inventory.

### E. Post-sale legal and recovery

13. Generate the executed Investor Pack, persist the contract ID, attach the
    exact PDF to the buyer email and serve the same bytes in MyStable.
14. Store and verify the immutable external archive and manifest.
15. Exercise offsite backup, restore and post-sale term-freeze recovery.

Exit gate: a buyer can recover the same executed document and the operator can
restore the sale record from the documented recovery path.

### F. Security and cutover

16. Apply Cloudflare Access or equivalent protection to the private engine
    host.
17. Rotate exposed or development credentials in one coordinated cutover.
18. Switch traffic, run the launch walk and retain the evidence package.

Exit gate: the public site is live, the private engine is protected, secrets
have been rotated, and the launch walk and rollback evidence are recorded.

## Non-negotiable gates

- No oversell.
- No payment without either one sale or a recorded exception.
- No sale without a frozen, recoverable Investor Pack.
- No ledger that disagrees with the money.
- No second price authority.
- No production cutover without rollback evidence.

## Not in this launch

- Multiple live horses or owners beyond the pilot.
- Automated monthly billing, dunning, payouts or tax workflows.
- Public self-service beyond buying and MyStable.
- Media generation, studio integration or a second design system.
- Broad operator features not required by the one-horse sale.

## Next action

Finish the documentation authority reset, complete local branch hygiene, then
write the purchase-journey visual contract with its state machine and data
contract before implementing screens.
