# Sprint 07 — Security cutover evidence

Status: BLOCKED — Slice A v1.4 is partially executed. Cloudflare Access
organization, application, policies and service token exist; the protected
hostname is unresolved because the management token lacks Zone DNS Edit. All
local gates pass.

Baseline: `purchase-journey-visual` at
`88aeecfe969bc06b869c01c06d73024678d5df2c`.

## Slice A — v1.4 run

| Gate | Result | Evidence |
|---|---|---|
| Targeted website auth tests | PASS — 16 tests | `evidence/slice-a-engine-auth-tests.log` |
| Engine service-auth and webhook tests | PASS — 17 tests | `evidence/slice-a-engine-service-auth-tests.log` |
| Full repository verify | PASS — website 172, engine 482 passed / 1 skipped; both builds | `evidence/slice-a-verify.log` |
| Purchase fences | PASS | `evidence/slice-a-purchase-fences.log` |
| Whitespace | PASS — exit 0 | `evidence/slice-a-diff-check.log` |
| Cloudflare account token | PASS — active | `evidence/slice-a-cloudflare-auth.txt` |
| Access organization, application and policies | PASS — Owner allow policy plus service-token Service Auth policy | `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Website Access credential | PASS — mode-0600 file; values not recorded | `evidence/slice-a-cloudflare-policy.redacted.txt` |
| Direct Fly health | PASS — HTTP 200 | `evidence/slice-a-access-matrix.log`, `evidence/slice-a-fly-status.json` |
| Unsigned direct webhook | PASS — HTTP 400 | `evidence/slice-a-access-matrix.log` |
| Protected engine hostname | BLOCKED — no `engine` DNS record; `000` | `evidence/slice-a-dns.txt`, `evidence/slice-a-access-matrix.log` |
| DNS write access | BLOCKED — management token returns HTTP 403 for zone DNS records | `evidence/slice-a-cloudflare-auth.txt` |
| Production aliases | PASS — existing `www` and apex pointers unchanged | `evidence/slice-a-vercel-aliases.txt` |

### Current position

- Cloudflare organization auth domain: `green-flower-e054.cloudflareaccess.com`.
- Access application ID: `846e918b-1e83-4999-80bc-a482b12c559e`.
- Service token ID: `9671e63a-4cac-4cb2-95b4-bdc2c9545321`.
- Owner policy: allow `alex@evolutionstables.nz`.
- Website policy: `non_identity`, restricted to the service token above.
- Service token duration: `forever`.
- No public alias, buy flag, database, sale, payment or production traffic state
  changed.

### Blocked path

Add `Zone → DNS → Edit` for `evolutionstables.nz` to the management token, or
create this proxied record manually:

```text
Type: CNAME
Name: engine
Target: engine-curious-dew-5954.fly.dev
Proxy: enabled
TTL: Auto
```

After DNS resolves, run the anonymous, Access-only and both-auth probes and
replace `evidence/slice-a-access-matrix.log` with the complete matrix.

### Security note

The management API token was exposed in chat. It must be revoked or rotated
after DNS provisioning. The Access service-token client secret was not exposed
and remains only in the mode-0600 operator file.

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
