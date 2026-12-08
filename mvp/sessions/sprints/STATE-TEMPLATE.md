# Sprint <NN> — <name>

Status: <one lifecycle state> — <what just happened> (<date>)

## Next action

<One concrete action. Name the file or command that performs it.>

## Position in the build

- **Scope source (sprint or BACKLOG row):**
- **Depends on:**
- **Feeds:**

## Current position

- <What is implemented, at which commit.>
- <What passed, with the verdict and round.>
- <Any recorded deviation the auditor must judge.>

## Decisions

- <Decision> — <why, and who made it, with date.>

## Scope amendments

- None. Owner-approved deviations record the added files, reason and remaining
  out-of-bounds surface here before audit.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Review: `REVIEW.md` (only when an independent audit was triggered)
- Evidence: `EVIDENCE.md`

## Blockers

- <Blocker or "None for the current slice".>

---

Rules:

- Rewrite this file at the end of every run. Do not append dated history;
  history lives in git and in `sessions/archive/`.
- The Status line starts with a lifecycle word (`DRAFT`, `IN REVIEW`, `APPROVED`,
  `EXECUTING`, `EVIDENCE READY`, `AUDIT PASS`, `COMPLETE`, `BLOCKED`) so the
  freshness gate can read it. `AUDIT PASS` is non-terminal until every manual or
  external gate is evidenced.
- A terminal status names the sprint that follows. This file must still be true
  when the next sprint starts.
- If the Owner asked for a plan review, record the outcome in one line under
  Decisions (date, gaps found, accepted or amended).
