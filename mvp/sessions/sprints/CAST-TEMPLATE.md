# Sprint cast — <sprint>

Chat: <date> — <purpose>

Write this when execution begins (`APPROVED` → `EXECUTING`). Planning and plan
review need no cast. Written once per chat; it covers every slice; do not
re-confirm it per slice.

## Roles for this chat

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | — | | Scope decisions, gate acceptance |
| Planner | | | Writes PLAN/STATE/IDEAS |
| Executor | | | Writes code, tests, EVIDENCE for each slice |
| Auditor | | | Only when triggered; writes REVIEW.md |

Rules:
- Execution may not start until the Owner confirms the cast here, after the plan
  is `APPROVED`.
- The executor of a slice may not audit that slice when an independent audit is
  triggered.
- Independent audit trigger: any gate is not a pure command with a stated result
  (a manual walk, an external provider, or Owner taste).
- A new chat rewrites this file. A mid-chat role or harness change is written
  here once, when it happens. If the Owner appoints a different independent
  auditor mid-slice, the auditor records the actual harness/override in
  `REVIEW.md`; the Owner/planner records the override here when propagating the
  verdict.

## Owner sign-off

- [ ] Cast confirmed — execution may begin.
- Owner: <name>
- Date: <date>

## Slice contract source

`PLAN.md` is the single owner of every slice contract. `EXECUTION.md` names the
slice and records the run binding; it does not copy the contract.

## Quick check (Owner answers once, before the first slice)

- [ ] Every gate in the slice contracts is either a command with a stated
      expected result, or a named artifact recorded in `EVIDENCE.md`?
- [ ] Every manual or external step names who performs it and the evidence form
      if automation is blocked?
- [ ] Entry state in the current slice contract matches reality (branch, commit,
      prior evidence)?
- [ ] Out-of-bounds list in each slice contract is explicit?

## Auditor execution mode (only when triggered)

- [ ] **Manual** — Owner runs the auditor in a separate chat/tab; it writes
      `REVIEW.md` directly.
- [ ] **Spawned** — the chat spawns the auditor (model: `kimi-k2.7-code` or
      specified); it writes `REVIEW.md` in the sprint folder.

If spawned:
- Model: `kimi-k2.7-code` (default) or ______
- Fork context: true / false
- Additional instructions: ______

## Plan review (on request)

No gate, no spawn, no review file. When the Owner says "review the plan", any
agent in the chat reads `PLAN.md` + `STATE.md` and replies with a short list of
gaps, contradictions or missing gates against the slice-contract fields. The
Owner accepts or amends; the planner records one line in `STATE.md` Decisions and
may set `APPROVED`. The Owner may ask for a separate chat when the risk warrants.
