# Sprint 03 — Persistent website execution plan

Plan version: 8 (2026-12-01 — Slice E rollback alias and local fallback locked)
Plan status: COMPLETE — Round 7 audit PASS; Owner accepted Sprint 03 closure on 2026-12-01
Owner: Evo
Planner / Executor: Codex in the current chat
Auditor: independent Owner-operated chat, recorded in `REVIEW.md`

Parent: `/home/evo/sandbox/mvp/LAUNCH-DOD.md`, work plan B steps 4–6 and the
Sprint 3 exit gate. The commercial trust floor remains `/home/evo/sandbox/mvp/DOD.md`.

## One-sentence outcome

A persistent Vercel preview runs against the accepted cloud Supabase pilot with
its schema aligned to `00035`, public reads and real Supabase sessions working,
RLS visibility and denial proven, every purchase entry point failing closed while
engine hosting is deferred, and the preview plus local-development rollback
exercised and recorded.

## Entry facts

- Accepted code baseline: `purchase-journey-visual` at `632198d`; the same commit is
  `origin/dsl-sidequest`.
- Sprint 02 is independently audited PASS (Round 8). Sprint 03 LAUNCH-DOD phase A
  is complete.
- Cloud pilot: `sjzhbssggonojtodcuzb`. A current read-only
  `supabase migration list --linked` shows remote schema `00033`; local migrations
  `00034` and `00035` are pending remote application.
- The website already contains `@supabase/ssr`, middleware, server helpers and the
  corrected session-auth surface at the accepted baseline. This sprint proves and
  configures them; it does not re-apply a stale stash.
- No persistent preview environment contract, deployment record or website rollback
  procedure exists at the entry baseline.
- The existing `scripts/verify-cloud-parity.sh` is a historical chunk-specific
  `00033` runner. It is not accepted as the `00035` preview gate without review.

## Scope lock

In:

- preview environment configuration using the cloud pilot URL and publishable key;
- cloud migration from the accepted `00033` baseline to `00035`, after a backup;
- a Vercel preview deployment with `WEBSITE_BUY_ENABLED=false` and fail-closed
  purchase page/API boundaries;
- public cloud reads and parity checks for the published Mulan offer;
- real cloud Auth sessions, cookie refresh, own-row visibility and private-row denial;
- exact preview deployment rollback and local-development rollback procedures;
- deployment/environment documentation and current-run evidence.

Out:

- hosting the engine or enabling the preview purchase journey;
- live payments, KYC changes, checkout, new sales or launch inventory reset;
- production DNS, production traffic, Cloudflare Access or secret rotation;
- content editing, new offers, multi-horse/multi-owner support or design changes;
- any destructive reset of local Supabase or the active cloud pilot;
- changing the local-development environment as a side effect of preview wiring;
- placing a service-role key, Stripe secret or other private key in the website.

## Command locations

- **Implementation root:** `/home/evo/evolution/engine_v2/website`. Run all code,
  build, repository, secret-scan and `pnpm` commands there unless a command states
  otherwise.
- **Sprint root:** `/home/evo/sandbox/mvp`. Run sprint-governance, evidence and
  `just -f sessions/sprints/justfile ...` commands there.
- **Sprint evidence root:** `/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website`.
  Preview HTTP, HAR and browser commands are rooted here so their artifacts land in
  this sprint's `evidence/` directory.
- Relative paths in implementation commands (`website/src`, `website/.env.example`,
  `pnpm -C website ...`) are relative to the implementation root only.

## Cloud database credential handling

The cloud credential is read only from the mode-0600 file
`/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass`. It is never copied into
the repository, printed, passed through command substitution visible in logs, or
recorded in evidence.

Do not run `supabase db dump --linked --dry-run`: the Supabase CLI prints the database
password in that dry-run output. Use `pg_dump` directly with `PGPASSWORD` populated
from the protected credential file. Commands in the evidence transcript refer only
to shell variables, never credential values.

The previous database password was exposed in an interactive CLI dry-run on
2026-12-01. It is considered compromised. The Owner explicitly accepted deferring
rotation until the end of this work stream so execution can continue. Slice B may use
the existing protected credential without printing it; the end-of-stream rotation gate
remains mandatory.

## Locked decisions

1. Preview provider is Vercel. The project deploy root is `website/`; the Next.js
   framework and pnpm workspace root are recorded in deployment evidence.
2. Preview data authority is cloud Supabase project `sjzhbssggonojtodcuzb`. Deployed
   requests may not use `127.0.0.1`, `localhost`, the local Supabase anon key or the
   local engine URL.
3. The website receives only the cloud URL and publishable/anon key. The service
   role remains engine-only and is prohibited from the website and browser bundle.
4. Preview starts with `WEBSITE_BUY_ENABLED=false` and `WEBSITE_ENGINE_URL` absent.
   The flag is a server-owned fail-closed switch, not only a Buy Now visibility
   switch. Direct `/invest` returns a non-interactive disabled surface and does not
   mount the live purchase journey. Every `/api/purchase/*` handler rejects before
   parsing a request body, resolving auth or calling the engine. `?preview=1` remains
   a display-only fixture mode and can never authorize purchasing.
5. Local development remains on local Supabase and its existing `website/.env.local`.
   Sprint 03 does not overwrite that file.
6. Cloud migration is forward-only and backed up first. There is no in-place reset,
   truncate, data import or launch-inventory edit in this sprint.
7. Launch inventory is the clean full 5.00 offer at the launch cutover. Sprint 03
   verifies the cloud pilot is still zero-sale/full-stake before preview work; if it
   is not, execution stops for an Owner decision. Sprint 03 does not perform the
   production launch reset.
8. RLS proofs use real cloud Auth sessions and the public anon key. A service-role
   query, cookie shim or local database query is not accepted as preview RLS proof.
9. Every slice is audited in the separate audit chat before the next slice begins.
   A WARN requires explicit Owner acceptance of named conditions; FAIL stops work.

## Environment contract

| Setting | Local development | Vercel preview | Rule |
|---|---|---|---|
| `WEBSITE_SUPABASE_URL` | local Supabase URL | cloud pilot URL | Never a localhost URL in preview |
| `WEBSITE_SUPABASE_ANON_KEY` | local anon/publishable key | cloud publishable key | Publishable only; no service role |
| `WEBSITE_R2_PUBLIC_URL` | optional existing value | public R2 origin | Never a credential |
| `WEBSITE_ENGINE_URL` | existing local engine URL | unset | No remote engine in Sprint 03 |
| `WEBSITE_BUY_ENABLED` | existing local value | `false` | Exact `true` enables; otherwise page and APIs fail closed |
| `WEBSITE_PREVIEW_STACK` | unset | unset | Fixture stack is not preview evidence |

The preview and local values are separate configuration scopes. Documentation records
variable names, sources and expected values by class; it never records secret values.

## Fail-closed purchase boundary

`WEBSITE_BUY_ENABLED` has two independent enforcement layers:

1. **Page boundary.** `/marketplace/[slug]/invest` resolves purchase availability on
   the server. When the flag is not exactly `true`, it returns HTTP 200 with a
   server-rendered disabled notice carrying `data-purchase-state="disabled"` and a
   link back to the horse page. It does not mount `PurchaseJourney`, request a quote,
   redirect into identity or render a payment control. This check runs before the
   deep-link auth flow, so `?view=verify`, `?view=pay` and `?preview=1` cannot bypass it.
2. **API boundary.** Every exported handler under `/api/purchase/*` checks the same
   server-owned flag before reading the body, resolving a session or calling the
   engine. When disabled, `quote`, `documents`, `identity` and `checkout` return HTTP
   503 with JSON exactly shaped as:

   ```json
   { "ok": false, "reason": "purchase is disabled in this environment" }
   ```

The implementation must centralise the flag check so the page and all four routes
cannot drift. A missing or malformed value is disabled. Only the exact string `true`
enables purchasing. Tests must prove both the disabled and enabled branches without
requiring a live engine.

## Inventory and cloud-data guard

Before any cloud write, capture the migration list and these read-only values:

- count of `public.sales`;
- count of `public.checkout_sessions`;
- count of `public.dsls` and published DSLs;
- Mulan `listed_stake` and `stake_remaining`.

The required pre-preview baseline is zero cloud sales and a full 5.00 offered stake.
If the live cloud values differ, stop rather than repairing or resetting. Sprint 03
does not touch the local Sprint 02 sale and does not carry it into cloud or launch data.

## Environment state machine

```text
local development
  website -> local Supabase + local engine
  website/.env.local unchanged

Vercel preview
  website -> accepted cloud Supabase
  buy disabled + remote engine unset

deployment rollback
  current preview -> previous known-good Vercel deployment -> current preview

development rollback
  preview configuration -> existing local configuration -> local page/login proof

production launch
  out of scope for Sprint 03
```

## Vertical slices

### Slice A — Environment and rollback contract

- **Serves:** LAUNCH-DOD B step 6, and the deployment preconditions for steps 4–5.
- **Entry state:** accepted baseline `632198d`; no preview/deployment/rollback docs;
  cloud remains read-only at `00033`.
- **Build:** website documentation only. Add `website/docs/PREVIEW-DEPLOYMENT.md`
  and `website/docs/CLOUD-LOCAL-ROLLBACK.md`; clarify `website/.env.example` so
  preview and local configuration cannot be confused. Document exact env var
  names, sources, Vercel preview settings, secret boundaries, rollback triggers,
  commands, expected observations and evidence paths. Do not add deployment code,
  mutate cloud state or change runtime source.
- **Pass condition:** an operator can configure local and Vercel preview without
  reading values from another environment, and can identify the exact deployment
  and local rollback procedures with their stop conditions.
- **Gates:** `pnpm -C website test` exit 0; `pnpm -C website build` exit 0;
  `pnpm verify` exit 0; `git diff --check` exit 0; both docs exist and are non-empty;
  `rg -n 'SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' website/src website/.env.example`
  returns no matches from the implementation root;
  `just -f sessions/sprints/justfile check-sprint 03-persistent-website` exits 0
  after `EVIDENCE.md` and `STATE.md` are updated.
- **Evidence artifact:** `evidence/slice-a-env-contract.log` containing command
  output, changed paths, env-name checks and a redacted environment matrix.
- **Out of bounds:** application code and tests; `.env.local` values; cloud
  migrations or writes; Vercel deployment; auth users; purchase or payment paths.
- **Hands to next slice:** an approved, reproducible environment and rollback
  contract with no secret values committed.

### Slice B — Cloud schema and inventory baseline

- **Serves:** LAUNCH-DOD B steps 4–5: the persistent website must read and authenticate
  against a schema-compatible cloud pilot.
- **Entry state:** Slice A audited PASS; cloud linked at `00033`; migrations `00034`
  and `00035` pending; no preview deployment yet; the Owner accepted deferred rotation
  after the 2026-12-01 dry-run exposure, with end-of-stream rotation still mandatory.
- **Build:** create a logical backup of the active cloud pilot and record its path
  and SHA-256. Run a read-only preflight for schema, counts and Mulan inventory.
  Apply migrations `00034` and `00035` with the linked Supabase CLI, then prove the
  remote schema is `00035`. Add or update only the minimum read-only cloud
  verification tooling needed for this sprint; do not reuse the stale historical
  parity script as a `00035` proof.
- **Credential setup:** never echo the password or constructed URL. From the
  implementation root, set shell-only values:

  ```bash
  DB_PASS_FILE=/home/evo/.supabase/pilots/sjzhbssggonojtodcuzb.dbpass
  DB_PASS="$(tr -d '\r\n' < "$DB_PASS_FILE")"
  DB_PASS_ENC="$(printf '%s' "$DB_PASS" | jq -sRr @uri)"
  CLOUD_DB_URL="postgresql://postgres:${DB_PASS_ENC}@db.sjzhbssggonojtodcuzb.supabase.co:5432/postgres"
  export PGPASSWORD="$DB_PASS"
  export PGCONNECT_TIMEOUT=10 PGSSLMODE=require
  unset DB_PASS DB_PASS_ENC
  ```

- **Backup:** use a timestamped path under
  `/home/evo/.supabase/pilots/backups/`, create the custom-format logical backup,
  chmod it 0600, hash it and prove it is readable:

  ```bash
  BACKUP_FILE="/home/evo/.supabase/pilots/backups/sjzhbssggonojtodcuzb-$(date -u +%Y%m%dT%H%M%SZ).dump"
  pg_dump "$CLOUD_DB_URL" --format=custom --no-owner --no-privileges --file "$BACKUP_FILE"
  chmod 600 "$BACKUP_FILE"
  sha256sum "$BACKUP_FILE"
  pg_restore --list "$BACKUP_FILE" | rg 'TABLE DATA public (dsls|horses|sales|checkout_sessions)'
  ```

- **Exact preflight:** run this before the migration and again after it:

  ```sql
  select
    (select max(version) from supabase_migrations.schema_migrations) as schema_version,
    (select count(*) from public.horses) as horses,
    (select count(*) from public.parties) as parties,
    (select count(*) from public.party_roles) as party_roles,
    (select count(*) from public.dsls) as dsls,
    (select count(*) from public.dsls where published) as published_dsls,
    (select count(*) from public.sales) as sales,
    (select count(*) from public.checkout_sessions) as checkouts,
    d.listed_stake,
    d.stake_remaining
  from public.dsls d
  join public.horses h on h.id = d.horse_id
  where h.slug = 'mulan-the-brave' and d.published;
  ```

  Preflight must return exactly:

  ```text
  00033 | 6 | 4 | 5 | 1 | 1 | 0 | 0 | 5.00 | 5.00
  ```

  Postflight must return the same values with schema version `00035`.

- **Forward migration:** after backup/readability and preflight pass:

  ```bash
  supabase db push --db-url "$CLOUD_DB_URL" --dry-run
  supabase db push --db-url "$CLOUD_DB_URL" --yes
  supabase migration list --db-url "$CLOUD_DB_URL"
  ```

  The dry-run must list only `00034` and `00035`; the final list must show both as
  remote.
- **Pass condition:** remote migration list ends at `00035`; pre/post counts show no
  data loss; cloud sales remain zero, checkouts remain zero and Mulan remains
  published with `listed_stake = 5.00` and `stake_remaining = 5.00`. Any mismatch
  stops the sprint for Owner disposition.
- **Gates:** pre/post `supabase migration list --linked`; backup SHA check; read-only
  `psql "$CLOUD_DB_URL"` count/inventory queries; `pg_restore --list`; `pnpm verify`;
  any new verifier's targeted test; `just -f sessions/sprints/justfile check-sprint
  03-persistent-website` from the MVP root.
- **Evidence artifact:** `evidence/slice-b-cloud-schema.log` with the backup location,
  hash, migration IDs, counts before/after and expected/result rows. Credentials and
  connection strings are redacted.
- **Out of bounds:** destructive reset, seed changes, content edits, auth-user
  creation, preview deployment, sales/checkouts, local Supabase data or `.env.local`.
- **Hands to next slice:** accepted cloud project at `00035` with a proven full-stake,
  zero-sale preview baseline.

### Slice C — Persistent preview and public reads

- **Serves:** LAUNCH-DOD B steps 4–6, the public-read portion of the Sprint 3 exit,
  and the Round 1 audit's fail-closed purchase-boundary finding.
- **Entry state:** Slice B audited PASS; cloud at `00035`; environment contract
  approved; Vercel CLI authentication is pending the Owner completing the device
  login; no preview project is linked on this machine.
- **Build:** add one central server-side purchase-availability helper and use it in
  `/marketplace/[slug]/invest` and every exported handler under `/api/purchase/*`.
  When disabled, the invest page returns the server-rendered disabled surface before
  auth resolution and does not mount `PurchaseJourney`; every purchase handler returns
  the locked 503 response before reading input, resolving a session or touching the
  engine. Add targeted tests for missing/false/true flag values, the disabled page
  branch, all four route families and the enabled branch with the engine mocked. Then
  link the repository's `website/` root to a Vercel project, configure Preview-scope
  environment variables and deploy. Add deployment configuration only if Vercel's
  monorepo detection cannot build the existing Next.js app. Record project ID,
  deployment ID, deployed commit and preview URL.
  Allowed implementation paths are the new central availability helper, the invest
  page, an optional disabled-surface component, the four existing purchase route
  handlers and focused website tests. `PurchaseJourney.tsx` may change only to accept
  or enforce the explicit server-derived availability contract; its existing local
  enabled behaviour must remain green.
- **Vercel setup:** authenticate the CLI with `vercel login`; the Owner completes the
  device URL in the browser. Never commit the Vercel token or `.vercel/` link. Link
  the app directory and create/use one preview project, recording its name and ID.
  Configure Preview scope with
  `WEBSITE_SUPABASE_URL=https://sjzhbssggonojtodcuzb.supabase.co`, the cloud
  publishable key, `WEBSITE_R2_PUBLIC_URL` from the approved public origin,
  `WEBSITE_BUY_ENABLED=false`; remove/unset `WEBSITE_ENGINE_URL` and
  `WEBSITE_PREVIEW_STACK`. Private API keys are prohibited.
- **Pass condition:** preview home, marketplace and Mulan horse page return 200;
  Mulan content comes from the cloud pilot; no deployed response references
  `localhost`, `127.0.0.1`, the local Supabase project or a local engine; the buy
  control is absent; direct `/invest` returns 200 with
  `data-purchase-state="disabled"`, does not mount `PurchaseJourney`, and generates
  no `/api/purchase/*` request. Direct calls to every purchase endpoint return 503
  with the locked JSON response and no engine dependency.
- **Gates:** `vercel inspect <preview-url>` shows the expected project/commit;
  `curl -sS -o /dev/null -w '%{http_code}'` returns 200 for `/`, `/marketplace` and
  `/marketplace/mulan-the-brave`; `pnpm -C website test -- purchase-disabled` exits 0;
  the direct invest response contains `data-purchase-state="disabled"`; direct POSTs
  to `/api/purchase/quote`, `/documents`, `/identity` and `/checkout`, plus GET
  `/api/purchase/identity`, return 503 with the locked JSON; a HAR and filtered request
  log from `agent-browser network requests --filter '/api/purchase/'` show no purchase
  request after opening direct `/invest`; saved page/API evidence contains no
  localhost; `pnpm -C website build` and `pnpm verify` exit 0;
  `just -f sessions/sprints/justfile check-sprint 03-persistent-website` exits 0 from
  the MVP root.
- **Purchase-disabled proof sequence:** from the Sprint root
  `/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website`, run the following
  against the deployed preview and save every command/output in
  `evidence/slice-c-purchase-disabled.log`:

  ```bash
  agent-browser network requests --clear
  agent-browser network har start evidence/slice-c-invest-disabled.har
  agent-browser open "<PREVIEW_URL>/marketplace/mulan-the-brave/invest"
  agent-browser eval "document.querySelector('[data-purchase-state]')?.getAttribute('data-purchase-state')"
  agent-browser network requests --filter '/api/purchase/'
  agent-browser network har stop
  ```

  The attribute must return `disabled`, and the filtered request list must be empty.
  A non-empty `/api/purchase/*` list fails the slice even when each proxy returns 503.
- **Evidence artifact:** `evidence/slice-c-preview-public.log` plus saved HTML or
  screenshots for home, marketplace and Mulan, deployment metadata and the redacted
  Preview env-name list. `evidence/slice-c-purchase-disabled.log` records the unit
  tests, 503 route responses, HTML marker, filtered network log and HAR. No auth token,
  cookie value or engine secret is recorded.
- **Out of bounds:** auth/session fixes, cloud writes, engine deployment, enabling
  purchasing, production alias, DNS, new content or design changes.
- **Hands to next slice:** a stable preview URL pinned to the cloud pilot and a known
  deployment ID available for rollback, with all purchase entry points fail-closed.

### Slice D — Real sessions, cookies and RLS proof

- **Serves:** LAUNCH-DOD B steps 4–5 and the auth/RLS portion of the Sprint 3 exit.
- **Entry state:** Slice C audited PASS; preview is reading the cloud pilot; two
  Owner-approved cloud test identities are available or created through the normal
  Auth surface.
- **Build:** configure the cloud Auth site URL and exact preview callback origins for
  `/auth/callback`. Prove session establishment and refresh through the actual login
  UI and middleware. Fix only source defects demonstrated by this walk. Use the two
  test identities to prove own-row visibility and cross-user/private-row denial.
  Do not use the service role in the website, a pre-seeded token or a cookie shim.
- **Auth configuration:** set cloud Auth `site_url` to the current preview origin and
  include the exact preview and local callback origins. Keep the existing email
  provider setting; Google remains out of scope. Store only the non-secret Auth
  configuration in evidence.
- **Test identities:** create two email-confirmed identities through the Supabase Admin
  API with `full_name` metadata so the signup trigger creates their private account
  rows. Keep emails, user IDs and passwords in a mode-0600 external credential file;
  commit only IDs and redacted emails. Use the cloud publishable key plus each real
  session JWT for RLS probes.
- **RLS probes:** with identity A prove its own `public.accounts` row is visible; with
  identity A querying identity B's account ID prove the row is invisible; with only
  the publishable key prove `public.accounts` is denied/empty; with the publishable
  key prove the published Mulan DSL remains visible. Save status and response bodies
  without tokens.
- **Pass condition:** email/password login on preview sets the Supabase SSR cookies;
  a signed-in session survives navigation and refresh; the user can see their own
  private profile/state; a second user cannot see the first user's private row;
  anonymous access is denied; public marketplace/horse reads still pass. Google OAuth
  is optional in this slice: if configured, its exact preview callback is proven; if
  not, it remains an explicit blocker and is not claimed as passing.
- **Gates:** targeted website auth/RLS tests exit 0; `pnpm -C website build` exits 0;
  browser walk with saved cookie metadata (names/flags only, no values); REST or app
  queries for owner 200/visible, non-owner denied/empty and anonymous denied; `rg`
  proves no `evo_access_token` reads and no service-role usage in `website/src`;
  `pnpm verify`; `just -f sessions/sprints/justfile check-sprint
  03-persistent-website` from the MVP root.
- **Evidence artifact:** `evidence/slice-d-auth-rls.log` plus screenshots/logs for
  login, refreshed session, own-row, cross-user denial, anonymous denial and preserved
  public reads. Auth tokens and cookie values are redacted.
- **Out of bounds:** purchase, checkout, Stripe, identity, engine hosting, sales,
  content changes, service-role browser access, production login providers or
  destructive Auth-user cleanup outside Owner-approved test identities.
- **Hands to next slice:** preview sessions and RLS are proven against cloud with
  public reads still green.

### Slice E — Rollback exercise and Sprint closure

- **Serves:** LAUNCH-DOD B step 6 and the rollback portion of the Sprint 3 exit.
- **Entry state:** Slices A–D audited PASS. Current audited deployment is
  `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`; previous known-good public/fail-closed deployment
  is `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq`. The preview project has no stable alias, so
  `vercel rollback` has no safe target. Local environment remains unchanged.
- **Build:** create a dedicated preview-only alias on a unique `.vercel.app` hostname,
  point it at the audited current deployment, then re-point it to the previous
  known-good preview and back. This is the actual application rollback because the
  project has no existing stable preview alias. Never use or modify the production
  `evolution-3-0` aliases. Exercise local development using the unchanged
  `website/.env.local`, local Supabase and a local website process. Record timing,
  alias assignments, deployment IDs, URLs and content assertions. Recheck the cloud
  data guard and update State/Continue/Launch-DOD/Evidence.
- **Pass condition:** the previous preview restores with the expected public pages and
  cloud target; the audited current preview is restored; local development renders the
  same Mulan surface without changing cloud or local data; cloud schema/count/inventory
  values remain unchanged; no production alias, DNS or engine hosting is changed.
- **Gates:** Vercel rollback and inspect output; HTTP/content checks before, during and
  after rollback; local `pnpm -C website test`, `pnpm -C website build`, local browser
  page check; `git diff --check`; `pnpm verify`; `just -f
  sessions/sprints/justfile check-sprint 03-persistent-website` from the MVP root.
- **Evidence artifact:** `evidence/slice-e-rollback.log`, saved preview evidence,
  local-development evidence and final cloud guard queries.
- **Out of bounds:** cloud reset, release migration reversal, data restore in place,
  engine hosting, purchase enablement, production cutover, secret rotation or deletion
  of rollback evidence.
- **Hands to next slice:** none. Sprint 03 closure hands Sprint 04 a persistent
  preview proven against the accepted cloud pilot, with auth/RLS and rollback
  evidence, and with production money-path work still untouched.

## Test plan

- Website unit/type/build gates run after each code-touching slice.
- Cloud migration and inventory gates are read-only except the reviewed forward
  migration in Slice B, which follows a verified backup.
- Preview HTTP gates use the deployed URL, not localhost.
- Auth and RLS gates use real cloud identities and the publishable key; service-role
  results cannot satisfy them.
- The purchase-disabled gate proves both layers: no client request from direct
  `/invest` and a 503 fail-closed response from every purchase proxy.
- Rollback is exercised, not merely documented.

## Dependencies and stop conditions

- Vercel account access and permission to create/link the preview project.
- Interactive Vercel device-login completion by the Owner. The CLI has no stored
  credential at entry; deployment stops until login succeeds.
- Supabase access to back up and migrate the accepted cloud pilot.
- Two Owner-approved test identities for cloud Auth/RLS proof.
- R2 public origin for image rendering; missing R2 is acceptable only if the page's
  documented placeholder path is visible and no broken asset is claimed as pass.
- A missing credential, unexpected cloud data, a stale cloud baseline or an inability
  to isolate local/preview configuration stops execution. No fake production state is
  created to bypass a gate.
- Three focused fixes followed by the same failing gate stop the slice. Record the
  doubtful assumption rather than widening scope.

## Review and execution protocol

1. Owner sends this plan to the separate audit chat.
2. Auditor writes `REVIEW.md` with `Review type: plan`, reviewed plan version/commit,
   findings and PASS/WARN/FAIL.
3. Owner accepts the verdict. Only then does `STATE.md` become `APPROVED`.
4. Planner copies Slice A's contract into `EXECUTION.md`; Executor runs only Slice A.
5. Executor records current command output and artifacts in `EVIDENCE.md`, updates
   `STATE.md` and stops.
6. Auditor re-runs Slice A gates in the separate chat and records the slice verdict.
7. A PASS (or Owner-accepted WARN) opens the next slice. FAIL returns to the executor.
8. Steps 4–7 repeat for B, C, D and E. No slice may infer approval from chat alone.
9. Sprint 03 is COMPLETE only after Slice E is audited PASS and the Owner accepts the
   sprint exit. Preview purchase remains disabled until Sprint 04 enables it under a
   new reviewed plan.

## Audit response appendix

Round 1 plan audit (2026-12-01) returned FAIL against version 1 commit `202e4b9`:

1. **Critical — direct `/invest` could call the engine while buying was disabled.**
   Resolved in version 2 by making availability a server-owned fail-closed boundary,
   rendering a non-interactive disabled page that does not mount `PurchaseJourney`,
   and guarding every purchase proxy before auth or engine access.
2. **Important — the plan lacked a repeatable no-purchase-call gate.** Resolved by
   naming the targeted route tests, exact 503 responses, direct-page marker and an
   `agent-browser` network-request/HAR proof that must be empty.
3. **Minor — sprint-gate invocation was not command-location-complete.** Every sprint
   gate now uses `just -f sessions/sprints/justfile check-sprint
   03-persistent-website` from the MVP root.

Version 2 owns the boundary fix in Slice C and does not enable purchasing. A new
independent plan review is required before any slice executes.

Round 2 plan audit (2026-12-01) returned WARN against version 2 commit `77b1533`:

4. **Important/Minor — engine-specific commands were anchored to the wrong root.**
   Resolved in version 3 by adding one explicit command-location contract. Code and
   secret scans run from `/home/evo/evolution/engine_v2/website`; sprint gates run
   from `/home/evo/sandbox/mvp`; preview evidence runs from the Sprint root.

The Owner accepted the Round 2 WARN conditions on 2026-12-01. Version 3 is approved
for Slice A execution only.

Version 4 incorporates the pre-Slice-B review:

5. The backup and guard commands are now exact and use the protected credential file.
6. `supabase db dump --linked --dry-run` is prohibited because it exposes the database
   password in its printed command.
7. The database password exposed on 2026-12-01 must be rotated at the end of this work
   stream; the Owner explicitly deferred it to continue execution.

Version 5 records the Owner's 2026-12-01 decision to defer the mandatory credential
rotation until the end of this work stream. The exposure and end-of-stream rotation
obligation remain recorded.

Version 6 adds the Slice C deployment prerequisites discovered during review: Vercel
authentication requires the Owner's device login, and the Preview project must use the
cloud Supabase URL and publishable key with buying disabled and the engine URL absent.

Version 7 adds the Slice D cloud Auth configuration, two isolated test identities,
session-cookie metadata capture and exact own/cross-user/anonymous RLS probes.

Version 8 replaces the unusable bare `vercel rollback` expectation with a dedicated
preview-only alias on `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`, re-pointed to
`dpl_CLg6xKSyDbZ971KLmra6DPaskYaq` and back. No production alias participates.
