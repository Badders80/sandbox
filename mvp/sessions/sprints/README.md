# Sprint records

Each sprint has its own durable folder. A sprint folder is the working memory for
that delivery chunk. `CONTINUE.md` carries live state, `DOD.md` the trust floor
and `BACKLOG.md` deferred scope.

## Naming

Name work as `<sprint><slice>`: Sprint 06 Slice B is **06B**, Sprint 07 Slice A
is **07A**. Use it in chat, `STATE.md`, `EVIDENCE.md`, commit messages and
handoff lines. Sprint numbers keep two digits; the slice is one letter.

## Lifecycle

```text
DRAFT → IN REVIEW → APPROVED → EXECUTING → EVIDENCE READY → AUDIT PASS → COMPLETE
```

Any non-terminal state may enter `BLOCKED` when an external gate prevents
progress. Only one sprint may be `ACTIVE` in `CONTINUE.md`. A sprint moves through these
gates by updating `STATE.md`; chat approval is not the record.

1. The planner writes or updates `PLAN.md` and sets `STATE.md` to `IN REVIEW`.
   No cast is needed for planning or plan review.
2. Plan review is on request, not a gate. When the owner says "review the plan",
   any agent in the chat reads `PLAN.md` + `STATE.md` and returns a short list of
   gaps, contradictions or missing gates against the slice-contract fields. The
   owner accepts or amends; the planner records one line in `STATE.md` Decisions
   and may set `APPROVED`. No reviewers are spawned and no review file is written.
3. **Cast at execution:** when the Owner accepts the plan and execution is about
   to begin, the Owner confirms the cast once for this chat; the planner writes
   it to `CAST.md` (use `CAST-TEMPLATE.md`) and sets `STATE.md` to `EXECUTING`.
   The cast covers every slice in the chat.
4. The executor runs one vertical slice at a time using `EXECUTION.md` (use
   `EXECUTION-TEMPLATE.md`).
5. Each slice finishes with its gates, raw output in `EVIDENCE.md`, a rewritten
   `STATE.md`, and an implementation commit. Record the implementation commit SHA
   in `EVIDENCE.md`; the auditor audits that commit, never a dirty tree.
6. An agent stops at the slice boundary even when later slices appear obvious.
7. The slice audit is a gate re-run by whoever is in the chat. An independent
   auditor and a `REVIEW.md` round are required only when a gate is not a pure
   command with a stated result — a manual walk, an external provider, or Owner
   taste. Command-gated slices need only the re-run and its raw output.
8. A passing audit sets `STATE.md` to `AUDIT PASS` only after the executor or
   planner propagates the verdict into `STATE.md` and `CONTINUE.md`. The auditor
   writes `REVIEW.md`; it does not edit the active pointer.
9. `AUDIT PASS` means the implementation is accepted. It does not mean the slice
   is `COMPLETE` when a manual or external gate remains. `COMPLETE` requires every
   manual/external gate named in the slice contract to be evidenced.

## Code and record commits

Code and records may live in separate repositories. In this project,
implementation lives in `/home/evo/evolution/engine_v2/website` and sprint records
live in `/home/evo/sandbox/mvp`.

- The executor commits the implementation boundary in the code repository first,
  then records that SHA in `EVIDENCE.md`.
- The executor, auditor and planner commit their record changes separately in the
  record repository. A record commit cannot contain the implementation unless the
  two repositories have deliberately been combined.
- Record changes are committed as part of the step, not offered as a question.
  Stage exact paths; never sweep unrelated work.
- The Owner pre-authorises implementation-boundary and record commits.

## Freshness gate

Before any execution, and at the start of any audit, run:

```text
just -f sessions/sprints/justfile check-sprint <sprint-folder>
```

It fails on: an executing sprint with a missing or unsigned cast (`Cast
confirmed` unchecked), a `CONTINUE.md` pointer that disagrees with `STATE.md`, an
unrecognised status line, or a missing/empty evidence artifact while executing.
Planning and review stages are not required to have a cast or evidence. A
failure is a governance finding, not a code finding.

## Role contract

Roles are named jobs, not models or harnesses. A role says what a worker may
write and what it must not do; the sprint never stores which harness fills it.

| Role | Writes | Must not do |
|---|---|---|
| Owner | Scope decisions and gate acceptance | Treat chat approval as a file record |
| Planner | `PLAN.md`, `STATE.md`, `IDEAS.md` | Execute slice code or self-approve a review |
| Executor | Approved slice code, tests, `EVIDENCE.md`, `STATE.md` | Change sprint scope or begin the next slice |
| Auditor | `REVIEW.md` only, when triggered; commits it | Modify code while reviewing |

No artifact has two writers at the same time. One worker may hold more than one
role in a run, but the file boundary still applies. Roles may share a harness;
the evidence law below, not the harness, is the safeguard.

The sprint folder is the shared seam. Each role reads the latest files before
acting and records its output there. Chat may discuss the work, but a decision
is not durable until the relevant sprint file is updated.

Recommended sequence:

```text
Planner writes PLAN/STATE → IN REVIEW
→ (on request) "review the plan" → gap list in chat → one line in STATE → APPROVED
→ Owner confirms the cast once → CAST.md → EXECUTING
→ Executor runs one slice from EXECUTION.md
→ Executor re-runs gates, updates EVIDENCE + STATE, commits the slice, stops
→ (if triggered) independent auditor writes REVIEW.md
→ Owner reads result → next slice or fix
```

## Cast at execution

The harness or model behind each role is chosen **once per chat** and confirmed
with the owner **when execution begins** (APPROVED → EXECUTING), not for plan
review. It is recorded in the sprint's `CAST.md` using `CAST-TEMPLATE.md`;
`README.md` does not store the cast. The same cast covers every slice in the
chat.

**Cast shape (for reference only — actual cast lives in `CAST.md`):**

| Role | Harness / model | Status |
|---|---|---|
| Planner | unassigned | |
| Executor | unassigned | |
| Auditor | unassigned | |

Rules:

- Execution begins by asking the owner who is doing what, then writing `CAST.md`
  once. Planning and plan review need no cast.
- Execution may not start until `CAST.md` names an executor. An independent auditor is
  named only when the slice-audit trigger applies.
- The executor of a slice may not audit the same slice when an independent audit
  is required.
- A new work chat rewrites `CAST.md`. The previous cast is not a precedent.
- An audit chat does not rewrite `CAST.md`; it records its harness/model in
  `REVIEW.md` and leaves the execution cast intact.
- A mid-chat role or harness change is written to `CAST.md` once, when it happens.
- An independent auditor must be a separate chat/session that did not execute the
  slice. If the Owner overrides the cast, the auditor records the override and
  actual harness in `REVIEW.md`; the Owner/planner records the same override in
  `CAST.md` when propagating the verdict.

## Slice contract

A slice may not be executed until it has a contract in `PLAN.md`. The Planner
writes the contract at plan time; it is simultaneously the execution roadmap and
the audit checklist.

```text
### Slice <letter> — <name>

- Serves: the sprint goal or `BACKLOG.md` row this slice advances.
- Entry state: branch, commit and prior-slice evidence it assumes.
- Build: what changes; allowed source and test paths.
- Pass condition: the user-visible outcome that must be demonstrable.
- Gates: exact commands and their required results, or named artifacts to produce.
- Evidence artifact: what EVIDENCE.md must contain this run.
- Manual or external step: who performs it, the evidence form if automation is
  blocked, and the fallback (or "none").
- Out of bounds: files and behaviours this slice must not touch.
- Hands to next slice: the state the next slice may assume.
```

Auditing a slice means re-running its gates, checking its evidence artifacts and
inspecting the commit boundary against the out-of-bounds list. It does not mean
forming a broad qualitative opinion on every changed line.

`PLAN.md` is the single owner of the slice contract. `EXECUTION.md` does not copy
it; it names the slice and records only the run-specific binding (baseline
commit, environment, exact commands). A copied contract is a second source that
can drift.

## Scope amendments

Owner-approved scope changes are recorded in `STATE.md` before an audit. The entry
names the files added to the slice, the reason they are required, and what remains
out of bounds. `EXECUTION.md` may reference that amendment but does not create a
second scope authority.

An auditor checks the amended boundary; it does not waive an out-of-bounds change
on the Owner's behalf. A scope change that is not recorded in `STATE.md` is a
governance finding.

## Evidence law

Nothing is accepted as assumed. Every claim in `EVIDENCE.md` or `REVIEW.md`
carries at least one of:

- a command and its current output;
- a commit SHA plus a path;
- a screenshot or file created by this run.

Prose without an artifact is a plan, not evidence. A result from an earlier
session or another harness is stale until re-run. `Verified` means the gate was
run in this run.

## Overhead budget

Structure earns its place only by preventing a wrong slice or a false "done".
Targets per sprint, not hard limits:

- ≤ ~400 lines of process documents (PLAN ~150, EXECUTION ~40, EVIDENCE ~80,
  REVIEW ~80, STATE ~40, CAST ~30).
- Reads use the tiers in `EXECUTION-TEMPLATE.md`; source files only for the
  current slice.
- Full `pnpm verify` at each slice completion and at sprint close. Later audit
  rounds re-run the failed gate plus any gate the fix touches, not the whole
  matrix.
- `REVIEW.md` keeps every verdict; a superseded round may collapse to a one-line
  summary naming the round and outcome.

The freshness gate is cheap (seconds) and stays mandatory.

## Required files

- `STATE.md` — current status, next action, decisions, artifacts and blockers.
  Carries a **Position in the build** block naming the scope source (sprint or
  `BACKLOG.md` row) and the sprints it depends on and feeds. Always update before ending a session.
  Use `STATE-TEMPLATE.md`; rewrite the file, never append dated history.
- `CAST.md` — the roles and the harness/model filling each for this chat. Written
  once when execution begins; not needed for planning or plan review; use
  `CAST-TEMPLATE.md`.
- `PLAN.md` — required before a sprint can enter review. Every slice it
  introduces must carry a slice contract (see below).
- `EXECUTION.md` — required for the current slice/run; use
  `EXECUTION-TEMPLATE.md` for new runs.
- `REVIEW.md` — only when an independent audit is triggered; use
  `REVIEW-TEMPLATE.md` for each round.

## Conditional files

- `EVIDENCE.md` — screenshots, test output, commit references and manual proof.
- `IDEAS.md` — useful ideas parked for this sprint without changing its scope.

## Non-negotiable execution rules

- Read `CAST.md`, `STATE.md`, this slice's contract in `PLAN.md`, `EXECUTION.md`,
  and every target source file before editing. Read `REVIEW.md` and older
  evidence only when auditing or when the slice cites them.
- Do not edit until `CAST.md` names this chat's executor. An independent auditor
  is required only when the slice-audit trigger applies.
- Record the baseline branch and commit before editing.
- Work on one vertical slice only. Do not continue into the next slice.
- Never replace a working file wholesale unless the execution contract says so.
- Run the slice's build/test gates after each coherent edit batch.
- If a gate fails, fix that slice or stop. Do not keep adding features.
- If external configuration is missing, implement against a clear interface only
  when the contract permits it. Never invent `test-account`, fake KYC or a fake
  checkout identity.
- No completion claim without current command output and updated evidence.
- Commit the implementation boundary in its code repository before handoff and
  record that SHA in `EVIDENCE.md`. Commit record-repository changes separately
  with exact paths. In a combined repository, one commit may contain both.
  Uncommitted work has no auditable identity.
- The agent summary must distinguish implemented, mocked, configured and blocked.

## Agent invocation

Give an executor the sprint root and one named sprint:

```text
Read:
- /home/evo/sandbox/mvp/CONTINUE.md
- this README
- the named sprint's CAST.md, STATE.md, PLAN.md (this slice) and EXECUTION.md
- every target source file

Execute only the slice named in EXECUTION.md.
Run the listed gates, paste raw output into EVIDENCE.md, rewrite STATE.md, commit
the implementation boundary and record commit with exact paths, then stop.
An independent audit uses the permanent AUDITOR-PROMPT.md and is needed only when
the trigger applies.
```

## Standard handoff line

When work moves to a different chat, the handing-off turn ends with exactly one
fenced code block containing the handoff line. The recipient copies this block
into the next chat window as the first instruction. No extra text may follow it.
Inside one chat, no handoff line is needed — just continue.

| Role | Handoff line |
|---|---|
| Planner (plan ready) | `Next: (optional) review /home/evo/sandbox/mvp/sessions/sprints/<sprint-folder>/PLAN.md against /home/evo/sandbox/mvp/DOD.md and /home/evo/sandbox/mvp/BACKLOG.md.` |
| Executor (ready for slice audit) | `Next: follow /home/evo/sandbox/mvp/sessions/sprints/AUDITOR-PROMPT.md to audit Slice <sprint><slice> in /home/evo/sandbox/mvp/sessions/sprints/<sprint-folder> against commit <sha>.` |
| Auditor - implementation PASS, acceptance gate open | `Completed: The implementation audit on Slice <sprint><slice> of /home/evo/sandbox/mvp/sessions/sprints/<sprint-folder> (commit <sha>) was run and PASS; Next: executor/planner propagate the verdict, then complete the remaining <manual/external gate>; do not start Slice <next-sprint><next-slice> until it is evidenced.` |
| Auditor - full PASS | `Completed: The audit on Slice <sprint><slice> of /home/evo/sandbox/mvp/sessions/sprints/<sprint-folder> (commit <sha>) was run and PASS with every named gate evidenced; Next: executor/planner propagate AUDIT PASS and push the record, then start Slice <next-sprint><next-slice>.` |
| Auditor - FAIL | `Completed: The audit on Slice <sprint><slice> of /home/evo/sandbox/mvp/sessions/sprints/<sprint-folder> (commit <sha>) was run and FAIL; Next: resolve the findings in REVIEW.md Round <N> before advancing.` |

The authoritative entry files are `/home/evo/sandbox/mvp/CONTINUE.md` (active
sprint pointer) and `<sprint_folder>/STATE.md` (resume point). Any relative
reference such as `../../../CONTINUE.md` resolves to that absolute path.

Do not store the live project state here. `CONTINUE.md` points to the active
sprint; the sprint's `STATE.md` carries its detailed resume point.

**Closed sprints move untouched to `sessions/archive/<date>-sprints/` with a
one-line entry in that folder's `INDEX.md`. The live `sessions/sprints/` folder
holds only open or queued work.** Archived files are history and are never
edited to satisfy later rules.

## Index

| Sprint | Folder | Status |
|---|---|---|
| — | No active sprint | Sprint 12 planning pending from `reviews/founder-visual-review.md` |

Closed work: `../archive/2026-12-08-sprints/INDEX.md` (Sprints 00–09,
founder-review, system-review) and `../archive/2026-12-10-sprints/INDEX.md`
(Sprint 10 retired to `BACKLOG.md`; Sprint 11 complete and archived).
