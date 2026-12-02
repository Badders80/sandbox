# Sprint cast — 06-investor-entry

Chat: Sprint 06 execution — 2026-12-02.

## Roles for this chat

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | — | Evo | Scope decisions, gate acceptance |
| Planner | Codex (GPT-5) | Evo | Writes PLAN/STATE/IDEAS |
| Executor | Codex (GPT-5) | Evo | Writes code, tests, EVIDENCE per slice |
| Auditor | Owner-run independent audit chat | Evo | Writes REVIEW.md in a separate chat |

Rules:
- This chat may not start until the Owner confirms the cast here.
- The executor of a slice may not audit that slice when an independent audit is
  triggered.
- Independent audit trigger: any gate is not a pure command with a stated result
  (a manual walk, an external provider, or Owner taste).
- A new work chat rewrites `CAST.md`. An audit chat records itself in `REVIEW.md`
  only.

## Owner sign-off

- [x] Cast confirmed — work may begin.
- Owner: Evo
- Date: 2026-12-02

## Slice contract source

`PLAN.md` owns every slice contract. `EXECUTION.md` names the slice and records
the run binding only.

## Quick check (Owner answers once, before the first slice)

- [x] Every gate in the slice contracts is a command with a stated result, or a
      named artifact recorded in `EVIDENCE.md`?
- [x] Every manual or external step names who performs it and the evidence form
      if automation is blocked?
- [x] Entry state in the current slice matches reality (branch, commit, prior
      evidence)?
- [x] Out-of-bounds list in each slice is explicit?

## Auditor execution mode (only when triggered)

- [x] Manual — Owner runs the auditor in a separate chat; it writes `REVIEW.md`.
- [ ] Spawned — the chat spawns the auditor (model: `kimi-k2.7-code` or
      specified); it writes `REVIEW.md`.

## Plan review (on request)

No gate, no spawn, no review file. When the Owner says "review the plan", any
agent in the chat reads `PLAN.md` + `STATE.md` and replies with a short list of
gaps, contradictions or missing gates. The Owner accepts or amends; the planner
records one line in `STATE.md` Decisions and may set `APPROVED`.
