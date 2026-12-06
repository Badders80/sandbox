# Sprint 09 — Purchase flow completion — Slice 09A execution

Status: draft

## Baseline

- Branch:
- Commit:
- Worktree: clean, or explicitly enumerate preserved unrelated hunks:
- Plan version/commit: PLAN.md v1.0
- Review verdict:
- Cast (`CAST.md`): executor = ; auditor =

## Read first

Always:

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../../../LAUNCH-DOD.md` (sprint boundary only)
- This sprint's `CAST.md`, `STATE.md`, and `REVIEW.md` only when auditing or when the slice cites its latest round

This slice only:

- This sprint's `PLAN.md` (the slice contract) and `EXECUTION.md`
- Every target source and test file in full

On demand — cite, do not re-read:

- `DOD.md`, earlier `REVIEW.md` rounds, older `EVIDENCE.md` sections
- `../README.md` when a protocol question arises

The absolute entry path is `/home/evo/sandbox/mvp/CONTINUE.md` (paired with this sprint's `STATE.md`). Relative references resolve to that path.

## Slice contract

Point to it; do not copy it. The contract lives in `PLAN.md` and must already contain: Serves, Entry state, Build, Pass condition, Gates, Evidence artifact, Manual or external step (who performs it, acceptable blocked-path evidence, fallback), Out of bounds, Hands to next slice. If any field is missing, stop and send the planner back — do not invent it at run time.

- Slice: `09A` — Step Component Extraction
- Contract: `PLAN.md` § Slice 09A

## Run binding

- Executor harness/model (from `CAST.md`):
- Worktree and baseline commit:
- Environment flips this run (e.g. `.env.local` target):
- Commands to reproduce:

## Bounds

- Source files allowed: `website/src/components/purchase/steps/` (new), `website/src/components/purchase/PurchaseJourney.tsx`
- Tests allowed: existing purchase flow tests, new step component tests
- Files explicitly out of bounds: no modal shell, no beat machine, no rail, no auth gate

## Implementation contract

- Existing behaviour to preserve: `PurchaseJourney` renders all 6 beats correctly on mobile viewport
- Framework/library constraints: React, TypeScript, Next.js 14, Tailwind; no engine imports
- Data authority: step components call website HTTP proxies (`fetchEngineQuote`, `fetchEngineDocuments`, `postEngineIdentity`, `postEngineCheckout`) — no engine imports
- Placeholder policy: no mockup placeholders — numbers from `pricingForUnits` only
- Prohibited shortcuts: no business logic in step components; they are pure presentational

## Gates

- Targeted tests (command → required result): `pnpm test --filter website` → all pass
- Production build: `pnpm build` → exit 0
- Full gate: `pnpm verify` → exit 0
- Database gate: `just verify-db` → PASS
- Browser checks: DevViewportToggle — both desktop modal frame and mobile full-screen render step components correctly

## Audit binding

The auditor will re-run the gates above and check `EVIDENCE.md`; it will not form an opinion on the diff. Record here anything the auditor must know to run them the same way.

- Environment/preconditions:
- Commands the auditor must reproduce:

## Evidence

Update `EVIDENCE.md` with:

- branch and implementation commit SHA the auditor will audit;
- record commit SHA(s), when the record repository is separate;
- commands and their current output (not a summary of it);
- screenshots when UI changed;
- tools or skills used, when they shaped the result;
- mocked/configured/blocked distinctions;
- any remaining risk.

Evidence law: a claim without a command, commit or file from this run is not evidence.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into another sprint or vertical slice.
- A target file is already corrupted or materially diverged from the baseline.

## Completion response

Report only:

- what was implemented;
- what was verified, with the commands that verified it;
- what remains mocked/configured/blocked;
- the implementation commit SHA and record commit SHA(s);
- the exact next slice.

Do not claim the sprint complete. A slice is not a sprint.

## Handoff

If the independent-audit trigger applies (a gate is not a pure command), end with exactly one fenced code block containing:

```
Next: run the audit on Slice 09A from /home/evo/sandbox/mvp/sessions/sprints/09-purchase-flow-completion against commit <sha> (see AUDITOR-PROMPT.md).
```

Otherwise — the normal case — write no handoff line: update `EVIDENCE.md`, rewrite `STATE.md`, commit the implementation and record paths separately, and stop at the slice boundary.

