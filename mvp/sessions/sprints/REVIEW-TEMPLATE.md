# Sprint audit — <sprint>

Review status: pending

Review type: slice   <!-- independent audit only; plan reviews are requested in chat and recorded in STATE.md -->

Auditor (role only):

Auditor harness/model:

<!-- Record the actual session harness/model. If the session does not expose it,
write `unverified`. Never infer it from `CAST.md` or the executor: a wrong name
falsely settles the independence question. -->


Cast (`CAST.md`):

Reviewed plan version/commit:

Reviewed implementation commit:

Slice contract audited:

Verdict: pending

## Gates re-run

Only for a slice audit. Copy each gate from the slice contract; the executor's
claim is not the result.

| Gate | Command | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| | | | |

## Findings

Every finding cites a file and line, a command and output, or a commit. A
finding without evidence is an opinion and does not block.

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| | | | |

## Scope and non-findings

- Reviewed:
- Checked and ruled out:
- Out of scope:

## Decision

- [ ] `PASS` — execution (or the next slice) may begin.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

-

## Auditor note

Do not modify implementation code while acting as auditor. Findings and source
references belong here; code changes belong to the executor after the
disposition. Do not accept a gate result the auditor did not run this run.
