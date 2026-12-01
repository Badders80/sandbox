# Sprint 03 evidence — Slice A

Status: EVIDENCE READY — Slice A executed; independent audit pending

## Baseline and approval

- Plan: `PLAN.md` version 3, approved by Owner Evo on 2026-12-01.
- Plan approval commit: sandbox `49c7844`.
- Review: Round 2 `WARN`; Owner accepted its conditions.
- Implementation branch: `purchase-journey-visual` at baseline `632198d`.
- Slice A implementation commit: `1b48d35`.

## Implemented

The documentation-only Slice A contract adds:

- `website/docs/PREVIEW-DEPLOYMENT.md` — local/Preview environment matrix,
  Vercel project root, Preview-scope variables, secret boundary, deployment
  preconditions, verification and stop conditions.
- `website/docs/CLOUD-LOCAL-ROLLBACK.md` — deployment rollback, local-development
  rollback, cloud-data guard, expected observations and evidence paths.
- `website/.env.example` — explicit local versus Vercel Preview scopes, fail-closed
  buy flag guidance and the rule that Preview engine URL remains unset.

Changed paths at implementation commit `1b48d35`:

```text
website/.env.example
website/docs/CLOUD-LOCAL-ROLLBACK.md
website/docs/PREVIEW-DEPLOYMENT.md
```

No application runtime, test, migration, cloud, deployment, auth-user or purchase
code changed.

## Environment matrix (names only)

| Variable | Local development | Vercel Preview |
|---|---|---|
| `WEBSITE_SUPABASE_URL` | Local Supabase URL | Cloud pilot URL |
| `WEBSITE_SUPABASE_ANON_KEY` | Local anon key | Cloud publishable key |
| `WEBSITE_R2_PUBLIC_URL` | Existing local/optional value | Approved public R2 origin |
| `WEBSITE_ENGINE_URL` | Existing local engine URL | Unset |
| `WEBSITE_BUY_ENABLED` | Existing local value | `false` |
| `WEBSITE_PREVIEW_STACK` | Unset | Unset |

No secret or environment value was recorded.

## Gates

From `/home/evo/evolution/engine_v2/website`:

| Gate | Command | Result |
|---|---|---|
| Website tests | `pnpm -C website test` | EXIT 0 — 11 files, 89 tests passed |
| Website build | `pnpm -C website build` | EXIT 0 — Next.js production build complete |
| Full verification | `pnpm verify` | EXIT 0 — engine 439 passed / 1 skipped; website 89 passed; both builds passed |
| Whitespace | `git diff --check` | EXIT 0 |
| Deployment doc | `test -s website/docs/PREVIEW-DEPLOYMENT.md` | EXIT 0 |
| Rollback doc | `test -s website/docs/CLOUD-LOCAL-ROLLBACK.md` | EXIT 0 |
| Secret boundary | `rg -n 'SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' website/src website/.env.example` | EXIT 1 with zero matches, as required |

From `/home/evo/sandbox/mvp`:

| Gate | Command | Result |
|---|---|---|
| Sprint governance | `just -f sessions/sprints/justfile check-sprint 03-persistent-website` | PASS — status, cast, consistency and evidence checks green |

Document hashes:

```text
bc81d5ec4a43885b03dc5cf06d08142623d9506e36ca6e7407c15a9ea2dc8e72  website/docs/PREVIEW-DEPLOYMENT.md
47e1d36bc6573a747da2ce43715500b6f245d45d111434af3731fb65c9e1113a  website/docs/CLOUD-LOCAL-ROLLBACK.md
```

The raw command transcript is `evidence/slice-a-env-contract.log` (427 lines at
the time of this entry).

## Unchanged and blocked

- Cloud Supabase remains at `00033`; migrations `00034`/`00035` were not applied.
- No Vercel project, preview deployment, environment variable or alias was created.
- No auth user, sale, checkout, inventory value or content row was changed.
- No engine deployment or purchase enablement occurred.
- Preview deployment and rollback execution remain later slices and are not claimed.

## Residual risk

The written Vercel and Supabase control surfaces are not exercised until the approved
deployment and rollback slices. The operator must treat missing or unexpected Preview
configuration as a stop condition, not as a reason to copy local values.

---

# Sprint 03 evidence — Slice B

Status: EVIDENCE READY — cloud schema migration complete; independent audit pending

## Baseline and authorisation

- Plan: `PLAN.md` version 5, approved with Owner-accepted deferred password rotation.
- Starting implementation commit: `1b48d35` on `purchase-journey-visual`.
- Cloud target: `sjzhbssggonojtodcuzb`, `ACTIVE_HEALTHY`, PostgreSQL 17.12.
- Pre-migration schema: `00033`.
- Migration scope: `00034_legal_name_confirmation.sql` and
  `00035_executed_pack.sql` only.

## Backup

```json
{
  "project_ref": "sjzhbssggonojtodcuzb",
  "path": "/home/evo/.supabase/pilots/backups/sjzhbssggonojtodcuzb-20261201T001815Z.dump",
  "sha256": "c6581c2735233fe71983bfda73e8fffe9bde5a9e2290a40fdd57e8158764c66e",
  "bytes": 424577,
  "created_at": "2026-12-01T00:18:25Z",
  "format": "custom"
}
```

The backup is mode `0600` and non-empty. `pg_restore --list` found table data for
`public.horses`, `public.dsls`, `public.sales` and `public.checkout_sessions`.

## Exact cloud guard

Preflight:

```text
00033	6	4	5	1	1	0	0	5.00	5.00
```

Postflight:

```text
00035	6	4	5	1	1	0	0	5.00	5.00
```

Columns: schema version, horses, parties, party roles, DSLs, published DSLs, sales,
checkouts, Mulan listed stake, Mulan remaining stake.

The migration dry-run listed only `00034` and `00035`. The live push applied both
successfully. The remote migration list now contains both versions.

## Code gates

| Gate | Command | Result |
|---|---|---|
| Website tests | `pnpm -C website test` | EXIT 0 — 11 files, 89 tests passed |
| Website build | `pnpm -C website build` | EXIT 0 |
| Full verification | `pnpm verify` | EXIT 0 — engine 439 passed / 1 skipped; website 89 passed; both builds passed |
| Worktree check | `git diff --check` | EXIT 0 |
| Sprint governance | `just -f sessions/sprints/justfile check-sprint 03-persistent-website` | PASS — status, cast, consistency and all evidence artifacts |

No tracked implementation files changed in Slice B. The pre-existing untracked PDFs in
the implementation repository and `website/.impeccable/` remain untouched.

## Evidence files

- `evidence/slice-b-cloud-schema.log` — 436-line command transcript; SHA-256
  `df7fc3b6924c16ed4414d3b2996edf79f2a62f373cb516b36340139495b090c8`.
- `evidence/slice-b-backup-manifest.json`
- `evidence/slice-b-backup-contents.txt`
- `evidence/slice-b-preflight.tsv`
- `evidence/slice-b-migration-dry-run.txt`
- `evidence/slice-b-migration-list.txt`
- `evidence/slice-b-postflight.tsv`
- `evidence/slice-b-preflight.sh`
- `evidence/slice-b-migrate.sh`

The initial host `pg_dump` failed because version 16 cannot dump PostgreSQL 17. The
successful path uses the existing PostgreSQL 17.12 image with host networking; the
failure and the passing retry are both retained in the transcript.

## Remaining risk

The database password exposed during the earlier CLI `db dump --dry-run` remains in
use under the Owner's explicit deferral. All exposed passwords must be rotated at the
end of this work stream. The unsafe dry-run command has not been repeated.
