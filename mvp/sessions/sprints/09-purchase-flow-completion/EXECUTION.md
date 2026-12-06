# Sprint execution — 09-purchase-flow-completion — Slice 09D

Status: PREPARED — Slice 09D (not executed)

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `0fc3a90` (Slice 09C PASS; built on 09B `8917776` and 09A `d0aa295`)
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

- This sprint's `PLAN.md` (`§ Slice 09D`) and `EXECUTION.md`
- Every target source and test file in full
- `website/DESIGN.md` sections needed for the collapse, legal-document surface,
  declarations, and the CTA primitives

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

## Slice contract

- Slice: `09D` — Step 2: Documents, 4 NZTR declarations, and name-bound signing
- Contract: `PLAN.md` § Slice 09D

## Run binding

- Worktree and baseline commit:
  `/home/evo/evolution/engine_v2/website` @ `0fc3a90`
- Environment: the local stack as configured for the 09C walk — the Supabase API
  gateway on its container IP, the engine on `127.0.0.1:3001`, and
  `WEBSITE_BUY_ENABLED=true`. No new schema, credential, or provider setup.
- Commands to reproduce:
  - `pnpm --filter website test`
  - `pnpm verify`
  - `just verify-db`
- Browser check: desktop `1440×900` and mobile `390×844` — sequential PDS → SA
  unlock, 4-declaration select-all, and the name-bound sign

## Target boundaries

Expected source surfaces, subject to the final 09D contract:

- `website/src/components/purchase/PurchaseJourney.tsx` (extract and render
  Step 2, `NameConfirmation` return path, the PDS → SA accordion, the 4 NZTR
  declarations, and the name-bound attestation)
- `website/src/components/purchase/Step2Documents.tsx` (extracted pure Step 2
  documents view)
- `website/src/components/purchase/NameConfirmation.tsx` (only if the confirmed
  name needs to be published to the journey)
- `website/src/lib/purchasePreview.ts` (only if the Step 2 preview shape needs to
  move; the live seed builder and shared formatters are already there)
- `website/tests/**` for the affected 09D contracts, including
  `purchase-journey-visual.test.ts` (re-add the Step 2 assertions) and
  `purchase-flow.test.ts`

Out of bounds:

- Step 3–5 KYC, Checkout, or confirmation logic
- API proxies, `engine/`, `SHA256SUMS`, database schema, and external
  Stripe/Identity calls
- `website/src/components/BuyFlowModal.tsx`
- The 09C single-column shell, except where Step 2 needs the same column

## Implementation contract

- Keep the one 512px column, the compact progress track, the single sticky
  footer CTA, and the compact inline summary outside Step 1. Step 2 renders in
  that column, never a second one.
- Extract a pure `Step2Documents.tsx` (horse asset story, PDS → SA accordion,
  acceptance checkboxes, the 4 NZTR declarations, and the acceptance CTA) so it
  can be asserted independently.
- `NameConfirmation` stays at the top of Step 2 and its `returnPath` becomes
  presentation-aware: the desktop modal returns to
  `/marketplace/[slug]?buy=1&view=accept&stake=…` (the buyer never leaves the
  modal), the mobile route returns to `/marketplace/[slug]/invest?view=accept&stake=…`.
- The PDS → SA accordion uses CSS `grid-template-rows` with `duration-collapse`
  (300ms) and the white `.legal-doc` reader surface. The SA stays locked until
  the PDS is scrolled to the end and ticked.
- Render the 4 canonical NZTR declarations from the compiled pack
  (`documents.declarations`), already locked in `a1c73aa`, with a select-all.
  No `engine/` or `SHA256SUMS` edits.
- Sign name-bound: once `NameConfirmation` is confirmed, use the confirmed
  account name as the attestation, persist it with the acceptance snapshot
  (`purchase-acceptance:${dslId}`) keyed by stake and document hashes, and submit
  it at Step 4. No separate re-type-name input.
- The acceptance CTA stays disabled (`opacity-45`) until the legal name is
  confirmed, both documents are accepted, and all 4 declarations are ticked.
- Preserve the 09A state machine, the 09B entry contract, and the 09C URL state
  (`view`, `stake`, `session_id` on both entry paths).

## Gates

- `pnpm --filter website test` → all pass
- `pnpm verify` → exit 0
- `just verify-db` → PASS
- Browser check: desktop and mobile sequential PDS → SA unlock, 4-declaration
  select-all, and the name-bound sign
- Token/fence check: no `bg-gold` primary CTA, no raw colours, no arbitrary
  `z-[...]`, and no non-token motion values in the touched purchase UI

## Evidence

Create and record:

- `evidence/09D-verify.txt`
- `evidence/09D-documents.png`
- `evidence/09D-signing.txt`

`EVIDENCE.md` must include:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into 09E+ KYC or Checkout behaviour.
- A target file materially diverges from `0fc3a90` without an explained branch
  state.

## Completion response

Report only:

- what was implemented;
- what was verified, with commands;
- what remains mocked/configured/blocked;
- implementation commit SHA and record commit SHA(s);
- exact next slice: `09E`.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

After 09D gates pass: update `EVIDENCE.md`, rewrite `STATE.md`, prepare
`EXECUTION.md` for Slice 09E, commit implementation and record paths separately,
and stop at the Slice 09D boundary.
