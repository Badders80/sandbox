# This Is How We Build — portable sprint protocol

Extracted from the MVP sprints 00–04. Use it for any build where more than one
agent (or chat) hands work to another.

**This is the summary, not the law.** In this project the law is `README.md`;
where the two disagree, `README.md` wins. When porting the pattern elsewhere,
copy this file, then make it the law in the new project.

## The seam

- One folder per unit of work. The folder is the interface; chat is scratch.
- Exactly one writer per file at a time.
- Every durable decision lands in a file before the turn ends.

## Roles

Named jobs, not models. The harness is chosen once per chat **when execution
begins** and recorded in `CAST.md`; planning and plan review need no cast.

| Role | Writes | Cannot |
|---|---|---|
| Owner | scope + gate acceptance | treat chat as the record |
| Planner | PLAN, STATE | execute or self-approve review |
| Executor | code, tests, EVIDENCE, STATE | change scope or start next slice |
| Auditor | REVIEW only, when triggered | modify code while reviewing |

The cast is written once per chat, at execution start, and covers every slice in
it. Executor ≠ Auditor only when an independent audit is triggered.

## Plan review is on request

No ceremony: no spawned reviewers, no `REVIEW-<model>.md`, no approval gate.
When the owner says "review the plan", any agent in the chat reads the plan and
state and returns a short list of gaps, contradictions or missing gates. The
owner accepts or amends; one line lands in the state file.

## Slice audit is a gate re-run

The chat agent re-runs the contract's exact commands, pastes raw output, and
updates the evidence and state. An independent auditor and a review file are
required only when a gate is not a pure command with a stated result — a manual
walk, an external provider, or Owner taste. Audits always use the permanent
`AUDITOR-PROMPT.md`; per-slice audit briefings are not created.

## Unit contract (written at plan time)

- Serves: which roadmap step this advances.
- Entry state: branch, commit, prior evidence assumed.
- Build: what changes, allowed paths.
- Pass condition: the user-visible outcome.
- Gates: exact command + expected result, or a named artifact.
- Evidence artifact: what EVIDENCE must contain.
- Out of bounds: files and behaviours not to touch.
- Hands to next: state the next unit may assume.

## Evidence law

A claim is accepted only with one of:

- a command and its current output;
- a commit SHA plus a path;
- a screenshot or file produced by this run.

Prose without an artifact is a plan. A result from an earlier session is stale
until re-run. Say implemented / mocked / configured / blocked explicitly.

## State law (this is where builds drift)

- One resume file per unit (`STATE.md`). Rewrite it; do not append history.
- The project-level pointer (`CONTINUE`) names the active unit and nothing else.
  If two files can disagree, one of them is redundant.
- Update state in the same run as the work, never "later".
- A finished unit ends with a terminal status naming its successor.
- Historical rounds stay in git. A file kept in the folder must still be true.

## Reading budget

- Always: STATE, cast, current unit's contract.
- Only if this slice touches it: PLAN sections, source files.
- On demand: old REVIEW rounds, old EVIDENCE — cite the commit, do not re-read.

## Freshness gate

Run a mechanical check first: required files exist, the cast is signed once
executing, evidence artifacts exist and are non-empty once executing, state
names the right unit. Fail = stop and
record a governance finding, not a code finding.

## Failure modes seen in practice

1. Law duplicated across README, template and per-sprint cast → the template
   still said plan review was optional. Keep one law file; templates reference it.
2. State duplicated in CONTINUE and STATE → sprint 01 STATE still said "Sprint 02
   is next" after 02–04 were done.
3. Append-only artifacts never pruned → superseded EVIDENCE tables and missing
   REVIEW rounds (02 starts at Round 5) cost tokens and mislead readers.
4. Same-chat audit with independence waived → the evidence law was the real
   safeguard; the cast's "independent" claim was then false.
5. Split code and record repositories with a single-commit rule → code landed but
   evidence and state remained uncommitted. Record implementation and record
   commits separately.
6. Audit PASS not propagated to STATE and the active pointer → the next agent
   reopens a closed gate. Update the resume files in the same run as the verdict.
