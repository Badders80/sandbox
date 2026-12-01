# Sprint 04 evidence — plan baseline

Status: PLAN REVIEW READY — no Sprint 04 slice has executed

This record captures the entry facts used by `PLAN.md` v1. It is not slice
evidence and does not approve execution.

## Implementation baseline

```text
branch: purchase-journey-visual
HEAD:   1f620e8
```

The only untracked implementation files at baseline are the pre-existing banner
PDFs and `website/.impeccable/`.

## Repository gate

`pnpm verify` from `/home/evo/evolution/engine_v2/website` exited 0:

```text
engine:  442 passed / 1 skipped
website: 99 passed
engine build: PASS
website build: PASS
```

The engine gate includes the operator authentication test and the full
purchase, webhook, reservation and ledger suites.

## Hosted engine baseline

Fly app `engine-curious-dew-5954`:

```text
region: syd
machines: 1
size: shared-cpu-1x / 1024 MB
release: v5
state: started
checks: 1 total, 1 passing
image: deployment-01M8QQZWNGFMBTQ64CBW502CKG
```

Live access checks:

```text
GET /api/health  -> 200
GET /            -> 401 anonymously
GET /            -> 200 with configured operator Basic Auth
```

No credential values are recorded.

## Supabase baseline

`supabase projects list` reported:

- launch pilot `sjzhbssggonojtodcuzb` — `ACTIVE_HEALTHY`, linked;
- disposable test target `bnxytinikttypaxixemw` — `INACTIVE`, available for the
  guarded Sprint 04 restore;
- no project substitution is permitted without plan review.

Read-only launch-pilot guard:

```text
00035	6	4	5	1	1	0	0	5.00	5.00	2	2
```

Columns: schema, horses, parties, party roles, DSLs, published DSLs, sales,
checkouts, listed stake, remaining stake, Auth users, account rows.

## Vercel baseline

`vercel project ls` reported the accepted `evolution-3-0-preview` and production
`evolution-3-0` projects. No Sprint 04 dedicated preview exists yet; Slice A owns
its creation and must leave the accepted preview unchanged.

## Planning boundary

- No purchase, Identity session, Checkout session or sale was created.
- No Supabase project was resumed, reset or restored.
- No Vercel environment was changed.
- No production alias or DNS record was changed.
- The launch pilot remains at the baseline above.
- Exposed/test credential rotation remains deferred to the end of the work stream,
  before the Sprint 06 security cutover.
