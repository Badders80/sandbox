# Sprint records

Each sprint has its own durable folder. A sprint folder is the working memory for
that delivery chunk; `LAUNCH-DOD.md` remains the authority for sprint order and
boundaries.

## Required files

- `STATE.md` — current status, next action, decisions, artifacts and blockers.
  Always update this before ending a work session.

## Conditional files

- `PLAN.md` — execution contract, vertical slices, acceptance gates and risks.
- `EVIDENCE.md` — screenshots, test output, commit references and manual proof.
- `IDEAS.md` — useful ideas parked for this sprint without changing its scope.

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
