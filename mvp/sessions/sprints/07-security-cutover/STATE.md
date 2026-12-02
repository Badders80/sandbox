# Sprint 07 — Security cutover

Status: BLOCKED — Sprint 06 COMPLETE; Cloudflare DNS delegated; awaiting Owner acceptance of PLAN v1.4 and the Access application/service token (2026-12-03)

## Next action (on resume)

Owner reviews and accepts `PLAN.md` v1.4, confirms the cast and activates Sprint
07 in `CONTINUE.md`. After activation, create the Access application and service
token for `engine.evolutionstables.nz`, then finish and commit Slice A.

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
- Sprint 04, Sprint 05 and Sprint 06 are COMPLETE. Sprint 06 Slices 0–E passed
  independent audit and the Owner accepted closure. Its implementation ends at
  `7775a39`; the current implementation handoff is `88aeecf`.
- Slice A's server binding, tests and direct Fly/webhook boundary checks pass.
  Those changes are **uncommitted** on `purchase-journey-visual`.
- Plan v1.4 incorporates the process-review fixes and awaits Owner acceptance.
  Sprint 06 is COMPLETE, so Slices B and C may include the investor gate and
  purchase modal once 07A passes.
- Cloudflare DNS is live: the registry delegates to `betty` and `ken`, and both
  nameservers serve the verified 14-record zone. The Access application and
  service token are not yet created.
- The freshness gate passes while parked through the blocked-sprint skip;
  no sprint is active and `CONTINUE.md` points here for the next resume.

## Decisions

- Cast confirmed once on 2026-12-02 for the earlier numbering (Slice A work);
  the cast is re-confirmed at execution in Sprint 07. Owner Evo; Codex
  Planner/Executor; independent `kimi-k2.7-code` Auditor per executed slice.
- One active sprint only. Sprint 07 resumes when the Owner activates it after
  Sprint 06 completes.
- DNS cutover is complete (2026-12-03): registry delegation and both Cloudflare
  nameserver copies were verified, so DNS is no longer a Sprint 07 blocker.
- Plan review on 2026-12-02 found stale state and a conflicting parallel-execution
  rule; v1.4 corrects both and awaits Owner acceptance.
- Review on 2026-12-03 found stale DNS, Sprint 06 and blocker references; the
  records were refreshed without changing Slice A–C, and v1.4 still awaits
  Owner acceptance.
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

- Owner acceptance of `PLAN.md` v1.4 before activation.
- Cloudflare Access application and service token for
  `engine.evolutionstables.nz`.
- Slice A remains an execution hold until the Owner accepts and activates the
  plan and the Access gate is available.
