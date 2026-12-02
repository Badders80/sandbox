# Sprint audit — 06-investor-entry

Review status: Round 1 complete

Review type: slice independent audit

Auditor (role only): Owner-run independent audit chat

Auditor harness/model: Codex (GPT-5)

Cast (`CAST.md`): Executor = Codex (GPT-5); Auditor = Owner-run independent audit chat

Reviewed plan version/commit: PLAN.md v0.6; baseline branch `purchase-journey-visual`, commit `4e244bf946de4e13126c00ac1d2b3f326684a7be`

Reviewed implementation commit: `4e244bf946de4e13126c00ac1d2b3f326684a7be`

Slice contract audited: Slice 0 — Legacy account recovery

Verdict: PASS

## Governance gate

| Gate | Command | Result this run |
|---|---|---|
| Freshness / cast / evidence | `just -f sessions/sprints/justfile check-sprint 06-investor-entry` | PASS — cast signed, CONTINUE.md consistent, all 10 evidence artifacts present and non-empty |

## Gates re-run

| Gate | Command / artifact | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Fresh test dump mode & size | `stat -c '%a %s' /home/evo/.supabase/pilots/backups/bnxytinikttypaxixemw-20261202T044454Z-slice0-fresh.dump` | `600 989270` | Yes — matches `evidence/slice-0-bnx-dump.txt` |
| Fresh dump hash | `sha256sum` of above | `b48d3e1b...095e589` | Yes — matches `evidence/slice-0-bnx-dump.txt` |
| Dump contents | `docker run --rm -v /home/evo/.supabase/pilots/backups:/dump postgres:17 pg_restore --list /dump/bnxytinikttypaxixemw-20261202T044454Z-slice0-fresh.dump \| grep -E 'TABLE DATA auth users\|TABLE DATA public sales\|TABLE DATA public checkout_sessions'` | Found `TABLE DATA auth users`, `TABLE DATA public sales`, `TABLE DATA public checkout_sessions` | Yes — matches `evidence/slice-0-bnx-restore-list.txt` |
| Final project states | `supabase projects list -o json` | `ejdenhlpvtldiljxawtd` INACTIVE; `bnxytinikttypaxixemw` ACTIVE_HEALTHY; `sjzhbssggonojtodcuzb` ACTIVE_HEALTHY | Yes — matches final rows in `evidence/slice-0-projects.tsv` |
| Test canary | `evidence/slice-0-canary.log` | PASS with `PAUSING,INACTIVE` → `COMING_UP,RESTORING,ACTIVE_HEALTHY` | Yes — artifact present and consistent |
| Authorised window | `evidence/slice-0-window.log` | PASS with all HTTP 200 and expected status transitions | Yes — artifact present and consistent |
| Legacy export hash | `sha256sum /home/evo/.supabase/legacy-exports/evo-02-prod-20261202T045654Z.json.gpg` | `81d2fd641390a390cd18fdaa02e07866d038fae6a392714dcc2416c6b9fd3b0e` | Yes — matches `evidence/slice-0-export-hash.txt` and `slice-0-export-manifest.json` |
| Encrypted export mode | `stat -c '%a %s' /home/evo/.supabase/legacy-exports/evo-02-prod-20261202T045654Z.json.gpg` | `600 2883` | Yes — matches `evidence/slice-0-export-manifest.json` |
| Key material mode | `stat -c '%a' /home/evo/.supabase/legacy-exports/evo-02-prod-20261202T045654Z.key` | `600` | Yes — matches `evidence/slice-0-export-manifest.json` |
| Legacy counts | `evidence/slice-0-legacy-counts.tsv` | 6 users, 7 identities, 6 profiles | Yes — artifact present and consistent |
| Plaintext deletion | `evidence/slice-0-export-deletion.txt` | `PLAINTEXT_DELETED=true`, `ROUNDTRIP_DELETED=true`, encrypted export mode 600, key mode 600 | Yes — artifact present and consistent |
| Restored test data | `evidence/slice-0-bnx-post-restore-counts.tsv` | 2 auth users, 1 sale, 23 checkout sessions | Yes — artifact present and consistent |
| Git whitespace | `git diff --check 4e244bf946de4e13126c00ac1d2b3f326684a7be -- .` in `/home/evo/evolution/engine_v2/website` | exit 0 | Yes — `git diff --check` passes |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Info | The baseline commit `4e244bf946de4e13126c00ac1d2b3f326684a7be` exists in `/home/evo/evolution/engine_v2/website`, not in `/home/evo/sandbox/mvp`. Audit inspected the diff in the correct repository. | `git log --oneline -3 4e244bf...` in engine_v2/website shows the commit; mvp repo reports `bad object`. | None — accounted for in review. |
| Info | `git diff --stat` against baseline in `engine_v2/website` shows 5 pre-existing dirty files (`.gitignore`, `website/.env.example`, `website/src/lib/engineClient.ts`, `website/tests/engine-client-auth.test.ts`, `website/tests/purchase-flow.test.ts`) plus untracked banner PDFs and `website/.impeccable/`. These match the pre-existing dirty work listed in `EXECUTION.md`; no new application code is attributable to Slice 0. | `EXECUTION.md` "Baseline" section; `git status --short` in engine_v2/website. | None — pre-existing state preserved. |

## Scope and non-findings

- Reviewed: Slice 0 contract in `PLAN.md`; `EXECUTION.md` run binding; all `evidence/slice-0-*` artifacts; live re-runnable gates; current Supabase project status; git whitespace in the code repository.
- Checked and ruled out: missing/empty evidence artifacts (all 10 present and non-empty); stale final project states (current list matches evidence); mismatched hashes (dump and export hashes both match); missing required table data in dump; credential or PII leakage in repository or command output.
- Out of scope: Application code review beyond Slice 0 boundary; Slice A–E gates; production cutover; DNS changes; Cloudflare Access.

## Decision

- [x] `PASS` — execution (or the next slice) may begin.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

None. Slice 0 audit PASS.

## Auditor note

No implementation code was modified during this audit. All PII remains encrypted and was not printed. The legacy source project `evo-02-prod` remains INACTIVE; the temporary test slot `bnxytinikttypaxixemw` and the pilot `sjzhbssggonojtodcuzb` remain ACTIVE_HEALTHY.


---

# Sprint audit — 06-investor-entry

Review status: Round 2 complete

Review type: slice independent audit

Auditor (role only): Owner-run independent audit chat

Auditor harness/model: Codex (GPT-5)

Cast (`CAST.md`): Execution cast lists Executor = Codex (GPT-5); this audit chat is distinct from the execution chat.

Reviewed plan version/commit: `PLAN.md` v0.8; baseline branch `purchase-journey-visual`, commit `4e244bf946de4e13126c00ac1d2b3f326684a7be`

Reviewed implementation commit: `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`

Slice contract audited: Slice A — Name model

Verdict: PASS

## Governance gate

| Gate | Command | Result this run |
|---|---|---|
| Freshness / cast / evidence | `just -f sessions/sprints/justfile check-sprint 06-investor-entry` | PASS — cast signed, `CONTINUE.md` consistent with `STATE.md`, all Slice 0 and Slice A evidence artifacts present and non-empty |

## Gates re-run

| Gate | Command / artifact | Result this run | Matches `EVIDENCE.md`? |
|---|---|---|---|
| Targeted name-model tests | `cd /home/evo/evolution/engine_v2-worktrees/audit-06a && pnpm --dir website exec vitest run tests/name-model.test.ts` | Test Files 1 passed; Tests 5 passed | Yes — matches `evidence/slice-a-tests.log` |
| Local migration to `00036` | `cd /home/evo/evolution/engine_v2-worktrees/audit-06a && supabase migration up --local` | `{"applied":[],"message":"Migrations applied"}`; `psql ... select max(version) from supabase_migrations.schema_migrations` returns `00036` | Yes — matches `evidence/slice-a-db-probes.log` schema version |
| Database gate (probe-00036) | `cd /home/evo/evolution/engine_v2-worktrees/audit-06a && VERIFY_DB_URL='postgresql://postgres:postgres@127.0.0.1:54422/postgres' just verify-db` | PASS; all 5 name-model probe rows `passed = t` | Yes — matches `evidence/slice-a-db-probes.log` |
| No-name signup | Covered by probe-00036 row 2 (`no-name signup creates an empty unconfirmed account`) | `first='', last='', full=null, confirmed=f` | Yes |
| Google display-name isolation | Covered by probe-00036 row 3 | `first='', last='', full=null, confirmed=f` | Yes |
| Google given/family composition | Covered by probe-00036 row 4 | `first='Aroha', last='Williams', full='Aroha Williams', confirmed=f` | Yes |
| Explicit legacy `full_name` preservation | Covered by probe-00036 row 5 | `first='', last='', full='Legacy Person', confirmed=f` | Yes |
| Full repository gate | `cd /home/evo/evolution/engine_v2-worktrees/audit-06a && pnpm verify` | exit 0; website tests 146 passed (17 files), engine tests 482 passed / 1 skipped; both builds succeed | Partial — evidence expected the clean count to be 144 website tests, but the clean `04bdcd1` worktree actually reports 146. Engine count matches. See Findings. |
| Git whitespace | `git -C /home/evo/evolution/engine_v2/website diff --check 4e244bf946de4e13126c00ac1d2b3f326684a7be..04bdcd11ec2d0eccc278e3ec117c4a75e017ef75` | exit 0 | Yes |
| Commit boundary | `git -C /home/evo/evolution/engine_v2/website diff --stat 4e244bf946de4e13126c00ac1d2b3f326684a7be..04bdcd11ec2d0eccc278e3ec117c4a75e017ef75` | 5 files changed: `scripts/probe-00036.sql`, `scripts/verify-db.sh`, `supabase/migrations/00036_account_names.sql`, `website/tests/auth-entry.test.ts`, `website/tests/name-model.test.ts` | Yes — matches the allowed source/test/probe boundary in `EXECUTION.md` |

## Findings

| Severity | Finding | Evidence | Required action |
|---|---|---|---|
| Governance / Info | The execution cast (`CAST.md`) names Codex (GPT-5) as the Executor of Slice A. This audit chat is also running on Codex (GPT-5), so the auditor and executor share a model/harness. The two are separate chats and the Owner directed this audit, but a strict reading of `sessions/sprints/README.md` treats the executor-of-a-slice as ineligible to audit the same slice when an independent audit is triggered. | `06-investor-entry/CAST.md`; `sessions/sprints/README.md` role-contract table and independent-audit trigger. | Owner should confirm whether this same-model, separate-chat audit satisfies the independence requirement. If a different-harness audit is required, rerun in a new chat before starting Slice B. |
| Info | `EVIDENCE.md` states the clean `04bdcd1` audit should report 144 website tests. The actual clean replay at `04bdcd1` reports 146 website tests. The extra 2 tests are from `website/tests/auth-entry.test.ts` changes within the same commit (schema bump to `00036` and unconfirmed-name assertions). The dirty-worktree 149 count is explained by 3 additional uncommitted Sprint 07 tests. All tests pass. | `evidence/slice-a-verify.log` (149 dirty); `/tmp/audit-06a-verify.log` (146 clean); `git diff 4e244bf..04bdcd1 -- website/tests/auth-entry.test.ts` (9 insertions). | Executor should update the clean-count expectation in `EVIDENCE.md` from 144 to 146 to keep future audits aligned. Not a blocker. |
| Info | The implementation diff changes only the 5 files allowed by `EXECUTION.md` and the Slice A out-of-bounds list. No sale snapshots, executed packs, purchase UI, entry-gate modal, or hosted database changes are present. | `git diff --stat` and diff content in `/home/evo/evolution/engine_v2/website`. | None. |

## Scope and non-findings

- Reviewed: Slice A contract in `PLAN.md`; `EXECUTION.md` run binding; `EVIDENCE.md`; all `evidence/slice-a-*` artifacts; clean detached worktree at `04bdcd1`; re-runnable gates; migration and probe source; `auth-entry.test.ts` and `name-model.test.ts`; `scripts/verify-db.sh` schema gate.
- Checked and ruled out: missing/empty evidence artifacts (all 3 Slice A artifacts present and non-empty); out-of-bounds changes (only 5 allowed files changed); schema mismatch (local DB is `00036`); test failures (all targeted and full gates pass); whitespace errors (`git diff --check` exit 0); credentials or PII leakage in the diff or output.
- Out of scope: Slice B onwards; Google OAuth client provisioning; Sprint 07 planning and DNS cutover; visual restyle deferred pass.

## Decision

- [x] `PASS` — execution (or the next slice) may begin, subject to the Owner resolving the independence note above.
- [ ] `WARN` — may begin only with the named conditions.
- [ ] `FAIL` — do not proceed on this implementation.

## Evidence required before a new verdict

None. All Slice A gates pass in the clean `04bdcd1` worktree.

## Auditor note

The audit was run from a clean detached worktree at `/home/evo/evolution/engine_v2-worktrees/audit-06a`, checked out at `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`. The worktree's `website/.env.local` was copied from the executor's worktree. Dependencies were installed with `pnpm install --frozen-lockfile`. No implementation code was modified during the audit.
