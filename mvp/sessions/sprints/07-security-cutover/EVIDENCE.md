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
