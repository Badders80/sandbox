# Sprint cast — 09-purchase-flow-completion

Seats change when the Owner names a new chat. Update that row only.
The opening line of a chat names its seat. If that line and this table disagree, stop.
Planning and plan review need no cast.

| Seat | Chat | May write |
|---|---|---|
| Owner / Planner | Evo (current chat — planning locked 2026-12-06) | `PLAN.md`, `STATE.md`, scope and gate acceptance |
| Executor | Codex — DeepSeek V4.1 Flash (Ollama Cloud) | Approved slice code, tests, `EXECUTION.md`, `EVIDENCE.md`, resume lines in `STATE.md` |
| Auditor | Independent audit chat (Codex / GPT-5 — recorded in `REVIEW.md` @ `05c4b34`) | `REVIEW.md` only, and only when an audit is triggered |

Rules:

- The executor chat does not audit its own slice. The auditor chat does not change code, aliases, evidence or scope.
- A model note is not a gate. Record the harness that actually ran in `REVIEW.md`.
- Execution needs an executor row. An auditor row is required when a slice audit is triggered.

## Owner sign-off

- [x] Cast confirmed — seats current.
- Owner: Evo
- Date: 2026-12-07
