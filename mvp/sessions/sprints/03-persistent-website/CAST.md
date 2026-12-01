# Sprint 03 cast — persistent website

Run: 2026-12-01 — plan, execute and independently audit Sprint 03

## Roles for this run

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | Owner chat | Evo | Scope decisions, plan approval and gate acceptance |
| Planner | Codex, current chat | Evo | Writes `PLAN.md`, `STATE.md` and optional `IDEAS.md`; does not self-audit |
| Executor | Codex, current chat | Evo | Writes code, tests and `EVIDENCE.md` for one approved slice at a time |
| Auditor | Owner-operated separate chat | Evo | Writes `REVIEW.md` only; model/harness recorded in that review before verdict |

Rules:

- This cast is owner-confirmed for Sprint 03 planning and execution.
- The Executor and Auditor are not the same run. The audit chat must be independent
  of the planning/execution chat.
- Planning may finish now. Application and cloud execution may not begin until the
  independent plan review is recorded as PASS in `REVIEW.md` and the Owner accepts it.
- Each slice is audited before the next slice begins. The executor stops at every
  slice boundary.
- The Auditor does not modify implementation code or evidence. Required fixes return
  to the Planner/Executor, then a new review round is recorded.
- A new run rewrites this file. Sprint 02's cast is not authority for Sprint 03.

Owner-directed exception: the Slice A audit was run in this chat rather than a
separate auditor chat. The Owner accepted its fresh evidence and PASS on 2026-12-01.
This exception is limited to Slice A; each later slice must use a separate audit chat.

Owner risk acceptance: the database password exposed by the 2026-12-01 CLI dry-run
will be rotated at the end of this work stream. The Owner explicitly authorised Slice B
to continue before rotation; the credential must never be printed or committed.

The Owner accepted the Slice B same-chat audit PASS on 2026-12-01 and directed Slice C
to proceed. The same audit-context exception remains explicitly acknowledged; every
completed slice still stops for an Owner-run review before the next slice.

The Owner accepted the Slice C same-chat audit PASS on 2026-12-01 and directed Slice D
to proceed. Test identities are limited to the two named Sprint 03 accounts; no other
Auth users may be created or removed in this slice.

The Owner accepted the Slice D same-chat audit PASS on 2026-12-01 and directed Slice E
to proceed. Rollback verification may create only the dedicated Sprint 03 preview
alias; production aliases and the production project remain out of bounds.

The Owner accepted the Slice E / Sprint 03 closure audit PASS (Round 7) on 2026-12-01,
including the recorded same-chat audit-context deviation. Sprint 03 is complete.
Rotation of every exposed and test credential remains mandatory before the Sprint 06
security cutover at the end of the work stream; it is not a Sprint 04 blocker.

## Owner sign-off

- [x] Cast confirmed — planning and execution are assigned; execution remains gated
  by the independent plan review.
- Owner: Evo
- Date: 2026-12-01

## Slice in this run

- Sprint: `03-persistent-website`
- Slices: A → B → C → D → E, one approved slice and one audit at a time
- Slice contract source: `PLAN.md`; the approved slice is copied into
  `EXECUTION.md` before execution

## Quick check

- [x] Executor and Auditor are separate chats.
- [x] Every slice gate is a command with an expected result or a named evidence
  artifact.
- [x] The planned entry state records the current branch/commit and known external
  state.
- [x] Every slice has an explicit out-of-bounds list.
- [x] Final entry-state recheck after plan approval: implementation is
  `purchase-journey-visual` at `632198d`; cloud remains at `00033`; the Owner accepted
  the Round 2 WARN conditions on 2026-12-01.

## Auditor execution mode

- [x] **Manual** — the Owner runs the Auditor in a separate chat. The Auditor writes
  `REVIEW.md` directly and records its harness/model and reviewed commit/version.
- [ ] Spawned

## Plan review

- [x] **Manual independent review** — the Owner runs the plan audit in a separate
  chat before execution.
- [ ] No review

The plan review must declare `Review type: plan`, cite the reviewed `PLAN.md`
version/commit, and return PASS, WARN or FAIL under `REVIEW-TEMPLATE.md`.
