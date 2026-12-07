# Sprint 04 cast — production money path

Run: 2026-12-01 — plan, execute and independently audit the production-equivalent money path

## Roles for this run

| Role | Harness / model | Person (if applicable) | Notes |
|---|---|---|---|
| Owner | Owner chat | Evo | Scope decisions, plan approval and gate acceptance |
| Planner | Codex, current chat | Evo | Writes `PLAN.md`, `STATE.md` and optional `IDEAS.md`; does not self-approve the plan |
| Executor | Codex, current chat | Evo | Writes code, tests and `EVIDENCE.md` for one approved slice at a time |
| Auditor | Owner-operated separate chat | Evo | Writes `REVIEW.md` only; model/harness recorded before the verdict |

Rules:

- This cast is owner-confirmed for Sprint 04 planning and execution.
- Planning may finish now. Application, cloud, Stripe and deployment execution
  may not begin until the independent plan review records PASS and the Owner
  accepts it in `REVIEW.md`.
- Each slice is audited before the next slice begins. The Executor stops at every
  slice boundary.
- The Executor and Auditor are separate runs. The Auditor does not modify code,
  cloud data or evidence; fixes return to the Executor.
- A new run rewrites this file. Sprint 03's cast is not authority for Sprint 04.

## Owner decisions carried into this run

- All exposed and test credentials remain deferred until the end of the work
  stream. Rotation is mandatory before the Sprint 06 security cutover, not a
  Sprint 04 entry blocker.
- Fly.io is the approved container host. The existing app
  `engine-curious-dew-5954` is a one-Machine Sydney engine target with autostop.
- The accepted launch pilot `sjzhbssggonojtodcuzb` must not become the Sprint 04
  purchase-test ledger. Purchase tests use an isolated production-equivalent
  copy.
- The Sprint 03 preview remains a known-good reference. Sprint 04 uses its own
  website preview target rather than repointing that accepted environment.

## Owner sign-off

- [x] Cast confirmed — planning and execution are assigned; execution remains
  gated by the independent plan review.
- Owner: Evo
- Date: 2026-12-01

## Slice in this run

- Sprint: `04-production-money-path`
- Slices: A → B → C → D → E, one approved slice and one audit at a time
- Slice contract source: `PLAN.md`; the approved slice is copied into
  `EXECUTION.md` before execution

## Quick check

- [x] Executor and Auditor are separate runs.
- [x] Every slice gate is a command with an expected result or a named evidence
  artifact.
- [x] The entry state records implementation, Fly, Stripe, Supabase and Vercel
  state.
- [x] Every slice has an explicit out-of-bounds list.
- [x] Credential rotation is consistently deferred to the end of the work stream.

## Auditor execution mode

- [x] **Manual** — the Owner runs the Auditor in a separate chat. The Auditor
  writes `REVIEW.md` directly and records its harness/model and reviewed
  commit/version.
- [ ] Spawned

## Plan review

- [x] **Manual independent review** — the Owner runs the plan audit in a
  separate chat before execution.
- [ ] No review

The plan review must declare `Review type: plan`, cite the reviewed `PLAN.md`
version/commit, and return PASS, WARN or FAIL under `REVIEW-TEMPLATE.md`.
