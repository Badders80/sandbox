# Sprint 04 evidence — plan baseline

Status: PLAN REVISION READY — PLAN v1.1 resolves Round 1 WARN; no Sprint 04 slice has executed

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

## Plan review — Round 1

- Reviewed plan: `PLAN.md` v1 at sandbox commit `ecf8900`.
- Original plan SHA-256:
  `e9a50b98555eb49f1453a24ff17ad5f7d0edc89d01ee753c0b50c441cea8a9fe`.
- Verdict: WARN.
- Medium finding: no live hosted payment-failure walk for the required
  `payment_intent.payment_failed` event family.
- Low findings: preserve the exact executed-pack artifact/recovery pointer for
  Sprint 05; clarify that `WEBSITE_BUY_ENABLED` is false when Slice B starts and
  flips only after the private boundary passes.
- Audit artifact: `REVIEW.md`, 7,004 bytes, SHA-256
  `61cafebf007dedd55f6884dec2de280e9b72dcd87f65d457d69612d9463ca091`.

## PLAN v1.1 resolution

- Slice C now requires a real Stripe test-mode declined card through hosted
  Checkout, a signed `payment_intent.payment_failed` webhook delivered with 2xx,
  no sale and no success/email side effect.
- The failed-payment hold must expire/release once with inventory restored before
  Slice C can pass. A fixture or unsigned event is explicitly rejected.
- Slice E now preserves the exact served executed-pack bytes as
  `slice-e-executed-pack.pdf` in the slice evidence directory and creates a
  protected post-walk test backup plus `slice-e-recovery-manifest.json` for Sprint 05.
- Slice A creates the dedicated preview with `WEBSITE_BUY_ENABLED=false`; Slice B
  verifies the service boundary, then flips it true, redeploys and runs the walk.
- No Sprint 04 slice has executed and no provider/database state has changed.

## PLAN v1.1 verification

- Revised plan SHA-256:
  `ec430435bd9eed7394de01b1ddbd77b4dd96fcc41b5da393e12992155de8a59b`.
- `just -f sessions/sprints/justfile check-sprint 04-production-money-path` → PASS.
- `git diff --check` on the Sprint 04 planning package → exit 0.
- Secret-pattern scan found no secret values; the only match was the literal
  forbidden prefix `sk_live_` in the Stripe test-mode rule.
- No Sprint 04 slice has executed.
