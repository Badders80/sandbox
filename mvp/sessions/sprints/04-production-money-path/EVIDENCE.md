# Sprint 04 evidence — plan baseline

Status: SLICE C STEP 1 COMPLETE — Slice B audit PASS at `REVIEW.md` commit
`daa6a40`; Owner accepted 2026-12-02

The independent Slice B audit returned PASS at `daa6a40`. The Owner accepted it on
2026-12-02, and Slice C is authorized.

## Slice C Step 1 — hosted webhook setup

- Hosted Stripe test webhook registered:
  `we_1UhxLEJ2fl0Q0SxY7Ayt3114` →
  `https://engine-curious-dew-5954.fly.dev/api/stripe/webhook`.
- Events: Identity created/requires-input/verified/canceled, Checkout
  completed/expired, and PaymentIntent payment_failed. Test mode only.
- Fly secrets `STRIPE_SECRET_KEY` and `STRIPE_WEBHOOK_SECRET` are deployed.
  Fly release v8 is complete. Evidence: `evidence/slice-c-webhook.log`.
- Live probe: health 200; unsigned webhook 400.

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

## PLAN v1.2 authorization

- PLAN SHA-256:
  `563622b7ceb01f673b7f9cd1845be89aafc85db7295b5c93f11c2207ee2137e6`.
- The Owner accepted PLAN v1.2 on 2026-12-01 and authorized Slice A execution,
  stopping at the Slice A audit boundary.

---

# Sprint 04 evidence — Slice A

Status: EVIDENCE READY — isolated test stack, service boundary and dedicated preview complete

## Implementation and hosted service boundary

- Implementation commit: `3a47db6` (`feat(auth): add website-to-engine internal bearer`).
- Fly release: v6, complete.
- Fly Machine: `8d9269be215098`, Sydney, one 1 GB shared-cpu Machine, 1/1 check passing.
- Fly image: `deployment-01M8QV5X73VA13RYYS15E6P9TS`.
- `pnpm verify` exited 0: engine 448 passed / 1 skipped; website 101 passed; both builds passed.
- `evidence/slice-a-auth.log` proves the hosted matrix:
  - health 200 unauthenticated;
  - operator home 401 anonymous and 200 with Basic Auth;
  - purchase API 401 without internal bearer and reaches its 400 validation response with it;
  - expiry route 401 without its route-owned secret;
  - Stripe webhook 400 for an unsigned request.
- `evidence/slice-a-operator-test-stack.png` and `.txt` capture the authenticated
  operator home after the test-database repoint; `Operator console` and
  `Mulan The Brave (NZ)` are present.

## Supabase test target

- `evidence/slice-a-projects-before.json` records the pilot `linked:true` and the test
  project `INACTIVE/linked:false` before any link change.
- The Owner approved pausing the retired `evo-02-prod` project. It is `INACTIVE`.
- `evidence/slice-a-projects-linked.json` proves test project
  `bnxytinikttypaxixemw` is `ACTIVE_HEALTHY/linked:true` and the launch pilot is
  `ACTIVE_HEALTHY/linked:false`.
- `evidence/slice-a-supabase-restore-error.json` preserves the initial HTTP 403
  `free_project_limit` blocker before the retired project was paused.
- `evidence/slice-a-backup-preflight.txt` verifies the 424,577-byte mode-0600 backup,
  SHA-256 `c6581c2735233fe71983bfda73e8fffe9bde5a9e2290a40fdd57e8158764c66e`,
  and the required table-data entries including Auth users.
- A transactionally guarded full restore was attempted and rolled back cleanly when
  the managed platform rejected dropping `pgrst_drop_watch` as non-owner; the failure
  is retained in `evidence/slice-a-restore.log`.
- Because the test project already held the accepted `00033` baseline, execution
  continued from the source of truth: dry-run selected only `00034` and `00035`;
  `supabase db push --linked` applied both and reached schema `00035`.
- `evidence/slice-a-provision-auth.sh` recreated exactly the two test identities from
  the protected Sprint 03 credential file; `evidence/slice-a-auth-users.json` records
  two Auth users and two matching account rows with masked emails.
- `evidence/slice-a-parity-hashes.tsv` proves exact selected-column parity between the
  pilot and test target for horses, parties, party roles and DSLs.
- `evidence/slice-a-test-guard.tsv` is:
  `00035 6 4 5 1 1 0 0 5.00 5.00 2 2`.
- `evidence/slice-a-engine-test-target.json` proves the hosted engine compiled Mulan
  documents for the test-only account ID `08071624-2c54-4afa-bcd4-19b6b67b7311`
  (`Sprint 04 Owner Test`), returning pack version `1.0.4` and HTTP 200.

## Dedicated Vercel preview

- Project `evolution-3-0-money-preview` was created at project ID
  `prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`.
- `evidence/slice-a-vercel-project.json` records root directory `website`, framework
  `nextjs`, Node `22.x`, install `pnpm install --frozen-lockfile`, build `pnpm build`.
- `evidence/slice-a-vercel-env.txt` records exactly six encrypted variables, all scoped
  to `preview`: Supabase URL/key, engine URL/internal token, buy flag and R2 origin.
- Preview deployment `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` is READY at
  `https://evolution-3-0-money-preview-r7lq3r1fy-baddeley0-2132s-projects.vercel.app`.
  `evidence/slice-a-vercel-inspect.txt` records target `preview`.
- An unintended first production-target deployment was deleted; the final deployment
  list contains only the Preview deployment in `evidence/slice-a-vercel-deployments.json`.
- Vercel Authentication was disabled only on this dedicated project; the final
  protection state is in `evidence/slice-a-vercel-protection.json`.
- `evidence/slice-a-preview-public.log` proves `/`, `/marketplace`, Mulan, `/login`
  and the Mulan invest route return 200; the invest page exposes
  `data-purchase-state="disabled"`; all four purchase proxies return the locked 503.

## Safety and rollback

- `evidence/slice-a-pilot-guard.tsv` remains:
  `00035 6 4 5 1 1 0 0 5.00 5.00 2 2`.
- The accepted Sprint 03 rollback alias still returns 200 and remains fail-closed in
  `evidence/slice-a-sprint03-preview-regression.log`.
- Production aliases still point to
  `evolution-3-0-pxlk9671v-baddeley0-2132s-projects.vercel.app` in
  `evidence/slice-a-alias-final.txt`; the production site returns 200.
- Fly currently points at the test database. `evidence/slice-a-fly-test-target.txt`
  records one healthy Sydney Machine on release v6.
- Fly rollback pointer: previous complete release v5; current release v6.
- No Identity, Checkout, sale or purchase mutation occurred.

## Artifacts

- `evidence/slice-a-env.log`
- `evidence/slice-a-auth.log`
- `evidence/slice-a-final-verify.log`
- `evidence/slice-a-auth-users.json`
- `evidence/slice-a-backup-preflight.txt`
- `evidence/slice-a-engine-test-target.json`
- `evidence/slice-a-migration-dry-run.txt`
- `evidence/slice-a-migration-push.txt`
- `evidence/slice-a-parity-hashes.tsv`
- `evidence/slice-a-provision-auth.sh`
- `evidence/slice-a-restore.log`
- `evidence/slice-a-test-guard.tsv`
- `evidence/slice-a-pilot-guard.tsv`
- `evidence/slice-a-fly-before.txt`
- `evidence/slice-a-fly-after-auth.txt`
- `evidence/slice-a-fly-deployment.json`
- `evidence/slice-a-fly-releases.txt`
- `evidence/slice-a-fly-final.txt`
- `evidence/slice-a-fly-test-target.txt`
- `evidence/slice-a-secrets.txt`
- `evidence/slice-a-secrets-test-target.txt`
- `evidence/slice-a-projects-before.json`
- `evidence/slice-a-projects-blocked.json`
- `evidence/slice-a-projects-linked.json`
- `evidence/slice-a-projects-final.json`
- `evidence/slice-a-supabase-restore-error.json`
- `evidence/slice-a-vercel-after.txt`
- `evidence/slice-a-vercel-project.json`
- `evidence/slice-a-vercel-deployment.json`
- `evidence/slice-a-vercel-deployments.json`
- `evidence/slice-a-vercel-env.txt`
- `evidence/slice-a-vercel-inspect.txt`
- `evidence/slice-a-vercel-protection.json`
- `evidence/slice-a-preview-public.log`
- `evidence/slice-a-alias-final.txt`
- `evidence/slice-a-sprint03-preview-regression.log`
- `evidence/slice-a-operator-home.png`
- `evidence/slice-a-operator-home.txt`
- `evidence/slice-a-operator-test-stack.png`
- `evidence/slice-a-operator-test-stack.txt`

## Slice A boundary

Slice A is evidence-ready for independent audit. No Stripe session, Identity session,
Checkout hold or sale was created. Slice B remains prohibited until the Slice A audit
returns PASS and the Owner accepts it.

---

# Sprint 04 evidence — Slice B

Status: EVIDENCE READY — authenticated quote and legal pack reach the
Identity-required boundary; no Identity, checkout or sale was created

Reviewed planning boundary: PLAN v1.5 SHA-256
`6198f492924d8004919b04bfeffa7ab241ee1e209a25bb6afe803737a0372547`;
execution SHA-256
`5202d1e39700cc1f27ee5bf99378d9cc543b46d381e912a8494a20c1d48531d1`.

## Boundary correction

The approved Slice B contract originally required reaching Pay while also forbidding
Identity session creation. The test account is `unverified`, and the application
correctly does not expose Pay until Identity is verified. PLAN v1.4 corrects the
contract to stop at complete legal acceptance with Start Identity enabled. Slice C owns
the real hosted Identity session and the transition to Pay.

## Implementation and hosted releases

- Implementation: `purchase-journey-visual` at
  `3a47db6e027f8b6b561c770a81bbd11b02c75394`.
- Fly: `engine-curious-dew-5954`, release v6, Machine `8d9269be215098`, Sydney.
- Dedicated Vercel project: `evolution-3-0-money-preview`
  (`prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`).
- Current Preview: `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib`, target `preview`,
  `READY`, Node `22.x`, application runtime `nodejs22.x`.
- Rollback Preview: `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht`, retained and still disabled.
- Evidence: `evidence/slice-b-vercel-deployment.json`,
  `evidence/slice-b-vercel-env.json`.
- After the walk, `evidence/slice-b-fly-status-after.json` shows the single Sydney
  Machine returned to `stopped` under autostop, and
  `evidence/slice-b-fly-releases.json` shows release v6 `complete` with v5 retained.

## Pre-flip and enablement

- `evidence/slice-b-warmup.log`: Fly started from `stopped`; first health probe was
  HTTP 200.
- `evidence/slice-b-preflight.log`: health 200; operator 401 anonymous / 200 Basic;
  purchase API 401 anonymous / 400 with internal bearer; expiry 401 without its
  route secret; unsigned webhook 400.
- `evidence/slice-b-disabled-before.log`: public routes returned 200, the invest page
  exposed `data-purchase-state="disabled"`, and all four purchase proxies returned the
  locked 503.
- `WEBSITE_BUY_ENABLED=true` was written only to the dedicated project's Preview scope.
  The environment remains six encrypted Preview-only variables; no production or
  Sprint 03 environment changed.

## Authenticated handoff

- The Owner test identity signed in through the Preview. Cookie metadata proves one
  Supabase auth cookie with `HttpOnly=true`, `Secure=true`, `SameSite=Lax`; the cookie
  value is not recorded. Evidence: `evidence/slice-b-cookie-metadata.json`.
- The live engine quote returned DSL
  `ff316bf4-dce2-4160-b502-c89b58adf632`, stake `0.5`, initial payment `162.50`,
  monthly payment `32.50`, term start `2026-12-01`, end `2027-06-30`, seven months and
  investor split `75`. Evidence: `evidence/slice-b-quote.json`.
- The compiled Investor Pack is version `1.0.4`. PDS SHA-256 is
  `ec474a125f37e280c4a87fafeea93b576805b6b6fed149a40c6a6c6148d3b320`;
  Syndicate Agreement SHA-256 is
  `38cb1d1044bc3933343c0e299bbf36ff71802a9af4c12976b61a529c75b67521`.
  Evidence: `evidence/slice-b-documents.json`.
- Browser state recorded in `evidence/slice-b-walk.log`:
  - signed in;
  - PDS and SA accepted after scrolling each complete document;
  - all seven statutory declarations accepted;
  - signature exactly `Sprint 04 Owner Test`;
  - nine of nine acceptance controls checked;
  - Start Identity enabled;
  - no Identity request was made.
- `evidence/slice-b-api-requests.json` lists only two quote requests and one documents
  request. `evidence/slice-b-auth.har` contains the authenticated handoff with cookie,
  authorization and set-cookie fields removed and response content omitted.
- Desktop and mobile legal-complete captures:
  `evidence/slice-b-legal-complete-desktop.png` and
  `evidence/slice-b-legal-complete-mobile.png`.
- `evidence/slice-b-public-after.log` rechecks `/`, `/marketplace`, Mulan, `/login`
  and the direct invest route after the flip; all returned 200.

## Unauthenticated direct-route gate

- `evidence/slice-b-unauth-requests.json` contains only the read-only quote request.
- `evidence/slice-b-unauth-advance-requests.json` is empty after advancing to the
  sign-in gate.
- `evidence/slice-b-unauth-invest.png` and
  `evidence/slice-b-unauth-advance.png` capture the direct invest page and sign-in
  boundary. No documents, Identity or checkout request occurred.

## Database and isolation guards

- `evidence/slice-b-test-guard-before.tsv`:
  `00035	0	0	2	2	5.00	5.00`.
- `evidence/slice-b-test-guard-after.tsv`:
  `00035	0	0	2	2	5.00	5.00`.
- `evidence/slice-b-db-comparison.json` proves account
  `08071624-2c54-4afa-bcd4-19b6b67b7311`, legal name `Sprint 04 Owner Test`,
  KYC `unverified`, DSL identity, listed/remaining stake `5.00`, minimum `0.50`,
  step `0.50`, expected initial payment `162.5000`, expected monthly payment
  `32.5000` and expected term seven months.
- `evidence/slice-b-old-preview-regression.log`: the Sprint 03 rollback preview still
  exposes the disabled marker and its quote proxy still returns 503.

## Security note

The browser network diagnostic exposed the protected test login password in raw
`postData` during this run. The raw HAR was deleted before retention; the retained
Slice B HAR was filtered to remove cookie, authorization and set-cookie fields. No
password, cookie value, JWT, bearer token or private key is retained in Slice B
evidence. The Owner's mandatory end-of-stream credential rotation remains in force.
`evidence/slice-b-secret-scan.log` and
`evidence/slice-b-full-secret-scan.log` record zero matches for the two test passwords,
operator password, internal token, expiry secret, JWT shape and Stripe secret shape;
the sanitized HAR has zero request cookies, response cookies, authorization headers or
set-cookie headers.

## Artifacts

- `evidence/slice-b-warmup.log`
- `evidence/slice-b-preflight.log`
- `evidence/slice-b-disabled-before.log`
- `evidence/slice-b-vercel-env.json`
- `evidence/slice-b-vercel-deployment.json`
- `evidence/slice-b-fly-status-after.json`
- `evidence/slice-b-fly-releases.json`
- `evidence/slice-b-walk.log`
- `evidence/slice-b-quote.json`
- `evidence/slice-b-documents.json`
- `evidence/slice-b-cookie-metadata.json`
- `evidence/slice-b-har.har`
- `evidence/slice-b-auth.har`
- `evidence/slice-b-api-requests.json`
- `evidence/slice-b-secret-scan.log`
- `evidence/slice-b-full-secret-scan.log`
- `evidence/slice-b-final-verify.log`
- `evidence/slice-b-check-sprint.log`
- `evidence/slice-b-diff-check.log`
- `evidence/slice-b-unauth-invest.png`
- `evidence/slice-b-unauth-invest.txt`
- `evidence/slice-b-unauth-requests.json`
- `evidence/slice-b-unauth.har`
- `evidence/slice-b-unauth-advance.png`
- `evidence/slice-b-unauth-advance.txt`
- `evidence/slice-b-unauth-advance-url.txt`
- `evidence/slice-b-unauth-advance-requests.json`
- `evidence/slice-b-unauth-advance.har`
- `evidence/slice-b-legal-complete-desktop.png`
- `evidence/slice-b-legal-complete-mobile.png`
- `evidence/slice-b-public-after.log`
- `evidence/slice-b-test-guard-before.tsv`
- `evidence/slice-b-test-guard-after.tsv`
- `evidence/slice-b-db-comparison.json`
- `evidence/slice-b-old-preview-regression.log`
