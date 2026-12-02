# Sprint 06 — Investor entry and purchase surface

Status: EVIDENCE READY — Slice A executed; independent audit pending (2026-12-02)

## Next action

Owner runs the independent Slice A audit. Do not start Slice B until that audit
returns PASS.

## Audit binding (Slice A)

- Audit commit `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75` in a detached worktree
  at baseline `4e244bf946de4e13126c00ac1d2b3f326684a7be`; never the shared dirty
  checkout, which holds uncommitted Sprint 07 work.
- Copy `website/.env.local` into the worktree, then run
  `pnpm install --frozen-lockfile` at its root before any gate.
- Expected clean result: website 144 tests; engine 482 passed, 1 skipped. A 149
  website count includes uncommitted Sprint 07 tests and is not clean evidence.
- The five-file commit boundary and the gate list are in `PLAN.md` § Slice A.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover — product surface before the public
  launch walk.
- **Depends on:** Sprint 05 and Slice 0 (audit PASS).
- **Feeds:** Sprint 07 Slices B and C.
- **Execution order:** Sprint 06 (0–E) → activate Sprint 07 → 07-A → 07-B → 07-C.
  One active sprint at a time.

## Current position

- Slice 0 independent audit PASS, Round 1 in `REVIEW.md`.
- Slice A evidence is ready on branch `purchase-journey-visual`, implementation
  commit `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75` from audit baseline
  `4e244bf946de4e13126c00ac1d2b3f326684a7be`.
- Migration `00036_account_names.sql` is applied to the local database at schema
  `00036`.
- The real signup trigger accepts empty names, ignores Google display text,
  composes given/family names, preserves explicit legacy `full_name`, and leaves
  legal-name confirmation null.
- Targeted name-model tests, the database gate and `pnpm verify` pass.
- No hosted database, purchase-flow or executed-pack changes were made.

## Decisions

- **Plan acceptance (2026-12-02):** Owner Evo confirmed Codex as Planner/Executor
  and the Owner as independent Auditor.
- **Slice A review (2026-12-02):** the 00034 signup-confirmation assertion was
  superseded and replaced with the current step-2 confirmation model.
- **Name authority:** `full_name` remains the PDS/SA and signature authority.
  First/last are capture fields; signup never marks the legal name confirmed.
- **No inference:** email addresses and Google display `name` never become legal
  name fields.
- **Backfill:** only existing names with exactly two whitespace-separated tokens
  populate first/last; every existing `full_name` is preserved.
- One active sprint only. Sprint 07 is activated after Sprint 06 is COMPLETE.
- PII export lifecycle remains encrypted, 0600 and Owner-only.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` (v0.8, Slice A executed)
- Execution: `EXECUTION.md` (Slice A)
- Review: Slice 0 PASS; Slice A audit pending
- Evidence: Slice 0 retained; Slice A added in `EVIDENCE.md`

## Blockers

- None in Slice A execution. Slice B is gated on the Slice A audit and the Google
  OAuth client.
