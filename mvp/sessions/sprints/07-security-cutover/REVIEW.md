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

