# Sprint 06 evidence — Slices 0 and A

Status: Slice 0 audit PASS (Round 1); Slice A evidence ready — independent audit
pending

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `4e244bf946de4e13126c00ac1d2b3f326684a7be`
- Plan: `PLAN.md` v0.6
- Date: 2026-12-02
- No application code changed.

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Fresh test dump | PASS — mode 0600, 989,270 bytes | `evidence/slice-0-bnx-dump.txt` |
| Dump contents | PASS — required auth/public table data present | `evidence/slice-0-bnx-restore-list.txt` |
| Test pause/restore canary | PASS — final `ACTIVE_HEALTHY` | `evidence/slice-0-canary.log` |
| Authorised window | PASS — all required state transitions completed | `evidence/slice-0-window.log` |
| Legacy restore | PASS — `evo-02-prod` reached `ACTIVE_HEALTHY` | `evidence/slice-0-projects.tsv` |
| Legacy counts | PASS — 6 users, 7 identities, 6 profiles | `evidence/slice-0-legacy-counts.tsv` |
| Encrypted export | PASS — GPG AES-256, mode 0600, hash matches manifest | `evidence/slice-0-export-manifest.json`, `evidence/slice-0-export-hash.txt` |
| Plaintext deletion | PASS — temporary plaintext and round-trip copy absent | `evidence/slice-0-export-deletion.txt` |
| Final project states | PASS — legacy INACTIVE; test and pilot ACTIVE_HEALTHY | `evidence/slice-0-projects.tsv` |
| Restored test data | PASS — 2 auth users, 1 sale, 23 checkouts | `evidence/slice-0-bnx-post-restore-counts.tsv` |

## Current outputs

Fresh test dump:

```text
mode=600 uid=1000 gid=1000 bytes=989270 path=/home/evo/.supabase/pilots/backups/bnxytinikttypaxixemw-20261202T044454Z-slice0-fresh.dump
b48d3e1b943754466c19f4e6854661d8302fb62158ba439bd1af511ea095e589  /home/evo/.supabase/pilots/backups/bnxytinikttypaxixemw-20261202T044454Z-slice0-fresh.dump
```

Canary:

```text
PAUSE_HTTP=200
OBSERVED_PAUSE_SEQUENCE=PAUSING,INACTIVE
RESTORE_HTTP=200
OBSERVED_RESTORE_SEQUENCE=COMING_UP,RESTORING,ACTIVE_HEALTHY
FINAL_STATUS=ACTIVE_HEALTHY
RESULT=PASS
```

Legacy counts:

```text
table	count
auth.users	6
auth.identities	7
public.profiles	6
```

Encrypted export:

```text
81d2fd641390a390cd18fdaa02e07866d038fae6a392714dcc2416c6b9fd3b0e  /home/evo/.supabase/legacy-exports/evo-02-prod-20261202T045654Z.json.gpg
export_mode=600 export_bytes=2883
key_mode=600
count_match=true
```

Final states:

```text
after	bnxytinikttypaxixemw	evolution-engine-v2-durability-20261124	ACTIVE_HEALTHY
after	ejdenhlpvtldiljxawtd	evo-02-prod	INACTIVE
after	sjzhbssggonojtodcuzb	evolution-engine-v2-pilot-clean-20261124	ACTIVE_HEALTHY
```

Restored test data:

```text
auth.users	2
public.sales	1
public.checkout_sessions	23
```

## Deviations

- The live legacy schema has `public.profiles`, not `public.accounts`; the export
  follows the live schema.
- The legacy DB password is unavailable and the Management API cannot reveal it.
  No password reset was authorised, so the export used the read-only
  `/v1/projects/ejdenhlpvtldiljxawtd/database/query` endpoint and GPG AES-256.
- The second test pause was initially refused while the canary auto-backup was in
  progress. The same pause gate succeeded after the backup completed.
- No fallback rebuild was needed; the final test restore reached
  `ACTIVE_HEALTHY`.

## Blocked

None in Slice 0 execution. Slice A remains gated on the independent audit.

## Final governance

```text
$ just -f sessions/sprints/justfile check-sprint 06-investor-entry
freshness gate PASS (06-investor-entry)
Evidence artifacts present and non-empty
check-sprint PASS (06-investor-entry)

$ git diff --check -- CONTINUE.md sessions/sprints/06-investor-entry
exit 0
```

# Sprint 06 evidence — Slice A

Status: EVIDENCE READY — Owner independent audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Audit baseline: `4e244bf946de4e13126c00ac1d2b3f326684a7be`
- Implementation commit: `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`
- Plan: `PLAN.md` v0.8
- Local schema: `00036`
- Hosted database: unchanged

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Targeted name-model tests | PASS — 5/5 | `evidence/slice-a-tests.log` |
| Local migration | PASS — applied `00036_account_names.sql` | `evidence/slice-a-db-probes.log` |
| Database gate | PASS — all probes and narrative parity | `evidence/slice-a-db-probes.log` |
| No-name signup | PASS — no exception; empty names; legal confirmation null | `evidence/slice-a-db-probes.log` |
| Google display-name isolation | PASS — display `name` not stored as legal name | `evidence/slice-a-db-probes.log` |
| Google given/family composition | PASS — `full_name = 'Aroha Williams'`; unconfirmed | `evidence/slice-a-db-probes.log` |
| Explicit legacy full name | PASS — preserved; legal confirmation null | `evidence/slice-a-db-probes.log` |
| Full repository gate | PASS — 149 website tests, 482 engine tests, 1 skipped; both builds. This dirty-worktree run includes five Sprint 07 tests; the clean `04bdcd1` audit should report 144 website tests | `evidence/slice-a-verify.log` |
| Commit boundary | PASS — five Slice A files only; unrelated dirty work preserved | `git show --stat 04bdcd1` |

## Current outputs

Targeted tests:

```text
Test Files  1 passed (1)
Tests  5 passed (5)
```

Name-model database probe:

```text
schema_version=00036
1 | name columns and nullable full_name are present | t
2 | no-name signup creates an empty unconfirmed account | t
3 | Google display name is not used as a legal name | t
4 | Google given/family names compose full_name without confirming it | t
5 | explicit legacy full_name is preserved and unconfirmed | t
```

Full gate:

```text
website test:  Test Files  17 passed (17)
website test:  Tests  149 passed (149)
engine test:   Test Files  36 passed | 1 skipped (37)
engine test:   Tests  482 passed | 1 skipped (483)
website build: Done
engine build: Done
```

The `149` website-test result is not a clean replay of `04bdcd1`. The five-test
difference is the uncommitted Sprint 07 `engine-client-auth.test.ts` work; run the
audit in a clean worktree and record the clean count there.

## Deviations

- The first full `pnpm verify` run caught the superseded `00035` schema assertion
  in `auth-entry.test.ts`. It was updated to `00036`; the same full gate then
  passed.
- Migration `00036` is local-only. No hosted migration or purchase-flow change
  occurred.

## Blocked

None in Slice A execution. Slice B remains gated on the independent audit and the
Google OAuth client.
