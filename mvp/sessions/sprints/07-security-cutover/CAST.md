# Sprint cast — 07-security-cutover

Chat: 2026-12-02 — prepare the security-cutover record before Sprint 05 closes

This cast covers every Sprint 07 slice. It was confirmed while Sprint 07 was
parked behind Sprint 05; it does not activate Sprint 07 or approve execution.

## Roles for this chat

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | Owner chat | Evo | Scope decisions, cutover-window approval and gate acceptance |
| Planner | Codex, current chat | Evo | Writes `PLAN.md`, `STATE.md` and optional `IDEAS.md` |
| Executor | Codex, current chat | Evo | Executes one approved slice and writes `EVIDENCE.md` |
| Auditor | Independent `kimi-k2.7-code` run | — | Audits every executed slice and writes `REVIEW.md` only |

Rules:

- The Owner confirmed this cast on 2026-12-02.
- Codex may plan now but may not rotate credentials (a founder-managed post-MVP
  option), change Cloudflare or Vercel,
  deploy, move traffic or write execution artifacts until Sprint 05 is COMPLETE,
  `CONTINUE.md` names Sprint 07, the freshness gate passes and the Owner approves
  the plan and cutover window.
- Every executed slice gets an independent `kimi-k2.7-code` audit before the next
  slice begins. The Executor and Auditor are separate runs.
- The Auditor does not modify code, cloud state, secrets or evidence.
- A new work chat rewrites this file; this cast is not authority for Sprint 05.

## Owner sign-off

- [x] Cast confirmed — planning may begin; execution remains gated.
- Owner: Evo
- Date: 2026-12-02

## Slice contract source

`PLAN.md` is the single owner of every Sprint 07 slice contract. `EXECUTION.md`
will name the approved slice and record run-specific bindings.

## Quick check

- [ ] Credential rotation is explicitly excluded as a founder-managed post-MVP
      option.
- [ ] The production database, Stripe mode and cutover window are confirmed.
- [ ] Every slice gate is a command with an expected result or a named artifact.
- [ ] Every manual/external step names the operator and blocked-path evidence.
- [ ] Every slice has an explicit out-of-bounds list.

## Auditor execution mode

- [x] **Manual/independent run** — the Owner starts `kimi-k2.7-code` in a
  separate audit run for every executed slice.
- [ ] Spawned from the execution chat.

## Plan review

Plan review is on request. When requested, an agent reads `PLAN.md` and
`STATE.md`, returns a short gap list in chat, and the Planner records the result
in `STATE.md`. A separate review file is not created.
