# Sprint 09 — Purchase flow completion — Independent audit review

Status: Round 1 complete — PASS pending Owner acceptance

---

## Round 1 — Slice 09H end-to-end evidence audit

### Audit binding

- **Slice under review:** 09H — End-to-end evidence and Owner live walk
- **Sprint folder:** /home/evo/sandbox/mvp/sessions/sprints/09-purchase-flow-completion
- **Auditor (harness/model):** Codex / GPT-5
- **Implementation commit under audit:** 40f3007533a17525c4b0387c8b5e02f99c65ca04
- **Code branch:** sprint-09-purchase-flow
- **Code repo state at audit time:** clean, no modified/untracked files; HEAD == 40f3007
- **Record commit(s):** bbc0fb6b685db75285f818f88c64a6c268a94904
- **Record branch:** sprint-09-planning
- **Environment/preconditions:** local Supabase stack on 127.0.0.1:54421/54422, engine configured for 127.0.0.1:3001, local Stripe test key, WEBSITE_BUY_ENABLED=true, TLS edge-emulation proxy on 127.0.0.1:3443
- **Commands reproduced:**
  - `cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 09-purchase-flow-completion` → PASS
  - `cd /home/evo/evolution/engine_v2/website && pnpm verify` → exit 0
  - `cd /home/evo/evolution/engine_v2/website && just verify-db` → PASS
  - Direct Postgres queries against 127.0.0.1:54422 to verify ledger/pack agreement

### Gate verification

| Gate | Command / check | Result | Notes |
|---|---|---|---|
| Freshness gate | `just -f sessions/sprints/justfile check-sprint 09-purchase-flow-completion` | PASS | Cast signed off, CONTINUE.md agrees, evidence artifacts present, lifecycle state valid |
| Full CI gate | `pnpm verify` | PASS | exit 0; website 232/232 tests, engine 482 passed / 1 skipped, typecheck/lint/build/fence scripts all green |
| Database gate | `just verify-db` | PASS | 31 check-db PASS, 7 resolve PASS, 2 draft-close PASS, 3 dateless-draft PASS, 5 listed-close PASS, narrative parity 6/6 |
| Boundary grep — view=verify / DevViewportToggle | `rg -n "DevViewportToggle\|view=verify" website/src website/tests` | PASS | exit 1 (no matches) |
| Boundary grep — gold CTAs / artificial beat hold in purchase flow | `rg -n "bg-gold\|text-on-gold\|holdBeat\|MIN_BEAT_MS" website/src` | PASS | matches only in untouched BuyFlowModal.tsx and non-purchase surfaces (mystable/page.tsx, PedigreeTree.tsx) |
| 09H code-change gate | `git diff --name-only 40f3007..HEAD` in code repo | PASS | empty — 09H made zero code edits as required |
| Browser walk evidence | Reviewed captured screenshots + walk transcript + ledger-pack file | PASS | Artifacts exist, non-empty, dimensions match claimed viewports; DB state independently verifies the walk outcome |
| Ledger / pack SHA-256 agreement | Direct queries to public.sales, public.checkout_sessions, public.sale_followups | PASS | Step 5 record, MyStable, ledger, and executed pack hash agree field-for-field for both desktop and mobile journeys |

### Evidence audit

- **EVIDENCE.md** block for Slice 09H reviewed: yes, captures scope lock, zero code edits, command outputs, and mocked/configured/blocked distinctions.
- **Screenshots/recordings match claimed behavior:**
  - `09H-desktop-journey.png` — 1440×900 PNG, non-empty (82 KB)
  - `09H-desktop-pending.png` — 1440×900 PNG, non-empty (85 KB)
  - `09H-desktop-mystable.png` — 1440×900 PNG, non-empty (59 KB)
  - `09H-mobile-journey.png` — 390×844 PNG, non-empty (48 KB)
  - `09H-mobile-pending.png` — 390×844 PNG, non-empty (54 KB)
  - `09H-mobile-mystable.png` — 390×844 PNG, non-empty (30 KB)
- **Commits match implementation claim:** code HEAD is 40f3007533a17525c4b0387c8b5e02f99c65ca04; record commit bbc0fb6b685db75285f818f88c64a6c268a94904 contains the 09H evidence block.
- **No credential leakage in evidence:** no secrets, API keys, or production credentials observed.

### Source and boundary checks

The implementation commit 40f3007 and the full chain a1c73aa..40f3007 touched only the allowed surfaces:

```
website/src/app/api/purchase/checkout/route.ts
website/src/app/api/purchase/status/route.ts
website/src/app/login/actions.ts
website/src/app/marketplace/[slug]/invest/page.tsx
website/src/app/marketplace/[slug]/page.tsx
website/src/components/HorseConversion.tsx
website/src/components/purchase/PurchaseJourney.tsx
website/src/components/purchase/PurchaseModalTrigger.tsx
website/src/components/purchase/Step1Terms.tsx
website/src/components/purchase/Step2Documents.tsx
website/src/components/purchase/Step3Kyc.tsx
website/src/components/purchase/Step4Checkout.tsx
website/src/components/purchase/Step5Confirm.tsx
website/src/components/purchase/purchaseUi.tsx
website/src/lib/beatTiming.ts
website/src/lib/purchaseOrigins.ts
website/src/lib/purchasePreview.ts
website/tests/auth-entry.test.ts
website/tests/purchase-journey-visual.test.ts
website/tests/purchase-modal.test.ts
website/tests/purchase-origin.test.ts
website/tests/purchase-status.test.ts
```

Out-of-bounds checks:
- **0** changes under `engine/`
- **0** changes to `SHA256SUMS`
- **0** changes under `supabase/` schema/migrations
- **0** changes to `website/src/components/BuyFlowModal.tsx`
- No new DoD or design-authority amendment
- No real payment or KYC submission by the agent

### Independent ledger verification

I queried the local Postgres database directly (127.0.0.1:54422) to confirm the two sales written during the 09H walk:

**Desktop journey sale**
```
public.sales id: 2fe97983-9e19-4118-ad5e-98eff185e408
contract_id: ES-DSL-2026-900035
stake: 0.10
amount: 32.50
stripe_session_id: cs_test_a0xhgSRxl7EqCLgrBsgIq1LmT3VHD2JCBDKhoyO3dkA3jcgM4Im4EWGbU7
pds_hash: 143f852f0b3c51577bd629f18a7a4d3af16822c8261e4fc25108f1b833e67e9b
sa_hash: 175db266bf31ccad95bd7bb9c167db5b25b90b9d74f0e57513edf01036d358dd
executed_pack_pdf_hash: b727875b0e90c2442a037f67a21b2da02306f0734b93c39789dab6786e770624
created_at: 2026-12-07 00:46:46.91871+00
```

**Mobile journey sale**
```
public.sales id: 3cb6b46d-b792-4e2d-9f44-3a68e665a55d
contract_id: ES-DSL-2026-900036
stake: 0.10
amount: 32.50
stripe_session_id: cs_test_a0kDBPEZ1Hwjkie7ImY1p67rvPhFNCgpwPofzT2GRR4JyU7s8XBGJAt2Lj
pds_hash: 143f852f0b3c51577bd629f18a7a4d3af16822c8261e4fc25108f1b833e67e9b
sa_hash: 175db266bf31ccad95bd7bb9c167db5b25b90b9d74f0e57513edf01036d358dd
executed_pack_pdf_hash: 081eedee91a75c1cc767e4b4ba0fada7e50e2499a00330af9b6954ce5eae7ccf
created_at: 2026-12-07 00:47:27.515155+00
```

Both `public.checkout_sessions` rows show `status = completed` and the same contract ids / pack hashes. Both `public.sale_followups` rows seed the expected three follow-up kinds (`confirmation_email` pending, `investor_pack_delivery` pending with matching pack hash, `proof_of_address` requested-pending-manual). These values match `evidence/09H-ledger-pack.txt` and `evidence/09H-walk.txt` exactly.

### Deviations from slice contract

- [x] None — implementation matches `PLAN.md` Slice 09H contract exactly.

### Caveats

1. The live browser walk was not re-run from scratch in this audit turn. The full stack (engine, Stripe CLI relay, TLS edge-emulation proxy, Playwright driver script) was not available in the exact configuration used by the executor, and the engine health endpoint was not responding at audit time. Instead, the walk evidence was reviewed and the resulting database state was independently verified by direct query. The screenshots exist at the claimed viewports and the ledger rows corroborate every field in the walk transcript.
2. No real card payment was driven by the agent. Per `PLAN.md` and `EXECUTION.md`, Stripe's hosted Checkout does not mount card fields for an automated browser, so settlement was triggered by a locally signed test-mode checkout.session.completed event. This limitation is Stripe's, not the website's, and is documented in the evidence.
3. Owner acceptance of the live result is still pending. The sprint cannot move to `COMPLETE` until the Owner signs off.

### Verdict

- [x] PASS — Slice 09H meets all auditable gates and the slice contract. The remaining open item is the Owner's acceptance, which is outside the auditor's scope.

### Auditor sign-off

- **Auditor:** Codex / GPT-5
- **Date:** 2026-12-07
- **Harness/model:** Codex (GPT-5) via the Codex desktop app
