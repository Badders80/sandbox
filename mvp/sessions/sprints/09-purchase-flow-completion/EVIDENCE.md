# Sprint 09 — Purchase flow completion — Evidence log

Accumulates across slices (`09A`–`09H`) per `PLAN.md` v2.2. Each executed slice
appends its verified block and non-empty artifact files under `evidence/`.

## Evidence law

A claim without a command and its current output, a commit SHA plus path, or a
screenshot/artifact created in that run is not evidence.

---


## Slice 09A — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `a1c73aae3a7db90f7cd953e8fa82665865c31a2c`
- Implementation commit: `d0aa2952969556406692a44f17e6c79231e719e1`
- Record branch: `sprint-09-planning`
- Record commit: `0083934` (09A PASS block + raw evidence); follow-up record commit is reported in the handoff
- Raw verification: `evidence/09A-verify.txt`
- Raw state/reference proof: `evidence/09A-state-machine.txt`

### Implemented

- Consolidated `PurchasePreviewState`, `currentStage`, `currentKyc`, and five-stage
  progress labels on the locked `terms → accept → kyc → pay → confirm` vocabulary.
- Split the retired `verify` state exactly: Step 1→2 uses `view=accept`; identity
  return uses `view=kyc`.
- Kept desktop modal navigation on the horse route by guarding `replaceState`
  to `presentation === 'page'`.
- Removed `DevViewportToggle`, the desktop mockup wrapper, and the duplicated JSX
  render tree; one five-stage single-column tree remains.
- Separated identity controls from the Step 2 accept surface and kept them on
  Step 3 (`showIdentity={stage === 'kyc'}`).
- Completed the live `resolvedOffer` shape with `horseName` and `slug`.
- Aligned the 09A visual contract and auth/origin fixtures without pre-implementing
  the deferred 09C–09G step assertions.

### Verified

- `pnpm --filter website test` → 25 files passed, 184 tests passed.
- `pnpm verify` → exit 0; typecheck, lint, design fences, tests, and production
  builds passed. Website: 184 tests passed. Engine: 482 passed, 1 skipped.
- `just verify-db` → `verify-db: PASS`; local Postgres target
  `127.0.0.1:54422`; all SQL probes passed.
- `rg -n "DevViewportToggle|view=verify" website/src website/tests` → no matches
  (exit 1); zero `rounded-[` / `shadow-[` / `z-[` / raw colour references remain
  in the purchase journey.
- `git diff --check` → clean.
- Worktree after implementation commit → clean.

### Mocked / configured / blocked

- Mocked: none added by 09A. Existing test doubles and preview-mode fixtures remain
  in place.
- Configured: `just verify-db` used the active local DB target at
  `127.0.0.1:54422`; credentials were not printed.
- Blocked: none for 09A or the 09B handoff.
- External KYC, payment, and live browser walks were not part of this command-gated
  slice.

### Remaining risk

- The full Step 3 KYC gate and the Step 0 rail/modal/auth wiring remain owned by
  later slices; 09A proves only the foundation, state split, and green build.

### Handoff

- Next slice: `09B — Step 0: rail, modal shell, mobile route, inline auth`
- Contract: `PLAN.md` § Slice 09B
- Execution brief: `EXECUTION.md`
