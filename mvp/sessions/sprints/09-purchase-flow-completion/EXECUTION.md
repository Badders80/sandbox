# Sprint execution — 09-purchase-flow-completion — Slice 09F

Status: PREPARED — Slice 09F (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `7651948` (Slice 09E PASS; built on 09D `3417451`, 09C `0fc3a90`,
  09B `8917776`, 09A `d0aa295`)
- Worktree: clean
- Plan version/commit: `PLAN.md` v2.3
- Review verdict: N/A (command-gated slice)
- Cast (`CAST.md`): Executor bound; Auditor bind only if triggered

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and the latest relevant `REVIEW.md` only
  when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (`§ Slice 09F`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the checkout surfaces, figures, and
  the CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09F` — Step 4: Checkout gate
- Contract: `PLAN.md` § Slice 09F

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `7651948`
- Environment: the local stack as configured for the 09E walk — the Supabase API
  gateway on its container IP, the engine on `127.0.0.1:3001`, the local Stripe
  test key, and `WEBSITE_BUY_ENABLED=true`. No new schema or provider setup.
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser check: the checkout gate, the cancel return, and the 8s stall
  fallback on desktop `1440×900` and mobile `390×844`
- The identity proxy refuses a plain-HTTP origin, so a local walk needs the
  09E edge-emulation proxy (`x-forwarded-proto: https`) or a TLS origin.

## Target boundaries

Expected source surfaces, subject to the final 09F contract:

- `website/src/app/api/purchase/checkout/route.ts` (accept and validate
  `cancelPath` via `resolvePurchaseReturnPath` so Stripe Checkout cancel lands
  on `view=payment-cancelled` with desktop modal or mobile route preserved;
  leave `successUrl` untouched until Slice 09G)
- `website/src/components/purchase/PurchaseJourney.tsx` (extract and render
  Step 4, start hosted Checkout from the CTA only, pass `cancelPath`, handle
  cancelled/declined return states and stalled-redirect fallback; also restrict
  `NameConfirmation` rendering to `stage === 'accept' || !nameReady` so a
  confirmed Step 2 name card does not push Step 3 `Step3Kyc` below the fold)
- `website/src/components/purchase/Step4Checkout.tsx` (extracted Step 4
  checkout gate: commitment card, `font-mono` figures, Stripe trust badge, and
  the white primary CTA)
- `website/src/lib/purchaseOrigins.ts` (`resolvePurchaseReturnPath` must accept
  the checkout cancel return: `?buy=1&view=payment-cancelled&stake=…` on the
  desktop route and `/invest?view=payment-cancelled&stake=…` on mobile)
- `website/src/lib/beatTiming.ts` (`REDIRECT_GRACE_MS` as the strict stalled
  navigation fallback; retire the dead `MIN_BEAT_MS`/`holdBeat` helpers)
- `website/src/components/purchase/purchaseStyles.ts` (only if the checkout view
  needs another shared treatment)
- `website/tests/**` for the affected 09F contracts, including
  `purchase-journey-visual.test.ts` (re-add the Step 4 assertions) and
  `purchase-origin.test.ts` (the cancel return paths)

Out of bounds:

- Step 5 confirmation, `checkout/route.ts` `successUrl` (09G), and MyStable behaviour
- Other API proxies (`/quote`, `/documents`, `/identity`), `engine/`, `SHA256SUMS`,
  database schema, and any real payment by the agent
- `website/src/components/BuyFlowModal.tsx`
- The 09E identity handoff and the 09D acceptance gate

## Implementation contract

- Extract a pure `Step4Checkout.tsx` with the commitment card, the
  `font-mono` figures, the Stripe trust badge and the white primary CTA. It
  stays in the one 512px column.
- No payment and no Checkout navigation may fire before the buyer clicks the
  CTA. Hosted Checkout starts only through `/api/purchase/checkout`.
- The Checkout request passes a validated cancel path through
  `resolvePurchaseReturnPath`, so a cancelled payment returns to
  `view=payment-cancelled` with the stake and the modal/route context
  preserved. Extend the allowed return views only as far as 09F needs.
- `payment-cancelled` and `payment-declined` must render a state with a way
  forward — no dead end, and the selected stake must survive the return.
- `REDIRECT_GRACE_MS=8000` is strictly a stalled-navigation fallback: if the
  Stripe redirect has not happened within 8s, surface a retry/fallback surface.
  There is no artificial hold on a normal transition.
- The acceptance evidence stays name-bound (the confirmed account name) and
  the signed acceptance hydrates on the pay step.
- Preserve the 09A state machine, the 09B entry contract, the 09C URL state,
  the 09D acceptance gate, and the 09E identity handoff.

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Browser/test check: the checkout gate, the cancel return, and the 8s stall
  fallback
- Token/fence check: no `bg-gold` primary CTA, no raw colours, no arbitrary
  `z-[...]`, and no non-token motion values in the touched purchase UI

## Evidence

Create and record:

- `evidence/09F-verify.txt`
- `evidence/09F-checkout-gate.png`
- `evidence/09F-redirect-grace.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into 09G+ confirmation behaviour.
- A target file materially diverges from `7651948` without an explained branch
  state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09G`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09F gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09G, commit implementation and record paths separately,
and stop at the Slice 09F boundary.
