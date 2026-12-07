# Sprint execution — 09-purchase-flow-completion — Slice 09G

Status: PREPARED — Slice 09G (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `cf3d4a7` (Slice 09F PASS; built on 09E `7651948`, 09D `3417451`,
  09C `0fc3a90`, 09B `8917776`, 09A `d0aa295`)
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

- This sprint's `PLAN.md` (`§ Slice 09G`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the confirmation surfaces, the
  ownership record, and the CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09G` — Step 5: In-flow confirmation and MyStable agreement
- Contract: `PLAN.md` § Slice 09G

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `cf3d4a7`
- Environment: the local stack as configured for the 09F walk — the Supabase API
  gateway on its container IP, the engine on `127.0.0.1:3001`, the local Stripe
  test key, and `WEBSITE_BUY_ENABLED=true`. No new schema or provider setup.
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser check: checkout success → Step 5 → the MyStable and ledger check
- The purchase proxies refuse a plain-HTTP origin, so a local walk needs the
  09E/09F edge-emulation proxy (`x-forwarded-proto: https`) or a TLS origin.
- A Stripe webhook settles the account (`identity.verification_session.verified`
  and the checkout session), so a local settlement needs either the Stripe CLI
  (`stripe trigger`) or a webhook-forwarding step. Record which one was used.

## Target boundaries

Expected source surfaces, subject to the final 09G contract:

- `website/src/components/purchase/PurchaseJourney.tsx` (extract and render
  Step 5, land the successful checkout inside it, and read the live settlement)
- `website/src/components/purchase/Step5Confirm.tsx` (extracted Step 5
  confirmation: `confirming`, `complete`, `pending` and `exception` states, the
  `font-mono` ownership record, and the two exits)
- `website/src/app/api/purchase/checkout/route.ts` (the `successUrl` becomes a
  validated `successPath` through `resolvePurchaseReturnPath`, so a successful
  payment returns to `view=confirming&session_id={CHECKOUT_SESSION_ID}` with the
  desktop modal or the mobile route preserved)
- `website/src/lib/purchaseOrigins.ts` (only if the allowed return views or the
  path rules need to widen for the success path)
- `website/src/lib/mystable.ts` (`readMyStable` only — the single read layer for
  the sale, the account and the executed pack)
- `website/src/app/api/purchase/status/route.ts` (a thin authenticated status
  read that delegates exclusively to `readMyStable`, keeping
  `assert-purchase-fences.sh` green)
- `website/tests/**` for the affected 09G contracts, including
  `purchase-journey-visual.test.ts` (re-add the Step 5 assertions) and
  `purchase-origin.test.ts` (the success return paths)

Out of bounds:

- Visual polish, the launch deployment, and database schema changes
- Other API proxies (`/quote`, `/documents`, `/identity`), `engine/`,
  `SHA256SUMS`, and any real payment by the agent
- `website/src/components/BuyFlowModal.tsx`
- The 09F checkout gate, the 09E identity handoff and the 09D acceptance gate

## Implementation contract

- Extract a pure `Step5Confirm.tsx` with the four states: `confirming`,
  `complete`, `pending` and `exception`. The ownership record uses `font-mono`,
  and the two exits (`MyStable` and back to the horse) are always available.
- A successful Stripe Checkout returns into Step 5, not to a bare `/mystable`
  page. The browser sends `successPath` (`?buy=1&view=confirming&stake=…` on
  desktop or `/marketplace/[slug]/invest?view=confirming&stake=…` on mobile),
  `checkout/route.ts` validates it through `resolvePurchaseReturnPath` (rejecting
  any caller-supplied `session_id`), and appends literal
  `&session_id={CHECKOUT_SESSION_ID}` on the server — never percent-encoded to
  `%7BCHECKOUT_SESSION_ID%7D`, which Stripe will not substitute.
- Read the live settlement for that `session_id` through `readMyStable` — either
  server-passed into the journey with `router.refresh()` for "Refresh status",
  or through a thin authenticated `GET /api/purchase/status?session_id=…` that
  delegates exclusively to `readMyStable`.
- A `pending` payment never claims ownership: the holding only appears once the
  webhook has written the sale. The exception state explains that support has
  the payment record and the buyer must not pay again.
- The acceptance evidence stays name-bound and the signed acceptance keeps
  hydrating on the pay and confirm steps.
- Preserve the 09A state machine, the 09B entry contract, the 09C URL state,
  the 09D acceptance gate, the 09E identity handoff and the 09F checkout gate.

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Integration/test-mode check: checkout return → Step 5 → the MyStable and ledger check
- Token/fence check: no `bg-gold` primary CTA, no raw colours, no arbitrary
  `z-[...]`, and no non-token motion values in the touched purchase UI

## Evidence

Create and record:

- `evidence/09G-verify.txt`
- `evidence/09G-confirm.png`
- `evidence/09G-ledger-pack.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into the launch or deployment surface.
- A target file materially diverges from `cf3d4a7` without an explained branch
  state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09H`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09G gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09H, commit implementation and record paths separately,
and stop at the Slice 09G boundary.
