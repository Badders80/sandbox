# Sprint 06 evidence — Slices 0, A, B, C, D and E

Status: Slices 0–E audit PASS — Sprint 06 COMPLETE (2026-12-03)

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

Status: AUDIT PASS — `REVIEW.md` Round 2; clean website count 146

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
| Full repository gate | PASS — 149 website tests, 482 engine tests, 1 skipped; both builds. This dirty-worktree run includes three Sprint 07 tests; the clean `04bdcd1` audit reports 146 website tests | `evidence/slice-a-verify.log` |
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

The `149` website-test result is not a clean replay of `04bdcd1`. The three-test
difference is additional uncommitted Sprint 07 `engine-client-auth.test.ts` work;
the clean audit recorded 146 website tests in `REVIEW.md` Round 2.

## Deviations

- The first full `pnpm verify` run caught the superseded `00035` schema assertion
  in `auth-entry.test.ts`. It was updated to `00036`; the same full gate then
  passed.
- Migration `00036` is local-only. No hosted migration or purchase-flow change
  occurred.

## Blocked

None in Slice A execution. Slice B code/email/recovery is complete; only the
Google provider and live walk remain blocked.

# Sprint 06 evidence — Slice B

Status: EVIDENCE READY — Slice B executed; independent audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Entry commit: `a3797c58832f107c55c748f07a87679cd77d181b`
- Plan: `PLAN.md` v0.11
- Slice A audited commit: `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`
- Implementation commit: `7a3188f`
- Google provider: `external.google=true`, `external.email=true`

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Entry/auth contract tests | PASS — 16 tests across 2 files | `evidence/slice-b-entry-gate.log` |
| Changed-file design review | PASS — 15 files, 0 findings | `evidence/slice-b-entry-gate.log` |
| Mobile accessibility | PASS — axe 0 violations; 390×844 full-screen sheet | `evidence/slice-b-entry-gate.log`, `evidence/slice-b-mobile.png` |
| Email signup and return | PASS — returned to `/marketplace?slice=b-email`; one account row | `evidence/slice-b-email-walk.log`, `evidence/slice-b-email-walk.png` |
| Forgot/reset password | PASS — Mailpit delivery; reset page reached MyStable | `evidence/slice-b-reset-walk.log` |
| Google signup and return | PASS — returned to `/marketplace?google-walk=success`; one Google identity and one account row | `evidence/slice-b-google-walk.log`, `evidence/slice-b-google-walk.png`, `evidence/slice-b-google-walk-result.json`, `evidence/slice-b-auth-settings.json` |
| Full repository gate | PASS in dirty worktree — website 154, engine 482 passed / 1 skipped; both builds | `evidence/slice-b-verify.log` |

The current dirty-worktree website count is 154. Three preserved Sprint 07 tests
are included; a clean Slice B commit boundary is expected to report 151.

## Deviations

- The first recovery-link test opened the email in a separate browser session and
  failed PKCE as expected. Recovery uses a dedicated `/auth/recovery` route; a
  same-session Mailpit walk passes from request through new-password save.
- A stale OAuth attempt produced a Google 400 error. Starting a fresh flow after
  authentication passed normally.
- Preflight failures are retained in `slice-b-google-walk-invalid-client.*`,
  `slice-b-google-signin-required.*` and `slice-b-google-preflight-blocked.json`.
- The Google account returned with empty first/last fields, a composed
  `full_name`, and null legal-name confirmation; Slice C remains responsible for
  confirmation.
- The pre-existing Sprint 07 access-binding hunks in `purchase-flow.test.ts` are
  preserved; only its signup-contract assertions changed for Slice B.

## Blocked

None in Slice B execution. Independent audit is the next required gate.

# Sprint 06 evidence — Slice C

Status: EVIDENCE READY — Slice C executed; independent audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Slice B audited commit: `7a3188f`
- Implementation commit: `03fbc1e`
- Plan: `PLAN.md` v0.12
- Local schema: `00037`

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Name-confirm contract | PASS — 5 tests | `evidence/slice-c-server-gates.log` |
| KYC mismatch/server contract | PASS — 4 website tests, 21 engine tests | `evidence/slice-c-server-gates.log` |
| Database migration and probes | PASS — schema `00037`; all 3 new checks pass | `evidence/slice-c-db.log` |
| Inline name confirmation | PASS — Alex Baddeley persisted; pack unlocked | `evidence/slice-c-name-confirm.log`, `evidence/slice-c-name-confirm.png` |
| Unauthenticated deep link | PASS — shared GET STARTED modal opens with verify return path | `evidence/slice-c-name-confirm.log`, `evidence/slice-c-unauth-gate.png` |
| Stripe Identity test mode | PASS — provider session reached `verified` via test data | `evidence/slice-c-kyc-test-data.png`, `evidence/slice-c-kyc-test-data.log`, `evidence/slice-c-kyc-test-session.json` |
| KYC mismatch loop | PASS — signed mismatch webhook locks pack; matching webhook unlocks it | `evidence/slice-c-kyc-loop.log`, `evidence/slice-c-kyc-mismatch.png`, `evidence/slice-c-kyc-match.png` |
| UI review and accessibility | PASS — 8 files, 0 findings; axe 0 violations | `evidence/slice-c-ui-review.log`, `evidence/slice-c-axe.json` |
| Full repository gate | PASS in dirty worktree — website 163, engine 482 passed / 1 skipped; both builds | `evidence/slice-c-verify.log` |

The dirty-worktree website count is 163. Three preserved Sprint 07 tests are
included; a clean Slice C commit boundary is expected to report 160.

## Deviations

- Stripe's built-in test-data “Verification success” reached `verified` but
  returned `verified_outputs: null`. Signed test-mode webhook events were therefore
  used to exercise mismatching and matching verified names against the real local
  webhook and UI.
- The website live-flow browser run required local-only process overrides for the
  preserved Sprint 07 Access token variables and `ENGINE_INTERNAL_TOKEN`; no
  credentials were written to the repository.

## Blocked

None in Slice C execution. Independent audit is the next required gate.


# Sprint 06 evidence — Slice D

Status: EVIDENCE READY — Slice D executed; independent audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Slice C audited commit: `03fbc1e`
- Implementation commit: `e63c3ac1b37c9798bbf8724b5c99c2a203474797`
- Plan: `PLAN.md` v0.13
- Change boundary: six files only; pre-existing Sprint 07 files preserved

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Focused modal and regression tests | PASS — 61 tests across 6 files | `evidence/slice-d-tests.log` |
| Desktop dialog | PASS — 1440×1000, no horizontal overflow | `evidence/slice-d-desktop.png` |
| Mobile sheet | PASS — 390×844, full-screen, independent scroll, no horizontal overflow | `evidence/slice-d-mobile.png` |
| Keyboard, focus and history | PASS — focus trap, Escape, close, overlay, trigger-focus restore, inert page, Back/Forward, direct refresh | `evidence/slice-d-modal-a11y.log` |
| Entry handoff and fallback | PASS — unauth Buy Now returns through GET STARTED; `/invest` remains the full-page journey | `evidence/slice-d-modal-a11y.log` |
| UI review | PASS — 4 interface files, 0 findings | `evidence/slice-d-ui-review.log` |
| Accessibility | PASS — axe 0 violations | `evidence/slice-d-axe.json` |
| Stripe test-mode walk | PASS — one sale created and signed webhook wrote the holding | `evidence/slice-d-walk.log` |
| Clean full repository gate | PASS — website 165, engine 482 passed / 1 skipped, both builds | `evidence/slice-d-verify.log` |
| Commit boundary | PASS — exactly six Slice D files; Sprint 07 work preserved | `git show --stat e63c3ac` |

## Current outputs

Focused tests:

```text
Test Files  6 passed (6)
Tests  61 passed (61)
```

Clean full gate:

```text
website test:  Test Files  21 passed (21)
website test:       Tests  165 passed (165)
engine test:   Test Files  36 passed | 1 skipped (37)
engine test:        Tests  482 passed | 1 skipped (483)
website build: Done
engine build: Done
```

Browser geometry and state:

```text
desktop=1440x1000 no_horizontal_overflow=true centered=true
mobile=390x844 full_screen=true independently_scrollable=true no_horizontal_overflow=true
initial_deep_link dialog=true inert=true overflow=hidden
focus_trap wraps to Close
escape_close dialog=false inert=false restored=true
history_back dialog=false restored=true
history_forward dialog=true
overlay_close dialog=false inert=false restored=true
direct_refresh dialog=true
invest_fallback journey=true
```

Stripe test mode:

```text
session=cs_test_a0QZkSkpElZXto4S2KrDH2rHtaDYyt9nJ9REM9NBpdjjPxdY7ADanByUad
event=evt_1UiMQ5J2fl0Q0SxYMAj9BmIj
action=sale_written
rows_for_session=1
sale_id=72749bcf-8185-49a6-8d37-6c25d4dd3e93
```

## Deviations

- Plain `http://127.0.0.1` is correctly refused for hosted purchase redirects.
  The walk used an isolated local HTTPS reverse proxy at `https://localhost:3443`
  and an isolated test-mode engine/listener; no live key or live payment state was
  used.
- The browser initially held the Owner’s Google session. It was signed out before
  payment evidence; all recorded purchase activity used the synthetic Aroha
  Williams email account.
- The live-flow run required local-only process overrides for engine access and
  `ENGINE_INTERNAL_TOKEN`; no credential was written to the repository.

## Blocked

None in Slice D execution. Independent audit is the next required gate.


# Sprint 06 evidence — Slice E

Status: AUDIT PASS — Round 6; one best-practice heading-order note accepted

## Baseline

- Branch: `purchase-journey-visual`
- Slice D audited commit: `e63c3ac`
- Implementation commit: `7775a39`
- Plan: `PLAN.md` v0.13
- Local schema: `00038`
- Change boundary: 11 Slice E files only; pre-existing Sprint 07 files preserved

## Gate summary

| Gate | Result | Evidence |
|---|---|---|
| Trainer projection tests | PASS — 26 tests across 3 files | `evidence/slice-e-tests.log` |
| Database policy | PASS — schema `00038`, 7 policies, 7 column-limited grants; full database gate passes | `evidence/slice-e-db.log`, `evidence/slice-e-party-read.json` |
| Public trainer read | PASS — anon REST returns Stephen Gray Racing with approved fields | `evidence/slice-e-party-read.json` |
| Private-field refusal | PASS — anon `contact` and `other` both return `401/42501` | `evidence/slice-e-party-read.json` |
| Mulan Trainer tab | PASS — Stephen Gray Racing, company, location, bio, achievements and official links visible | `evidence/slice-e-trainer.png` |
| Accessibility | PASS WITH ACCEPTED NOTE — axe reports one `heading-order` best-practice violation; no WCAG violation | `evidence/slice-e-axe.json`, `REVIEW.md` Round 6 |
| UI review | PASS — 3 files, 0 findings | `evidence/slice-e-ui-review.log` |
| Security review | PASS — no blocking finding; two informational notes recorded | `evidence/slice-e-security-review.md` |
| Clean full repository gate | PASS — website 169, engine 482 passed / 1 skipped; both builds | `evidence/slice-e-verify.log` |
| Commit boundary | PASS — exactly 11 Slice E files; Sprint 07 work preserved | `git show --stat 7775a39` |

## Current outputs

Focused tests:

```text
Test Files  3 passed (3)
Tests  26 passed (26)
```

Clean full gate:

```text
website test:  Test Files  22 passed (22)
website test:       Tests  169 passed (169)
engine test:   Test Files  36 passed | 1 skipped (37)
engine test:        Tests  482 passed | 1 skipped (483)
website build: Done
engine build: Done
```

Public read:

```text
schema=00038
anon_safe_read_status=200
display_name=Stephen Gray Racing
company=Stephen Gray Racing (SGR)
location=Copper Belt Lodge, Awahuri, Palmerston North, NZ
contact=401/42501
other=401/42501
contact_or_other_present=false
official_link_count=8
```

Browser:

```text
selected=Trainer
hasTrainer=true
hasContact=false
hasPrivateOther=false
screenshot=1440x1000
```

## Deviations

- Slice E required migration `00038_public_trainer_profile.sql`. The policy and
  helper are trainer-only and published-DSL-only; the anon grant lists approved
  columns rather than granting the whole party table.
- Existing schema assertions in `auth-entry.test.ts` and `name-model.test.ts` were
  bumped from `00037` to `00038` as required by the migration.
- No hosted database, party row or launch-pilot data was written.

## Close

06E passed Round 6 and Sprint 06 is COMPLETE. The single axe `heading-order`
best-practice note is accepted in `STATE.md`; no functional, security or WCAG
failure remains.
