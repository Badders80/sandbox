# Sprint execution — <sprint> — <slice>

Status: draft

## Baseline

- Branch:
- Commit:
- Worktree must be clean:
- Plan version/commit:
- Review verdict:

## Read first

- `../../../LAUNCH-DOD.md`
- `../../../DOD.md`
- `../../../CONTINUE.md`
- `../README.md`
- This sprint's `STATE.md`, `PLAN.md`, `REVIEW.md`, `EVIDENCE.md`
- Every target source and test file in full

## One slice

- Slice name:
- User-visible outcome:
- Source files allowed:
- Tests allowed:
- Files explicitly out of bounds:

## Implementation contract

- Existing behaviour to preserve:
- Framework/library constraints:
- Data authority:
- Placeholder policy:
- Prohibited shortcuts:

## Gates

- Targeted tests:
- Production build:
- Full gate:
- Database gate, when relevant:
- Browser checks:

## Evidence

Update `EVIDENCE.md` with:

- branch and commit;
- commands and current results;
- screenshots when UI changed;
- mocked/configured/blocked distinctions;
- any remaining risk.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- A missing credential or external provider would require fake production state.
- The requested change would cross into another sprint or vertical slice.
- A target file is already corrupted or materially diverged from the baseline.

## Completion response

Report only:

- what was implemented;
- what was verified;
- what remains mocked/configured/blocked;
- the exact next slice.

Do not claim the sprint complete. A slice is not a sprint.
