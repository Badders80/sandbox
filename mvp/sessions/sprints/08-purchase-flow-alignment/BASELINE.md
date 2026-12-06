# Sprint 08 — Baseline Lock (Legacy Beats)

**Date:** 2026-12-06
**Branch:** `purchase-journey-visual`
**Pre-baseline HEAD:** `35e1f98dab6f449ccc2d48205c6d8da2391c6c32`
**Implementation baseline commit:** `3838edfa9794d727ca6104c7d6fc32fc30dc2460`
**Baseline status:** COMPLETE — baseline locked; Slice G transferred to Sprint 09

This is an administrative baseline lock. It does **not** mean the live purchase
flow passed. No live walk, real payment, KYC submission, rollback, or external
transaction occurred inside Sprint 08.

## Source baseline

- Pre-baseline branch state: ahead `origin/purchase-journey-visual` by 10, behind 0.
- Post-baseline branch state: ahead by 11, behind 0.
- Baseline commit diffstat: 13 files, 914 insertions, 123 deletions.
- Baseline commit contents: purchase-flow code, purchase tests, and
  `website/src/lib/beatTiming.ts`.
- The commit did not alter file contents before committing.
- Normal Git hooks ran and passed.

### Dirty-file classification

| Path | Classification | Disposition |
|---|---|---|
| `.gitignore` | Unrelated (`.vercel`) | Preserved unstaged |
| `fly.toml` | Unrelated (machine keepalive) | Preserved unstaged |
| `.21st/` | Unrelated generated design context | Preserved untracked |
| `evidence/banner/draft.pdf` | Unrelated banner evidence | Preserved untracked |
| `evidence/banner/executed.pdf` | Unrelated banner evidence | Preserved untracked |
| `website/.gitignore` | Unrelated (`.vercel`) | Preserved untracked |
| `website/.impeccable/review/*.png` | Purchase-related generated screenshots | Preserved untracked; not used as current proof |

## Gate results

| Gate | Command | Exit | Result |
|---|---|---:|---|
| Website/engine verify | `pnpm verify` | 1 | FAIL — website typecheck |
| Database verify | `just verify-db` | 0 | PASS |

`pnpm verify` stopped at `website typecheck`. The current baseline therefore
does not have a passing production build.

## Six-beat capability matrix

| Beat | Desktop | Mobile | Reality | Exact implementation | Furthest real-user point | Blocking gap |
|---|---|---|---|---|---|---|
| Step 0 — Rail + modal open | Broken | Broken | Implemented but not build-verified; preview fixtures exist | `website/src/app/marketplace/[slug]/page.tsx`, `website/src/components/HorseConversion.tsx`, `website/src/components/purchase/PurchaseModalTrigger.tsx` | Signed-in desktop trigger attempts the modal and 1400 ms open beat; mobile trigger attempts `/invest?view=terms` | `pnpm verify` fails; no live browser walk |
| Step 2 — Terms + stepper | Broken | Broken | Partially implemented; live quote path exists, preview fixture exists | `website/src/components/purchase/PurchaseJourney.tsx` (`TermsStep`) | Terms render with a quote if the app can build | Type errors and duplicated render branches prevent a verified build |
| Step 3 — Documents + asset story | Broken | Broken | Missing legacy contract; generic document acceptance remains | `website/src/components/purchase/PurchaseJourney.tsx` (`VerifyStep`, `ScrollTrackedDoc`) | Generic PDS/SA scroll and acceptance can render in preview | No asset story, no sequential PDS→SA accordion, no 4-NZTR select-all, no name-bound signing; code still uses 7 declarations |
| Step 4 — KYC identity gate | Broken | Broken | Partially implemented; live identity proxy exists | `website/src/components/purchase/PurchaseJourney.tsx`, `website/src/app/api/purchase/identity/route.ts` | Preview landing/QR/returning/failed states; live POST can construct a Stripe Identity URL | Return path still emits invalid `view=verify`; no live KYC test; build fails |
| Step 5 — Checkout gate | Broken | Broken | Partially implemented; live checkout proxy exists but fail-closed | `website/src/components/purchase/PurchaseJourney.tsx` (`PayStep`), `website/src/app/api/purchase/checkout/route.ts` | Preview pay/declined/cancelled states; live checkout only when `WEBSITE_BUY_ENABLED=true` | No live Stripe test; success returns to MyStable, not the in-flow confirmation; `REDIRECT_GRACE_MS` is declared but unused |
| Step 6 — Confirm + exits | Broken | Broken | Preview-only in the purchase flow | `website/src/components/purchase/PurchaseJourney.tsx` (`OutcomeStep`) | Preview `confirming`, `complete`, and `exception` states | Live confirmation is not reached; live Stripe success lands on `/mystable?session_id=...`; no sale evidence |

## Existing contracts and components

- **Authentication:** inline `EntryGateModal` opened through the
  `open-entry-gate` event; `/login?next=...` supports email and Google;
  `/login/confirm-name?next=...` confirms the legal name before documents.
- **Modal host and shell:** `PurchaseModalHost` portals a `role="dialog"` panel,
  sets the horse page `inert`, locks body scroll, traps focus, restores focus,
  and uses `z-modal`; current desktop cap is `sm:max-w-[512px]`.
- **Mobile route:** `/marketplace/[slug]/invest` renders `PurchaseJourney` as a
  full-screen page. The route currently hard-codes Mulan preview data and is
  gated by `WEBSITE_BUY_ENABLED`.
- **URL parameters in use:** `buy=1`, `view=...`, `stake=...`, `preview=1`,
  auth `next=...`, and Stripe return `session_id=...`.
- **View vocabulary emitted or accepted:** `terms`, `accept`, `kyc`,
  `kyc-pending`, `kyc-verified`, `kyc-failed`, `pay`, `payment-declined`,
  `payment-cancelled`, `confirming`, `complete`, `exception`; legacy code still
  emits `view=verify`, which is no longer in the accepted union.
- **KYC return:** identity POST sends
  `/marketplace/[slug]/invest?view=verify&stake=...`; GET rechecks KYC status.
- **Stripe Checkout return:** success is
  `/mystable?session_id={CHECKOUT_SESSION_ID}`; cancel is
  `/marketplace/[slug]/invest?view=pay&stake=...`.
- **Confirmation/MyStable:** confirmation is reached only through preview
  controls or a preview `setView`; live checkout reaches MyStable pending, not
  the purchase-flow confirmation.
- **Engine contracts to reuse:** `/api/purchase/quote`,
  `/api/purchase/documents`, `/api/purchase/identity`,
  `/api/purchase/checkout`, `readMyStable`, `purchaseOrigins`, and the existing
  name-confirmation flow.

## Implemented, partial, preview-only, mocked, unknown

- **Implemented in source:** rail CTA, modal host, terms shell, live quote
  request path, generic document loading, identity/checkout proxy routes,
  MyStable pending return, and preview state selector.
- **Partial:** terms, KYC, checkout, and confirmation shells.
- **Preview-only:** full purchase-state walkthrough, confirmation states, and
  declined/cancelled payment states.
- **Mocked/fixture:** `/invest` uses `MULAN_PURCHASE_PREVIEW`; preview mode uses
  a synthetic account.
- **Unknown:** live desktop/mobile behaviour, real auth, real KYC, real Stripe,
  sale/ledger/pack correctness, recovery, and rollback.

## Known defects and architectural conflicts

1. `pnpm verify` fails in `website typecheck`; `PurchaseJourney.tsx` still
   references removed `verify` states and an incomplete resolved-offer shape.
2. `PurchaseJourney.tsx` contains duplicated `Shell`/JSX render branches and a
   five-stage progress model labelled with only three stages.
3. Step 3 still uses `BUY_FLOW_SA_DECLARATIONS` (7 declarations), not the
   required 4 NZTR declarations, and lacks the asset story and sequential
   name-bound accordion.
4. Identity return uses `view=verify`; checkout success bypasses the in-flow
   confirmation and lands on MyStable.
5. `REDIRECT_GRACE_MS` exists in `beatTiming.ts` but is not wired.
6. `DESIGN.md` Rule 24 forbids artificial elapsed-time conversion holds, while
   Sprint 08 requires legacy `MIN_BEAT_MS=1400`; this is an unresolved design
   authority conflict.
7. Current rail/modal buttons use gold fills while `DESIGN.md` says the primary
   CTA is white and gold is never a button fill.
8. Purchase is fail-closed unless `WEBSITE_BUY_ENABLED=true`; no live enablement
   was tested.

## Exact gaps transferred to Sprint 09

- Execute the 08G live six-beat walk only after the baseline build is repaired
  and the design-authority conflicts are resolved.
- Capture live sale export, ledger, executed Investor Pack and SHA-256,
  recovery log, rollback log, and current desktop/mobile evidence.
- Verify real inline auth, legal-name confirmation, KYC return-to-origin,
  Stripe Checkout return, confirmation, and MyStable pending/complete states.
- Reconcile the purchase-flow state machine, progress labels, document signing,
  redirect grace, and gold/white CTA conflict with `DESIGN.md`.

## What was not tested and why

- No live desktop/mobile browser walk: the current build fails typecheck and the
  task forbids feature fixes.
- No real payment, KYC submission, rollback, or external transaction: explicitly
  forbidden by the baseline boundary.
- No live auth or Stripe binding test: no live walk was authorised and current
  purchase enablement is fail-closed.
- Existing screenshots and GIFs are historical evidence only; they are not used
  as proof of current behaviour.

## One next action

Revise Sprint 09 against this baseline. Do not activate Sprint 09 yet.
