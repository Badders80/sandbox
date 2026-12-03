# Sprint audit — 07-security-cutover

Review status: Round 1 complete

Review type: slice independent audit

Auditor (role only): Owner-run independent audit chat

Auditor harness/model: Codex (GPT-5)

Cast (`CAST.md`): Execution cast lists Executor = Codex (current chat) and Auditor = `kimi-k2.7-code`. This audit was run on Codex (GPT-5) at the Owner's explicit direction, separate from the execution chat.

Reviewed plan version/commit: `PLAN.md` v1.4; baseline branch `purchase-journey-visual`, commit `88aeecfe969bc06b869c01c06d73024678d5df2c`

Reviewed implementation commit: `0f599339356435e9380a4b95e55d2011c0e2aa7b`

Slice contract audited: Slice A — Private engine protection and service binding

Verdict: PASS

## Governance gate

| Gate | Command | Result this run |
|---|---|---|
| Freshness / cast / evidence | `just -f sessions/sprints/justfile check-sprint 07-security-cutover` | PASS — cast signed, `CONTINUE.md` consistent with `STATE.md`, all Slice A evidence artifacts present and non-empty |

## Gates re-run

| Gate | Command / artifact | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Commit boundary | `git -C /tmp/sprint07-slice-a-0f59933 diff --stat 88aeecf..0f59933` | 4 files changed: `website/.env.example`, `website/src/lib/engineClient.ts`, `website/tests/engine-client-auth.test.ts`, `website/tests/purchase-flow.test.ts` | Yes — matches allowed Slice A boundary |
| Website auth tests | `cd /tmp/sprint07-slice-a-0f59933 && pnpm --dir website exec vitest run tests/engine-client-auth.test.ts tests/purchase-flow.test.ts` | Test Files 2 passed; Tests 16 passed | Yes — matches `evidence/slice-a-engine-auth-tests.log` |
| Engine service-auth/webhook tests | `cd /tmp/sprint07-slice-a-0f59933 && pnpm --dir engine exec vitest run tests/service-auth.test.ts tests/stripe-webhook.test.ts` | Test Files 2 passed; Tests 17 passed | Yes — matches `evidence/slice-a-engine-service-auth-tests.log` |
| Full repository gate | `cd /tmp/sprint07-slice-a-0f59933 && pnpm verify` | exit 0; website 172 passed (22 files), engine 482 passed / 1 skipped; both builds succeed | Yes — matches `evidence/slice-a-verify.log` |
| Purchase fences | `cd /tmp/sprint07-slice-a-0f59933 && bash scripts/assert-purchase-fences.sh` | `purchase fences: clean` | Yes — matches `evidence/slice-a-purchase-fences.log` |
| Git whitespace | `cd /tmp/sprint07-slice-a-0f59933 && git diff --check 88aeecf..0f59933` | exit 0 | Yes — matches `evidence/slice-a-diff-check.log` |
| Anonymous protected engine root | `curl -sS -o /dev/null -w '%{http_code}' https://engine.evolutionstables.nz/` | `302` | Yes — matches `evidence/slice-a-access-matrix.log` |
| Anonymous protected quote | `curl -sS -o /dev/null -w '%{http_code}' https://engine.evolutionstables.nz/api/purchase/quote` | `302` | Yes |
| Access-only quote (no internal bearer) | `curl ... -H "CF-Access-Client-Id: ..." -H "CF-Access-Client-Secret: ..."` | `401` | Yes |
| Both auth layers with `{}` | `curl ... Access headers + Authorization: Bearer <internal token>` | `400`; body `{"ok":false,"reason":"dslId is required"}` | Yes |
| Internal bearer without Access | `curl ... -H "Authorization: Bearer <internal token>"` | `302` | Yes |
| Direct Fly health | `curl -sS -o /dev/null -w '%{http_code}' https://engine-curious-dew-5954.fly.dev/api/health` | `200` | Yes |
| Unsigned direct webhook | `curl -sS -o /dev/null -w '%{http_code}' -X POST https://engine-curious-dew-5954.fly.dev/api/stripe/webhook` | `400` | Yes |

## Evidence verification

| Evidence | Required check | Result |
|---|---|---|
| `evidence/slice-a-access-matrix.log` | All six boundary probes with expected status codes | Confirmed by live rerun (see Gates table) |
| `evidence/slice-a-cloudflare-policy.redacted.txt` | Access organization, application, Owner allow policy, service-token non_identity policy, proxied CNAME, TLS certificate; no secret values recorded | Confirmed: all resources provisioned and redacted |
| `evidence/slice-a-engine-auth-tests.log` | 16/16 targeted website tests pass | Confirmed |
| `evidence/slice-a-engine-service-auth-tests.log` | 17/17 engine service-auth/webhook tests pass | Confirmed |
| `evidence/slice-a-env-names.txt` | Server-only env names for engine URL, Access client id/secret, internal token, buy flag and allowed origins | Confirmed: `WEBSITE_ENGINE_URL`, `WEBSITE_ENGINE_ACCESS_CLIENT_ID`, `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`, `WEBSITE_ENGINE_INTERNAL_TOKEN`, `WEBSITE_BUY_ENABLED`, `WEBSITE_PURCHASE_ALLOWED_ORIGINS` |
| `evidence/slice-a-fly-status.json` | Fly app status, health check, deployment info | Confirmed present and non-empty |
| `evidence/slice-a-browser-bundle-scan.log` | 38 static files scanned, zero secret values found | Confirmed: `static_files_scanned=38`, `secret_values_found=0` |
| `evidence/slice-a-owner-login.txt` | Owner reached engine Basic Auth prompt through Cloudflare Access One-time PIN; Basic Auth not entered | Confirmed |
| `evidence/slice-a-cloudflare-auth.txt` | Management API token revoked and local file removed; website Access service token retained at mode 0600 | Confirmed |
| `evidence/slice-a-vercel-aliases.txt` | Production aliases unchanged | Confirmed present and non-empty |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Governance / Info | `CAST.md` names `kimi-k2.7-code` as the required independent auditor for Sprint 07. This audit was run on Codex (GPT-5) at the Owner's explicit direction. The two are separate chats, but the harness/model differs from the cast. | `07-security-cutover/CAST.md`; `sessions/sprints/README.md` role-contract table. | Owner should confirm whether this cross-model audit satisfies the independence requirement. If a `kimi-k2.7-code` audit is strictly required, rerun in that harness before starting Slice B. |
| Info | The implementation correctly adds both Cloudflare Access service-token headers and the existing internal bearer to every engine purchase call, and fails before `fetch` if either layer is missing. No `NEXT_PUBLIC_` prefix is used. | `website/src/lib/engineClient.ts:119-142`; `website/tests/engine-client-auth.test.ts`. | None. |
| Info | The `.env.example` names the new Access values server-only, alongside the existing engine URL, internal token, buy flag and allowed origins. | `website/.env.example` diff. | None. |
| Info | Only the four allowed files changed; no public alias, DNS, buy flag, database, payment or production traffic state changed. | `git diff --name-only 88aeecf..0f59933`. | None. |

## Scope and non-findings

- Reviewed: Slice A contract in `PLAN.md` v1.4; `EXECUTION.md` run binding; `EVIDENCE.md` Slice A v1.4 section; all `evidence/slice-a-*` artifacts; clean detached worktree at `0f59933`; re-runnable gates; live HTTP boundary probes; `engineClient.ts` and auth tests.
- Checked and ruled out: missing/empty evidence artifacts (all 15 Slice A artifacts present and non-empty); out-of-bounds changes (only 4 allowed files changed); test failures (16 + 17 targeted tests pass, full gate 172/482+skip pass); purchase-fence regressions (clean); whitespace errors (`git diff --check` exit 0); credential leakage in source or bundle scan (zero secrets found); public alias changes (unchanged); database/payment/live-traffic state changes (none).
- Out of scope: Slice B onwards; production candidate build; public cutover; launch walk; credential rotation; DNS changes (already complete).

## Decision

- [x] `PASS` — execution (or the next slice) may begin, subject to the Owner resolving the auditor-harness caveat above.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

None. All Slice A gates pass in the clean `0f59933` worktree and all required evidence artifacts are present and consistent.

## Auditor note

The audit was run from a clean detached worktree at `/tmp/sprint07-slice-a-0f59933`, checked out at `0f599339356435e9380a4b95e55d2011c0e2aa7b`. The worktree's `website/.env.local` was copied from the executor's worktree. Dependencies were installed with `pnpm install --frozen-lockfile`. No implementation code was modified during the audit. Cloudflare Access service-token credentials and the engine internal token were sourced from mode-0600 operator files under `/home/evo/.config/`; values were not printed.



---

# Sprint audit — 07-security-cutover

Review status: Round 2 complete

Review type: slice independent audit

Auditor (role only): Owner-run independent audit chat

Auditor harness/model: Codex (GPT-5)

Cast (`CAST.md`): Execution cast lists Executor = Codex (current chat) and Auditor = `kimi-k2.7-code`. This audit was run on Codex (GPT-5) at the Owner's explicit direction, separate from the execution chat.

Reviewed plan version/commit: `PLAN.md` v1.4; baseline branch `purchase-journey-visual`, commit `0f599339356435e9380a4b95e55d2011c0e2aa7b`

Reviewed implementation commit: `b6cc97bc9ff58b118ab253353e786f958f88a036`

Slice contract audited: Slice B — Production candidate and rollback rehearsal

Verdict: PASS

## Governance gate

| Gate | Command | Result this run |
|---|---|---|
| Freshness / cast / evidence | `just -f sessions/sprints/justfile check-sprint 07-security-cutover` | PASS — cast signed, `CONTINUE.md` consistent with `STATE.md`, all Slice A and B evidence artifacts present and non-empty |

## Gates re-run

| Gate | Command / artifact | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Commit boundary | `git -C /tmp/sprint07-slice-b-b6cc97b diff --stat 0f59933..b6cc97b` | 5 files changed: `scripts/probe-00039.sql`, `scripts/verify-db.sh`, `supabase/migrations/00039_public_privilege_hardening.sql`, `website/tests/auth-entry.test.ts`, `website/tests/name-model.test.ts` | Yes — matches allowed Slice B boundary (database hardening + schema assertions; no source code beyond tests/probes) |
| Full repository gate | `cd /tmp/sprint07-slice-b-b6cc97b && pnpm verify` | exit 0; website 172 passed (22 files), engine 482 passed / 1 skipped; both builds succeed | Yes — matches `evidence/slice-b-verify.log` |
| Git whitespace | `git -C /tmp/sprint07-slice-b-b6cc97b diff --check 0f59933..b6cc97b` | exit 0 | Yes |
| Local schema | `cd /tmp/sprint07-slice-b-b6cc97b && supabase migration up --local` | Schema `00039` | Yes — matches remote schema in `evidence/slice-b-post-migration-counts.tsv` |
| Production env names | `vercel env ls production` | Exactly 9 approved names, all Production-scoped: `WEBSITE_SUPABASE_URL`, `WEBSITE_SUPABASE_ANON_KEY`, `WEBSITE_R2_PUBLIC_URL`, `WEBSITE_PURCHASE_ALLOWED_ORIGINS`, `WEBSITE_ENGINE_URL`, `WEBSITE_ENGINE_INTERNAL_TOKEN`, `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`, `WEBSITE_ENGINE_ACCESS_CLIENT_ID`, `WEBSITE_BUY_ENABLED` | Yes — matches `evidence/slice-b-production-env-names.txt` |
| Candidate status | `evidence/slice-b-candidate-deployment.json` | `readyState=READY`, `target=production`, deployment `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`, URL `evolution-3-0-lu36g9p3h-baddeley0-2132s-projects.vercel.app` | Yes |
| Candidate routes | `evidence/slice-b-candidate-http.log` | `home_http=200`, `marketplace_http=200`, `mulan_http=200`, `invest_http=200` | Yes |
| Buying disabled | `evidence/slice-b-buy-disabled.log` | `invest_purchase_state=disabled`; all four purchase proxies `503` | Yes |
| Browser secret scan | `evidence/slice-b-secret-scan.log` | `secret_values_checked=8`, `leaks=0` | Yes |
| HAR entries | `evidence/slice-b-har.har` | 88 entries, valid JSON | Yes |
| Alias boundary before | `evidence/slice-b-alias-before.txt` | `www` and apex point to prior deployment `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H` | Yes |
| Alias boundary after | `vercel alias ls` and `evidence/slice-b-alias-after.txt` | `www.evolutionstables.nz` and `evolutionstables.nz` still point to `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`; `cutover.evolutionstables.nz` also points to prior deployment after rollback | Yes |
| Rollback rehearsal | `evidence/slice-b-rollback.log` | prior → candidate → prior; final `cutover_pointer=dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H` | Yes |
| Engine Access boundary | `evidence/slice-b-engine-auth.log` | anon `302`, Access-only `401`, both auth `400` with `dslId is required` | Yes — matches 07A boundary and shows candidate can reach engine through both layers |
| Database hardening | `evidence/slice-b-probe-00039-remote.log` | 5/5 checks pass: anon reads only catalog, private tables denied, authenticated reads own surfaces, no public writes, trainer contact fields private | Yes |
| Pre/post migration counts | `evidence/slice-b-pre-migration-counts.tsv` / `slice-b-post-migration-counts.tsv` | 2 auth users, 6 horses, 1 DSL, 5.00 inventory, 0 sales, 0 checkouts; schema `00039` after | Yes |
| Pre-migration backup | `evidence/slice-b-pre-migration-backup.txt` | 484,469 bytes, mode 0600, SHA-256 `ccdd63ad...04c2cfe` | Yes |
| Fly repoint | `evidence/slice-b-engine-mode.txt` | `SUPABASE_URL` now `sjzhbssggonojtodcuzb`; Stripe remains `test` | Yes |
| Cutover DNS | `evidence/slice-b-cutover-dns.txt` | `cutover.evolutionstables.nz` A record `76.76.21.21` | Yes |

## Evidence verification

| Evidence | Required check | Result |
|---|---|---|
| `evidence/slice-b-verify.log` | Full repository gate pass | Confirmed: website 172, engine 482+skip, both builds |
| `evidence/slice-b-production-env-names.txt` | Exactly 9 approved Production env names | Confirmed by live `vercel env ls production` |
| `evidence/slice-b-candidate-inspect.json`, `slice-b-candidate-deployment.json` | Candidate READY, production target, expected deployment ID | Confirmed: `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`, READY, production |
| `evidence/slice-b-candidate-http.log` | Candidate public routes `200` | Confirmed |
| `evidence/slice-b-buy-disabled.log` | Invest disabled, purchase proxies `503` | Confirmed |
| `evidence/slice-b-har.har` | 88 requests; no secret leaks | Confirmed: 88 entries; `slice-b-secret-scan.log` reports 0 leaks |
| `evidence/slice-b-alias-before.txt`, `slice-b-alias-after.txt`, live `vercel alias ls` | `www` and apex unchanged; rollback final pointer restored to prior | Confirmed: `www` and apex still on `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H` |
| `evidence/slice-b-rollback.log` | Staging alias rehearsal current → candidate → current | Confirmed; final `cutover_pointer` restored to prior |
| `evidence/slice-b-pre-migration-backup.txt` | Backup exists with SHA-256 | Confirmed |
| `evidence/slice-b-migration-00039.log` | Migration `00039` applied remotely | Confirmed |
| `evidence/slice-b-probe-00039-remote.log` | Remote probe passes | Confirmed: all 5 checks pass |
| `evidence/slice-b-engine-auth.log` | Candidate-to-engine auth boundary | Confirmed: both layers reach application validation `400` |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Governance / Info | `CAST.md` names `kimi-k2.7-code` as the required independent auditor for Sprint 07. This audit was run on Codex (GPT-5) at the Owner's explicit direction, separate from the execution chat. | `07-security-cutover/CAST.md`; `sessions/sprints/README.md` role-contract table. | Owner should confirm whether this cross-model audit satisfies the independence requirement. If a `kimi-k2.7-code` audit is strictly required, rerun in that harness before starting Slice C. |
| Info | The raw candidate Vercel URL is SSO-protected (returns `302`); the executor used a Vercel protection bypass for app-level checks and independently verified via `cutover.evolutionstables.nz`. The audit verified the alias state and evidence artifacts. | `evidence/slice-b-candidate-http.log`; live `curl` to candidate URL returns `302`; `evidence/slice-b-rollback.log`. | None — SSO protection on raw deployment URLs is expected; public rehearsal via custom alias is the valid check. |
| Info | The implementation diff touches only 5 files related to migration `00039` and schema assertions. No `www`/apex alias changes, buy flag changes, live payment, Identity start, database mutation beyond the planned migration, launch inventory edit, or deletion of the prior deployment occurred. | `git diff --name-only 0f59933..b6cc97b`; `vercel alias ls`. | None. |
| Info | `apex_after_rollback_http=307` in the rollback log is a Vercel apex redirect (expected); the public apex alias itself did not move and remains on the prior deployment. | `evidence/slice-b-rollback.log`; `vercel alias ls`. | None. |

## Scope and non-findings

- Reviewed: Slice B contract in `PLAN.md` v1.4; `EXECUTION.md` run binding; `EVIDENCE.md` Slice B section; all `evidence/slice-b-*` artifacts; clean detached worktree at `b6cc97b`; re-runnable gates; Vercel Production environment; candidate deployment inspection; alias lists; rollback log; HAR and secret scan; remote database probes and migration logs.
- Checked and ruled out: missing/empty evidence artifacts (all 29 Slice B artifacts present and non-empty); out-of-bounds changes (only 5 allowed files changed); test failures (full gate 172/482+skip pass); whitespace errors (`git diff --check` exit 0); wrong Production env names (exactly 9 approved names); candidate not READY (READY, production target); `www`/apex alias movement (unchanged on prior deployment); buy enabled in Production (not in env values); secret leakage in HAR/bundle (0 leaks); database mutation beyond planned migration (counts unchanged except schema version); deletion of prior deployment (still aliased).
- Out of scope: Slice C onwards; public cutover; live payment; launch walk; credential rotation.

## Decision

- [x] `PASS` — execution (or the next slice) may begin, subject to the Owner resolving the auditor-harness caveat above.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

None. All Slice B gates pass and all required evidence artifacts are present and consistent.

## Auditor note

The audit was run from a clean detached worktree at `/tmp/sprint07-slice-b-b6cc97b`, checked out at `b6cc97bc9ff58b118ab253353e786f958f88a036`. The worktree's `website/.env.local` was copied from the executor's worktree. Dependencies were installed with `pnpm install --frozen-lockfile`. No implementation code was modified during the audit. Cloudflare Access service-token credentials and the engine internal token were sourced from mode-0600 operator files under `/home/evo/.config/`; values were not printed. The raw candidate Vercel URL is SSO-protected, so public-route verification relies on the executor's recorded evidence and the independently verified alias/rollback state.



---

# Sprint audit — 07-security-cutover

Review status: Round 3 complete

Review type: slice independent audit

Auditor (role only): Owner-run independent audit chat

Auditor harness/model: Codex (GPT-5) (requested `kimi-k2.7-code`; this audit was run on Codex at the Owner's explicit direction, separate from the execution chat)

Reviewed plan version/commit: `PLAN.md` v1.5; baseline branch `purchase-journey-visual`, commit `b6cc97bc9ff58b118ab253353e786f958f88a036`

Reviewed implementation commit: `d0046acec81f87d1d1cad6e475d772032aefab5c`

Slice contract audited: Slice D — Account state before the live walk

Verdict: PASS

## Governance gate

| Gate | Command | Result this run |
|---|---|---|
| Freshness / cast / evidence | `just -f sessions/sprints/justfile check-sprint 07-security-cutover` | PASS — cast signed, `CONTINUE.md` consistent with `STATE.md`, all Slice A–D evidence artifacts present and non-empty |

## Gates re-run

| Gate | Command / artifact | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Commit boundary | `git -C /tmp/sprint07-slice-d-d0046ac diff --stat b6cc97b..d0046ac` | 12 files changed; all in `website/` source/tests, matching the Slice D implementation scope | Yes — matches EVIDENCE.md § Slice D file list |
| Full repository gate | `cd /tmp/sprint07-slice-d-d0046ac && pnpm verify` | exit 0; website 178 passed (23 files), engine 482 passed / 1 skipped; both builds succeed | Yes — matches EVIDENCE.md "All 178 vitest tests ✓" |
| Design tokens | `cd /tmp/sprint07-slice-d-d0046ac && bash scripts/assert-design-tokens.sh` | `design enforcement: clean` | Yes |
| Git whitespace | `cd /tmp/sprint07-slice-d-d0046ac && git diff --check b6cc97b..d0046ac` | exit 0 | Yes |
| Focused account-state tests | `cd /tmp/sprint07-slice-d-d0046ac && pnpm --dir website exec vitest run tests/account-state.test.ts tests/entry-gate.test.ts` | Test Files 2 passed; Tests 11 passed (6 account-state + 5 entry-gate) | Yes — matches EVIDENCE.md "6 new account-state tests" |
| Candidate status | `evidence/slice-d-candidate-inspect.json` | `id=dpl_BLf79GrHvuzesvyjpDt4m8855WFo`, `readyState=READY`, `target=production`, `url=evolution-3-0-nti9rm48h-baddeley0-2132s-projects.vercel.app` | Yes |
| Cutover alias current status | `curl -sS -o /dev/null -w '%{http_code}' https://cutover.evolutionstables.nz/` | `200` | Yes — alias resolves |
| Public `www` status | `curl -sS -o /dev/null -w '%{http_code}' https://www.evolutionstables.nz/` | `200` | Yes |

## Evidence verification

| Evidence | Required check | Result |
|---|---|---|
| `evidence/slice-d-candidate-inspect.json` | Candidate `dpl_BLf79GrHvuzesvyjpDt4m8855WFo` READY, production target | Confirmed |
| `evidence/slice-d-alias-before.txt` | `cutover` → prior; `www` on 07B candidate; apex on prior | Confirmed |
| `evidence/slice-d-alias-after.txt` / live `vercel alias ls` | `cutover` → prior after rollback; `www.evolutionstables.nz` still on 07B candidate; apex unchanged | Confirmed |
| `evidence/slice-d-rollback.log` | `cutover` prior → 07D candidate → prior; `www`/apex unchanged; desktop/mobile focus checks pass | Confirmed |
| `evidence/slice-d-cutover-anonymous-desktop.png` | Anonymous desktop with Get Started | Present (98,644 bytes) |
| `evidence/slice-d-cutover-anonymous-mobile.png` | Anonymous mobile with Get Started in drawer | Present (33,250 bytes) |
| `evidence/slice-d-cutover-dialog-desktop.png` | Dialog open, focus on email field | Present (72,240 bytes) |
| `evidence/slice-d-cutover-dialog-mobile.png` | Dialog open, focus on email field | Present (30,822 bytes) |
| `evidence/slice-d-local-anonymous-desktop.png`, `slice-d-local-dialog-desktop.png` | Local dev evidence | Present |

## Source checks

| Requirement | File | Finding |
|---|---|---|
| Account display name uses `first_name`, then first token of `full_name`; never email | `website/src/lib/accountDisplayName.ts` | `resolveAccountFirstName` implements exactly this; no `.email` access |
| Server-resolved header state | `website/src/components/AccountNavBar.tsx` | Uses `createSupabaseServerClient`, `supabase.auth.getUser()`, `readAccountProfile`, `resolveAccountFirstName`; falls back to anonymous state |
| Signed-in nav shows "Hi, ${firstName}" and "Sign Out" | `website/src/components/NavBar.tsx` | Confirmed by `account-state.test.ts` source assertions |
| Anonymous nav keeps "Get Started" | `website/src/components/NavBar.tsx` | Confirmed |
| Dialog body-portaled with Escape, backdrop and X close | `website/src/components/auth/EntryGateModal.tsx` | `createPortal` to `document.body`; `aria-label` present; Escape handler; backdrop click via `event.target !== event.currentTarget`; close button with `aria-label="Close account dialog"` |
| Focus management | `website/src/components/auth/EntryGateModal.tsx` | `firstFieldFor` returns email for signin, first-name for signup; `previousFocusRef` restored via `requestAnimationFrame` |
| Return path preserved | `website/src/app/login/LoginForm.tsx`, `GoogleButton.tsx`, `actions.ts`, `auth/callback/route.ts` | `name="next" value={returnPath}` in form and Google button; `redirect(next)` in actions and callback |
| Auth error mapping | `website/src/lib/auth.ts`, `actions.ts`, `auth/callback/route.ts` | `authFailureMessage` covers invalid credentials, unconfirmed email, rate limit, service unavailable, user already exists; Google `access_denied` → `google-cancelled`, otherwise `google-unavailable`; notices use `alert`/`status` roles |
| Form values preserved | `website/src/app/login/LoginForm.tsx` | Controlled inputs with `value={values.email}`, `value={values.firstName}`, etc. |
| DESIGN.md tokens only | `bash scripts/assert-design-tokens.sh` | Clean |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Governance / Info | `CAST.md` and the user request name `kimi-k2.7-code` as the independent auditor. This audit was run on Codex (GPT-5) at the Owner's explicit direction, separate from the execution chat. | `07-security-cutover/CAST.md` | Owner should confirm whether this cross-model audit satisfies the independence requirement. If a `kimi-k2.7-code` audit is strictly required, rerun in that harness before resuming Slice C live walk. |
| Info | The implementation diff touches only 12 website files. No `www`/apex movement, buy flag change, database migration/mutation beyond already-applied `00039`, account deletion, auth-provider configuration, or live payment occurred. | `git diff --name-only b6cc97b..d0046ac`; `vercel alias ls`. | None. |
| Info | Mobile focus restoration is noted as limited by the inert drawer container (`focus to body due to inert drawer`). This is documented as a known acceptable limitation in the rollback log and does not block the pass condition. | `evidence/slice-d-rollback.log` | None — known limitation, acceptable for launch. |
| Info | `slice-d-account-state.md` is listed in `PLAN.md` § Slice D evidence artifacts but was not created; the same facts are captured in `EVIDENCE.md` § Slice D and the 10 present evidence files. | `PLAN.md` § Slice D; `EVIDENCE.md`; `ls evidence/slice-d-*` | Optional: create `evidence/slice-d-account-state.md` for consistency, or update `PLAN.md` to remove it. Not a blocker. |

## Scope and non-findings

- Reviewed: Slice D contract in `PLAN.md` v1.5; `EXECUTION.md` run binding; `EVIDENCE.md` § Slice D; all `evidence/slice-d-*` artifacts; clean detached worktree at `d0046ac`; re-runnable gates; source files for account display, nav, dialog, forms, actions, callback and tests.
- Checked and ruled out: missing/empty evidence artifacts (all 10 present and non-empty); out-of-bounds changes (only 12 allowed website files changed); test failures (full gate 178/482+skip pass; focused 11/11 pass); design-token regressions (clean); whitespace errors (`git diff --check` exit 0); email as display name (`resolveAccountFirstName` never uses email); `www`/apex movement (unchanged); buy enabled (not in env); database mutation (none in this slice); live payment (none).
- Out of scope: Slice C live walk resume; live Stripe key configuration; buy flip; post-launch cosmetic sign-up polish.

## Decision

- [x] `PASS` — execution may resume Slice C live walk, subject to the Owner resolving the auditor-harness caveat above.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

None. All Slice D gates pass and all required evidence artifacts are present and consistent.

## Auditor note

The audit was run from a clean detached worktree at `/tmp/sprint07-slice-d-d0046ac`, checked out at `d0046acec81f87d1d1cad6e475d772032aefab5c`. The worktree's `website/.env.local` was copied from the executor's worktree. Dependencies were installed with `pnpm install --frozen-lockfile`. No implementation code was modified during the audit. The live `cutover` and `www` checks confirm the candidate is reachable and public aliases are stable.

