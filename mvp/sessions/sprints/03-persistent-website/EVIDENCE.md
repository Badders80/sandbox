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

---

# Sprint 03 evidence — Slice C

Status: EVIDENCE READY — persistent preview and fail-closed purchase boundary complete

## Baseline and implementation

- Plan: `PLAN.md` version 6.
- Implementation branch: `purchase-journey-visual`.
- Implementation commit: `8240828` — fail-closed purchase boundary and tests.
- Cloud data source: `sjzhbssggonojtodcuzb`, schema `00035`.
- Vercel project: `evolution-3-0-preview`
  (`prj_3lYMiftdJZ1uE5aY8NdWMmBz8iPq`).
- Preview deployment: `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq`.
- Preview URL: `https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app`.
- Deployment target: `preview`; ready state: `READY`.

## Implementation boundary

- Missing/false/malformed `WEBSITE_BUY_ENABLED` disables purchasing; exact `true` is
  required to enable it.
- Disabled `/invest` returns HTTP 200 with `data-purchase-state="disabled"` and does
  not mount the live `PurchaseJourney`.
- Quote, documents, identity POST, checkout POST and identity GET return HTTP 503 with:

  ```json
  {"ok":false,"reason":"purchase is disabled in this environment"}
  ```

- No browser `/api/purchase/*` request occurred from direct `/invest`.

## Preview configuration

Preview environment contains exactly these variables, all encrypted in Preview scope:

```text
WEBSITE_SUPABASE_URL
WEBSITE_SUPABASE_ANON_KEY
WEBSITE_R2_PUBLIC_URL
WEBSITE_BUY_ENABLED=false
```

`WEBSITE_ENGINE_URL` and `WEBSITE_PREVIEW_STACK` are absent. Vercel Authentication is
disabled (`ssoProtection: null`) so the preview is publicly readable. No production
alias or production project was changed.

## Gates

| Gate | Result |
|---|---|
| `/`, `/marketplace`, `/marketplace/mulan-the-brave` | HTTP 200 |
| Mulan content present | PASS |
| Buy Now control absent | PASS |
| `/invest` disabled marker | PASS — `data-purchase-state="disabled"` |
| Browser purchase requests from direct `/invest` | PASS — no requests captured |
| HAR inspection | PASS — 22 page requests, zero `/api/purchase/*` requests |
| Purchase endpoint probes | PASS — five responses, HTTP 503, exact locked JSON |
| No localhost references in public HTML | PASS |
| Website tests | PASS — 12 files, 96 tests |
| Website build | PASS |
| Full verification | PASS — engine 439 passed / 1 skipped; website 96 passed; both builds |
| Vercel target | PASS — `preview`, not production |
| Sprint governance | PASS — `just -f sessions/sprints/justfile check-sprint 03-persistent-website` |

## Evidence files

- `evidence/slice-c-code.log` — 307 lines; SHA-256
  `2908ca096461e53cabf4d7143c75fcacfd6564412e1d1e73d615cce8c9dc0dfa`.
- `evidence/slice-c-preview-public.log` — 58 lines; SHA-256
  `f29c80259f4c0e7a86813d89e58bb141807daf302551a290d0b03d0769e4a767`.
- `evidence/slice-c-purchase-disabled.log` — 38 lines; SHA-256
  `cf2500b46f325d253859e14ceeee77181f8b435b4517c2521634270135a7ab7c`.
- `evidence/slice-c-invest-disabled.har` — SHA-256
  `2dd8820460835799a83a9ae0f6fcb3a0252a31a42aee3218698bcae923b7f2f5`.
- `evidence/slice-c-purchase-requests.txt` — states that no `/api/purchase/*` requests
  were captured; the HAR independently contains zero matching request URLs.
- `evidence/slice-c-network-filter.txt` — browser filter output: `No requests captured`.
- `evidence/slice-c-invest-disabled.html` — rendered disabled invest surface.
- `evidence/slice-c-invest-disabled.png` — SHA-256
  `ad2abf199938236be06c60dbc97fc4adacba6b6f2db43ac21421190fd4d764ca`.
- `evidence/slice-c-home.html`, `slice-c-marketplace.html`, `slice-c-mulan.html`,
  `slice-c-invest.html`, `slice-c-deployment.json`, `slice-c-preview-env.txt` and
  `slice-c-protection.json`.
- `evidence/slice-c-preview-proof.sh`, `slice-c-purchase-disabled.log` producers
  include `slice-c-browser-proof.sh` and `slice-c-route-probes.sh`.

## Residual risk

Vercel reports project/build Node `22.x` and `nodejs22.x` application runtime, but its
platform middleware runtime is `nodejs24.x`. This is a platform-level caveat, not a
Slice C functional failure, and belongs in the Slice C audit.

The end-of-stream password rotation obligation remains mandatory.

---

# Sprint 03 evidence — Slice D

Status: EVIDENCE READY — real session, cookie and RLS proof complete

## Baseline and deployment

- Plan: `PLAN.md` version 7.
- Slice D fix commit: `1a34b78` — Supabase Auth cookies hardened.
- Previous implementation commit: `8240828`.
- Vercel project: `evolution-3-0-preview`
  (`prj_3lYMiftdJZ1uE5aY8NdWMmBz8iPq`).
- Final preview deployment: `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`.
- Preview URL: `https://evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app`.
- Target/state: `preview`, `READY`; Node.js project/runtime `22.x`.

## Cloud Auth configuration

- Site URL: the final preview origin above.
- Allowed redirects: exact preview origin `/**`, `http://localhost:3000/**` and
  `http://127.0.0.1:3000/**`.
- Email provider: enabled.
- Google provider: disabled and not claimed as passing.
- Exactly two Auth users exist, both Sprint 03 test identities.

The two user IDs are retained in evidence with email masks only. Passwords and full
emails live only in the mode-0600 external credential file.

## Session and cookie proof

The actual preview login form accepted the owner test identity and redirected to
`/mystable`. Reload preserved the same URL and authenticated surface.

Cookie metadata before and after reload is identical:

```text
name: sb-sjzhbssggonojtodcuzb-auth-token
domain: evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app
path: /
httpOnly: true
secure: true
sameSite: Lax
```

No cookie value, access token or refresh token is recorded. The cookie hardening fix
sets `HttpOnly`, HTTPS-conditional `Secure`, `Path=/`, `SameSite=Lax`, and propagates
Supabase's no-cache response headers in middleware.

## RLS matrix

| Probe | HTTP | Rows | Result |
|---|---:|---:|---|
| Identity A reads own account row | 200 | 1 | PASS |
| Identity A queries Identity B account row | 200 | 0 | PASS |
| Anonymous reads private accounts | 200 | 0 | PASS |
| Anonymous reads published Mulan DSL | 200 | 1 | PASS |

The own response contains only the test name and masked email. The public DSL row is
Mulan, listed 5.00 / remaining 5.00, published true.

## Gates

- `pnpm -C website test -- auth-entry auth-cookie-security` — 13 files, 99 tests passed.
- `pnpm -C website build` — EXIT 0.
- `pnpm verify` — EXIT 0; engine 439 passed / 1 skipped, website 99 passed, both builds.
- `git diff --check` — EXIT 0.
- Public `/`, `/marketplace`, Mulan page and `/login` — HTTP 200.
- No localhost references in public HTML.
- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` — PASS.

## Evidence files

- `evidence/slice-d-auth-rls.log` — 228-line auth/RLS/browser transcript; SHA-256
  `0fcb003ebb9c35108716639671484ebb94b6a6a0810c50f0b0dc1d7bf921075a`.
- `evidence/slice-d-code.log` — 382-line focused/full gate transcript; SHA-256
  `a19a2a0fa9d601822e00c3010e46f9f4e5438f66940c9552bc98a017f19cb8c5`.
- `evidence/slice-d-auth-users.json`
- `evidence/slice-d-auth-config.json`
- `evidence/slice-d-deployment.json`
- `evidence/slice-d-rls-own.json`
- `evidence/slice-d-rls-cross-user.json`
- `evidence/slice-d-rls-anonymous-private.json`
- `evidence/slice-d-rls-public.json`
- `evidence/slice-d-cookie-metadata.json`
- `evidence/slice-d-cookie-metadata-refresh.json` — matching SHA-256
  `1b49a976b947d649f15e1d56da46c7c413730c3b87914299a2e54bbf59fdfef1`.
- `evidence/slice-d-login-form.png`
- `evidence/slice-d-authenticated.png`
- `evidence/slice-d-refreshed.png`
- `evidence/slice-d-provision-auth.sh`
- `evidence/slice-d-rls-probes.sh`
- `evidence/slice-d-browser-session.sh`
- `evidence/slice-d-public-regression.sh`
- `evidence/slice-d-page--.html`
- `evidence/slice-d-page--marketplace.html`
- `evidence/slice-d-page--marketplace-mulan-the-brave.html`
- `evidence/slice-d-page--login.html`

## Residual risk

Vercel's platform middleware remains `nodejs24.x` while the project/build and
application runtime are Node `22.x`; this is the previously accepted platform caveat.
The two test Auth accounts remain for audit use. Passwords and all other exposed
credentials must be rotated at the end of the work stream.

---

# Sprint 03 evidence — Slice E

Status: COMPLETE — Round 7 audit PASS; Owner accepted Sprint 03 closure

## Preview rollback

- Current audited deployment: `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`.
- Previous known-good deployment: `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq`.
- Dedicated preview rollback alias:
  `https://evolution-3-0-preview-rollback.vercel.app`.
- Current → previous → current alias re-pointing completed.
- All three checked pages returned HTTP 200 at each step: `/`, `/marketplace` and
  `/marketplace/mulan-the-brave`.
- Mulan content remained present at each step; no localhost references appeared.
- Final alias source is the current audited deployment above.

Production aliases remained unchanged:

```text
evolution-3-0-pxlk9671v-baddeley0-2132s-projects.vercel.app -> evolutionstables.nz
evolution-3-0-pxlk9671v-baddeley0-2132s-projects.vercel.app -> www.evolutionstables.nz
evolution-3-0-pxlk9671v-baddeley0-2132s-projects.vercel.app -> evolution-3-0.vercel.app
```

## Local-development fallback

`website/.env.local` remained on local Supabase and the local engine:

```text
env_mtime_before = env_mtime_after = 2026-12-01 10:07:23.014798900 +1300
env_sha256_before = env_sha256_after =
2b226017d77fa1dcd81ad49997802ac978da7a7ef3c0bc2e7806eed9970925ee
```

The first local Mulan check at `http://127.0.0.1:3000/marketplace/mulan-the-brave`
returned HTTP 200 before the final rebuild. After the build replaced `.next`, that
pre-existing listener returned 500; a clean built local server was started on port
`3100` with the same `.env.local`. The final local Mulan check at
`http://127.0.0.1:3100/marketplace/mulan-the-brave` returned HTTP 200 in curl and the
browser, with Mulan content visible in both.

`just verify-db` passed at local schema `00035`; all probes were green and narrative
parity was 6/6.

## Cloud guard after rollback

The PostgreSQL 17 read-only guard returned:

```text
00035	6	4	5	1	1	0	0	5.00	5.00	2	2
```

Columns: schema, horses, parties, party roles, DSLs, published DSLs, sales, checkouts,
listed stake, remaining stake, Auth users, account rows. All values remained at the
expected post-Slice-D baseline.

## Gates

- `pnpm -C website test` — 13 files, 99 tests passed.
- `pnpm -C website build` — EXIT 0.
- `pnpm verify` — EXIT 0; engine 439 passed / 1 skipped, website 99 passed, both builds.
- `git diff --check` — EXIT 0.
- Alias rollback and restore — PASS.
- Local development rollback — PASS.
- Cloud data guard — PASS.

## Evidence files

- `evidence/slice-e-rollback.log` — 291 lines; SHA-256
  `2b0bb907dc504960b3584ba35fb027b2522028ab3e4db99f3ee252c9b3e3ba11`.
- `evidence/slice-e-code.log` — 381 lines; SHA-256
  `fdbcc3e8c5c39b4d5c04b6e5be8083959653de10a10e5618780dcaff7f531e32`.
- `evidence/slice-e-alias-current-before.txt`
- `evidence/slice-e-alias-previous.txt`
- `evidence/slice-e-alias-current-restored.txt`
- `evidence/slice-e-alias-final.txt`
- `evidence/slice-e-current-deployment.json`
- `evidence/slice-e-previous-deployment.json`
- `evidence/slice-e-current-before-home.html`
- `evidence/slice-e-current-before-marketplace.html`
- `evidence/slice-e-current-before-mulan.html`
- `evidence/slice-e-previous-home.html`
- `evidence/slice-e-previous-marketplace.html`
- `evidence/slice-e-previous-mulan.html`
- `evidence/slice-e-current-restored-home.html`
- `evidence/slice-e-current-restored-marketplace.html`
- `evidence/slice-e-current-restored-mulan.html`
- `evidence/slice-e-local-mulan.html`
- `evidence/slice-e-local-mulan.txt`
- `evidence/slice-e-local-mulan.png` — SHA-256
  `6939621fb9573e1f2b4ba2e0c14a7772877651be5c06aa0293714e4c437c3de3`.
- `evidence/slice-e-cloud-guard.tsv`.
- `evidence/slice-e-preview-rollback.sh`
- `evidence/slice-e-local-rollback.sh`
- `evidence/slice-e-cloud-guard.sh`

## Residual risk

The dedicated preview rollback alias remains assigned to the current audited preview.
Vercel's platform middleware remains `nodejs24.x` while project/application runtime is
Node `22.x`. Password rotation remains mandatory at the end of the work stream.
The pre-existing local port 3000 listener is stale after the verification rebuild and
should be restarted by the Owner; the clean built local check on port 3100 passed.

---

# Sprint 03 closure

Status: COMPLETE

- Round 7 audited Slice E and the Sprint 03 exit: PASS, recommending Owner closure.
- The Owner accepted the Round 7 PASS and Sprint 03 closure on 2026-12-01, including
  the recorded same-chat audit-context deviation.
- The dedicated preview rollback alias was restored to
  `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`; production aliases and `evolution-3-0` remained
  unchanged.
- Slice A environment/rollback contract, Slice B cloud schema, Slice C persistent
  fail-closed preview, Slice D sessions/RLS and Slice E rollback are all accepted.
- Closure live check on 2026-12-01: `/`, `/marketplace`,
  `/marketplace/mulan-the-brave` and `/marketplace/mulan-the-brave/invest` returned
  200; the invest page exposed `data-purchase-state="disabled"`; all five purchase API
  probes returned the locked 503 response; and the dedicated rollback alias returned
  200.
- Sprint 04 has not started.
- Rotation of every exposed and test credential remains mandatory before the Sprint 06
  security cutover at the end of the work stream.
