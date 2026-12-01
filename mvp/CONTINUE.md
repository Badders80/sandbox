# CONTINUE — MVP

> Shape: **Next action · Active sprint · Completed · Blockers · Pointers**.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Owner completes one fresh hosted Stripe Checkout decline manually
after passing test-mode hCaptcha; then verify the signed failure webhook, release
the hold exactly once and finish C2 evidence.

**Active sprint:** `04-production-money-path` — Slice C PAUSED at the hosted
decline hCaptcha step (C1 and Checkout A PASS; test ledger clean).

## Completed

| Sprint | Verdict | Closed |
|---|---|---|
| 00 Authority reset | Complete | 2026-11-27 |
| 01 Purchase journey | Round 6 PASS | 2026-11-30 |
| 02 Sale and MyStable | Round 8 PASS | 2026-11-30 |
| 03 Persistent website | Round 7 PASS, Owner accepted | 2026-12-01 |

## Blockers

- None for Sprint 04 Slice C.
- Credential rotation is deferred to the end of the work stream and is a
  mandatory Sprint 06 gate, not a Sprint 04 blocker.

## Pointers

- Sprint law: `sessions/sprints/README.md`.
- Reusable pattern: `sessions/sprints/BUILD-PATTERN.md`.
- Launch order and sprint map: `LAUNCH-DOD.md`.
- Commercial trust floor: `DOD.md`.
- Historical state log (pre-2026-12-02 CONTINUE, ledger and work queue):
  `sessions/archive/2026-12-02-continue-history.md`.
