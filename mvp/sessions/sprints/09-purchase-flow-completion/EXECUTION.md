# Sprint execution — 09-purchase-flow-completion — Slice 09H

Status: PREPARED — Slice 09H (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `40f3007` (Slice 09G PASS; built on 09F `cf3d4a7`, 09E `7651948`,
  09D `3417451`, 09C `0fc3a90`, 09B `8917776`, 09A `d0aa295`)
- Worktree: clean
- Plan version/commit: `PLAN.md` v2.3
- Review verdict: N/A this slice; Slice 09H is the audit slice
- Cast (`CAST.md`): Executor bound; Auditor bind only if triggered

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and the latest relevant `REVIEW.md` only
  when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (`§ Slice 09H`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the confirmation surfaces, the
  ownership record, and the CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09H` — End-to-end evidence and Owner live walk
- Contract: `PLAN.md` § Slice 09H

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `40f3007`
- Environment: the local stack as configured for the 09G walk — the Supabase
  stack on `127.0.0.1:54421`, the engine on `127.0.0.1:3001`, the local Stripe
  test key, `WEBSITE_BUY_ENABLED=true`, and the TLS edge-emulation proxy on
  `127.0.0.1:3443` (the purchase proxies refuse a plain-HTTP origin, and the
  Stripe success URL is always `https://…`).
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser check: the full Steps 0–5 journey on the desktop `1440×900` modal
  and on the mobile `390×844` `/invest` route, ending on the Step 5
  confirmation, the MyStable holding, the ledger row and the executed
  Investor Pack SHA-256.
- Stripe's hosted Checkout never mounts its card fields for an automated
  browser, so the settlement is triggered the same way 09G did it: a locally
  signed test-mode `checkout.session.completed` event to the engine's real
  webhook endpoint, carrying Stripe's own session object. No card is charged
  and no real payment is made. Record the fallback again in the 09H evidence.

## Target boundaries

Expected source surfaces — **none**:

- This slice makes **no code edits**. `website/src/`, `engine/`, `supabase/`
  and `SHA256SUMS` stay exactly as `40f3007` left them.

Out of bounds:

- Any code change. If the walk finds a defect, record it in `EVIDENCE.md` and
  stop; do not fix it inside 09H.
- Real payments and real KYC submissions by the agent. The Owner executes or
  signs off any live external step.
- `website/src/components/BuyFlowModal.tsx` and every other 09A–09G surface.

## Implementation contract

- No implementation. 09H is the evidence and sign-off slice.
- Capture the full 6-beat journey (Steps 0–5) on both viewports in test mode:
  the offer rail and the inline auth, the live quote, the documents and the
  four NZTR declarations, the identity handoff and its return, the checkout
  gate, the Step 5 confirmation, MyStable, the ledger row and the executed
  Investor Pack SHA-256.
- Verify the ledger and the pack by hash: the Step 5 ownership record, the
  MyStable holding and the `public.sales` row must state the same contract id,
  the same stake, the same amount and the same three SHA-256 hashes.
- Run the independent audit (`kimi-k2.7-code`) against the final
  implementation commit `40f3007` and record the verdict in `REVIEW.md`.
- Record the Owner's acceptance in `EVIDENCE.md` and close the sprint
  (`STATE.md` → COMPLETE) only after it is given.

## Gates

- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Desktop `1440×900` and mobile `390×844` E2E walk captures, plus the
  ledger / Investor Pack SHA-256 verification
- Independent audit (`REVIEW.md` PASS)

## Evidence

Create and record:

- `evidence/09H-verify.txt`
- `evidence/09H-desktop-journey.png`
- `evidence/09H-mobile-journey.png`
- `evidence/09H-ledger-pack.txt`
- `evidence/09H-walk.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- the independent audit verdict and the Owner's acceptance;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into the launch or deployment surface.
- A target file materially diverges from `40f3007` without an explained branch
  state.

## Completion response

Report only:

- what was captured;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- the audit verdict and the Owner's acceptance, or what is still missing;
- the implementation commit SHA and the record commit SHA(s);
- the sprint close.

Do not claim the sprint complete before the Owner has accepted it. A slice is
not a sprint, and an audit is not an acceptance.

## Handoff

After 09H gates pass: update `EVIDENCE.md`, rewrite `STATE.md` → COMPLETE,
update `/home/evo/sandbox/mvp/CONTINUE.md`, commit the record separately, and
stop at the Sprint 09 close.
