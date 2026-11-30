# EVIDENCE — Sprint 02 (accepted proof only)

Run: 2026-12-01 (Pacific/Auckland). Durable log: `evidence/slice-c-sale-walk.log`.

## Slice C — the one real payment

Commit: `90d8888` (engine_v2/website) — includes the sale-walk fixes, executed-pack status and curated evidence.

| Claim | Proof |
|---|---|
| Exactly one hosted completion | Checkout `cs_test_a08UDvTBgMxITztRElUfZ22Acfj9bU0POWAPMYIbPzLTkib9PZmABv3fwQ`, paid once by the founder in test mode; no second completion |
| One sale row | `sales.id=b5a2d3b3-5fff-4ccb-a2f3-b19e2a60d193`, contract `ES-DSL-2026-900020`, stake 0.50, amount 162.50 |
| Pack bytes match hash | `executed_pack_pdf_hash = sha256(executed_pack_pdf) = d8c69bb7ba15d313b2d0b354f09a25293917a4fd5999825ad863d90d0d116390`, 106,475 bytes, `%PDF-` |
| Sale = checkout | sale hash/bytes equal checkout row `d8085596-0374-4aab-89ff-7378a8ea311f` (both true) |
| Stake drawn | `dsls.stake_remaining` 4.00 → 3.50 |
| Signed replay idempotent | replay-1 HTTP 200 `idempotentReplay:false`; replay-2 HTTP 200 `idempotentReplay:true`; sales stays 1 (`evidence/replay-1.response`, `replay-2.response`) |
| MyStable flip | pending notice (founder paste) → `RECORDED LEASEHOLD SALE`, 0.5%, $162.50, frozen PDS/SA hashes (`evidence/shots/15-mystable-holding.txt`) |
| Gates | `pnpm verify` EXIT 0 (437 engine / 1 skipped, 89 website, both builds); `just verify-db` PASS (`evidence/verify.log`, `verify-db.log`) |

## Recovery recorded
First live delivery `evt_1UhblAJ2fl0Q0SxYpbWHKd71` was refused with a digest mismatch
because the checkout row stored the Node Buffer's JSON (`{"type":"Buffer",…}`).
Fixed by `toPostgrestBytea` in `engine/src/lib/purchaseStoreSupabase.ts` (+2 tests);
recovered the exact PDF from the stored JSON (hash verified), repaired that row,
then replayed the delivered body + signature (68 s old). The replay wrote the sale;
the second replay proved idempotency.

## Open items
- Executed pack PDF contains "MOCK — NOT EXECUTED" (`engine/scripts/render-legal-pdf.py`).
- Website legacy `evo_access_token` cookie is never written; horse-page BuyFlowModal is CORS-blocked. Use `/marketplace/[slug]/invest`; both are website-code fixes outside Slice C.

## Follow-up — MOCK banner (Option A, 2026-12-01)

| Claim | Proof |
|---|---|
| Draft packs still say MOCK | `engine/tests/pack-banner.test.ts`; `evidence/banner/draft.txt` ("MOCK — NOT EXECUTED") |
| Executed packs say EXECUTED, no MOCK | Same test; `evidence/banner/executed.txt` ("EXECUTED — 1 Dec 2026", footer contract id, zero "MOCK") |
| Status is explicit at every call site | `document_status` required in `render-legal-pdf.py`; `LegalPdfDocumentStatus` in `package.ts`; executed from `purchase.ts`/`buildLegalPackage`, draft from `renderDraftPdf.ts` |
| Historical sale not rewritten | Sale `ES-DSL-2026-900020` keeps its MOCK pack; `sales` refuses UPDATE/DELETE/TRUNCATE (`00024_ledger.sql`) |
| CLI ambiguity closed | `legal-package` defaults to executed; `--document-status=draft` keeps proof packs MOCK (validated in `buildLegalPackage`) |
| Gate | `pnpm verify` EXIT 0 — engine 439 / 1 skipped, website 89, both builds (`evidence/verify-mode-aware.log`) |

Audit guidance is written into `engine/OPERATIONS.md` § "Draft vs executed pack PDFs": audit the renderer and a future executed pack, not the immutable pilot sale.

## Audit readiness (2026-12-01)

Slice C is ready for independent audit at commit `90d8888`. Audit the committed evidence log and the renderer tests; do not rewrite or "correct" the historical MOCK pack on sale `ES-DSL-2026-900020` — `sales` is append-only and its hash `d8c69bb7…` must remain unchanged.

Expected audit findings that are already documented rather than open bugs:
- The sale was written by a signed replay of the live-delivered event after the initial live delivery was refused for a bytea serialisation defect; the refusal, root cause, fix, repaired bytes and both replay responses are in the log.
- Website auth still reads a legacy `evo_access_token` cookie nothing writes, and the horse-page BuyFlowModal is CORS-blocked. Both are website-code follow-ups outside Slice C; the working surface is `/marketplace/[slug]/invest`.

## Governance resolution — check-sprint (2026-12-01)

Round 6's governance note is closed. `sessions/sprints/justfile` now defines a
## Slice D — delivery, MyStable download, session auth (commit `b76571e`)

| Claim | Proof |
|---|---|
| Real session auth | Playwright UI login, no cookie shim; `rg evo_access_token website/src` empty; SSR client in marketplace/MyStable |
| One buying surface | Horse page links to `/invest`; BuyFlowModal no longer a purchase control or engine call |
| MyStable surface | `evidence/slice-d/mystable.txt`: contract `ES-DSL-2026-900020`, executed hash `d8c69bb7…`, 3 follow-up statuses, download link |
| Owner download | HTTP 200, 106,475 bytes, sha256 `d8c69bb7…` = `X-PDF-SHA256` (`evidence/slice-d/mystable-pack.pdf`) |
| Non-owner | HTTP 404 for `outsider-audit@example.co.nz` |
| DB/curl/email hash trio | DB hex export, curl download and `.eml` attachment all `d8c69bb7…` |
| Operator guard | `record-pack-delivery.ts` marked investor_pack_delivery sent; tampered .eml refused on hash mismatch, row unchanged |
| Follow-up rows | confirmation sent + resend id; pack sent + attachment/operator/evidence; POA requested-pending-manual |
| Gate | `pnpm verify` EXIT 0 (engine 439/1 skipped, website 89, both builds) — `evidence/verify-slice-d.log` |

Full record: `evidence/slice-d-delivery.log`.

## Slice E — refusal matrix + ledger (commit `632198d`)

| Refusal / claim | Proof |
|---|---|
| Inventory repair | Pilot 5.00 = 0.50 sold + 4.50 remaining; launch starts at full 5.00 via clean reset (`evidence/slice-e/inventory-repair.txt`) |
| 1. Oversell | `no stake available`; remaining unchanged; no checkout row/Stripe call (`probe-e-oversell.ts`) |
| 2. Duplicate payment | Fresh Stripe resend: HTTP 200 `idempotentReplay:true`, same sale, sales = 1 |
| 3. Sale mutation | UPDATE/DELETE/TRUNCATE each `sales is append-only`; row unchanged |
| 4. Close with money in flight | Unpaid hold → close refused; hold released, stake restored |
| Ledger | sold 0.50 / remaining 4.50 / revenue 162.50 / term_end matches / balances true |
| Gates | `pnpm verify` EXIT 0; `just verify-db` PASS |

Full record: `evolution/engine_v2/website/evidence/slice-e-refusals.log`.
