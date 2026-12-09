# Sprint execution — Sprint 11 — Slice 4

Status: EVIDENCE READY

## Baseline

- Code branch: `main` at `e3b34ac`
- Implementation: `main` / `sprint-11/4-checkout-trust` / `6987be3`
- Production: `dpl_9K5SzEukkmVAdXQJVC9szCNVD7ph`, Ready and aliased to `www.evolutionstables.nz`
- Implementation commit: `6987be3`
- Worktree: `/home/evo/evolution/engine_v2/website`
- Record plan: `PLAN.md` § Slice 4, accepted at record `ad522aa`
- Cast: executor Codex desktop agent; Owner visual review required
- Entry state: Slice 3 accepted and live; met

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `sessions/sprints/11-visual-alignment/CAST.md`
- `sessions/sprints/11-visual-alignment/STATE.md`
- `sessions/sprints/11-visual-alignment/PLAN.md` § Slice 4
- `website/DESIGN.md` § Step 4 and Rules 28–31
- `website/src/components/purchase/Step4Checkout.tsx`
- `website/src/components/purchase/PurchaseJourney.tsx` Step 4 action wiring

## Slice contract

- Slice: `11-4` — checkout gate and Stripe trust
- Contract: `PLAN.md` § Slice 4

## Bounds

- Allowed source:
  - `website/src/components/purchase/Step4Checkout.tsx`
  - `website/src/components/purchase/PurchaseJourney.tsx` for narrow Step 4 wiring only
  - `website/public/brand/providers/stripe-wordmark.svg` (official white wordmark)
- Allowed tests:
  - `website/tests/purchase-journey-visual.test.ts`
  - `website/tests/purchase-step4-checkout.test.tsx` (new)
- Evidence helper:
  - `sessions/sprints/11-visual-alignment/evidence/11-4-stripe-wordmark-source.txt`
- Out of bounds: checkout API, Stripe config, decline/cancel notifications, email delivery, quote/money logic, sale creation, confirmation, MyStable, Step 2 identity branding, alternative-payment paths and all later slices.

## Gates

- Targeted: `pnpm --filter website test -- tests/purchase-step4-checkout.test.tsx tests/purchase-journey-visual.test.ts`
- Design: `pnpm run test:design`
- Purchase fences: `pnpm run test:purchase-fences`
- Full: `pnpm verify`
- Freshness: `just -f sessions/sprints/justfile check-sprint 11-visual-alignment`
- Asset: exists, non-empty, no `--color-stripe-*` token and SHA-256 matches provenance
- Browser/axe: ready, opening, checkout-error, cancelled, stalled and declined-fixture at 1280×900 and 390×844
- `21st review` on changed Step 4 paths

## Evidence

Update `EVIDENCE.md` § `11-4` with implementation SHA, provenance artifact, raw gate output, browser/axe results and all named screenshots.

## Stop conditions

- A gate fails after three focused fixes.
- Work crosses the checkout API, payment logic or notification backend.
- The official Stripe asset cannot be verified or would require recolouring.
- The shared worktree contains unrelated material changes.

## Completion state

Implemented and mechanically verified at `6987be3`. Targeted/full gates and axe
pass. The browser walk covers ready, opening, checkout-error, cancelled, stalled
and fixture-only declined states at desktop/mobile. Owner visual review remains.
