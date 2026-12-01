# Sprint 04 — Production money path execution plan

Plan version: 1.5 (2026-12-01 — hosted return-URL allowlist added to Slice C)
Plan status: APPROVED — Slice A PASS accepted; Slice B executed to its corrected boundary
Owner: Evo
Planner / Executor: Codex in the current chat
Auditor: Owner-operated separate chat, recorded in `REVIEW.md`

Parent: `/home/evo/sandbox/mvp/LAUNCH-DOD.md`, work plan D and the Sprint 4 exit
gate. The commercial trust floor remains `/home/evo/sandbox/mvp/DOD.md`.

## One-sentence outcome

One test-mode buyer completes a hosted purchase against an isolated Supabase
copy through the live Fly engine and a dedicated Vercel preview, producing one
sale and an executed pack while the four commercial refusals, concurrent
purchasers, stale holds and ledger invariants all pass without mutating the
accepted launch pilot.

## Entry facts

- Accepted implementation branch: `purchase-journey-visual`.
- Current implementation commit: `1f620e8` (`feat(engine): protect operator console`).
- Sprint 01: Round 5 audit PASS. Sprint 02: Round 8 audit PASS. Sprint 03: Round 7
  closure audit PASS and Owner accepted.
- Accepted launch pilot: `sjzhbssggonojtodcuzb`, schema `00035`, 6 horses,
  4 parties, 5 party roles, 1 DSL, 1 published DSL, 0 sales, 0 checkouts,
  Mulan 5.00 listed / 5.00 remaining, 2 Auth users and 2 accounts.
- Existing preview `evolution-3-0-preview` is accepted, persistent and
  fail-closed. It is a reference target, not the Sprint 04 target.
- Fly CLI is installed at `/home/evo/.fly/bin/flyctl`. Account
  `baddeley0@gmail.com` is on the Free plan in good standing.
- Fly app `engine-curious-dew-5954` is deployed in Sydney on one
  `shared-cpu-1x` 1 GB Machine with autostop/autostart.
- Fly release v5 runs `1f620e8`; `/api/health` returns 200.
- The engine operator console uses HTTP Basic Auth. Public paths are
  `/api/health` and the signature-verified `/api/stripe/webhook`.
- The Fly app is currently attached to the accepted pilot for read-only operator
  access. No purchase route has been called from the hosted engine.
- Stripe CLI is authenticated to test account `acct_1TLJdLJ2fl0Q0SxY`.
- The disposable Supabase project `bnxytinikttypaxixemw` exists, is inactive and
  is reserved for disposable money-path testing.
- A custom backup of the accepted pilot exists at
  `/home/evo/.supabase/pilots/backups/sjzhbssggonojtodcuzb-20261201T001815Z.dump`,
  mode 0600.

## Position in the build

- **Serves:** LAUNCH-DOD D steps 10–12 and the Sprint 4 exit gate.
- **Depends on:** Sprint 01 purchase flow, Sprint 02 sale/executed pack,
  Sprint 03 persistent website/Auth/RLS/rollback, and the approved Fly host.
- **Feeds:** Sprint 05, which needs a sale, executed pack and recoverable test
  environment from Sprint 04.

## Scope lock

In:

- a dedicated production-equivalent test Supabase project restored from the
  accepted pilot backup and guarded by project ref;
- a dedicated Vercel preview deployment that points at the test Supabase project
  and the Fly engine;
- server-to-server authentication between the Vercel website and Fly purchase API;
- Stripe test-mode hosted webhooks and Stripe Identity test-mode lifecycle;
- concurrent inventory reservation, stale-hold expiry and full-allocation tests;
- one hosted test-mode purchase that writes exactly one sale and executed pack;
- the four commercial refusals and ledger agreement against the test stack;
- rollback instructions and current deployment identifiers;
- evidence commands, artifacts, browser screenshots and cloud guards.

Out:

- live Stripe keys, real card charges, live Identity verifications or real customer data;
- mutation or reset of launch pilot `sjzhbssggonojtodcuzb`;
- production Vercel project `evolution-3-0`, production aliases or DNS;
- changing the accepted Sprint 03 preview environment;
- automated customer email or production operator notifications;
- Cloudflare Access, final production cutover or credential rotation;
- multi-horse, multi-owner, billing portal, refunds, payouts, tax or archive recovery.

## Environment contract

### Launch pilot — reference only

- Project ref: `sjzhbssggonojtodcuzb`.
- Purpose: accepted public data, RLS and launch baseline.
- Allowed operations in Sprint 04: read-only guards and comparison queries.
- Forbidden: migration, reset, seed, sale, checkout, Auth-user mutation, content edit.

### Sprint 04 test database — isolated target

- Project ref: `bnxytinikttypaxixemw`.
- Purpose: production-equivalent purchase-test ledger.
- Entry guard: the project ref must match exactly before any resume, reset,
  restore, migration or write.
- Restore source: the accepted pilot custom backup named above.
- Required post-restore baseline: schema `00035`, 6 horses, 4 parties, 5 party
  roles, 1 DSL, 1 published DSL, 0 sales, 0 checkouts, Mulan 5.00 / 5.00, and the
  same Auth/account rows as the backup.
- If the project cannot be resumed or restored, stop for Owner direction. Do not
  substitute the launch pilot.

### Engine host — Fly

- App: `engine-curious-dew-5954`.
- Region: `syd`.
- Machine: exactly one `shared-cpu-1x`, 1 GB.
- Runtime: Node 22 plus Python 3, ReportLab 5.0.0, Poppler and DejaVu fonts.
- Autostop/autostart stays enabled except during the final walk, when one Machine
  may be kept warm for reliable webhook timing; restore autostop immediately after.
- Secrets: Supabase test URL/service-role key, `ENGINE_INTERNAL_TOKEN`,
  Stripe test secret, hosted webhook secret, expiry secret and operator Basic
  credentials.
- Forbidden: putting any secret in `fly.toml`, the website or tracked files.

### Website host — dedicated Vercel preview

- Create a dedicated project/environment for Sprint 04. Suggested name:
  `evolution-3-0-money-preview`.
- Target: `preview`; Node 22 project/build configuration.
- Environment names: `WEBSITE_SUPABASE_URL`, `WEBSITE_SUPABASE_ANON_KEY`,
  `WEBSITE_ENGINE_URL`, `WEBSITE_ENGINE_INTERNAL_TOKEN`, `WEBSITE_BUY_ENABLED`,
  `WEBSITE_R2_PUBLIC_URL`.
- `WEBSITE_BUY_ENABLED=false` on creation and throughout Slice A. Slice B starts
  with it false, verifies the private service boundary, then flips it to true,
  redeploys, and runs the hosted purchase-handoff walk. It never starts as true.
- The accepted `evolution-3-0-preview` project remains unchanged.

### Stripe

- Test mode only. No `sk_live_` or restricted live key may be read or deployed.
- Hosted webhook points to
  `https://engine-curious-dew-5954.fly.dev/api/stripe/webhook`.
- Required event families: Identity verification session state, Checkout session
  completed/expired and PaymentIntent failure.
- The webhook secret is specific to this hosted endpoint and lives only on Fly.
- Stripe CLI forwarding may be used for diagnostics, but the acceptance gate uses
  Stripe's hosted webhook delivery.

## Locked decisions

1. The engine remains the only price and sale authority. The website never prices,
   compiles documents, holds Stripe secrets or writes sales.
2. Website-to-engine purchase calls use a server-only
   `ENGINE_INTERNAL_TOKEN`. The secret never reaches the browser.
3. Operator UI remains protected by HTTP Basic Auth. Purchase API requests use
   the internal bearer token. The Stripe webhook uses signature verification.
4. The launch pilot is never the purchase-test target. Only
   `bnxytinikttypaxixemw` may be reset/restored for Sprint 04.
5. The Sprint 03 preview is never repointed. Sprint 04 gets a separate preview.
6. Stripe remains in test mode. Identity acceptance requires a real Stripe-signed
   hosted event; a database fixture or unsigned curl is not accepted.
7. Inventory is enforced at the database transaction boundary. UI state and
   concurrent HTTP requests cannot become the source of truth.
8. A waitlist control can record notification interest only. It gives no priority,
   queue position, reservation or ownership claim.
9. Exposed/test credential rotation remains mandatory at the end of the work
   stream, before the Sprint 06 cutover. It is not a Sprint 04 blocker.
10. No production alias, DNS, launch pilot or Sprint 03 preview may change.

## Slice plan

### Slice A — Isolated hosted stack and service boundary

- **Serves:** D step 10 environment groundwork and the security boundary needed
  before any purchase request.
- **Entry state:** implementation `1f620e8`; Fly health 200; pilot unchanged;
  disposable test project inactive; no Sprint 04 preview exists.
- **Build:**
  1. Record the current Supabase CLI link and assert that the launch pilot is the
     linked project before changing anything. Resume/activate the inactive test
     project only after recording its exact ref `bnxytinikttypaxixemw`.
  2. Run `supabase link --project-ref bnxytinikttypaxixemw` using the protected
     test-project password without printing it. Re-run `supabase projects list` and
     require exactly the test project to show `linked:true` and the launch pilot to
     show `linked:false`. No `--linked` database operation may run before this gate.
  3. Verify the restore source before use: mode 0600, 424,577 bytes, SHA-256
     `c6581c2735233fe71983bfda73e8fffe9bde5a9e2290a40fdd57e8158764c66e`,
     and `pg_restore --list` contains data entries for horses, parties, party roles,
     DSLs, sales, checkout sessions and Auth users.
  4. Restore the accepted custom backup into the test project using the direct test
     host/credentials, never a `--linked` reset. Verify schema `00035` and exact data
     parity against the backup baseline. Any ref mismatch stops before restore.
  5. Create/resolve the test project's service-role key without printing it. Generate
     `ENGINE_INTERNAL_TOKEN` in the protected external operator file; never print it.
  6. Add `ENGINE_INTERNAL_TOKEN` support. Engine middleware must:
     - keep the operator console behind Basic Auth;
     - keep `/api/health` public;
     - keep `/api/stripe/webhook` public only for signed Stripe requests;
     - require `Authorization: Bearer <ENGINE_INTERNAL_TOKEN>` on
       quote/documents/identity/checkout;
     - let `/api/purchase/expire` reach its existing `ENGINE_EXPIRE_SECRET` guard.
  7. Update `website/src/lib/engineClient.ts` to send the internal bearer token from
     server-only `WEBSITE_ENGINE_INTERNAL_TOKEN`; no `NEXT_PUBLIC_` variable and no
     client exposure. Add both names to their `.env.example` files.
  8. Add named tests: engine service-auth middleware cases (health public, Stripe
     webhook bypass, operator Basic, purchase bearer required, expiry route guard
     path) and website engine-client tests proving the bearer is sent and the token
     is absent from client-visible code.
  9. Repoint Fly secrets from the pilot to the test database and deploy the tested
     image. Root remains authenticated; anonymous access stays 401.
 10. Create the dedicated Vercel project with monorepo root `website`, Node 22,
     install `pnpm install --frozen-lockfile`, build `pnpm build`, and all runtime
     variables scoped to Preview only. Set `WEBSITE_BUY_ENABLED=false`, point it at
     Fly and the test database, and deploy only a Preview target.
 11. Record Fly release, Vercel project/deployment IDs, build settings, test project
     ref, backup hash and rollback pointers.
- **Pass condition:** the dedicated preview and Fly engine are both healthy; the
  authenticated operator console reads the test copy; anonymous operator/private
  API access is denied; internal-token purchase access succeeds; the launch pilot
  and Sprint 03 preview are unchanged.
- **Gates:**
  - `pnpm verify` from the implementation root → exit 0.
  - Targeted auth tests → pass: operator 401 without Basic, 200 with Basic;
    purchase API 401 without internal bearer and successful with it; expiry guard
    remains route-owned; website client sends the token only server-side.
  - Supabase link gate → test project `linked:true`, launch pilot `linked:false`
    before any linked command.
  - Backup preflight → mode, bytes, SHA-256 and `pg_restore --list` table-data checks pass.
  - `curl /api/health` on Fly → 200 without secrets.
  - Test DB and pilot guards → exact project refs and expected counts.
  - Fly `status` → one Machine, 1/1 check.
  - Vercel project inspection → root `website`, Node 22, Preview-only environment
    names, target `preview`, and no Production environment assignment.
  - Evidence artifacts: `slice-a-env.log`, `slice-a-auth.log`,
    `slice-a-test-guard.tsv`, `slice-a-pilot-guard.tsv`, deployment JSON, browser
    screenshot of authenticated operator home.
- **Out of bounds:** Stripe checkout sessions, Identity sessions, sales, pilot
  writes, production aliases, DNS, credential rotation.
- **Hands to next slice:** dedicated preview, test DB and service boundary are
  accepted; purchase remains disabled.

### Slice B — Hosted public and authenticated purchase handoff

- **Serves:** D steps 9–10 integration under the hosted engine.
- **Entry state:** Slice A PASS accepted; dedicated preview
  `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` with `WEBSITE_BUY_ENABLED=false`; test DB has
  0 checkouts and 0 sales; Fly may be autostop-cold.
- **Build:**
  1. Warm Fly and prove `/api/health` plus the existing internal-token boundary before
     changing any Vercel buy flag. Record the current preview and Fly releases as
     rollback pointers.
  2. Prove the dedicated preview is still disabled before the flip: invest page shows
     `data-purchase-state="disabled"` and purchase proxies return the locked 503.
  3. Upsert `WEBSITE_BUY_ENABLED=true` on the dedicated Vercel project's Preview scope
     only, then deploy a new Preview. Preserve `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` as
     the rollback deployment.
  4. Prove public marketplace/Mulan reads and login/session cookies from the new
     Preview. Use only the protected Sprint 04 Owner test identity.
  5. Complete legal-name confirmation if required, choose a 0.5% stake, accept PDS/SA
     and all seven declarations with the exact legal name, and reach the
     Identity-required state. Verify Start Identity is enabled, but do not start an
     Identity session; that call belongs to Slice C.
  6. Capture HAR/network proof that browser calls stay on website-owned routes; the
     server-side proxy alone receives quote/documents and sends the internal bearer.
     Persist the quote, legal versions, document hashes and account identity and compare
     them with the test DB. No browser response may contain a service-role, Stripe or
     internal-token value.
  7. Before sign-in, open the direct Mulan invest route and prove no documents, identity
     or checkout request starts. A read-only quote may load; checkout controls and legal
     progression remain gated by sign-in and legal-name confirmation.
  8. After the authenticated legal-complete walk, assert the test DB still has 0
     checkout rows and 0 sales. Recheck the Sprint 03 preview remains disabled with its
     purchase probes returning 503.
- **Pass condition:** an authenticated test buyer reaches the hosted
  Identity-required boundary with a server-authoritative quote, compiled documents
  and complete legal acceptance; zero Identity requests, checkout rows and sales are
  created; the old preview remains fail-closed. Pay is reached only after Slice C
  verifies identity.
- **Gates:**
  - `pnpm verify` → exit 0.
  - Warm-up log → Fly health 200 and engine route matrix unchanged.
  - Pre-flip disabled proof → disabled marker plus four locked 503 purchase proxies.
  - Dedicated Vercel env/deployment proof → buy true in Preview only; new deployment
    READY at target `preview`; prior deployment preserved as rollback.
  - Authenticated browser walk → login cookies, legal-name state, all nine acceptance
    controls checked, matching signature, and Start Identity enabled; no Identity call.
  - Browser walk plus HAR/network evidence → quote/documents requests carry the
    internal token only server-side and no Stripe/service-role secret reaches the browser.
  - Direct unauthenticated invest walk → no documents/identity/checkout request; sign-in
    or legal-name gate remains.
  - Test DB guard before/after → 2 Auth/account rows, account/quote fields match the
    test DB, 0 checkouts and 0 sales. PDS/SA versions and hashes are recorded from the
    compiled engine response because no checkout row may exist in Slice B.
  - Sprint 03 preview purchase probes → locked 503.
  - Evidence: `slice-b-warmup.log`, `slice-b-vercel-env.json`,
    `slice-b-vercel-deployment.json`, `slice-b-walk.log`, HAR,
    `slice-b-quote.json`, `slice-b-documents.json`, cookie metadata, DB comparison,
    screenshots, before/after DB guards and old-preview 503 log.
- **Out of bounds:** Stripe Identity/session creation, checkout reservation,
  new sales, live payment, pilot or Sprint 03 preview changes.
- **Hands to next slice:** hosted quote/legal/auth path works with buy enabled only
  on the dedicated preview, and Pay is correctly blocked until Slice C starts and
  verifies a real hosted Identity session.

### Slice C — Real hosted Identity and Checkout handoff

- **Serves:** D step 11 and the Identity half of step 10.
- **Entry state:** Slice B PASS; test DB has 0 checkouts and 0 sales; no hosted
  webhook registered.
- **Build:**
  1. Register the hosted Stripe test webhook and set its signing secret on Fly.
  2. Prove a real Stripe Identity test session starts, returns through the website,
     and state moves through pending/requires-input/verified or failed/cancelled as
     delivered by Stripe. A retry may re-enter once; no fixture or unsigned event is accepted.
  3. Construct Identity `return_url` and Checkout success/cancel URLs only from a
     server-owned allowlist of exact website origins. Reject arbitrary browser-supplied
     URLs, forwarded-host substitution, non-HTTPS origins and cross-origin redirects;
     add unit tests for those refusals.
  4. Prove checkout is refused until the account is verified and acceptance is complete.
  5. Create one real Stripe test Checkout session from the dedicated preview. Verify
     its amount/stake/currency match the engine quote and one open hold reserves inventory.
  6. Create a second real test-mode Checkout session and complete hosted Checkout
     with Stripe's declined test card. Require the Stripe-signed
     `payment_intent.payment_failed` event to reach the hosted webhook with HTTP 2xx.
     Verify the checkout is not completed, no sale is written and no success/email
     side effect fires. Record the buyer-facing failed/cancelled/retry state.
  7. Expire or release the failed-payment hold through the documented path and verify
     inventory returns exactly once. Do not substitute a fixture or unsigned event
     if Stripe does not deliver the failure webhook.
  8. Cancel/expire the first checkout without payment; verify that hold also releases
     exactly once and no sale is written.
  9. Record Stripe event IDs, delivered webhook timestamps and test-mode object IDs;
     never record secret keys or cookies.
- **Pass condition:** Stripe-signed hosted webhooks resolve the Identity, successful
  Checkout-creation, declined-payment and cancellation/expiry lifecycles. A valid
  test buyer reaches hosted Checkout; declined payment writes no sale; both failed
  and cancelled holds return inventory exactly once; no sale exists yet.
- **Gates:**
  - `pnpm verify` → exit 0.
  - Stripe webhook delivery log → 2xx for required signed events, 4xx for a bad signature.
  - Redirect-origin gate → cross-origin return/success/cancel attempts and forwarded-host
    substitution are rejected before any Stripe object is created.
  - Identity lifecycle walk → expected state transitions recorded.
  - Hosted declined-payment walk with Stripe test decline card → signed
    `payment_intent.payment_failed` delivered with 2xx; checkout not completed;
    0 sales; no success/email side effect.
  - Test DB guard → two terminal checkout attempts, both holds returned once,
    0 sales, Mulan inventory restored to 5.00 / 5.00.
  - Browser screenshots of identity states, hosted Checkout redirect, declined-payment
    return/retry state and cancellation state.
  - Evidence: `slice-c-webhook.log`, `slice-c-identity.log`,
    `slice-c-checkout.log`, `slice-c-payment-failure.log`,
    `slice-c-payment-failure.png`, Stripe event JSON with secrets removed, DB guard.
- **Out of bounds:** completing payment, writing a sale, live mode, pilot state,
  production aliases, fixture-based KYC.
- **Hands to next slice:** hosted Identity, signed webhook and checkout reservation are proven.

### Slice D — Concurrent purchasers, stale holds and allocation refusal

- **Serves:** D step 12.
- **Entry state:** Slice C PASS; no open hold and 0 sales on the test stack.
- **Build:**
  1. Add or extend a repeatable inventory probe that can issue simultaneous
     reservation attempts against the real test database.
  2. Launch at least 10 concurrent attempts whose aggregate demand exceeds remaining
     stake. Assert only fitting holds are created; remaining stake never goes below zero.
  3. Exercise a stale open hold, force/observe expiry, and prove the stake returns once
     while a late completion cannot write a sale or double-credit inventory.
  4. Take the listing to fully allocated with holds and prove new checkout attempts
     are refused before Stripe and render the non-binding waitlist/notify intent only.
  5. Release/expire all test holds so the final-sale slice starts from a known state.
- **Pass condition:** concurrent attempts, stale sessions, full allocation and
  waitlist intent cannot oversell, double-release or imply ownership; zero sales remain.
- **Gates:**
  - `pnpm verify` → exit 0.
  - `just verify-db` on the local gate or an equivalent read-only test-target SQL gate → PASS.
  - Inventory probe output → concurrency matrix PASS; no negative remaining.
  - Test DB ledger/closure guard → holds resolved and 0 sales before exit.
  - Evidence: `slice-d-concurrency.log`, probe SQL, before/after ledger snapshots,
    full-allocation screenshot.
- **Out of bounds:** second payments, live Stripe, pilot writes, production aliases,
  schema shortcuts that bypass the database transaction.
- **Hands to next slice:** inventory is concurrency-safe and the test stack is clean for one purchase.

### Slice E — One hosted purchase, refusal matrix and Sprint close

- **Serves:** LAUNCH-DOD D exit gate and DOD walk/refusals under production-equivalent configuration.
- **Entry state:** Slices A–D PASS; test DB at the accepted 5.00 / 0-sale baseline;
  dedicated preview and Fly release pinned; rollback pointers recorded.
- **Build:**
  1. Keep the Fly Machine warm for the walk, record the release/deployment IDs and
     begin a fresh cloud guard.
  2. Complete one test-mode Stripe payment through the dedicated preview and hosted
     Identity/Checkout path. Verify exactly one sale, one executed pack and one ledger movement.
  3. Run the four refusals against that completed state: oversell/beyond remaining,
     duplicate signed webhook replay, sale UPDATE/DELETE/TRUNCATE and close with a live hold.
  4. Verify the four-field ledger and `listed = sold + remaining`, with no negative inventory.
  5. Exercise preview rollback and restore: dedicated Vercel deployment and Fly release.
  6. Preserve the exact executed-pack bytes served by MyStable as
     `evidence/slice-e-executed-pack.pdf`; record their SHA-256 and prove they equal
     the test DB export and served HTTP response.
  7. Create a post-walk custom backup of the isolated test project under the
     protected backup directory and write `evidence/slice-e-recovery-manifest.json`
     with the test project ref, backup path/hash/bytes, sale id, contract id and pack hash.
  8. Restore Machine autostop; leave the sale/evidence on the isolated test stack only.
  9. Confirm the launch pilot, production aliases and Sprint 03 preview are unchanged.
- **Pass condition:** one complete purchase produces exactly one sale and executable
  pack; all four refusals pass; ledger agrees; rollback works; launch and production
  references remain untouched.
- **Gates:**
  - `pnpm verify` → exit 0.
  - Cloud/test guard before/after → exactly one sale in the test project and no
    unexpected counts; launch pilot unchanged.
  - Signed webhook replay → same sale, `idempotentReplay: true`, sales remain 1.
  - Inventory/refusal matrix → PASS; no negative remaining.
  - Sale mutation SQL probes → update/delete/truncate refused; sale unchanged.
  - Browser/MyStable pack hash → DB export = served bytes = recorded hash.
  - Preserved executed pack → `evidence/slice-e-executed-pack.pdf` exists and its
    SHA-256 equals the served response, DB export and sale row hash.
  - Post-walk recovery pointer → custom test-project backup exists, is mode 0600,
    non-empty, hash/bytes match `slice-e-recovery-manifest.json`, and contains the sale/pack.
  - Fly and Vercel rollback → current → previous → current with health/public checks.
  - Evidence: `slice-e-walk.log`, `slice-e-refusals.log`, sale export, ledger view,
    `slice-e-executed-pack.pdf`, `slice-e-recovery-manifest.json`, pack hash,
    Stripe event IDs, deployment/alias JSON, rollback log.
- **Out of bounds:** live money, second completed payment, pilot mutation, production
  cutover, credential rotation, archive recovery.
- **Hands to next slice:** Sprint 05 receives one isolated test sale, the exact served
  executed-pack artifact, a signed failure/success webhook history, a post-walk test
  backup/recovery pointer, stable deployment IDs and rollback evidence.

## Test plan

### Automated

- Full repository gate: `pnpm verify`.
- Database gate: `just verify-db` where the local target is applicable; hosted test
  changes use read-only equivalence and explicit SQL guards.
- Targeted Vitest suites for engine client auth, operator auth, purchase gates,
  webhook failure/replay, inventory reservation, expiry and ledger.
- Project-ref guards before every hosted destructive/restore operation.

### Live browser and providers

- Desktop and mobile checks of marketplace, Mulan, login, invest, identity and return.
- HAR/network inspection for forbidden browser secrets and purchase calls.
- Stripe Dashboard/event delivery inspection; test objects only, including a real
  hosted Checkout decline and signed `payment_intent.payment_failed` delivery.
- Fly status, machine health, logs and release inspection.
- Vercel deployment inspection, preview environment names and alias/rollback evidence.

### SQL and artifact invariants

- Launch pilot and test project are distinguished by exact project refs.
- `listed_stake = sold_stake + open/paid holds + remaining_stake`.
- `remaining_stake >= 0`.
- `count(sales)` is 0 before Slice E and exactly 1 after the walk.
- A declined hosted payment produces no sale, no success/email side effect and one
  inventory release when its hold expires/releases.
- Sale amount, stake, currency, contract ID and executed-pack hash match the checkout,
  Stripe session, served bytes and ledger.

## Evidence law

- Every claim in `EVIDENCE.md` carries a current command and output, a commit plus
  path, or an artifact produced in this run.
- No secret, password, JWT, cookie value or Stripe live key enters committed evidence.
- External object IDs and event IDs may be recorded; provider secrets may not.
- A browser claim includes a screenshot or saved HTML, plus HTTP/HAR evidence where relevant.
- Results from Sprint 01–03 are entry context, not acceptance evidence for Sprint 04.

## Rollback and recovery

- Before Slice A: record current Fly release and dedicated preview IDs.
- Before Slice E: record current/previous Vercel deployments and Fly releases.
- Rehearse current → previous → current for the dedicated preview.
- Rehearse releasing the previous Fly image, then restore the current release.
- A failed rollback stops the sprint; it is not waived by later successful tests.
- No rollback operation may target production aliases, DNS or the Sprint 03 preview.

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| Test purchase mutates launch inventory | Hard-stop exact-ref guard; dedicated test project only |
| Vercel Preview environment gets repointed accidentally | Separate project and deployment IDs; Sprint 03 preview comparison gate |
| Cold start delays webhook acceptance | Wake and health-check first; keep one Machine warm only for final walk |
| Stripe Identity or declined-payment sandbox does not emit a desired event | Capture the provider limitation and stop for an Owner scope decision; no fixture substitution |
| Concurrent HTTP tests do not exercise the DB boundary | Drive the same reservation function and verify DB rows/invariants directly |
| Secret leaks through logs or browser | Service token only on server; log/HAR secret scans; no secret values in evidence |
| Fly autostop breaks cron or browser tests | Wake explicitly and wait for 1/1 health; restore autostop at slice end |
| Cost overrun | One 1 GB Sydney Machine, autostop normally; temporary warm window only for final walk |

## Stop conditions

- Project-ref guard does not exactly match `bnxytinikttypaxixemw` before restore/reset.
- Any proposed operation targets launch pilot `sjzhbssggonojtodcuzb` with a write.
- Any proposed operation targets production aliases, DNS or `evolution-3-0`.
- The Sprint 03 preview would need to be repointed or changed.
- Live Stripe credentials or real money are required.
- KYC evidence would require fabricated identity or an unsigned fixture.
- A real hosted declined payment, signed `payment_intent.payment_failed` delivery or
  correct inventory return cannot be demonstrated; stop rather than substitute a fixture.
- Inventory would go negative, double-release or write a second sale.
- A rollback or required evidence artifact fails.
- Three consecutive fixes do not restore a failing gate; stop and identify the doubtful assumption.

## Operational plan

- Planner/Executor workspace: `/home/evo/evolution/engine_v2/website`, branch
  `purchase-journey-visual`.
- Sprint evidence workspace: `/home/evo/sandbox/mvp/sessions/sprints/04-production-money-path`.
- Fly app: `engine-curious-dew-5954`.
- Test database: `bnxytinikttypaxixemw` after exact-ref guard.
- Dedicated website preview: created in Slice A; name recorded before use.
- Browser evidence: Playwright/chrome or the in-app browser; desktop and mobile screenshots.
- Audit seat: Owner-operated separate chat; no spawned auditor unless the Owner changes the cast.
- Budget: five audited slices. Stop at each slice boundary. Each slice has a
  two-session execution budget; a third session, a 2× time overrun or three
  consecutive gate failures requires Owner disposition.

## Assurance tier

**Tier A — money path, auth, public surface and data writes.** Every plan and
slice requires an independent Owner-operated audit. The Executor cannot approve
its own evidence, and no slice proceeds on “looks right” evidence.

## Plan-review checklist

- [ ] The environment distinguishes launch, test and production without ambiguity.
- [ ] Every slice has an independently observable pass condition and evidence artifact.
- [ ] The disabled/enabled boundary for the two Vercel previews is explicit.
- [ ] The internal-token/operator/webhook security boundaries are compatible.
- [ ] Stripe test-mode and hosted-webhook evidence cannot be satisfied by a fixture.
- [ ] Slice C explicitly gates a hosted declined payment, signed failure webhook,
  no-sale outcome and one inventory release.
- [ ] Concurrency and stale-hold tests exercise the database boundary rather than only the UI.
- [ ] The final walk cannot mutate the launch pilot or production aliases.
- [ ] Rollback has a current → previous → current gate.
- [ ] Credential rotation is consistently deferred to the end of the work stream.
- [ ] The Sprint 05 handoff is explicit.
- [ ] Slice E preserves the exact executed-pack bytes and a post-walk recovery pointer.

## Revision log

- v1 — initial production-equivalent plan after the Fly host, protected operator
  console, dedicated test-stack strategy and Owner-confirmed deferred rotation.
- v1.1 — resolves Round 1 WARN: adds hosted declined-payment/signed failure-webhook
  proof, preserves the executed pack and post-walk test recovery pointer, and removes
  the Slice B buy-flag timing ambiguity.
- v1.2 — Owner accepted the plan and authorized Slice A. Adds the Supabase relink/ref
  gate, backup integrity preflight, named internal-token env/tests contract and exact
  Vercel monorepo project settings.
- v1.3 — Slice A PASS accepted. Slice B adds explicit Fly warm-up, disabled pre-flip
  proof, named Vercel rollback deployment, precise unauthenticated direct-invest
  boundary and exact quote/document/cookie/DB evidence.
- v1.4 — Corrects the Slice B boundary discovered during execution: the test account
  is unverified and Slice B is forbidden from starting Identity, so Slice B passes at
  complete legal acceptance with Pay blocked at Identity-required. PDS/SA hashes are
  proven from the compiled engine response; no checkout row is created for DB hashes.
- v1.5 — Slice C review adds an exact server-owned redirect-origin allowlist for Identity
  return URLs and Checkout success/cancel URLs, with cross-origin and forwarded-host
  refusal tests before any Stripe object is created.
