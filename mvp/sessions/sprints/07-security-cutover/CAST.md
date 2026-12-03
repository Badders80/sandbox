# Sprint cast — 07-security-cutover

Chat: 2026-12-03 — Sprint 07 plan approved; 07A PASS; prepare Slice B

This cast covers Sprint 07 and was re-confirmed for the current execution chat.
It authorises one slice at a time; 07B may execute only after the Owner confirms
the launch database and Stripe mode.

## Roles for this chat

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | Owner chat | Evo | Scope decisions, cutover-window approval and gate acceptance |
| Planner | Codex, current chat | Evo | Writes `PLAN.md`, `STATE.md` and optional `IDEAS.md` |
| Executor | Codex, current chat | Evo | Executes one approved slice and writes `EVIDENCE.md` |
| Auditor | Independent `kimi-k2.7-code` run | — | Audits every executed slice and writes `REVIEW.md` only |

Rules:

- The Owner confirmed this cast and accepted `PLAN.md` v1.4 on 2026-12-03.
- Codex may prepare and execute 07B only after the Owner confirms the launch
  database and Stripe mode. It may configure the Production `evolution-3-0`
  environment and deploy a no-alias candidate; it may not change public aliases,
  write the database, enable purchasing or start live payment.
- Every executed slice gets an independent `kimi-k2.7-code` audit before the next
  slice begins. The Executor and Auditor are separate runs.
- The Auditor does not modify code, cloud state, secrets or evidence.
- A new work chat rewrites this file; this cast is not authority for Sprint 05.

## Owner sign-off

- [x] Cast confirmed — `PLAN.md` v1.4 accepted; 07A PASS; 07B gated on Owner
  database/Stripe confirmation.
- Owner: Evo
- Date: 2026-12-03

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

`PLAN.md` v1.4 was reviewed, amended where needed and accepted by the Owner on
2026-12-03. A separate review file is not created for plan review.
