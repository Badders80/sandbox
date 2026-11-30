# Sprint 02 Audit — Round 5 (Slice B)

## Audit target: commits 99c10b7 + bec7a3d (Slice B — executed pack schema + atomic writer probes)

### Gate Re-runs (this run)

**just verify-db:**
Schema 00035: **PASS** (31 probe rows, 0 failures)
- A1 record_sale writes the sale: PASS
- A1 the sale carries the contract id and the exact pack bytes: PASS
- A1 the delivery outbox seeds the three follow-up rows: PASS
- Replay does not duplicate the outbox rows: PASS
- CLOSE refusal while open hold exists: PASS
- CLOSE succeeds once no open or paid_unfulfilled checkout remains: PASS
- UPDATE/DELETE/TRUNCATE on sales refused: PASS
- API roles have no UPDATE/DELETE/TRUNCATE on sales: PASS

**pnpm verify:**
- Engine tests: 434 passed | 1 skipped
- Website tests: 89 passed
- Both builds: PASS

**pnpm -C website test:**
89/89 tests pass

**pnpm -C website build:**
Production build passes

### Source-level checks for B-E

**JOURNEY SAFETY:**
- website/src/app/api/purchase/quote/route.ts: No accountId imported (uses only dslId, stake from client)
- website/src/app/api/purchase/documents/route.ts: accountId from session-resolved account
- website/src/app/api/purchase/identity/route.ts: accountId from session-resolved account  
- website/src/app/api/purchase/checkout/route.ts: accountId from session-resolved account
- **VERDICT: PASS** — accountId never from browser, always from @supabase/ssr session

**PRICING MATH:**
grep for retail/wholesale multiply patterns: No local pricing math in website/src
- All pricing comes from engine response only
- **VERDICT: PASS** — Pricing authority is engine

**SALES COUNT:**
Current sales: 0 (checkout_sessions has 1 open row from previous run)

**SCHEMA STATE:**
- Schema 00035: contract_id, executed_pack_pdf, executed_pack_pdf_hash on checkout_sessions
- contract_id, executed_pack_pdf, executed_pack_pdf_hash, not null on sales
- unique(contract_id) constraint on sales
- sale_followups table created with kind/status constraints
- **VERDICT: PASS** — Schema matches PLAN.md contract

### Findings Summary

| Check | Result | Evidence |
|-------|--------|----------|
| Migration 00035 applied | PASS | verify-db schema 00035 |
| 31 probes pass | PASS | verify-db output |
| Sales count = 0 | PASS | psql count query |
| accountId from session only | PASS | source code review |
| No local pricing math | PASS | grep null |
| contract_id uniqueness | PASS | migration file |
| sale_followups constraints | PASS | probe-00024 |
| Website tests pass | PASS | 89/89 tests |
| Builds pass | PASS | pnpm verify |

### Verdict

**SLICE B: PASS**

The executed pack schema and atomic writer probes are independently verified. All gates pass, schema is correct, and the sale count remains 0 (no premature sales).

### Recommendation

Proceed to Slice C (real Stripe test payment webhook → sale). The schema/writer is now independently audited and ready for the payment path.

---

## Full Sprint 02 Status

- Slice A: Sprint 01 completed
- Slice B: **AUDIT PASS** (this round)
- Slice C: Pending (real payment + webhook)
- Slice D: Pending (delivery outbox)
- Slice E: Pending (refusal matrix)

---

# Sprint 02 Audit - Round 6 (Slice C + Option A banner)

## Audit metadata

- Review status: complete
- Review type: slice
- Auditor (role only): Auditor
- Auditor harness/model: Codex (GPT-5) in this chat
- Cast (`CAST.md`): Owner Evo; Planner/Executor Codex; Auditor Codex + Kimi 2.7
- Reviewed plan version/commit: PLAN v4 / commit `90d8888`
- Reviewed implementation commit: `90d8888`
- Slice contract audited: Slice C - the one real payment (webhook sale + replay + MyStable flip) + Option A draft-vs-executed Pack banner
- Verdict: **PASS** (with one governance note)

## Governance gate

| Gate | Command | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Sprint check | `just check-sprint 02-sale-and-mystable` | **Recipe missing** from `sessions/sprints/justfile` (comment only, no recipe). Equivalent sub-recipes (`status`, `cast-check`, `consistency`) pass. | N/A |

The canonical `just check-sprint <sprint>` recipe is absent. This is a **governance gap** in the sprint harness, not a defect in the slice implementation. The equivalent checks all pass; the recipe should be added before the next sprint audit so future auditors can run the exact command named in `AUDITOR-PROMPT.md`.

## Slice C gates re-run

| Gate | Command / check | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Build + test suite | `pnpm verify` | **EXIT 0** - engine 439 passed / 1 skipped, website 89 passed, both production builds complete (`/tmp/sprint02-pnpm-verify.log`). | Yes |
| DB parity | `just verify-db` | **PASS** - schema version `00035`, all probes green, narrative parity 6/6 (`/tmp/sprint02-verify-db.log`). | Yes |
| One sale row | `select count(*) from public.sales` | **1** | Yes |
| Sale fields | `select contract_id, stake, amount, stripe_currency, executed_pack_pdf_hash, octet_length(executed_pack_pdf) from public.sales` | `ES-DSL-2026-900020`, `0.50`, `162.50`, `nzd`, `d8c69bb7ba15d313b2d0b354f09a25293917a4fd5999825ad863d90d0d116390`, `106475` | Yes |
| Stake drawn down | `select stake_remaining from public.dsls where id='ff316bf4-dce2-4160-b502-c89b58adf632'` | `3.50` (was `4.00`) | Yes |
| Checkout-to-sale byte equality | `select id, contract_id, executed_pack_pdf_hash, octet_length(executed_pack_pdf) from public.checkout_sessions where contract_id='ES-DSL-2026-900020'` | `d8085596-0374-4aab-89ff-7378a8ea311f`, `ES-DSL-2026-900020`, same hash, `106475` | Yes |
| Sale PDF re-hash | `encode(executed_pack_pdf,'hex')` exported to sha256sum | `d8c69bb7ba15d313b2d0b354f09a25293917a4fd5999825ad863d90d0d116390`, head `%PDF-1.4`, 106,475 bytes | Yes |
| Replay idempotence | `rg 'idempotentReplay' evidence/replay-*.response` | `replay-1.response`: `idempotentReplay\":false`; `replay-2.response`: `idempotentReplay\":true` | Yes |
| Bytea fix regression | `engine/tests/postgrest-bytea.test.ts` | 2/2 PASS via `pnpm verify` | Yes |
| First live delivery refusal | `evidence/slice-c-sale-walk.log` sections 4-6 | Refused with digest mismatch; root cause Buffer-as-JSON; fixed at `engine/src/lib/purchaseStoreSupabase.ts:34`; row repaired and replay wrote the sale | Yes |
| Banner renderer | `engine/tests/pack-banner.test.ts` | 2/2 PASS via `pnpm verify` | Yes |
| Banner text evidence | `evidence/banner/draft.txt` and `executed.txt` | `draft.txt` contains `MOCK - NOT EXECUTED`; `executed.txt` contains `EXECUTED - 1 Dec 2026` + footer contract id, zero `MOCK` | Yes |
| Historical sale immutable | `strings` on the DB-exported pilot-sale PDF | Title still contains `(MOCK)`; no `EXECUTED`. `sales` append-only confirmed by verify-db probes H6 UPDATE/DELETE/TRUNCATE refused | Yes |
| Out-of-bounds check | `git diff --name-only bec7a3d 90d8888` | Only `engine/`, `scripts/`, `evidence/`, `.gitignore`, `engine/OPERATIONS.md`; no `website/src` changes; no second sale | Yes |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| GOVERNANCE | `just check-sprint` recipe is missing from `sessions/sprints/justfile`. `AUDITOR-PROMPT.md` instructs auditors to run it first; it does not exist, though `status`, `cast-check`, and `consistency` pass. | `just -f sessions/sprints/justfile -l` lists only `cast-check`, `consistency`, `status`. | Add a `check-sprint` recipe to `sessions/sprints/justfile` that runs those three sub-recipes against the named sprint folder. |
| NOTE | `evidence/banner/draft.pdf`, `evidence/banner/executed.pdf`, and `website/.impeccable/` are untracked in `engine_v2/website`. | `git status --short` shows `?? evidence/banner/draft.pdf`, `?? evidence/banner/executed.pdf`, `?? website/.impeccable/`. | These are generated artifacts / out-of-scope editor state; do not commit unless the sprint decides to track them. |

## Scope and non-findings

- Reviewed: commit `90d8888`, `PLAN.md` Slice C contract and Option A banner addendum, `EVIDENCE.md`, `evidence/slice-c-sale-walk.log`, replay response files, banner text files, verify logs, live DB state.
- Checked and ruled out: a second `sales` row; hash/byte mismatch between checkout and sale; website source changes in the Slice C diff; automated Investor Pack sending scope creep.
- Out of scope (per `PLAN.md` section C and `EVIDENCE.md` open items): website auth legacy `evo_access_token` cookie and horse-page BuyFlowModal CORS issue. These are documented follow-ups for later sprints and were not touched.

## Decision

- [x] `PASS` - execution (or the next slice) may begin.
- [ ] `WARN` - may begin only with the named conditions.
- [ ] `FAIL` - do not proceed on this implementation.

## Evidence required before a new verdict

None.

## Auditor note

No implementation code was modified while acting as auditor. This round was written only to `REVIEW.md`. The historical pilot sale `ES-DSL-2026-900020` retains its original MOCK-stamped pack by design; `sales` is append-only and the hash `d8c69bb7...` was verified unchanged.
