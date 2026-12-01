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
| A. Engine and visual baseline | Complete — push done: origin/dsl-sidequest @ 632198d |
| B. Persistent website plumbing | Complete — preview, public reads, Auth, hardened cookies, RLS and rollback proven; Round 7 audit PASS |
| C. Purchase-journey redesign | Complete — Sprint 01 Round 5 audit PASS |
| D. Production money path | EXECUTING — Sprint 04 Slice B evidence ready; audit pending |
| E. Post-sale legal and recovery | Partially built; production proof outstanding |
| F. Security cutover | Not started |

## Sprint map

Sprints are delivery chunks, not fixed calendar lengths. Each sprint must leave
an evidence-backed state that the next sprint can build on.

| Sprint | Status | Primary outcome | Exit evidence |
|---|---|---|---|
| **0. Authority reset** | Complete | Retire V2 planning, preserve the live rulebook and R2 reference, establish MVP and Launch DoDs | MVP is the sole active planning authority; historical branches and worktrees are archived |
| **1. Purchase journey** | Complete | Turn the fixture-backed three-stage journey into the real local purchase flow | Authenticated investor reaches Stripe test checkout from real engine quote, documents and KYC |
| **2. Sale and MyStable** | Complete | Complete the trust path from payment to recorded holding | One webhook writes one sale; executed pack is linked and served; manual email and proof-of-address follow-up are recorded |
| **3. Persistent website** | Complete — Round 7 PASS | Run a persistent preview against the accepted cloud pilot with public reads, auth, RLS and rollback; engine-dependent buying stays disabled | Auth cookies, RLS, cloud reads, rollback and deployment checks pass |
| **4. Production money path** | EXECUTING — Slice B audit pending | Prove payment, identity and inventory under production-equivalent configuration | Purchase walk and all four commercial refusals pass without oversell or duplicate sale |
| **5. Recovery and launch assurance** | Planned | Make the sale, documents and ledger recoverable | Executed pack archive, contract ID, backup restore and offsite copy are verified |
| **6. Security cutover** | Planned | Move traffic safely to the protected production surface | Cloudflare Access, secret rotation, final launch walk and rollback evidence are recorded |

### Sprint 0 — Authority reset

Complete:

- `sandbox/v2` archived at `sandbox/archive/v2-retired-2026-11-27`;
- live commercial rulebook moved to `sandbox/rulebook`;
- R2 reference moved to `mvp/reference/r2-config`;
- `DOD.md` retained as the commercial trust floor;
- `LAUNCH-DOD.md` made the production authority;
- stale plans, sessions and local worktrees retired without deleting history.

### Sprint 3 — Persistent website

Complete — Round 7 audit PASS and Owner-accepted. It owns the Vercel preview
environment, cloud schema alignment, public cloud reads, real Supabase sessions,
RLS proof and rollback. Preview buying remains disabled while hosted engine
deployment is deferred.

Planning contract: `sessions/sprints/03-persistent-website/PLAN.md`.
Cast: `sessions/sprints/03-persistent-website/CAST.md`.
Current state: `sessions/sprints/03-persistent-website/STATE.md`.

## Work plan

The phase letters group related capabilities. The sprint map above is the
authoritative delivery order.

### A. Release the accepted baseline

1. Review and release the verified baseline ahead of `origin/dsl-sidequest`.
2. Preserve the release history; no stale SSR/middleware stash is re-applied in
   Sprint 3.
3. Record the reviewed commit and gate evidence in `CONTINUE.md`.

Exit gate: the accepted engine/cloud/website baseline exists on the remote,
and the remaining work is represented by a clean local work state.

### B. Promote persistent website integration

4. Verify the accepted `@supabase/ssr`, middleware, server/client helpers and
   cookie handling under the persistent preview configuration.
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
9. Wire the flow in vertical slices: auth entry, quote, legal acceptance,
   identity and checkout handoff. The sale return belongs to Sprint 2.

Exit gate: an authenticated investor reaches Stripe test checkout from the real
engine quote, legal acceptance and verified identity. No completed sale is
required until Sprint 2.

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

## Parking lot (post-launch)

These items are deliberately outside launch scope. They are tracked so the
manual boundary is explicit, but none may enter an active sprint without a
sprint-scope decision.

| Item | Launch treatment | Promote when |
|---|---|---|
| Billing portal, cancel and lookup APIs | Manual in the Stripe Dashboard; record exceptions | Recurring collection or cancellation handling becomes operationally risky |
| Automated Investor Pack email | Generate and store the PDF, send manually from Google Workspace, record delivery | Manual sending stops being reliable or volume grows |
| Automated proof-of-address requests and reminders | Declaration at signing; manual request, receipt and verification follow-up | Manual follow-up volume or missed evidence becomes material |
| Content archive write path / single-touch operator script | Horse, trainer and owner intake remain manual and headless | Operator onboarding volume or data re-entry becomes the constraint |
| Notifications table and automated investor updates | No notifications surface; updates are sent manually | A regular investor-update cadence begins |
| Design lab / component playground | No dedicated internal gallery | Multiple contributors need governed live component examples |
| Video content / Racing Weekly | Deferred media and studio work | The content stream resumes as an approved workstream |
| Event claim and terms disclosure | Not required by the current legal gates | Counsel or an approved legal gate requires them |
| Richer MyStable, cap-table and data-room components | One minimal holding view and executed-pack access only | Investors need a broader portfolio or document-room experience |
| Multi-horse and multi-owner support | One-horse pilot only | A second horse or owner is approved for launch |
| Automated monthly billing, dunning, payouts and tax workflows | Manual processes outside the application | Manual recurring operations become a material control risk |
| Owner-to-Evolution authority workflow | Assumed complete outside the MVP | Evolution becomes an operator for third-party owners |

## Next action

Audit Sprint 04 Slice B evidence against implementation `3a47db6`, Fly release v6 and
Preview `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib`. Slice C remains prohibited until PASS and
Owner acceptance. Exposed and test credentials remain scheduled for rotation before the
Sprint 6 security cutover at the end of the work stream.
