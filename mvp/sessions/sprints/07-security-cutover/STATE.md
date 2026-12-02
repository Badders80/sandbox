# Sprint 07 — Security cutover

Status: BLOCKED — not started under this plan; parked at Slice A Cloudflare
Access; resumes after Sprint 06 completes (2026-12-02)

## Next action (on resume)

Finish Slice A: create the Access application and service token for
`engine.evolutionstables.nz`, then deploy the server binding. Resume only after
the Owner activates this sprint in `CONTINUE.md` and Sprint 06 is COMPLETE.

While parked, the Owner may start the DNS and mail-record migration as an
external action; that is not sprint execution.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, steps 16–17.
- **Depends on:** Sprint 05 (complete). Slices B and C additionally depend on
  Sprint 06 (complete).
- **Feeds:** production launch acceptance and the operating handoff.

## Execution order (one active sprint at a time)

`Sprint 06 (Slices 0–E)` → activate Sprint 07 → `07-A` → `07-B` → `07-C`.

There is no parallel sprint execution. While 07 is active, 06 is parked and
`CONTINUE.md` names 07.

## Current position

- **Not started under this plan.** Slice A's server-binding work exists
  uncommitted from the earlier numbering; nothing is deployed.
- Sprint 04 and Sprint 05 are COMPLETE; Sprint 05 Slices A–C passed independent
  audit and the Owner accepted the recovery handoff.
- Slice A's server binding, tests and direct Fly/webhook boundary checks pass.
  Those changes are **uncommitted** on `purchase-journey-visual`.
- Plan v1.4 incorporates the process-review fixes and awaits Owner acceptance.
  Slices B and C require Sprint 06 COMPLETE, so the production candidate includes
  the investor gate and purchase modal.
- Cloudflare Access is blocked: the authenticated account has **no zone** for
  `evolutionstables.nz` (DNS at Metaname) and Access is not enabled.
- The freshness gate passes while parked through the blocked-sprint skip;
  `CONTINUE.md` names Sprint 06.

## Decisions

- Cast confirmed once on 2026-12-02 for the earlier numbering (Slice A work);
  the cast is re-confirmed at execution in Sprint 07. Owner Evo; Codex
  Planner/Executor; independent `kimi-k2.7-code` Auditor per executed slice.
- One active sprint only. Sprint 07 resumes when the Owner activates it after
  Sprint 06 completes.
- Plan review on 2026-12-02 found stale state and a conflicting parallel-execution
  rule; v1.4 corrects both and awaits Owner acceptance.
- Credential rotation is founder-managed and outside Sprint 07 and the launch
  gates.
- Public traffic moves only after a production candidate and rollback path pass.
- Buying stays disabled during the traffic cutover; enabled only for the
  Owner-approved final launch walk.
- The Owner confirms the launch database, Stripe mode and cutover window before
  execution.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` (v1.4, IN REVIEW)
- Execution: `EXECUTION.md` — historical v1.1 Slice A run binding; not an
  execution under v1.4
- Evidence: `EVIDENCE.md` — historical v1.1 Slice A evidence recorded
- Review: `REVIEW.md` — not yet created; the independent Auditor will create it
  after an executed slice is audited

## Blockers

- **DNS runbook:** `DNS-CUTOVER.md` (records captured 2026-12-03); the
  nameserver move is the Owner's external step.
- Cloudflare zone and Access: the account has no `evolutionstables.nz` zone;
  DNS remains at Metaname. The Owner's DNS migration is the external lead item.
- Slice A code is uncommitted until the Access gate can complete.
- Slices B and C are gated on Sprint 06 COMPLETE.
