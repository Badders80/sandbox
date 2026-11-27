# Sprint records

Each sprint has its own durable folder. A sprint folder is the working memory for
that delivery chunk; `LAUNCH-DOD.md` remains the authority for sprint order and
boundaries.

## Lifecycle

```text
DRAFT → IN REVIEW → APPROVED → EXECUTING → EVIDENCE READY → COMPLETE
```

Only one sprint may be `ACTIVE` in `CONTINUE.md`. A sprint moves through these
gates by updating `STATE.md`; chat approval is not the record.

1. The planner writes or updates `PLAN.md` and sets `STATE.md` to `IN REVIEW`.
2. An independent reviewer records findings and a verdict in `REVIEW.md`.
3. Material findings are resolved before `STATE.md` becomes `APPROVED`.
4. The executor runs one vertical slice at a time using `EXECUTION.md`.
5. Each run finishes with gates, `EVIDENCE.md` and a precise `STATE.md` update.
6. An agent stops at the slice boundary even when later slices appear obvious.

## Role contract

Planning, review and execution are separate roles. They may run in different
agents or harnesses, but they never write the same artifact at the same time.

| Role | Writes | Must not do |
|---|---|---|
| Planner / monitor | `PLAN.md`, `STATE.md`, `IDEAS.md` | Execute implementation code or self-approve review |
| Reviewer | `REVIEW.md` only | Modify code while reviewing |
| Executor | Approved slice code, tests, `EVIDENCE.md`, `STATE.md` | Change sprint scope or begin the next slice |
| Founder / owner | Scope decisions and gate acceptance | Treat chat approval as a file record |

The sprint folder is the shared seam. Each role reads the latest files before
acting and records its output there. Chat may discuss the work, but a decision
is not durable until the relevant sprint file is updated.

Recommended sequence:

```text
Planner writes PLAN/STATE
→ Reviewer writes REVIEW
→ Planner resolves findings and marks APPROVED
→ Executor runs one slice from EXECUTION
→ Executor updates EVIDENCE/STATE and stops
→ Reviewer checks the slice evidence
→ Planner selects the next slice
```

## Required files

- `STATE.md` — current status, next action, decisions, artifacts and blockers.
  Always update this before ending a work session.
- `PLAN.md` — required before a sprint can enter review.
- `EXECUTION.md` — required for the current slice/run; use
  `EXECUTION-TEMPLATE.md` for new runs.
- `REVIEW.md` — required before execution can begin; use
  `REVIEW-TEMPLATE.md` for each review round.

## Conditional files

- `EVIDENCE.md` — screenshots, test output, commit references and manual proof.
- `IDEAS.md` — useful ideas parked for this sprint without changing its scope.

## Non-negotiable execution rules

- Read `LAUNCH-DOD.md`, the sprint `STATE.md`, `PLAN.md`, `REVIEW.md`,
  `EXECUTION.md`, and every target source file before editing.
- Record the baseline branch and commit before editing.
- Work on one vertical slice only. Do not continue into the next slice.
- Never replace a working file wholesale unless the execution contract says so.
- Run the slice's build/test gates after each coherent edit batch.
- If a gate fails, fix that slice or stop. Do not keep adding features.
- If external configuration is missing, implement against a clear interface only
  when the contract permits it. Never invent `test-account`, fake KYC or a fake
  checkout identity.
- No completion claim without current command output and updated evidence.
- The agent summary must distinguish implemented, mocked, configured and blocked.

## Agent invocation

Give an executor the sprint root and one named sprint:

```text
Read:
- /home/evo/sandbox/mvp/LAUNCH-DOD.md
- /home/evo/sandbox/mvp/DOD.md
- /home/evo/sandbox/mvp/CONTINUE.md
- this README
- the named sprint's STATE.md, PLAN.md, REVIEW.md, EXECUTION.md and EVIDENCE.md

Execute only the slice named in EXECUTION.md.
Read every target file in full before editing.
Run the listed gates, update EVIDENCE.md and STATE.md, then stop.
```

Do not store the live project state here. `CONTINUE.md` points to the active
sprint; the sprint's `STATE.md` carries its detailed resume point.

Completed sprint folders stay in place. Do not archive them into a second folder
tree unless the whole sprint system is being replaced.

## Index

| Sprint | Folder |
|---|---|
| 00 Authority reset | `00-authority-reset/` |
| 01 Purchase journey | `01-purchase-journey/` |
| 02 Sale and MyStable | `02-sale-and-mystable/` |
| 03 Persistent website | `03-persistent-website/` |
| 04 Production money path | `04-production-money-path/` |
| 05 Recovery and launch assurance | `05-recovery-and-launch-assurance/` |
| 06 Security cutover | `06-security-cutover/` |
