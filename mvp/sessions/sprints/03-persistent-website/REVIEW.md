# Sprint audit — Sprint 03 plan audit

Review status: FAIL

Review type: plan

Auditor (role only): Sprint 03 independent plan auditor

Auditor harness/model: Codex desktop / GPT-5

Cast (`CAST.md`): Manual independent review is selected; the Auditor is an owner-operated separate chat. See `CAST.md:12`, `CAST.md:17-20`, and `CAST.md:51-59`.

Reviewed plan version/commit: `PLAN.md` version 1 (2026-12-01) at sandbox commit `202e4b95091c98bdcc1fb6fce3cdea4d45971f3b`.

Reviewed implementation commit: `purchase-journey-visual` / `origin/dsl-sidequest` at `632198dd4f71a19e98c10d001215662cd71970e7`.

Slice contract audited: Sprint 03 plan and all five slice contracts, with primary attention to Slice C because its persistent-preview pass condition depends on the accepted baseline.

Verdict: FAIL — the plan is coherent and its cloud/auth/rollback boundaries are largely sound, but Slice C’s buy-disabled pass condition is not supportable at the accepted code baseline. That mismatch must be resolved before execution.

## Gates re-run

Not applicable: this is a plan audit, not a slice audit. Read-only baseline checks were run; Slice A was not executed.

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Critical | Slice C cannot pass “direct `/invest` navigation cannot start a purchase request” while the accepted baseline treats `WEBSITE_BUY_ENABLED=false` only as a Buy Now visibility gate. Without `preview=1`, the live purchase component posts to `/api/purchase/quote` automatically on load; that route calls the engine client. With `WEBSITE_ENGINE_URL` unset, the route fails with 500, not the disabled preview shell. This also contradicts locked decision 4 (“no purchase API call ... may be exercised”) and Slice C’s out-of-bounds “purchase calls.” | `PLAN.md:67-69`, `PLAN.md:196-200`, `PLAN.md:208-209`; `website/src/components/purchase/PurchaseJourney.tsx:974` (`isLiveFlow = !previewMode`), `:989-1013` (automatic quote fetch), `:1015-1052`; `website/src/app/api/purchase/quote/route.ts:21`; `website/src/lib/engineClient.ts:77-89` (`WEBSITE_BUY_ENABLED=false` only controls `canRenderBuyNow`) and `:121-126`; `website/src/app/marketplace/[slug]/page.tsx:112-129` (buy-link use); `website/tests/purchase-flow.test.ts:88-93`. | Revise the plan before approval. Add an explicit disable-boundary implementation in the correct slice (normally a small Slice A or C change plus targeted tests) that makes all purchase proxies fail closed and prevents automatic purchase API calls when `WEBSITE_BUY_ENABLED != 'true'`. Make the gate prove navigation to the direct invest shell causes no `/api/purchase/*` request and no engine dependency. |
| Important | The Slice C gate does not define a repeatable command/artifact for its “no purchase call” claim. A curl 200 from the page is the only related proof listed; it cannot distinguish a hidden control from a client-side automatic fetch or show that `/api/purchase/quote` was not called. | `PLAN.md:201-204` lists page HTTP checks and `pnpm verify`, but no network/API-level purchase-call gate. | Split the gate into exact evidence: browser request log or equivalent showing no `/api/purchase/*` request on the direct invest screen; a targeted disabled-route test; and explicit expected status for the disabled proxy. |
| Minor | Repeated `just check-sprint 03-persistent-website` gates are not command-location-complete. From the sandbox MVP root, using `sessions/sprints/justfile` requires `just -f sessions/sprints/justfile check-sprint ...`. This is likely to produce an avoidable audit discrepancy. | `PLAN.md:150`, `PLAN.md:177`, `PLAN.md:204`, `PLAN.md:234`, `PLAN.md:260-261`; `sessions/sprints/justfile:3-4` and `:23-28`. | Use the explicit justfile form in the plan or state the required working directory once. |

## Scope and non-findings

- Reviewed:
  - All five Sprint 03 slice contracts in `PLAN.md:133-269`.
  - Alignment to `LAUNCH-DOD.md` Sprint 3 authority at `LAUNCH-DOD.md:56-64`, work-plan B steps 4–6 at `LAUNCH-DOD.md:81-92`, and the Sprint 3 exit evidence at `LAUNCH-DOD.md:40`.
  - The cast’s plan-review mode and executor/auditor separation in `CAST.md`.
- Checked and ruled out:
  - Baseline mismatch: `git -C /home/evo/evolution/engine_v2/website rev-parse HEAD` returned `632198dd4f71a19e98c10d001215662cd71970e7` on branch `purchase-journey-visual`.
  - Sprint planning artifact drift: `git diff --exit-code -- sessions/sprints/03-persistent-website/PLAN.md sessions/sprints/03-persistent-website/CAST.md sessions/sprints/03-persistent-website/STATE.md` exited 0 at sandbox commit `202e4b9`.
  - Local migration files: `git ls-files supabase | rg '00034|00035'` finds both `supabase/migrations/00034_legal_name_confirmation.sql` and `00035_executed_pack.sql`.
  - Cloud schema entry fact: `timeout 20s supabase migration list --linked -o json` showed remote through `00033`, with `00034` and `00035` lacking a remote entry. This is read-only evidence, not Slice B execution.
  - Secret boundary at baseline: `git grep -nE 'SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' 632198d -- website/src website/.env.example` returned no matches.
  - Missing docs entry fact: `git ls-tree -r --name-only 632198d website/docs ...` returned no `website/docs` files.
- Out of scope:
  - Any application, migration, cloud, Vercel or evidence change.
  - Slice A execution or implementation-source fixes.
  - Slice-level verification of Vercel, Auth, RLS, rollback or cloud counts; those require later slices.

## Decision

- [ ] `PASS` — execution (or the next slice) may begin.
- [ ] `WARN` — may begin only with the named conditions.
- [x] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

1. A new plan version with the disable-boundary mismatch corrected, including the slice that owns the change.
2. Exact disabled-invest gates proving no automatic purchase API request and no engine dependency.
3. Explicit command form and working directory for the sprint gate.
4. A final entry-state recheck, as already reserved by `CAST.md:49`.

## Auditor note

This review modifies only `REVIEW.md`. The read-only migration-list check supported the plan entry fact but did not begin Slice B, apply a migration, create a backup, write cloud data, or execute any slice.
