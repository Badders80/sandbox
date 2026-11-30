# Sprint 02 — Sale and MyStable

Status: executing — Slice C audited PASS (Round 6); Slice D scope locked at PLAN v5 (includes website session auth); Slice D next

## Goal

Complete the trust path from Stripe payment to a recorded holding:

- one webhook writes one sale;
- executed Investor Pack is persisted and linked to the sale;
- MyStable serves the exact executable pack bytes;
- manual Investor Pack email and proof-of-address follow-up are recorded.

## Next action

Current position: PLAN v5 (Slice D scope approved by owner 2026-12-01); [CAST.md](CAST.md) written (Owner Evo; Planner/Executor Codex; auditor Codex + Kimi 2.7 in a separate chat after the run).

- Slice A — complete: MyStable pending read-model unchanged from Sprint 01 and re-verified.
- Slice B — complete: migration `00035` (contract id + executed pack bytes/hash on checkout rows and sales, `sale_followups` outbox, `record_sale_atomically` re-parameterised with in-transaction sha256 re-check), checkout-open pack compile (MODEL contract-id pipeline), email delivery receipts, replay re-runs pending outbox rows. Commits `99c10b7` + `bec7a3d` on `purchase-journey-visual`.
- Gates: `pnpm verify` PASS; `just verify-db` PASS at schema `00035` with the new executed-pack probes (byte equality, outbox no-duplicates, FK/append-only truncate refusal). Sales count still 0.
- Slice D — scope locked (PLAN v5, owner-approved 2026-12-01): website session auth at source (SSR; remove `evo_access_token`), one buying surface (`/invest`), MyStable contract id/executed hash/follow-up statuses + `/api/mystable/pack` download, guarded operator pack-delivery procedure, corrected bytea hash gate. Start after this plan review.
- Slice C — complete 2026-12-01: one hosted test-mode completion (cs_test_a08U…, founder-paid after hCaptcha blocked automation) → checkout ES-DSL-2026-900020. The first live delivery was correctly refused (`executed_pack_pdf digest mismatch`): the store had serialised a Node Buffer as JSON. Fixed at source (`toPostgrestBytea` + regression test), recovered the exact 106,475-byte PDF from the stored JSON (sha256 `d8c69bb7…`), repaired that row, then replayed the live-delivered signed event: HTTP 200 `idempotentReplay:false`, sales=1; second replay `true`, sales still 1. Sale hash = checkout hash = sha256(bytes); stake 4.00 → 3.50; MyStable pending → holding observed. Gates: `pnpm verify` EXIT 0 (437 engine/1 skipped, 89 website), `just verify-db` PASS. Full proof: `engine_v2/website/evidence/slice-c-sale-walk.log`.
- MOCK-banner follow-up — Option A implemented 2026-12-01: mode-aware renderer (`document_status=draft|executed`). Draft keeps `MOCK — NOT EXECUTED`; executed prints `EXECUTED — <date>` + contract id in the footer and never `MOCK`. Tests `engine/tests/pack-banner.test.ts` 2/2; `pnpm verify` EXIT 0 (439 engine / 1 skipped, 89 website). Historical sale `ES-DSL-2026-900020` keeps its MOCK pack by design (`sales` append-only, `00024`); audit via `engine/OPERATIONS.md` § Draft vs executed pack PDFs and `evidence/banner/executed.txt`.
- Governance resolution 2026-12-01: Round 6 noted `just check-sprint` was missing. The parameterized recipe now exists in `sessions/sprints/justfile` (runs `status`, strict `cast-check`, `consistency`) and passes with and without the sprint argument; recorded in EVIDENCE.md.
- Carry-forward defects: the MOCK-banner defect is RESOLVED (Option A); the historical pilot sale keeps its MOCK pack by design (append-only). Website auth (`evo_access_token`) and the CORS horse-page BuyFlowModal are now IN SCOPE for Slice D under PLAN v5, with `/invest` as the only buying surface.
- Review Round 6 (2026-12-01): **Slice C PASS** — verify + verify-db green at 90d8888, one sale/hash/bytes matched, replays idempotent, banner tests 2/2; governance note (missing `just check-sprint`) resolved with commit `644694a`.
- Review Round 5 (2026-11-30 18:01): **Slice B PASS** — verify-db at schema 00035 with 31/31 probes, both suites + builds green, source checks confirm session-resolved identity and engine-only pricing, sales count 0.
- D — delivery outbox walk (manual pack send, MyStable download, follow-up rows). E — refusal matrix + ledger agreement.
- Carried: Google OAuth config and origin pinning stay parked (Sprints 3/6); engine env points at the LOCAL Supabase stack until Sprint 3. Owner then confirms
the cast for Run 1 (Slice A — MyStable holding view) in `CAST.md`, which must
be written from the templates before any code. The webhook walk depends on
`stripe listen` (owner-approved secret handling) and stays within the local
pilot. Sprint 3 restores the engine env to the cloud pilot.

## Required prerequisites

- Sprint 01 checkout handoff;
- contract ID and executed PDF persistence;
- one-row-per-sale manual follow-up record.
