# Sprint 02 — Sale and MyStable

Status: APPROVED — Slice D complete (b76571e, audit pending); next action is Slice E refusal matrix + ledger agreement

## Goal

Complete the trust path from Stripe payment to a recorded holding:

- one webhook writes one sale;
- executed Investor Pack is persisted and linked to the sale;
- MyStable serves the exact executable pack bytes;
- manual Investor Pack email and proof-of-address follow-up are recorded.

## Current position

- PLAN v5 accepted (Slice D scope approved 2026-12-01) and cast recorded in `CAST.md`.
- Slice A — PASS: MyStable pending read-model re-verified.
- Slice B — PASS: schema `00035` + atomic writer + probes approved (Round 5).
- Slice C — PASS (commit `90d8888`, Round 6 in `REVIEW.md`):
  - one hosted Stripe test-mode completion → checkout `cs_test_a08UDvTBgMxITztRElUfZ22Acfj9bU0POWAPMYIbPzLTkib9PZmABv3fwQ`;
  - one sale row `ES-DSL-2026-900020` (`b5a2d3b3-5fff-4ccb-a2f3-b19e2a60d193`), stake 0.50, amount 162.50, contract id on sale and checkout;
  - executed pack bytes 106,475, hash `d8c69bb7ba15d313b2d0b354f09a25293917a4fd5999825ad863d90d0d116390`, sale hash = checkout hash;
  - `dsls.stake_remaining` drawn 4.00 → 3.50;
  - signed replay idempotent: HTTP 200 `idempotentReplay:false` then `true`, sales stayed 1;
  - bytea serialisation defect fixed at source and regression-tested;
  - Option A mode-aware renderer implemented: drafts `MOCK`, executed packs `EXECUTED` with contract id/date;
  - historical sale retains its original MOCK pack by design (`sales` append-only).
- Slice D — PASS (commit `b76571e`, audit pending):
  - website session auth at source: SSR session in marketplace/MyStable, legacy `evo_access_token` removed, horse page links only to `/invest`;
  - MyStable shows contract id, executed hash, follow-up statuses and the pack download;
  - `/api/mystable/pack` owner 200 / non-owner 404, bytes hash `d8c69bb7…` matching DB and `.eml` attachment;
  - operator `record-pack-delivery.ts` marked `investor_pack_delivery` sent and refused a tampered attachment;
  - follow-ups: confirmation sent + resend id, pack sent + attachment/operator/evidence, POA requested-pending-manual;
  - gates: `pnpm verify` EXIT 0 (engine 439/1 skipped, website 89, both builds).
- Slice E — **NEXT**: refusal matrix + ledger agreement.

## Required prerequisites

- Slice C accepted (this STATE.md);
- the sole sale `ES-DSL-2026-900020` remains unchanged through D–E;
- `sale_followups` outbox seeded with `confirmation_email` (sent), `investor_pack_delivery` (pending), `proof_of_address` (requested-pending-manual).

## Open follow-ups (out of scope for this sprint)

- Engine env restoration to cloud pilot — first act of Sprint 03.
- Website auth was resolved in Slice D; Sprint 03 must prove it does not regress under preview/cloud wiring.
