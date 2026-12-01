# Sprint audit — Sprint 04 Production money path

Review status: complete

Review type: plan

Auditor (role only): Auditor — Owner-operated separate audit run; no Planner/Executor writes

Auditor harness/model: Codex (GPT-5) in the Owner's separate audit chat; date 2026-12-01

Cast (`CAST.md`): commit `ecf8900`, SHA-256 `c950baafd79352a3b499fe81a2f5e1437fa330dcc62233dd2a920d9695fdff59`; manual independent review confirmed

Reviewed plan version/commit: `PLAN.md` v1 at commit `ecf8900`; SHA-256 `e9a50b98555eb49f1453a24ff17ad5f7d0edc89d01ee753c0b50c441cea8a9fe`

Reviewed implementation commit: `purchase-journey-visual` at `1f620e80a45fb14ccca1b94d780dabe0f8dea280` (unrelated untracked evidence/banner PDFs and website/.impeccable remain)

Slice contract audited: Slices A → B → C → D → E, plan-level review only

Verdict: WARN

## Gates re-run

Not applicable: this was the plan gate, not a slice execution audit. No application or
cloud gate was executed because Sprint 04 execution is still prohibited.

Governance only:

| Gate | Command | Result this run |
|---|---|---|
| Sprint artifact governance | `just -f sessions/sprints/justfile check-sprint 04-production-money-path` from `/home/evo/sandbox/mvp` | PASS — `check-sprint PASS`; CAST/state present and evidence artifacts present/non-empty |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| MEDIUM | The Stripe contract names `PaymentIntent failure` as a required event family, but neither Slice C nor Slice E requires a hosted test payment-failure walk. Slice C proves Checkout cancel/expire and Identity failed/cancelled states, while Slice E completes one successful payment and tests replay; no gate proves failed payment inventory/session handling. | `PLAN.md` 129–136 names required `PaymentIntent failure`; `PLAN.md` 241–258 limits Stripe walk to Identity/cancellation and signed webhook receipt; `PLAN.md` 301–326 Slice E proves success/replay but never failed payment; `LAUNCH-DOD.md` 108–117 requires production-equivalent checkout/webhook configuration and failure states | Amend PLAN before Slice C acceptance: require a real test-mode declined/failed payment through hosted Checkout, prove the Stripe-signed PaymentIntent failure webhook is accepted, inventory/hold state is correct, no sale is written, and the UI/DB return state is recorded. Provider-limitation stop conditions may not substitute a fixture. |
| LOW | The final handoff says Sprint 05 receives one sale and executed pack, but the Slice E evidence list names only pack hash rather than explicitly preserving the actual served bytes or a post-walk backup. | `PLAN.md` 310, 322–329 hand off the sale/pack while archive recovery is deferred; `LAUNCH-DOD.md` 119–127 assigns archive/offsite recovery to Sprint 5 and `LAUNCH-DOD.md` 139–146 forbids a sale without a recoverable Investor Pack | At Slice E completion, preserve the exact served executed-pack artifact and a clear test-stack recovery pointer (or explicitly hand both to Sprint 05). No production archive work is added to Sprint 04. |
| LOW | `WEBSITE_BUY_ENABLED=false until Slice B passes` can be read as remaining false through all of Slice B, whereas Slice B must first verify the private boundary and then enable buying on the dedicated preview. | `PLAN.md` 116–125 environment contract; `PLAN.md` 208–212 Slice B enablement condition | Cosmetic only. Rewording to “false on creation and until the Slice B private-boundary check passes” would remove ambiguity; this does not block if Slice B's explicit sequence is followed. |

## Scope and non-findings

- Reviewed: `PLAN.md` v1 Slices A–E against `LAUNCH-DOD.md` phase D (steps 10–12), the Sprint 4 exit gate and the non-negotiable gates; `DOD.md` was consulted for the four-refusal commercial floor because `PLAN.md` declares it authoritative.
- Checked and ruled out:
  - Environment separation: exact references distinguish launch pilot `sjzhbssggonojtodcuzb`, disposable test target `bnxytinikttypaxixemw`, dedicated Sprint 04 preview, Sprint 03 preview and production. `PLAN.md` 20–45, 81–157, 390–395.
  - Isolation and recovery of the target: exact project-ref guard, restore source and fail-stop are explicit. `PLAN.md` 90–101, 167–170, 392–393.
  - Payment boundary: test-mode-only Stripe, hosted signed webhook, no fixture/unsigned KYC, refusal of live mode and no completed payment before Slice E. `PLAN.md` 127–136, 149–150, 265–266, 326–327.
  - Price/sale authority: Fly engine remains sole price/sale authority; website has no secrets and no sales writer. `PLAN.md` 140–145.
  - Security: internal bearer token is server-only; operator uses Basic; Stripe webhook is signature-only; health is public. `PLAN.md` 111–114, 140–145, 172–179.
  - Preview boundaries: dedicated preview starts disabled, the accepted Sprint 03 preview is never repointed and its 503 boundary is re-checked. `PLAN.md` 116–125, 148–157, 206–234, 390–395.
  - Inventory: Slice D drives real test-database concurrency, stale expiry and full-allocation/waitlist handling with no negative stake. `PLAN.md` 269–294.
  - Sale/refusal matrix: Slice E requires one sale, executed pack, four DOD refusals, ledger identity and no duplicate sale. `PLAN.md` 296–329.
  - Rollback: dedicated Vercel and Fly current → previous → current are required, with health checks and forbidden rollback surfaces. `PLAN.md` 368–375.
  - Credential timing: rotation remains consistently outside Sprint 04 and before Sprint 06. `PLAN.md` 73–79, 155–156; `LAUNCH-DOD.md` 129–137, 169–173.
  - Sprint 05 handoff: sale, executed pack, webhook history, deployment IDs and rollback evidence are explicitly promised. `PLAN.md` 328–329.
- Out of scope: re-running `pnpm verify`, cloud restores or provider walks; reviewing implementation source; altering `PLAN.md`; executing Slice A; credential rotation; archive construction.

## Decision

- [ ] `PASS` — execution (or the next slice) may begin.
- [x] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

**Condition:** The Owner may accept Slice A/B preparation only after PLAN v1.1 adds the real hosted Stripe test-mode PaymentIntent failure proof required before Slice C acceptance. No Slice C execution may begin until that plan amendment and, if necessary, a fresh plan review/Owner acceptance are recorded.

## Evidence required before a new verdict

- PLAN v1.1 diff showing the PaymentIntent failure step and acceptance gate added to the appropriate slice/test plan/SQL invariants.
- Updated `STATE.md` status/resume point after the planner resolves the WARN.
- If the Owner wishes to waive or reclassify the condition, that Owner decision and acceptance must be recorded before execution.

## Auditor note

The auditor did not modify implementation code, cloud state, evidence or `PLAN.md`;
`REVIEW.md` was the only audit write target.
