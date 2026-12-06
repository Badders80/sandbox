# Sprint execution — 09-purchase-flow-completion — Slice 09A

Status: ready for cast binding at execution start

## Baseline

- Branch: `sprint-09-purchase-flow` (code) / `sprint-09-planning` (record)
- Commit: `3838edfa9794d727ca6104c7d6fc32fc30dc2460` (`sprint-08-baseline`)
- Worktree: clean
- Plan version/commit: `PLAN.md` v2.1
- Review verdict: N/A (first slice)
- Cast (`CAST.md`): bind `executor` and `auditor` when execution starts

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and `REVIEW.md` only when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (`§ Slice 09A`) and `EXECUTION.md`
- Every target source and test file in full

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

The absolute entry path is `/home/evo/sandbox/mvp/CONTINUE.md` (paired with this sprint's `STATE.md`). Relative references resolve to that path.

## Slice contract

Point to it; do not copy it. The contract lives in `PLAN.md` and contains:
Serves, Entry state, Build, Pass condition, Gates, Evidence artifact, Manual or
external step, Out of bounds, Hands to next slice.

- Slice: `09A` — Build repair and state-machine consolidation
- Contract: `PLAN.md` § Slice 09A

## Run binding

- Executor harness/model (from `CAST.md`): <bind at execution start>
- Worktree and baseline commit: `/home/evo/evolution/engine_v2/website` @ `3838edfa9794d727ca6104c7d6fc32fc30dc2460`
- Environment flips this run: none required for typecheck/build/verify
- Commands to reproduce: `pnpm --filter website test`, `pnpm verify`, `just verify-db`

## Bounds

- Source files allowed:
  - `website/src/components/purchase/PurchaseJourney.tsx`
  - `website/src/lib/purchasePreview.ts`
  - `website/src/app/login/actions.ts` (`investVerifyPath` `view=verify` → `view=accept` only)
- Tests allowed:
  - `website/tests/**` (align `purchase-journey-visual.test.ts` to the `09A` foundation surface; update `view=verify` fixtures in `auth-entry.test.ts` and `purchase-origin.test.ts`)
- Files explicitly out of bounds:
  - `PurchaseModalTrigger.tsx` (Slice 09B), `HorseConversion.tsx` (Slice 09B),
    `EntryGateModal.tsx` (Slice 09B), `invest/page.tsx` (Slice 09B), API proxies,
    database schema, and unrelated routes/pages.

## Implementation contract

- Existing behaviour to preserve: all existing Step 1–5 preview/live states continue
  to render cleanly on a single-column tree; existing engine proxy calls stay intact.
- Framework/library constraints: React, TypeScript, Next.js, Tailwind + `DESIGN.md` tokens (zero raw hex/arbitrary `z-[...]` classes).
- Data authority: existing website HTTP proxies (`fetchEngineQuote`, `fetchEngineDocuments`, `postEngineIdentity`, `postEngineCheckout`); no engine package imports.
- Placeholder policy: do not introduce mockup placeholders; keep live/preview boundary explicit.
- Prohibited shortcuts: do not suppress type errors with `any`/`@ts-ignore`; remove `DevViewportToggle` and the duplicated JSX tree cleanly; remove all `view=verify` references.

## Gates

- Targeted tests (command → required result): `pnpm --filter website test` → all pass
- Production build + token lint + typecheck: `pnpm verify` → exit 0
- Database gate: `just verify-db` → PASS
- Grep check: zero `DevViewportToggle` or `view=verify` references in purchase flow

## Audit binding

The auditor (or gate re-run) will re-run the commands above and check `EVIDENCE.md`.

- Environment/preconditions: clean checkout of implementation commit on `sprint-09-purchase-flow`; run `just verify-db` from `/home/evo/evolution/engine_v2/website` (`Justfile`) with `VERIFY_DB_URL` pointing at the active Postgres target (e.g. local Supabase `postgresql://postgres:postgres@127.0.0.1:54422/postgres`)
- Commands the auditor must reproduce: `pnpm --filter website test`, `pnpm verify`, `just verify-db`

## Evidence

Update `EVIDENCE.md` with:

- branch and implementation commit SHA;
- record commit SHA(s);
- exact commands and raw output (`evidence/09A-verify.txt`, `evidence/09A-state-machine.txt`);
- mocked/configured/blocked distinctions;
- any remaining risk.

Evidence law: a claim without a command, commit or file from this run is not evidence.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into Slice 09B+ (`PurchaseModalTrigger`, `EntryGateModal`, `/invest` route, KYC/Checkout wiring).
- A target file is already corrupted or materially diverged from `3838edf`.

## Completion response

Report only:

- what was implemented;
- what was verified, with the commands that verified it;
- what remains mocked/configured/blocked;
- the implementation commit SHA and record commit SHA(s);
- the exact next slice (`09B`).

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

If the independent-audit trigger applies (a gate is not a pure command), end with:

```
Next: run the audit on Slice 09A from /home/evo/sandbox/mvp/sessions/sprints/09-purchase-flow-completion against commit <sha> (see AUDITOR-PROMPT.md).
```

Otherwise — the normal case for command-gated Slice 09A — update `EVIDENCE.md`, rewrite `STATE.md`, commit the implementation and record paths separately, prepare `EXECUTION.md` for `09B`, and stop at the slice boundary.
