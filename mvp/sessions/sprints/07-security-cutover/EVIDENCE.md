# Sprint 07 — Security cutover evidence

Status: EVIDENCE READY — Slice A v1.4 automated gates and Owner Access login
pass. The independent audit remains.

Baseline: `purchase-journey-visual` at
`88aeecfe969bc06b869c01c06d73024678d5df2c`.
Implementation commit: `0f59933`.

## Slice A — v1.4 run

| Gate | Result | Evidence |
|---|---|---|
| Targeted website auth tests | PASS — 16 tests | `evidence/slice-a-engine-auth-tests.log` |
| Engine service-auth and webhook tests | PASS — 17 tests | `evidence/slice-a-engine-service-auth-tests.log` |
| Full repository verify | PASS — website 172, engine 482 passed / 1 skipped; both builds | `evidence/slice-a-verify.log` |
| Purchase fences | PASS | `evidence/slice-a-purchase-fences.log` |
| Whitespace | PASS — exit 0 | `evidence/slice-a-diff-check.log` |
| Cloudflare account token | PASS — provisioned Access and DNS resources, then was revoked and removed locally | `evidence/slice-a-cloudflare-auth.txt` |
| Access organization, application and policies | PASS — Owner allow policy plus service-token Service Auth policy | `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Website Access credential | PASS — mode-0600 file; values not recorded | `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Proxied engine CNAME | PASS — `engine` → Fly, orange cloud | `evidence/slice-a-dns.txt`, `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Fly TLS certificate | PASS — issued and verified | `evidence/slice-a-fly-certs.txt` |
| Anonymous engine root | PASS — HTTP 302 to Access login | `evidence/slice-a-access-matrix.log` |
| Anonymous quote | PASS — HTTP 302 to Access login | `evidence/slice-a-access-matrix.log` |
| Access only, no internal bearer | PASS — HTTP 401 | `evidence/slice-a-access-matrix.log` |
| Both auth layers with `{}` | PASS — HTTP 400 application validation | `evidence/slice-a-access-matrix.log` |
| Internal bearer without Access | PASS — HTTP 302 to Access login | `evidence/slice-a-access-matrix.log` |
| Direct Fly health | PASS — HTTP 200 | `evidence/slice-a-access-matrix.log`, `evidence/slice-a-fly-status.json` |
| Unsigned direct webhook | PASS — HTTP 400 | `evidence/slice-a-access-matrix.log` |
| Browser-bundle secret scan | PASS — 38 static files, zero values found | `evidence/slice-a-browser-bundle-scan.log` |
| Production aliases | PASS — existing `www` and apex pointers unchanged | `evidence/slice-a-vercel-aliases.txt` |
| Owner Access login | PASS — One-time PIN, reached engine Basic Auth prompt; Basic Auth not entered | `evidence/slice-a-owner-login.txt` |

### Current position

- Cloudflare organization auth domain: `green-flower-e054.cloudflareaccess.com`.
- Access application ID: `846e918b-1e83-4999-80bc-a482b12c559e`.
- Service token ID: `9671e63a-4cac-4cb2-95b4-bdc2c9545321`; duration `forever`.
- Owner policy: allow `alex@evolutionstables.nz`.
- Owner login: PASS through the One-time PIN identity provider added by the Owner.
- Website policy: `non_identity`, restricted to the service token above.
- Proxied CNAME: `engine.evolutionstables.nz` → `engine-curious-dew-5954.fly.dev`.
- No public alias, buy flag, database, sale, payment or production traffic state
  changed.

### Remaining before the audit

Run the independent `kimi-k2.7-code` audit against implementation commit
`0f59933`. The management API token is revoked and its local file is removed;
the website Access service-token secret remains in the mode-0600 operator file.


## Slice B — preflight

Status: BLOCKED — Owner launch database/Stripe decision required.

| Check | Result | Evidence |
|---|---|---|
| Slice 07A audit | PASS Round 1 at `0f59933`; review commit `a705c7e` | `REVIEW.md` |
| Production Vercel project | `evolution-3-0` / `prj_xxztNQporsqCJxd35MgrbaN7gqtB` | `evidence/slice-b-project-inventory.txt` |
| Current checkout link | `evolution-3-0-money-preview`; not the 07B target | `evidence/slice-b-project-inventory.txt` |
| Current production deployment | `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`; `www` and apex unchanged | `evidence/slice-b-alias-before.txt` |
| Production env names | Legacy set present; approved Access/origin names missing | `evidence/slice-b-production-env-names.txt` |
| Engine launch data source | Supabase `bnxytinikttypaxixemw`; Stripe `test` | `evidence/slice-b-engine-mode.txt` |

The observed engine state conflicts with the planned launch database
`sjzhbssggonojtodcuzb` and the live launch-walk requirement. No Vercel environment
value, alias, database, buy flag, payment or traffic state was changed.

## Slice B — execution

Status: EVIDENCE READY — all 07B gates pass; independent audit pending.

| Gate | Result | Evidence |
|---|---|---|
| Pre-migration backup | PASS — 484,469 bytes, mode 0600, SHA-256 `ccdd63ad76d0c713b64dd4b4738506bf1191f243ad54ac579908f5e2a04c2cfe` | `evidence/slice-b-pre-migration-backup.txt` |
| Migration 00036–00038 | PASS | `evidence/slice-b-migration-apply.log` |
| Privilege-hardening migration 00039 | PASS — source migration added and applied | `evidence/slice-b-migration-00039.log` |
| Remote schema/probes | PASS — schema 00039; probes 00038 + 00039 pass | `evidence/slice-b-probe-00038-remote.log`, `evidence/slice-b-probe-00039-remote.log` |
| Pre/post data counts | PASS — 2 auth users, 6 horses, 1 DSL, 5.00 inventory, 0 sales, 0 checkouts | `evidence/slice-b-pre-migration-counts.tsv`, `evidence/slice-b-post-migration-counts.tsv` |
| Fly repoint | PASS — `SUPABASE_URL` now resolves to `sjzhbssggonojtodcuzb`; Stripe remains `test` | `evidence/slice-b-fly-repoint.log`, `evidence/slice-b-engine-mode.txt` |
| Production env | PASS — exactly the nine approved names | `evidence/slice-b-production-env-names.txt` |
| Candidate | PASS — READY, Production target, commit `b6cc97b` | `evidence/slice-b-candidate-inspect.json`, `evidence/slice-b-candidate-deployment.json` |
| Candidate routes | PASS via Vercel protection bypass — `/`, `/marketplace`, Mulan, invest all `200` | `evidence/slice-b-candidate-http.log` |
| Buying disabled | PASS — invest state disabled; four purchase proxies `503` | `evidence/slice-b-buy-disabled.log` |
| Browser HAR/secret scan | PASS — 88 requests; no service-role, Stripe, internal-token or Access-secret value | `evidence/slice-b-har.har`, `evidence/slice-b-secret-scan.log` |
| Production aliases | PASS — `www` and apex unchanged | `evidence/slice-b-alias-before.txt`, `evidence/slice-b-alias-after.txt` |
| Cutover DNS | PASS — `cutover` resolves to `76.76.21.21` | `evidence/slice-b-cutover-dns.txt` |
| Alias rehearsal | PASS — prior → candidate → prior; final pointer restored to prior | `evidence/slice-b-rollback.log`, `evidence/slice-b-alias-after.txt` |

The raw Vercel deployment URL uses SSO protection for all non-custom-domain
deployments; app-level checks used the Vercel protection bypass. The public
`cutover.evolutionstables.nz` rehearsal independently passed.

## Slice C — pre-live cutover

Status: BLOCKED — 07D candidate live on `www`; live Stripe binding required.

| Gate | Result | Evidence |
|---|---|---|
| Slice 07B audit | PASS Round 2 at `b6cc97b`; review record `5e22d6f` | `REVIEW.md` |
| Pre-cutover backup | PASS — 489,492 bytes, mode 0600, SHA-256 `98b730135a35b23758b0d1412b61259bd7240f2c97bd7827c95b5a128387a299` | `evidence/slice-c-pre-cutover-backup.txt` |
| Launch baseline | PASS — schema `00039`, 4 accounts (2 synthetic + 2 approved Google), 0 sales, 0 checkouts, inventory 5.00 | `evidence/slice-c-launch-baseline.tsv` |
| Public cutover | PASS — `www` → candidate `dpl_9Tsjh48FQNAvCcMPGB1uYD2KMpxS`; apex redirect `307` to `www` | `evidence/slice-c-release-pointers.txt` |
| Public routes | PASS — `/`, `/marketplace`, Mulan and `/login` return `200` | `evidence/slice-c-public-http.log` |
| Disabled purchase boundary | PASS — invest state disabled; four purchase proxies `503` | `evidence/slice-c-public-http.log` |
| Public rollback rehearsal | PASS — candidate → prior → candidate; final `www` pointer is candidate | `evidence/slice-c-public-rollback.log` |
| Live Access boundary | PASS — anonymous `302`, Access-only `401`, both auth `400` | `evidence/slice-c-access-matrix.log` |
| Google sign-in | PASS — fresh Google sign-in completed PKCE exchange `200` and `/mystable` `200`; direct callback reuse correctly falls back to login | `evidence/slice-c-google-oauth.txt`, `evidence/slice-c-google-signin.png` |
| Live sale/payment walk | PENDING — Owner-approved buyer required | — |

## Historical Slice A — v1.1 run

Status: BLOCKED under the earlier v1.1 run binding; retained for record history.

Baseline: `purchase-journey-visual` at
`4e244bf946de4e13126c00ac1d2b3f326684a7be`.

## Slice A — Private engine protection and service binding

| Gate | Result | Evidence |
|---|---|---|
| Targeted website auth tests | PASS — 16 tests | `evidence/slice-a-engine-auth-tests.log` |
| Full repository verify | PASS — engine 482 passed / 1 skipped, website 144 passed, both builds complete | `evidence/slice-a-verify.log` |
| Purchase fences | PASS — no secret or pricing boundary regression | `evidence/slice-a-purchase-fences.log` |
| Server-only env names | PASS — Access client id/secret, internal token, engine URL and buy flag named without values | `evidence/slice-a-env-names.txt` |
| Direct Fly health | PASS — HTTP 200 | `evidence/slice-a-access-matrix.log`, `evidence/slice-a-fly-status.json` |
| Unsigned direct webhook | PASS — HTTP 400 | `evidence/slice-a-access-matrix.log` |
| Protected engine root | BLOCKED — DNS host does not resolve (`000`) | `evidence/slice-a-access-matrix.log`, `evidence/slice-a-dns.txt` |
| Protected quote without Access | BLOCKED — DNS host does not resolve (`000`) | `evidence/slice-a-access-matrix.log` |
| Cloudflare Access policy | BLOCKED — authenticated account has no `evolutionstables.nz` zone; authoritative DNS is Metaname | `evidence/slice-a-cloudflare-auth.txt`, `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Production alias boundary | PASS — existing Vercel aliases recorded; no alias changed | `evidence/slice-a-vercel-aliases.txt` |
| Whitespace | PASS — exit 0 | `evidence/slice-a-diff-check.log` |

Code result:

```text
✓ engine-client-auth.test.ts (5 tests)
✓ purchase-flow.test.ts (11 tests)
Tests 16 passed (16)
```

The website engine client now requires and sends:

```text
CF-Access-Client-Id: $WEBSITE_ENGINE_ACCESS_CLIENT_ID
CF-Access-Client-Secret: $WEBSITE_ENGINE_ACCESS_CLIENT_SECRET
Authorization: Bearer $WEBSITE_ENGINE_INTERNAL_TOKEN
```

All three are resolved before fetch. Missing Access id, Access secret or internal
bearer fails before any engine request. The names are server-only and have no
`NEXT_PUBLIC_` prefix.

Provider blocker:

```text
Required host: engine.evolutionstables.nz
Cloudflare account: 4a90e0c2bf572bab73cb6fbb38d49577
Cloudflare zone lookup: no zone named evolutionstables.nz
Authoritative DNS: ns1.metaname.net, ns2.metaname.net, ns3.metaname.net
```

No public alias, buy flag, database, sale, payment or traffic state was changed.
The implementation remains uncommitted while Slice A is blocked.



## Slice D — Account state before the live walk

- Implementation commit: `e363b593fbbbc87297f344b7af5f34167353adb2` (engine_v2/website)
- Record commit: pending final evidence record
- Files:
  - `website/src/components/AccountNavBar.tsx` (new)
  - `website/src/lib/accountDisplayName.ts` (new)
  - `website/src/components/NavBar.tsx` (modified)
  - `website/src/app/layout.tsx` (modified)
  - `website/src/components/auth/EntryGateModal.tsx` (modified)
  - `website/src/app/login/LoginForm.tsx` (modified)
  - `website/src/app/login/ForgotPasswordForm.tsx` (modified)
  - `website/src/app/login/actions.ts` (modified)
  - `website/src/app/login/page.tsx` (modified)
  - `website/src/app/auth/callback/route.ts` (modified)
  - `website/src/lib/auth.ts` (modified)
  - `website/tests/account-state.test.ts` (new)
  - `website/tests/entry-gate.test.ts` (modified)
- Gates:
  - `pnpm run lint` ✓
  - `pnpm run typecheck` ✓
  - `bash scripts/assert-design-tokens.sh` ✓
  - All 178 vitest tests ✓ (6 new account-state tests)
- Local evidence artifacts:
  - `evidence/slice-d-local-anonymous-desktop.png`
  - `evidence/slice-d-local-dialog-desktop.png`
- Cutover candidate evidence:
  - Candidate deployment: `dpl_8sStaf9xSzijajzP2cbDp7AxVejz` (READY, production target)
  - `evidence/slice-d-cutover-anonymous-desktop.png` — anonymous desktop with Get Started
  - `evidence/slice-d-cutover-dialog-desktop.png` — dialog open, focus on email field
  - `evidence/slice-d-cutover-anonymous-mobile.png` — anonymous mobile with Get Started in drawer
  - `evidence/slice-d-cutover-dialog-mobile.png` — dialog open, focus on email field
  - `evidence/slice-d-alias-before.txt` — cutover→prior, www/apex unchanged
  - `evidence/slice-d-alias-after.txt` — cutover→prior (rollback complete), www/apex unchanged
  - `evidence/slice-d-rollback.log` — full alias rehearsal log
  - `evidence/slice-d-candidate-inspect.json` — candidate inspection (READY, production target, commit d0046ac)
  - `evidence/slice-d-account-state.md` — final account-state walk summary and blocker
- Desktop close/focus verification:
  - X close → focus returns to Get Started ✓
  - Escape close → focus returns to Get Started ✓
  - Backdrop close → focus returns to Get Started ✓
- Mobile close/focus note: dialog closes correctly; focus restoration to trigger limited by inert drawer (known, acceptable)
- Signed-in desktop/mobile walk: BLOCKED — no authenticated Google session in the launch browser; the synthetic email account is not present in the launch database and database mutation is out of bounds.

## Slice E — Branded Google sign-in before the live walk

Status: BLOCKED — Google rejects the cutover callback with `redirect_uri_mismatch`.

- Implementation commit: `35e1f98dab6f449ccc2d48205c6d8da2391c6c32`
- Candidate: `dpl_4ad1GeAMBVQ4gbgE4kQZk3o9cwyT`
- Production env names: `evidence/slice-e-env-names.txt`
- Candidate inspection: `evidence/slice-e-candidate-inspect.json`
- Return-path probe: `evidence/slice-e-return-path.log`
- Error screenshots: `evidence/slice-e-consent-desktop.png`, `evidence/slice-e-consent-mobile.png`
- `pnpm verify` → exit 0
- Focused Google tests → 17 passed
- Blocker: register `https://cutover.evolutionstables.nz/api/auth/google/callback` (plus the `www` and localhost callbacks) on the existing Google client.

