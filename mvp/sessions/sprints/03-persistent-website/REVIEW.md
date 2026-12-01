# Sprint audit — Sprint 03 plan audit

Review status: Round 1 FAIL · Round 2 WARN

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

---

## Round 2 — Sprint 03 plan re-review

Review type: plan

Auditor harness/model: Codex desktop / GPT-5

Cast (`CAST.md`): Manual independent review remains selected. See `CAST.md:12`, `CAST.md:17-20`, and `CAST.md:51-59`.

Reviewed plan version/commit: `PLAN.md` version 2 (2026-12-01) at sandbox commit `77b153387f893ebbfd7555d8ad1a0e502315a6f7`; plan content is unchanged through current review commit `3afcd0fb2f29205fb0375a6ba16d650926fcdb44`.

Reviewed implementation commit: `purchase-journey-visual` / `origin/dsl-sidequest` at `632198dd4f71a19e98c10d001215662cd71970e7`.

Slice contract audited: Sprint 03 plan version 2 and all five slice contracts, with primary attention to Slice C’s fail-closed purchase boundary.

Verdict: WARN — the substantive Round 1 fail-closed redesign is now owned by Slice C and is testable, but one engine-specific command is anchored to the wrong repository root. That command must be corrected before Slice A execution.

### Gates re-run

Not applicable: still a plan audit. Read-only checks were run; Slice A was not executed.

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Important | The explicit secret-boundary gate points at `website/src` and `website/.env.example` “from the MVP root,” but those paths do not exist there. The implementation paths are under `/home/evo/evolution/engine_v2/website/website/...`. Running the listed scan from `/home/evo/sandbox/mvp` fails with `No such file or directory`; the same scan from `/home/evo/evolution/engine_v2/website` returns no matches. | `PLAN.md:176-179`; `test -e` returned `missing` for both MVP-relative paths; `rg ...` from MVP root returned `No such file or directory`; the same scan from the implementation repo root returned no output. | Anchor engine-specific commands to `/home/evo/evolution/engine_v2/website` or use explicit absolute paths. Keep sprint-file `just` gates from the MVP root. |
| Minor | The plan does not state the working directory for implementation-code gates generally. This makes the already-wrong secret scan easy to reproduce and leaves `pnpm -C website test/build` and `pnpm verify` implicitly dependent on engine-repo context. | `PLAN.md:176-181`, `205-208`, `246-256`. | State once that code/build/repo gates run from the implementation root and sprint governance gates run from the MVP root. |

### Resolved Round 1 findings

- The fail-closed page/API boundary is explicit and centrally enforced by plan (`PLAN.md:102-124`, `223-238`).
- No purchase request from direct `/invest` is gated by a marker, empty filtered network/HAR log, and every endpoint returning the locked 503 JSON (`PLAN.md:242-272`).
- Sprint governance commands are explicitly located from the MVP root (`PLAN.md:180-181`, `255-256`).

### Scope and non-findings

- Reviewed:
  - All five slice contracts in `PLAN.md:160-340`.
  - The Round 1 response appendix at `PLAN.md:383-398`.
  - The current cast in `CAST.md`.
- Checked and ruled out:
  - Plan drift: `git diff --exit-code 77b1533..HEAD -- sessions/sprints/03-persistent-website/PLAN.md sessions/sprints/03-persistent-website/CAST.md sessions/sprints/03-persistent-website/STATE.md` exited 0.
  - Implementation drift: `git status --short -- website/src website/tests supabase` at `632198d` returned no changes.
  - Cloud entry fact: `supabase migration list --linked -o json` again showed remote through `00033`, with `00034` and `00035` local-only.
  - Browser tool chain: `agent-browser` is installed and supports the named network/HAR commands.
- Out of scope:
  - Any application, migration, cloud, Vercel or evidence change.
  - Slice A execution or implementation-source fixes.
  - Slice-level verification of Vercel, Auth, RLS, rollback or cloud counts.

### Decision

- [ ] `PASS` — execution (or the next slice) may begin.
- [x] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

### Conditions before execution

1. Correct the engine-specific secret scan and state the implementation repo root for code/build gates.
2. Keep sprint governance gates in the MVP root.
3. Run the final entry-state recheck already reserved by `CAST.md:49`.
---

## Round 3 — Sprint 03 Slice A audit

Review type: slice

Auditor harness/model: Codex desktop / GPT-5 (same harness as the Executor; this round was run in the current chat at the Owner's request, deviating from CAST.md's separate Owner-operated auditor chat).

Cast (CAST.md): Manual independent review is selected. See CAST.md:17-20 and CAST.md:51-59. Deviation: this audit was not run in a separate chat.

Reviewed plan version/commit: PLAN.md version 3 (2026-12-01) at sandbox commit 49c7844.

Reviewed implementation commit: purchase-journey-visual / origin/dsl-sidequest at 1b48d35d7b80abe6de089ec526b81534f04fbbdf.

Slice contract audited: Sprint 03 Slice A — Environment and rollback contract (PLAN.md and EXECUTION.md).

Verdict: PASS — all Slice A gates passed, implementation stayed within bounds, and evidence artifacts match this run. The audit was not independently separated from execution; see Findings.

### Gates re-run

| Gate | Command | Result this run | Matches EVIDENCE.md? |
|---|---|---|---|
| Sprint governance | cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 03-persistent-website | PASS — evidence artifact check OK | Yes |
| Implementation HEAD and state | cd /home/evo/evolution/engine_v2/website && git rev-parse HEAD && git status --short | 1b48d35d7b80abe6de089ec526b81534f04fbbdf; only untracked evidence/banner/*.pdf and website/.impeccable/ present | Yes |
| Diff check | cd /home/evo/evolution/engine_v2/website && git diff --check | EXIT 0 | Yes |
| Website tests | cd /home/evo/evolution/engine_v2/website && pnpm -C website test | EXIT 0 — 11 files, 89 tests passed | Yes |
| Website build | cd /home/evo/evolution/engine_v2/website && pnpm -C website build | EXIT 0 — Next.js production build complete | Yes |
| Full verification | cd /home/evo/evolution/engine_v2/website && pnpm verify | EXIT 0 — engine 439 passed / 1 skipped; website 89 passed; both builds passed | Yes |
| Deployment doc exists | cd /home/evo/evolution/engine_v2/website && test -s website/docs/PREVIEW-DEPLOYMENT.md | EXIT 0 — non-empty | Yes |
| Rollback doc exists | cd /home/evo/evolution/engine_v2/website && test -s website/docs/CLOUD-LOCAL-ROLLBACK.md | EXIT 0 — non-empty | Yes |
| Secret boundary | cd /home/evo/evolution/engine_v2/website && rg -n 'SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' website/src website/.env.example | EXIT 1 — zero matches | Yes |
| Document SHA-256 | cd /home/evo/evolution/engine_v2/website && sha256sum website/docs/PREVIEW-DEPLOYMENT.md website/docs/CLOUD-LOCAL-ROLLBACK.md | Hashes match EVIDENCE.md: bc81d5ec4a43885b03dc5cf06d08142623d9506e36ca6e7407c15a9ea2dc8e72 and 47e1d36bc6573a747da2ce43715500b6f245d45d111434af3731fb65c9e1113a | Yes |
| Evidence artifact | ls -l /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website/evidence/slice-a-env-contract.log | 18430 bytes, non-empty, recorded at sandbox commit 17f2b1c | Yes |

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Process note (non-blocking) | This Slice A audit was performed in the same chat/model as the Executor, not in a separate Owner-operated chat as CAST.md:12 and CAST.md:17-20 require. The Owner explicitly requested the audit in this chat, so the evidence was re-run fresh and is valid, but the independent separation safeguard was not observed. | CAST.md:12, CAST.md:17-20; Owner message requesting audit in current chat. | If strict cast separation is required, re-run this exact audit in a separate Owner-operated chat and replace this round. Otherwise, update CAST.md to reflect the actual harness arrangement for this run and accept this PASS. |

### Scope and non-findings

- Reviewed:
  - EXECUTION.md Slice A contract, bounds, gates and stop conditions.
  - EVIDENCE.md and evidence/slice-a-env-contract.log.
  - website/docs/PREVIEW-DEPLOYMENT.md, website/docs/CLOUD-LOCAL-ROLLBACK.md, and website/.env.example.
  - CAST.md role separation requirement.
- Checked and ruled out:
  - Implementation commit 1b48d35 changed only the three allowed paths (website/.env.example, website/docs/PREVIEW-DEPLOYMENT.md, website/docs/CLOUD-LOCAL-ROLLBACK.md). git show --stat 1b48d35 confirms 3 files changed, 269 insertions(+), 2 deletions(-).
  - No tracked modifications in website/src, website/tests, engine/src, supabase, deployment configuration, or .env.local.
  - No service-role key (SUPABASE_SERVICE_ROLE_KEY) or Stripe secret (STRIPE_SECRET_KEY) in website/src or website/.env.example.
  - No cloud migration, Vercel project, auth user, sale, checkout, or inventory change occurred in this slice.
  - The fail-closed purchase boundary remains deferred to Slice C; Slice A does not claim it.
- Out of scope:
  - Live Vercel preview deployment or HTTP evidence (Slice B/C).
  - Cloud migration from 00033 to 00035 (Slice B).
  - Auth/RLS walkthrough (Slice C).
  - Purchase fail-closed implementation verification (Slice C).
  - Rollback execution against a live deployment (Slice E).

### Decision

- [x] PASS — execution (or the next slice) may begin.
- [ ] WARN — may begin only with the named conditions.
- [ ] FAIL — do not proceed on this implementation.

### Conditions before next slice

None. If the Owner requires strict cast separation, replace this round with a separate-chat audit before starting Slice B.

### Evidence required before a new verdict

None.

### Auditor note

This review modifies only REVIEW.md. No application code, tests, migrations, cloud data, or deployment state were changed during this audit. All gates were re-run from the roots specified in EXECUTION.md and produced the required results.

Completed: The audit on Slice A of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (commit 1b48d35d7b80abe6de089ec526b81534f04fbbdf) was run and PASS; Next: you are clear to start Slice B of 03-persistent-website.
