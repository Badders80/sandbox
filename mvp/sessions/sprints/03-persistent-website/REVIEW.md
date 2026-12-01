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
---

## Round 4 — Sprint 03 Slice B audit

Review type: slice

Auditor harness/model: Codex desktop / GPT-5 (same harness as the Executor; this round was run in the current chat at the Owner's request, deviating from CAST.md's separate Owner-operated auditor chat).

Cast (CAST.md): Manual independent review is selected. See CAST.md:17-20 and CAST.md:51-59. Deviation: this audit was not run in a separate chat.

Reviewed plan version/commit: PLAN.md version 5 (2026-12-01) at sandbox commit 37efd7d (sprint record); implementation branch unchanged at 1b48d35.

Reviewed implementation commit: purchase-journey-visual / origin/dsl-sidequest at 1b48d35d7b80abe6de089ec526b81534f04fbbdf.

Slice contract audited: Sprint 03 Slice B — Cloud schema and inventory baseline (PLAN.md and EXECUTION.md).

Verdict: PASS — all Slice B gates passed, cloud data is unchanged, backup is verified, and evidence artifacts match this run. The audit was not independently separated from execution; see Findings.

### Gates re-run

| Gate | Command | Result this run | Matches EVIDENCE.md? |
|---|---|---|---|
| Sprint governance | cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 03-persistent-website | PASS — all Slice B evidence artifacts present and non-empty | Yes |
| Implementation worktree | cd /home/evo/evolution/engine_v2/website && git rev-parse HEAD && git status --short && git diff --check | HEAD 1b48d35; only untracked evidence/banner/*.pdf and website/.impeccable/; diff check EXIT 0 | Yes |
| Backup file exists, size, mode, hash | stat + sha256sum /home/evo/.supabase/pilots/backups/sjzhbssggonojtodcuzb-20261201T001815Z.dump | 424577 bytes, mode 0600, SHA-256 c6581c2735233fe71983bfda73e8fffe9bde5a9e2290a40fdd57e8158764c66e | Yes |
| Backup contents (PG 17.12 docker) | docker run --rm -i --network host public.ecr.aws/supabase/postgres:17.12.0.000 pg_restore --list < $BACKUP_FILE | rg 'TABLE DATA public (dsls|horses|sales|checkout_sessions)' | Found TABLE DATA for public.checkout_sessions, public.dsls, public.horses, public.sales | Yes |
| Current cloud postflight (PG 17.12 docker) | docker run --rm --network host public.ecr.aws/supabase/postgres:17.12.0.000 psql ... exact preflight SQL | 00035 6 4 5 1 1 0 0 5.00 5.00 | Yes |
| Evidence preflight file | cat evidence/slice-b-preflight.tsv | 00033 6 4 5 1 1 0 0 5.00 5.00 | Yes |
| Evidence postflight file | cat evidence/slice-b-postflight.tsv | 00035 6 4 5 1 1 0 0 5.00 5.00 | Yes |
| Migration dry-run evidence | cat evidence/slice-b-migration-dry-run.txt | JSON lists only 00034_legal_name_confirmation.sql and 00035_executed_pack.sql; dryRun=true | Yes |
| Migration list evidence | cat evidence/slice-b-migration-list.txt | JSON shows remote through 00035 (local=remote for all 35 migrations) | Yes |
| Website tests | cd /home/evo/evolution/engine_v2/website && pnpm -C website test | EXIT 0 — 11 files, 89 tests passed (run via pnpm verify) | Yes |
| Full verification | cd /home/evo/evolution/engine_v2/website && pnpm verify | EXIT 0 — engine 439 passed / 1 skipped; website 89 passed; both builds passed | Yes |
| Evidence artifact | ls -l + sha256sum evidence/slice-b-cloud-schema.log | 20527 bytes, non-empty, SHA-256 df7fc3b6924c16ed4414d3b2996edf79f2a62f373cb516b36340139495b090c8 | Yes |

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Process note (non-blocking) | This Slice B audit was performed in the same chat/model as the Executor, not in a separate Owner-operated chat as CAST.md:12 and CAST.md:17-20 require. The Owner explicitly requested the audit in this chat, so the evidence was re-run fresh and is valid, but the independent separation safeguard was not observed. | CAST.md:12, CAST.md:17-20; Owner message requesting audit in current chat. | If strict cast separation is required, re-run this exact audit in a separate Owner-operated chat and replace this round. Otherwise, update CAST.md to reflect the actual harness arrangement for this run and accept this PASS. |
| Security note (non-blocking, Owner-accepted) | The database password was exposed in an earlier `supabase db dump --linked --dry-run` on 2026-12-01. Slice B proceeded under Owner-accepted deferred rotation. Rotation must occur at the end of the work stream. | STATE.md "Security incident"; PLAN.md version 5; EVIDENCE.md residual risk. | Rotate all exposed passwords at end of stream; do not repeat the unsafe dry-run command. |

### Scope and non-findings

- Reviewed:
  - EXECUTION.md Slice B contract, bounds, credential handling, gates and stop conditions.
  - EVIDENCE.md Slice B section and all evidence/slice-b-* files.
  - PLAN.md Slice B pass condition and out-of-bounds list.
  - supabase/migrations/00034_legal_name_confirmation.sql and 00035_executed_pack.sql (schema-only changes, no data manipulation).
- Checked and ruled out:
  - Implementation HEAD remains 1b48d35; no tracked source files in website/src, website/tests, engine/src, supabase, deployment configuration, or .env.local changed during Slice B. Sandbox commit 37efd7d changed only sprint docs and evidence files (14 files, 827 insertions, 27 deletions).
  - Backup is non-empty (424577 bytes), mode 0600, hash matches, and pg_restore --list via PostgreSQL 17.12 docker image shows table data for horses, DSLs, sales and checkout_sessions.
  - Cloud postflight matches expected: schema 00035, 6 horses, 4 parties, 5 roles, 1 DSL, 1 published DSL, 0 sales, 0 checkouts, Mulan 5.00 listed / 5.00 remaining.
  - Migration dry-run listed only 00034 and 00035; final migration list shows both applied remotely.
  - No new sales, checkouts, auth users, content edits, seeds, local Supabase changes, Vercel project creation, or preview deployment occurred in this slice.
- Out of scope:
  - Slice C purchase fail-closed implementation.
  - Vercel project linking and preview deployment.
  - Password rotation (deferred to end of stream).

### Decision

- [x] PASS — execution (or the next slice) may begin.
- [ ] WARN — may begin only with the named conditions.
- [ ] FAIL — do not proceed on this implementation.

### Conditions before next slice

1. Owner accepts this same-chat audit deviation, or re-runs the audit in a separate Owner-operated chat.
2. Owner maintains the deferred password rotation obligation for end-of-stream.

### Evidence required before a new verdict

None.

### Auditor note

This review modifies only REVIEW.md. No application code, tests, migrations beyond the two approved cloud migrations, cloud data, or deployment state were changed during this audit. All gates were re-run from the roots specified in EXECUTION.md and produced the required results. The re-run cloud checks used the same PostgreSQL 17.12 docker image and the same mode-0600 password file as the Executor's evidence scripts; no password was printed.

Completed: The audit on Slice B of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (commit 37efd7d; cloud schema 00035) was run and PASS; Next: you are clear to start Slice C of 03-persistent-website.
---

## Round 5 — Sprint 03 Slice C audit

Review type: slice

Auditor harness/model: Codex desktop / GPT-5 (same harness as the Executor; this round was run in the current chat at the Owner's request, deviating from CAST.md's separate Owner-operated auditor chat).

Cast (CAST.md): Manual independent review is selected. See CAST.md:17-20 and CAST.md:51-59. Deviation: this audit was not run in a separate chat.

Reviewed plan version/commit: PLAN.md version 6 (2026-12-01) at sandbox commit edc4c50 (sprint record).

Reviewed implementation commit: purchase-journey-visual / origin/dsl-sidequest at 8240828f34bd06805bedf895b6c3d0e8e35ea509.

Reviewed preview deployment: dpl_CLg6xKSyDbZ971KLmra6DPaskYaq, project evolution-3-0-preview (prj_3lYMiftdJZ1uE5aY8NdWMmBz8iPq).

Slice contract audited: Sprint 03 Slice C — Persistent preview and public reads (PLAN.md and EXECUTION.md).

Verdict: PASS — all Slice C gates passed, the preview is fail-closed, public reads work from the cloud pilot, and evidence artifacts are present. The audit was not independently separated from execution; see Findings.

### Gates re-run

| Gate | Command | Result this run | Matches EVIDENCE.md? |
|---|---|---|---|
| Sprint governance | cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 03-persistent-website | PASS — all Slice C evidence artifacts present and non-empty | Yes |
| Implementation worktree | cd /home/evo/evolution/engine_v2/website && git rev-parse HEAD && git status --short && git diff --check | HEAD 8240828; only untracked evidence/banner/*.pdf and website/.impeccable/; diff check EXIT 0 | Yes |
| Disabled tests | cd /home/evo/evolution/engine_v2/website && pnpm -C website test -- purchase-disabled | EXIT 0 — 12 files, 96 tests passed | Yes |
| Full verification | cd /home/evo/evolution/engine_v2/website && pnpm verify | EXIT 0 — engine 439 passed / 1 skipped; website 96 passed; both builds passed | Yes |
| Preview public reads | bash evidence/slice-c-preview-proof.sh | / 200, /marketplace 200, /marketplace/mulan-the-brave 200, /invest 200; Mulan content present; buy control absent; no localhost references | Yes |
| Vercel deployment target | vercel inspect dpl_CLg6xKSyDbZ971KLmra6DPaskYaq | id, url, target=preview, readyState=READY | Yes |
| Vercel project protection | vercel project protection evolution-3-0-preview | projectId prj_3lYMiftdJZ1uE5aY8NdWMmBz8iPq, name evolution-3-0-preview, ssoProtection=null | Yes |
| Preview env names | vercel env ls preview | WEBSITE_BUY_ENABLED, WEBSITE_R2_PUBLIC_URL, WEBSITE_SUPABASE_ANON_KEY, WEBSITE_SUPABASE_URL in Preview scope; WEBSITE_ENGINE_URL and WEBSITE_PREVIEW_STACK absent | Yes |
| Purchase route probes | bash evidence/slice-c-route-probes.sh | POST/GET to /api/purchase/quote, /documents, /identity, /checkout all returned 503 with locked JSON | Yes |
| Browser fail-closed proof | bash evidence/slice-c-browser-proof.sh | data-purchase-state="disabled"; network filter: "No requests captured"; HAR saved with 22 requests | Yes |
| HAR independent inspection | jq URLs from fresh HAR | no /api/purchase/ requests found | Yes (new HAR file produced by this run) |

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Process note (non-blocking) | This Slice C audit was performed in the same chat/model as the Executor, not in a separate Owner-operated chat as CAST.md:12 and CAST.md:17-20 require. The Owner explicitly requested the audit in this chat, so the evidence was re-run fresh and is valid, but the independent separation safeguard was not observed. | CAST.md:12, CAST.md:17-20; Owner message requesting audit in current chat. | If strict cast separation is required, re-run this exact audit in a separate Owner-operated chat and replace this round. Otherwise, update CAST.md to reflect the actual harness arrangement for this run and accept this PASS. |
| Security note (non-blocking, Owner-accepted) | The database password was exposed in an earlier `supabase db dump --linked --dry-run` on 2026-12-01. Slice C proceeded under Owner-accepted deferred rotation. Rotation must occur at the end of the work stream. | STATE.md "Security incident"; PLAN.md version 5/v6; EVIDENCE.md residual risk. | Rotate all exposed passwords at end of stream; do not repeat the unsafe dry-run command. |
| Platform note (non-blocking, informational) | Vercel deployment JSON shows build/runtime Node 22.x, while platform middleware runtime is nodejs24.x. This is a platform-level caveat, not a Slice C functional failure. | evidence/slice-c-deployment.json build output. | No action required for Slice C; monitor for future runtime compatibility. |

### Scope and non-findings

- Reviewed:
  - EXECUTION.md Slice C contract, bounds, gates and stop conditions.
  - EVIDENCE.md Slice C section and all evidence/slice-c-* files.
  - PLAN.md Slice C pass condition and out-of-bounds list.
  - Source files changed in commit 8240828: website/src/lib/purchaseAvailability.ts, website/src/app/marketplace/[slug]/invest/page.tsx, website/src/app/api/purchase/checkout/route.ts, website/src/app/api/purchase/documents/route.ts, website/src/app/api/purchase/identity/route.ts, website/src/app/api/purchase/quote/route.ts, website/src/lib/engineClient.ts, website/tests/purchase-disabled.test.ts.
- Checked and ruled out:
  - Implementation commit 8240828 changed only the eight allowed paths (8 files, 148 insertions, 2 deletions). git show --stat confirms.
  - No tracked modifications in engine/src, supabase, deployment configuration, or .env.local.
  - No service-role key or Stripe secret in website/src or website/.env.example.
  - The purchase availability guard is checked before auth resolution and before mounting PurchaseJourney in the invest page.
  - All five purchase route handlers check isPurchaseEnabled() before request parsing, auth resolution, or engine access.
  - Preview env contains exactly WEBSITE_SUPABASE_URL, WEBSITE_SUPABASE_ANON_KEY, WEBSITE_R2_PUBLIC_URL, WEBSITE_BUY_ENABLED=false in Preview scope; WEBSITE_ENGINE_URL and WEBSITE_PREVIEW_STACK are absent.
  - Vercel project target is preview, not production; no production alias created; ssoProtection is null (publicly readable).
  - No new sales, checkouts, cloud data writes, auth-user creation, content edits, or DNS changes occurred in this slice.
- Out of scope:
  - Slice D real sessions, cookies and RLS proof.
  - Slice E rollback execution against a live deployment.
  - Password rotation (deferred to end of stream).

### Decision

- [x] PASS — execution (or the next slice) may begin.
- [ ] WARN — may begin only with the named conditions.
- [ ] FAIL — do not proceed on this implementation.

### Conditions before next slice

1. Owner accepts this same-chat audit deviation, or re-runs the audit in a separate Owner-operated chat.
2. Owner maintains the deferred password rotation obligation for end-of-stream.

### Evidence required before a new verdict

None.

### Auditor note

This review modifies only REVIEW.md. No application code, tests, migrations beyond the already-approved 00034/00035, cloud data, or deployment state were changed during this audit. All gates were re-run from the roots specified in EXECUTION.md and produced the required results. Browser/HAR evidence was freshly captured in this run and independently inspected for /api/purchase/ requests; none were found.

Completed: The audit on Slice C of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (commit 8240828, deployment dpl_CLg6xKSyDbZ971KLmra6DPaskYaq) was run and PASS; Next: you are clear to start Slice D of 03-persistent-website.
---

## Round 6 — Sprint 03 Slice D audit

Review type: slice

Auditor harness/model: Codex desktop / GPT-5 (same harness as the Executor; this round was run in the current chat at the Owner's request, deviating from CAST.md's separate Owner-operated auditor chat).

Cast (CAST.md): Manual independent review is selected. See CAST.md:17-20 and CAST.md:51-59. Deviation: this audit was not run in a separate chat.

Reviewed plan version/commit: PLAN.md version 7 (2026-12-01) at sandbox commit 492f4af (sprint record).

Reviewed implementation commit: purchase-journey-visual / origin/dsl-sidequest at 1a34b7866b69d9d841fc843a8b9c9e86e040d5fd.

Reviewed preview deployment: dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj, project evolution-3-0-preview (prj_3lYMiftdJZ1uE5aY8NdWMmBz8iPq).

Slice contract audited: Sprint 03 Slice D — Real sessions, cookies and RLS proof (PLAN.md and EXECUTION.md).

Verdict: PASS — all Slice D gates passed, real cloud sessions and RLS are proven, and evidence artifacts match this run. The audit was not independently separated from execution; see Findings.

### Gates re-run

| Gate | Command | Result this run | Matches EVIDENCE.md? |
|---|---|---|---|
| Sprint governance | cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 03-persistent-website | PASS — all Slice D evidence artifacts present and non-empty | Yes |
| Implementation worktree | cd /home/evo/evolution/engine_v2/website && git rev-parse HEAD && git status --short && git diff --check | HEAD 1a34b78; only untracked evidence/banner/*.pdf and website/.impeccable/; diff check EXIT 0 | Yes |
| Auth/cookie tests | cd /home/evo/evolution/engine_v2/website && pnpm -C website test -- auth-entry auth-cookie-security | EXIT 0 — 13 files, 99 tests passed | Yes |
| Full verification | cd /home/evo/evolution/engine_v2/website && pnpm verify | EXIT 0 — engine 439 passed / 1 skipped; website 99 passed; both builds passed | Yes |
| Public regression | bash evidence/slice-d-public-regression.sh | / 200, /marketplace 200, /marketplace/mulan-the-brave 200, /login 200; Mulan content present; no localhost references | Yes |
| RLS probes | bash evidence/slice-d-rls-probes.sh | own status=200 rows=1; cross-user status=200 rows=0; anonymous-private status=200 rows=0; public-dsl status=200 rows=1 | Yes |
| Browser session and reload | bash evidence/slice-d-browser-session.sh | login_url and refresh_url both contain /mystable; 1 cookie before and after; cookie name sb-sjzhbssggonojtodcuzb-auth-token with httpOnly=true, secure=true, path=/, sameSite=Lax | Yes |
| Cookie metadata match | diff evidence/slice-d-cookie-metadata.json evidence/slice-d-cookie-metadata-refresh.json | identical SHA-256 d15b2a2f3e806bc1269dc7f02f654f64975309f12f9a01fe94498988cabcbc6e | Yes |
| Vercel deployment target | vercel inspect dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj | id dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj, url evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app, target=preview, readyState=READY | Yes |
| Secret/service-role scan | rg -n 'evo_access_token|service_role|SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' website/src website/.env.example | EXIT 1 — zero matches | Yes |

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Process note (non-blocking) | This Slice D audit was performed in the same chat/model as the Executor, not in a separate Owner-operated chat as CAST.md:12 and CAST.md:17-20 require. The Owner explicitly requested the audit in this chat, so the evidence was re-run fresh and is valid, but the independent separation safeguard was not observed. | CAST.md:12, CAST.md:17-20; Owner message requesting audit in current chat. | If strict cast separation is required, re-run this exact audit in a separate Owner-operated chat and replace this round. Otherwise, update CAST.md to reflect the actual harness arrangement for this run and accept this PASS. |
| Security note (non-blocking, Owner-accepted) | The database password and two test-identity passwords were exposed only within mode-0600 credential files. The earlier `supabase db dump --linked --dry-run` on 2026-12-01 exposed the database password; rotation is mandatory at end-of-stream. | STATE.md "Security incident"; PLAN.md version 5/v7; EVIDENCE.md residual risk. | Rotate all exposed passwords (database and test identities) at end of stream; do not repeat the unsafe dry-run command. |
| Platform note (non-blocking, informational) | Vercel deployment JSON shows build/runtime Node 22.x, while platform middleware runtime is nodejs24.x. This is the previously accepted platform caveat. | evidence/slice-d-deployment.json build output. | No action required for Slice D; monitor for future runtime compatibility. |

### Scope and non-findings

- Reviewed:
  - EXECUTION.md Slice D contract, bounds, gates and stop conditions.
  - EVIDENCE.md Slice D section and all evidence/slice-d-* files.
  - PLAN.md Slice D pass condition and out-of-bounds list.
  - Source files changed in commit 1a34b78: website/src/utils/supabase/cookieOptions.ts, website/src/utils/supabase/middleware.ts, website/src/utils/supabase/server.ts, website/tests/auth-cookie-security.test.ts.
- Checked and ruled out:
  - Implementation commit 1a34b78 changed only the four allowed paths (4 files, 69 insertions, 3 deletions). git show --stat confirms.
  - No tracked modifications in engine/src, supabase, deployment configuration, or .env.local.
  - No service-role key (SUPABASE_SERVICE_ROLE_KEY) or Stripe secret (STRIPE_SECRET_KEY) in website/src or website/.env.example; no evo_access_token reads in website/src.
  - Cloud Auth site_url set to final preview origin; uri_allow_list includes preview origin, localhost:3000 and 127.0.0.1:3000; external_email_enabled true; external_google_enabled false.
  - Exactly two Auth users exist in the cloud project, both Sprint 03 test identities; evidence shows total_auth_users=2.
  - RLS matrix passes: own row visible (1 row), cross-user row invisible (0 rows), anonymous private rows invisible (0 rows), public Mulan DSL visible (1 row).
  - Browser login through preview /login form redirected to /mystable; reload stayed at /mystable; cookie metadata is identical before and after reload and contains one HttpOnly, Secure, Path=/, SameSite=Lax Supabase auth cookie.
  - Public pages remain 200 with no localhost references after auth changes.
  - No new sales, checkouts, content edits, engine hosting, production alias, DNS or unrelated auth-user changes occurred in this slice.
- Out of scope:
  - Slice E rollback execution and Sprint closure.
  - Password rotation (deferred to end of stream).

### Decision

- [x] PASS — execution (or the next slice) may begin.
- [ ] WARN — may begin only with the named conditions.
- [ ] FAIL — do not proceed on this implementation.

### Conditions before next slice

1. Owner accepts this same-chat audit deviation, or re-runs the audit in a separate Owner-operated chat.
2. Owner maintains the deferred password rotation obligation for end-of-stream (database + test identities).

### Evidence required before a new verdict

None.

### Auditor note

This review modifies only REVIEW.md. No application code, tests, migrations beyond the already-approved 00034/00035, cloud data, or deployment state were changed during this audit. All gates were re-run from the roots specified in EXECUTION.md and produced the required results. The browser session walk used the live preview form, real test-identity credentials, and saved only cookie metadata (no values); RLS probes used the cloud publishable key and real user JWTs.

Completed: The audit on Slice D of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (commit 1a34b78, deployment dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj) was run and PASS; Next: you are clear to start Slice E of 03-persistent-website.
---

## Round 7 — Sprint 03 Slice E / Sprint closure audit

Review type: slice (closure)

Auditor harness/model: Codex desktop / GPT-5 (same harness as the Executor; this round was run in the current chat at the Owner's request, deviating from CAST.md's separate Owner-operated auditor chat).

Cast (CAST.md): Manual independent review is selected. See CAST.md:17-20 and CAST.md:51-59. Deviation: this audit was not run in a separate chat.

Reviewed plan version/commit: PLAN.md version 8 (2026-12-01) at sandbox commit 7d98320 (sprint closure record).

Reviewed implementation commit: purchase-journey-visual / origin/dsl-sidequest at 1a34b7866b69d9d841fc843a8b9c9e86e040d5fd.

Reviewed preview deployment: current audited deployment dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj restored on dedicated alias evolution-3-0-preview-rollback.vercel.app.

Slice contract audited: Sprint 03 Slice E — Rollback exercise and Sprint closure (PLAN.md and EXECUTION.md).

Verdict: PASS — all Slice E gates passed, the preview alias rolled back and restored, local development remained independent, and the cloud data guard is unchanged. Sprint 03 is ready for Owner closure acceptance. The audit was not independently separated from execution; see Findings.

### Gates re-run

| Gate | Command | Result this run | Matches EVIDENCE.md? |
|---|---|---|---|
| Sprint governance | cd /home/evo/sandbox/mvp && just -f sessions/sprints/justfile check-sprint 03-persistent-website | PASS — all slice evidence artifacts present and non-empty | Yes |
| Implementation worktree | cd /home/evo/evolution/engine_v2/website && git rev-parse HEAD && git status --short && git diff --check | HEAD 1a34b78; only untracked evidence/banner/*.pdf and website/.impeccable/; diff check EXIT 0 | Yes |
| Full verification | cd /home/evo/evolution/engine_v2/website && pnpm verify | EXIT 0 — engine 439 passed / 1 skipped; website 99 passed; both builds passed | Yes |
| Preview alias rollback | bash evidence/slice-e-preview-rollback.sh | alias current-before / 200, /marketplace 200, /marketplace/mulan-the-brave 200; alias previous / 200, /marketplace 200, /marketplace/mulan-the-brave 200; alias current-restored / 200, /marketplace 200, /marketplace/mulan-the-brave 200; CURRENT_RESTORED=dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj | Yes |
| Local env unchanged | cat evidence/slice-e-rollback.log | env_mtime_before equals env_mtime_after and env_sha256_before equals env_sha256_after | Yes |
| Cloud data guard | bash evidence/slice-e-cloud-guard.sh | 00035 6 4 5 1 1 0 0 5.00 5.00 2 2 | Yes |

### Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Process note (non-blocking) | This Slice E closure audit was performed in the same chat/model as the Executor, not in a separate Owner-operated chat as CAST.md:12 and CAST.md:17-20 require. The Owner explicitly requested the audit in this chat, so the evidence was re-run fresh and is valid, but the independent separation safeguard was not observed. | CAST.md:12, CAST.md:17-20; Owner message requesting audit in current chat. | If strict cast separation is required, re-run this exact audit in a separate Owner-operated chat and replace this round. Otherwise, update CAST.md to reflect the actual harness arrangement for this run and accept this PASS / closure. |
| Security note (non-blocking, Owner-accepted) | The database password and two test-identity passwords remain exposed in mode-0600 credential files and must be rotated at the end of the work stream. The unsafe `supabase db dump --linked --dry-run` command was not repeated. | STATE.md "Security incident"; PLAN.md versions 5-8; EVIDENCE.md residual risk. | Rotate all exposed passwords at end of stream; do not repeat the unsafe dry-run command. |
| Platform note (non-blocking, informational) | Vercel deployment JSON shows build/runtime Node 22.x, while platform middleware runtime is nodejs24.x. This is the previously accepted platform caveat. | evidence/slice-d-deployment.json and evidence/slice-e-current-deployment.json build output. | No action required for Sprint 03; monitor for future runtime compatibility. |

### Scope and non-findings

- Reviewed:
  - EXECUTION.md Slice E contract, bounds, gates and stop conditions.
  - EVIDENCE.md Slice E section and all evidence/slice-e-* files.
  - PLAN.md Slice E pass condition and out-of-bounds list.
  - Closure records: STATE.md, CONTINUE.md, LAUNCH-DOD.md Sprint 3 section.
- Checked and ruled out:
  - Implementation commit remains 1a34b78; no new tracked source changes in this slice. Sandbox closure commits dfe885a, b2c4ee3, b7c9c5a, 7d98320 changed only sprint docs and evidence files.
  - Preview alias rollback moved from current dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj to previous dpl_CLg6xKSyDbZ971KLmra6DPaskYaq and back; all public checks 200 with Mulan content and no localhost references.
  - Final alias assignment points to current audited deployment on evolution-3-0-preview-rollback.vercel.app; production aliases (evolutionstables.nz, www.evolutionstables.nz, evolution-3-0.vercel.app) remained unchanged and point to the production project, not the preview project.
  - Cloud data guard after rollback remains at schema 00035, 6 horses, 4 parties, 5 party roles, 1 DSL, 1 published DSL, 0 sales, 0 checkouts, Mulan 5.00 listed / 5.00 remaining, 2 Auth users, 2 account rows.
  - Local development evidence shows `.env.local` SHA-256 and mtime unchanged; `just verify-db` passes at local schema 00035.
  - No new sales, checkouts, content edits, engine hosting, production alias changes, DNS changes or unrelated Auth-user mutations occurred in this slice.
- Out of scope:
  - Password rotation (deferred to end of work stream).
  - Future Sprint 04 purchase enablement and engine hosting.

### Sprint 03 closure assessment

All five slices have been executed and audited:
- Slice A (environment/rollback contract) — Round 3 PASS.
- Slice B (cloud schema migration) — Round 4 PASS.
- Slice C (persistent preview / fail-closed purchase) — Round 5 PASS.
- Slice D (real sessions / cookies / RLS) — Round 6 PASS.
- Slice E (rollback exercise / Sprint closure) — this Round 7 PASS.

The LAUNCH-DOD B exit gate for Sprint 03 is satisfied: a preview deployment proves public reads, login/session cookies, RLS visibility, private-row denial and rollback using the accepted cloud project. Preview buying remains fail-closed. Production money-path work remains untouched.

### Decision

- [x] PASS — Sprint 03 may be marked COMPLETE and the Owner may accept the sprint exit.
- [ ] WARN — may begin only with the named conditions.
- [ ] FAIL — do not proceed on this implementation.

### Conditions before marking Sprint 03 complete

1. Owner accepts this same-chat audit deviation, or re-runs the audit in a separate Owner-operated chat.
2. Owner maintains the deferred password rotation obligation for end-of-stream.

### Evidence required before a new verdict

None.

### Auditor note

This review modifies only REVIEW.md. No application code, tests, migrations beyond the already-approved 00034/00035, cloud data, or deployment state were changed during this audit. All gates were re-run from the roots specified in EXECUTION.md and produced the required results. The preview alias rollback was re-executed in this run and the cloud guard was re-run after the rollback.

Completed: The audit on Slice E of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (restored current preview dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj) was run and PASS; Sprint 03 closure is recommended for Owner acceptance.
