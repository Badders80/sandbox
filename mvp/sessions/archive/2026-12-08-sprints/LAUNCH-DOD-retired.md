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
| C. Purchase-journey redesign | Complete — Sprint 01 Round 6 audit PASS |
| D. Production money path | Complete — final Slice E audit PASS; Owner accepted |
| E. Post-sale legal and recovery | Complete — Slices A–C audit PASS; Owner accepted |
| F. Security cutover | COMPLETE — `main` (`c9d5fc1`), prod Supabase (`sjzhbssggonojtodcuzb` @ `00040`, synthetic accounts purged), Fly Engine (`v31` with live Resend `ENGINE_EMAIL_*` + active GitHub `expire-checkouts.yml` hold sweep), and Vercel Production (`www.evolutionstables.nz`, `evolution-3-0-d2x27q2i4`) live; pilot purchase `ES-DSL-2026-900020` (`$33`, `0.1%`) verified through Step 5, MyStable PDF, R2 archive, and Resend email delivery (`01a25251-23f6-7860-b8cf-13fd7f28c798`) (2026-12-08) |

## Sprint map

Sprints are delivery chunks, not fixed calendar lengths. Each sprint must leave
an evidence-backed state that the next sprint can build on.

| Sprint | Status | Primary outcome | Exit evidence |
|---|---|---|---|
| **0. Authority reset** | Complete | Retire V2 planning, preserve the live rulebook and R2 reference, establish MVP and Launch DoDs | MVP is the sole active planning authority; historical branches and worktrees are archived |
| **1. Purchase journey** | Complete — Round 6 PASS | Turn the fixture-backed three-stage journey into the real local purchase flow | Authenticated investor reaches Stripe test checkout from real engine quote, documents and KYC |
| **2. Sale and MyStable** | Complete | Complete the trust path from payment to recorded holding | One webhook writes one sale; executed pack is linked and served; manual email and proof-of-address follow-up are recorded |
| **3. Persistent website** | Complete — Round 7 PASS | Run a persistent preview against the accepted cloud pilot with public reads, auth, RLS and rollback; engine-dependent buying stays disabled | Auth cookies, RLS, cloud reads, rollback and deployment checks pass |
| **4. Production money path** | Complete — final audit PASS, Owner accepted | Prove payment, identity and inventory under production-equivalent configuration | One hosted sale, executed pack, exact refusal matrix, ledger invariants and rollback evidence all pass |
| **5. Recovery and launch assurance** | Complete — Slices A–C audit PASS, Owner accepted | Make the sale, documents and ledger recoverable | Executed pack archive, contract ID, recorded delivery and receipt, offsite backup and isolated restore are verified |
| **6. Investor entry and purchase surface** | Complete — Slices 0–E audit PASS, Owner accepted | Google/email gate, confirmed legal name, six-step purchase modal, trainer public read | A visitor signs up, confirms the document name and completes a test-mode purchase in the modal |
| **7. Security cutover** | Complete — `www.evolutionstables.nz` (`4c4537b`) & Fly Engine (`v30`) live; live Owner walk (`ES-DSL-2026-900020`, `$33`) verified | Move traffic safely to the protected production surface | Cloudflare Access, live quote/refusal proof, rollback IDs (`v29`, `evolution-3-0-5z9sblmv5`), and live sale `ES-DSL-2026-900020` + MyStable PDF proof |
| **8. Purchase flow alignment** | Complete — baseline locked (`3838edf`) | Align purchase flow and transfer completion scope to Sprint 09 | Baseline locked; Slice G transferred to Sprint 09 |
| **9. Purchase flow completion** | Complete — Round 1 audit PASS (`05c4b34`), Owner accepted (`40f3007`) | Six-beat single `512px` column purchase journey (Steps 0–5), 4 canonical NZTR declarations, in-flow Step 5 confirmation + MyStable/ledger hash parity | `pnpm verify` exit 0, `just verify-db` PASS, desktop/mobile E2E captures, Postgres ledger/pack hash match, Round 1 audit PASS |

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
17. Switch traffic, run the launch walk and retain the evidence package.

Exit gate: the public site is live, the private engine is protected, and the
launch walk and rollback evidence are recorded.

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
| Exposed/test credential rotation | Founder-managed operational option outside the MVP; not a launch gate | Founder chooses a rotation window or accepts the documented operational risk |

## Next action

1. Launch DoD is **COMPLETE** (2026-12-08): `ES-DSL-2026-900020` (`1.0.4`) is archived in R2 (`evolution-v2-legal-archive`) and delivered via Resend (`01a25251-23f6-7860-b8cf-13fd7f28c798`), Fly `v31` runs live transactional emails + GitHub `expire-checkouts.yml` sweeps stale holds every 5 min, and Mulan remains live at `0.1%` increments (`4.9%` of `5.0%` remaining) by founder decision.
2. For each new external sale (`ES-DSL-2026-900021+` under legal pack `1.0.5`), run `archive-executed-pack.ts` and manual Investor Pack email + `record-pack-delivery.ts` per the Parking Lot boundary above.
