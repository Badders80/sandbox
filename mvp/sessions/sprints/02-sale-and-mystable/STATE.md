# Sprint 02 — Sale and MyStable

Status: APPROVED — Slice E complete (632198d, audit pending); Sprint 02 exit gates met; next is independent audit then Sprint 3

## Goal

Complete the trust path from Stripe payment to a recorded holding:

- one webhook writes one sale;
- executed Investor Pack is persisted and linked to the sale;
- MyStable serves the exact executable pack bytes;
- manual Investor Pack email and proof-of-address follow-up are recorded.

## Current position

- PLAN v4 accepted and cast recorded in `CAST.md`.
- Slice A — PASS: MyStable pending read-model re-verified.
- Slice B — PASS: schema `00035` + atomic writer + probes approved (Round 5).
- Slice C — PASS (commit `90d8888`, Round 6 in `REVIEW.md`):
  - one hosted Stripe test-mode completion → checkout `cs_test_a08UDvTBgMxITztRElUfZ22Acfj9bU0POWAPMYIbPzLTkib9PZmABv3fwQ`;
  - one sale row `ES-DSL-2026-900020`, stake 0.50, amount 162.50;
  - executed pack bytes 106,475, hash `d8c69bb7ba15d313b2d0b354f09a25293917a4fd5999825ad863d90d0d116390`;
  - stake drawn 4.00 → 3.50;
  - signed replay idempotent, sales stayed 1;
  - bytea serialisation defect fixed at source and regression-tested;
  - Option A mode-aware renderer implemented.
- Slice D — **PASS** (commit `b76571e`, Round 7 in `REVIEW.md`):
  - website session auth fixed at source (SSR, no `evo_access_token`);
  - one buying surface (`/invest`); no direct browser engine purchase call on horse page;
  - MyStable shows contract id, executed hash, follow-up statuses and pack download;
  - `/api/mystable/pack` owner-only HTTP 200 with matching 106,475 bytes, non-owner 404;
  - DB export, curl download and `.eml` attachment PDF all hash to `d8c69bb7…`;
  - `record-pack-delivery.ts` operator guard verified DB bytes + attachment hash, refused tampered `.eml`.
- Slice E — PASS (commit `632198d`, audit pending):
  - guarded pilot inventory repair: listed 5.00 = 0.50 sold + 4.50 remaining; launch inventory starts at full 5.00 via a clean reset;
  - refusal 1 oversell refused pre-payment (no checkout row, no Stripe call);
  - refusal 2 fresh Stripe resend → HTTP 200 `idempotentReplay:true`, same sale, sales = 1;
  - refusal 3 UPDATE/DELETE/TRUNCATE refused, sale unchanged;
  - refusal 4 close refused with an unpaid hold, hold released and stake restored;
  - ledger: sold 0.50, remaining 4.50, revenue 162.50, term_end matches, balance true;
  - gates: `pnpm verify` EXIT 0 (439/1 skipped, 89), `just verify-db` PASS.

## Required prerequisites

- Slice E contract in `PLAN.md` §E accepted and cast updated if roles change;
- the sole sale `ES-DSL-2026-900020` remains unchanged through D–E.

## Open follow-ups

- Google OAuth config and origin pinning — parked for Sprints 03/06.
- Engine env restoration to cloud pilot — first act of Sprint 03.
