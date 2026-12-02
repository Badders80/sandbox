# Sprint 07 — Security cutover evidence

Status: Historical Slice A work under the earlier v1.1 run binding is BLOCKED —
server-side Access binding passes; Cloudflare Access and the protected hostname
cannot be provisioned from the current Cloudflare zone. This is not execution
under `PLAN.md` v1.4.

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
