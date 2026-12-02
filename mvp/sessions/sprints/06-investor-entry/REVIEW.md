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
