# CONTINUE — MVP

> Shape: **Next action · Active sprint · Completed · Blockers · Pointers**.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Add DNS-only `A cutover.evolutionstables.nz → 76.76.21.21`,
then run the staging alias rollback rehearsal.

**Active sprint:** `07-security-cutover` — Slice 07B. Migration, Fly repoint and
candidate pass; alias rehearsal remains blocked on cutover DNS.

## Completed

| Sprint | Verdict | Closed |
|---|---|---|
| 00 Authority reset | Complete | 2026-11-27 |
| 01 Purchase journey | Round 6 PASS | 2026-11-30 |
| 02 Sale and MyStable | Round 8 PASS | 2026-11-30 |
| 03 Persistent website | Round 7 PASS, Owner accepted | 2026-12-01 |
| 04 Production money path | Final Slice E audit PASS, Owner accepted | 2026-12-02 |
| 05 Recovery and launch assurance | Slices A–C audit PASS, Owner accepted | 2026-12-02 |
| 06 Investor entry and purchase surface | Slices 0–E audit PASS, Owner accepted | 2026-12-03 |

## Blockers

- Sprint 07 Slice B is BLOCKED on `cutover.evolutionstables.nz` DNS. `www` and
  apex remain unchanged; buying remains disabled.

## Pointers

- Sprint law: `sessions/sprints/README.md`.
- Reusable pattern: `sessions/sprints/BUILD-PATTERN.md`.
- Launch order and sprint map: `LAUNCH-DOD.md`.
- Next resume point: `sessions/sprints/07-security-cutover/STATE.md`.
- Founder decisions: `sessions/sprints/founder-review/README.md`.
- Commercial trust floor: `DOD.md`.
- Historical state log (pre-2026-12-02 CONTINUE, ledger and work queue):
  `sessions/archive/2026-12-02-continue-history.md`.
