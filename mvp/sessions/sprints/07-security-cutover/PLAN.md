# Sprint 07 — Security cutover execution plan

Plan version: 1.6 (2026-12-03 — adds Slice 07E branded Google sign-in)
Plan status: APPROVED — v1.5 accepted 2026-12-03; v1.6 adds 07E at the Owner's
direction; 07A/07B/07D PASS; 07C public cutover done, live walk pending
Owner: Evo
Planner / Executor: Codex in the current chat
Auditor: Owner-managed independent `kimi-k2.7-code` auditor; assigned per executed slice

Parent: `/home/evo/sandbox/mvp/LAUNCH-DOD.md`, work plan F steps 16–17 and the
Sprint 6 exit gate. The commercial trust floor remains
`/home/evo/sandbox/mvp/DOD.md`.

## One-sentence outcome

The website moves safely to the approved production surface while the private
engine is Access-protected, website and operator boundaries are proved, and an
Owner-approved launch walk leaves one sale, one recoverable Investor Pack, one
agreeing ledger record and tested rollback evidence.

## Entry facts

- Implementation branch: `purchase-journey-visual`.
- Implementation baseline: `88aeecfe969bc06b869c01c06d73024678d5df2c`
  (Sprint 06 handoff; Slice A changes begin from this commit).
- Sprint 04 and Sprint 05 are COMPLETE; Slices A–C of Sprint 05 passed independent
  audit and the Owner accepted the recovery handoff on 2026-12-02.
- Production website project: Vercel `evolution-3-0`, currently serving
  `https://www.evolutionstables.nz`.
- Engine application: Fly app `engine-curious-dew-5954` in `syd`.
- Launch database default: Supabase `sjzhbssggonojtodcuzb`. The Owner must confirm
  the launch project and inventory immediately before execution.
- Stripe live mode and a real-card launch walk require explicit Owner approval of
  the cutover window. Test mode cannot be relabelled as launch evidence.
- Sprint 07 Slice A source/tests and local evidence are present in the worktree,
  but remain unaccepted until the slice gate and audit complete. DNS delegation
  moved to Cloudflare as the Owner's external step; no Cloudflare Access, Vercel,
  database, payment or production-traffic change has occurred.

## Position in the build

- **Serves:** LAUNCH-DOD F steps 16–17 and the Sprint 6 exit gate.
- **Depends on:** accepted Sprint 05 archive, offsite restore and term-freeze
  runbook. Slices B and C additionally depend on **Sprint 06 COMPLETE**.
- **Feeds:** production launch acceptance and the operating handoff.
- **Execution order:** Sprint 06 (0–E) → activate Sprint 07 → A → B →
  C pre-live cutover → D → E → C live-walk resume. One active sprint at a time;
  no parallel sprint execution.

## Scope lock

In:

- Cloudflare Access or an accepted equivalent in front of the private engine host;
- server-only website authentication to the protected engine;
- production Vercel environment configuration and a production-target candidate;
- a rehearsed website alias rollback before public cutover;
- public traffic switch with purchasing disabled;
- one Owner-approved final purchase walk, archive/recovery check and launch
  evidence package;
- signed-in account state and account-dialog behaviour required before the live
  walk;
- branded Google sign-in served from the website origin, so the consent screen
  names `evolutionstables.nz` rather than the Supabase project host;
- redacted command output, screenshots, deployment IDs and raw evidence artifacts.

Out:

- changing the accepted sale, its pack bytes, ledger record or frozen terms;
- resetting or repairing the launch database to force the walk to pass;
- fake KYC, unsigned webhooks, manual sale inserts or test-mode launch claims;
- multi-horse, billing, payout, tax, content-management or post-launch scope;
- deleting the prior production deployment while Sprint 07 is open;
- credential rotation, which is a founder-managed post-MVP option.

## Command roots

- Implementation root: `/home/evo/evolution/engine_v2/website`.
- Next.js app: `/home/evo/evolution/engine_v2/website/website`.
- Sprint root: `/home/evo/sandbox/mvp`.
- Sprint folder: `/home/evo/sandbox/mvp/sessions/sprints/07-security-cutover`.
- Evidence root: `/home/evo/sandbox/mvp/sessions/sprints/07-security-cutover/evidence`.

Run `pnpm`, build, repository and website deployment commands from the
implementation root. Run governance and HTTP evidence commands from the sprint
root unless a command names another directory.

## Security and environment contract

### Private engine host

- Create `https://engine.evolutionstables.nz` as the Cloudflare-proxied origin for
  Fly app `engine-curious-dew-5954`.
- Cloudflare Access protects the custom hostname. Anonymous humans receive an
  Access redirect or denial; the Owner may use identity SSO.
- The website uses a Cloudflare Access service token plus the existing engine
  internal bearer. Neither authentication layer alone is sufficient.
- Operator HTTP Basic Auth remains enabled behind Access.
- `/api/health` remains public on the direct Fly hostname for platform checks.
- Stripe webhooks continue to use the direct Fly hostname and signature checks;
  they do not depend on Access sessions.
- Website-only values are `WEBSITE_ENGINE_ACCESS_CLIENT_ID` and
  `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`, server-scoped with no `NEXT_PUBLIC_`
  prefix.

### Production Vercel project

Production `evolution-3-0` uses these names only:

- `WEBSITE_SUPABASE_URL`
- `WEBSITE_SUPABASE_ANON_KEY`
- `WEBSITE_R2_PUBLIC_URL`
- `WEBSITE_ENGINE_URL=https://engine.evolutionstables.nz`
- `WEBSITE_ENGINE_ACCESS_CLIENT_ID`
- `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`
- `WEBSITE_ENGINE_INTERNAL_TOKEN`
- `WEBSITE_BUY_ENABLED`
- `WEBSITE_PURCHASE_ALLOWED_ORIGINS=https://www.evolutionstables.nz`

The purchase allowlist is exact. The apex is a redirect, not a checkout origin.
No website source, browser response, HAR or log may contain the service-role key,
Stripe secret, internal bearer or Access client secret.

### Secret handling

- Values live outside the repository in mode-0600 files under a mode-0700
  operator directory. Documents record names, key IDs, timestamps and last-four
  hints only.
- Credential rotation is outside the MVP. It is not a Sprint 07 gate, slice,
  dependency or launch blocker, even if the founder chooses to perform it later.

## Locked decisions

1. Only one sprint is active. Sprint 07 stays parked until Sprint 06 is
   COMPLETE; the Owner then switches `CONTINUE.md` to Sprint 07 before Slice A
   resumes.
2. A candidate and rollback rehearsal precede any public alias change.
3. Public traffic first moves with `WEBSITE_BUY_ENABLED=false`; purchasing is a
   separate final gate.
4. Every executed slice receives an independent `kimi-k2.7-code` audit before
   the next slice begins. A WARN requires explicit Owner acceptance.
5. The website project remains `evolution-3-0`; a fallback candidate project is
   allowed only if `vercel deploy --prod --skip-domain` is unavailable.
6. A failed live walk records BLOCKED and uses the tested website rollback. It
   never deletes the sale, rewrites the ledger or substitutes a fixture.
7. The launch project, Stripe mode and cutover window are Owner decisions, not
   executor assumptions.
8. Credential rotation is a founder-managed post-MVP option and is excluded from
   Sprint 07 scope and acceptance.

## Slice plan

### Slice A — Private engine protection and service binding

- **Serves:** LAUNCH-DOD F step 16.
- **Entry state:** Sprint 05 and Sprint 06 COMPLETE; the Owner explicitly makes
  Sprint 07 active in `CONTINUE.md`; freshness gate passes; exact handoff commit
  and Fly/Vercel pointers recorded. Resume the existing Slice A work rather than
  recreating it.
- **Build:**
  1. Record the current direct Fly boundary and production Vercel aliases.
  2. Add and proxy `engine.evolutionstables.nz`; protect it with Cloudflare Access
     for the Owner and one service token, with no broad public bypass.
  3. Add server-only Cloudflare service-token headers to the website engine client
     used for quote, documents, identity and checkout calls. Add both names to
     `website/.env.example`.
  4. Add named tests proving both Access headers and the internal bearer are sent
     together, missing Access credentials fail before fetch, the secret is absent
     from browser-visible output and the direct webhook/health behaviour is unchanged.
  5. Store the service-token values outside the repo and add them to the Vercel
     Production environment without deploying or moving aliases.
- **Pass condition:** anonymous protected-host access is denied, the Owner can pass
  Access, the server client succeeds with both auth layers, and either layer alone
  fails without exposing a credential.
- **Gates:**
  - `pnpm verify` → exit 0.
  - `pnpm --dir website exec vitest run tests/engine-client-auth.test.ts tests/purchase-flow.test.ts`
    → all tests pass, including missing Access client id/secret and missing internal
    token.
  - `bash scripts/assert-purchase-fences.sh` → exit 0.
  - `curl -sS -o /dev/null -w '%{http_code}' https://engine.evolutionstables.nz/`
    without Access credentials → `302` or `403`.
  - The protected `/api/purchase/quote` probe without Access → `302` or `403`.
  - The same probe with Access but no internal bearer → `401`.
  - The same probe with both credentials and `{}` → `400` or `422` application
    validation, never `401`, `403` or a redirect.
  - `curl -sS -o /dev/null -w '%{http_code}' https://engine-curious-dew-5954.fly.dev/api/health`
    → `200`; unsigned webhook probe → `400`.
  - Evidence artifact: `evidence/slice-a-access-matrix.log`,
    `evidence/slice-a-cloudflare-policy.redacted.txt`,
    `evidence/slice-a-engine-auth-tests.log`, `evidence/slice-a-env-names.txt`
    and `evidence/slice-a-fly-status.json`.
- **Manual or external step:** Owner creates/authorises the Cloudflare Access
  application and service token. If dashboard or API access is unavailable, stop
  BLOCKED; Basic Auth alone is not an accepted Access substitute.
- **Out of bounds:** production aliases/DNS for `www` or apex, buy enabled, database
  writes, live payment, sale creation, credential rotation and launch inventory.
- **Hands to next slice:** the private engine is Access-protected and the website
  has a tested server-only binding; public traffic is unchanged.

### Slice B — Production candidate and rollback rehearsal

- **Serves:** LAUNCH-DOD F step 18 precondition and the no-cutover-without-rollback
  rule.
- **Entry state:** Slice A audited PASS and accepted; **Sprint 06 complete so the
  candidate includes the investor entry gate and purchase modal**; production
  `www`/apex/current deployment pointers recorded; buying remains disabled.
- **Build:**
  1. Configure the full Production environment contract above without changing
     public aliases.
  2. Build and deploy a production-target candidate with
     `vercel deploy --prod --skip-domain`. If the installed CLI does not support
     that flag, stop and use a dedicated candidate project with identical
     Production values and no automatic public alias.
  3. Record candidate deployment ID, commit, target and prior production
     deployment. Verify `/`, `/marketplace`, Mulan and the disabled purchase
     boundary.
  4. Capture browser/HAR proof that no service-role, Stripe, internal-token or
     Access client secret reaches the browser.
  5. On `cutover.evolutionstables.nz`, rehearse current → candidate → current.
     Prove `www` and the apex did not move.
- **Pass condition:** the production-configured candidate is READY with buying
  disabled, passes public and protected-engine checks, leaks no secret, and the
  staging alias rolls back to the prior deployment.
- **Gates:**
  - `pnpm verify` → exit 0.
  - `vercel env ls production` → only the approved names, all Production-scoped.
  - `vercel inspect <candidate-url> --json` → READY, Production target and expected
    commit.
  - Candidate public routes → `200`; invest page → `data-purchase-state="disabled"`;
    all four purchase proxies → locked `503`.
  - Candidate website-to-engine quote probe with both auth layers → expected
    application validation, not auth failure.
  - `www.evolutionstables.nz` and apex alias inspection → unchanged prior pointers.
  - Staging alias current → candidate → current → each state inspected, final
    pointer prior deployment.
  - Evidence artifact: `evidence/slice-b-production-env-names.txt`,
    `evidence/slice-b-candidate-inspect.json`,
    `evidence/slice-b-candidate-http.log`,
    `evidence/slice-b-buy-disabled.log`, `evidence/slice-b-har.har`,
    `evidence/slice-b-alias-before.txt`, `evidence/slice-b-rollback.log` and
    `evidence/slice-b-alias-after.txt`.
- **Manual or external step:** Owner confirms the approved launch database and
  Stripe mode before the candidate build. Missing or contradictory values stop
  the slice.
- **Out of bounds:** `www`/apex changes, buy enabled, live payment, Identity start,
  database mutation, launch inventory edit and deletion of the prior deployment.
- **Hands to next slice:** a READY Production candidate, exact deployment pointers
  and a tested rollback command.

### Slice C — Public cutover, launch walk and handoff

- **Serves:** LAUNCH-DOD F step 18 and the Sprint 6 exit gate.
- **Entry state:** Slice B audit PASS and Owner acceptance; **Sprint 06 complete
  and its purchase surface audited**; candidate and rollback pointers pinned;
  launch baseline has the approved inventory and zero sales.
- **Build:**
  1. Capture the launch database guard and current backup/archive pointers. Stop
     on any mismatch from the Owner-approved baseline.
  2. Move `www.evolutionstables.nz` to the candidate while buying remains disabled.
     Verify DNS, HTTPS, public reads, auth, engine denial and disabled purchase.
  3. Perform one public-origin rollback rehearsal candidate → prior → candidate.
  4. With Owner approval, enable purchasing in Production, redeploy, and run the
     DOD walk with the approved live buyer.
  5. Verify exactly one new sale, no duplicate, exact remaining inventory, agreeing
     ledger, the same frozen Investor Pack in MyStable, and an operator recovery
     export/backup using the Sprint 05 runbook.
  6. Run the Access boundary probes again, record the final release pointers and
     hand off the rollback/runbook evidence.
- **Pass condition:** the public site is live on the accepted production build,
  purchasing works for one approved buyer, the sale/pack/ledger agree,
  anonymous engine access fails, and rollback remains available.
- **Gates:**
  - Public `/`, `/marketplace` and Mulan page → `200`.
  - Launch DB guard → approved project, schema, inventory and zero sales before the
    walk.
  - Public invest page and purchase proxies with buy disabled → locked disabled
    boundary; after the approved flip → enabled exact-origin behaviour only.
  - Hosted Identity and Stripe payment → successful provider lifecycle; exactly
    one new sale and paid ledger row.
  - MyStable PDF → expected pages, SHA-256 and contract ID match the sale.
  - Ledger/inventory query → sold, remaining and revenue agree; no negative or
    duplicate state.
  - Executed-pack archive, post-launch backup and isolated restore/recovery check
    → non-empty, hashes recorded, Sprint 05 recovery command succeeds.
  - Anonymous Access probe → `302`/`403`; Owner/service access remains available
    through the configured Access policy.
  - Public alias rollback candidate → prior → candidate → sale still present and
    public pages healthy.
  - `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → PASS.
  - Evidence artifact: `evidence/slice-c-launch-baseline.tsv`,
    `evidence/slice-c-public-http.log`, `evidence/slice-c-offer.json`,
    `evidence/slice-c-sale-export.json`, `evidence/slice-c-ledger.tsv`,
    `evidence/slice-c-mystable.png`, `evidence/slice-c-executed-pack.pdf`,
    `evidence/slice-c-pack-hash.txt`, `evidence/slice-c-recovery.log`,
    `evidence/slice-c-public-rollback.log` and
    `evidence/slice-c-release-pointers.txt`.
- **Manual or external step:** Owner or an approved external buyer completes the
  real payment and Identity verification. A declined, cancelled or blocked live
  walk is recorded BLOCKED with the rollback state; no fixture or manual sale is
  accepted.
- **Out of bounds:** manual sale/ledger insertion, fake KYC, unsigned webhooks,
  editing/deleting the sale, test-mode launch claims, database repair to force
  success and post-launch scope expansion.
- **Hands to next slice:** none. Slice C closes Sprint 07 or records a precise
  BLOCKED/FAIL condition and rollback state.

### Slice D — Account state before the live walk

- **Serves:** the Owner-approved pre-live account readiness gate. Slice C pauses
  after its public cutover and rollback rehearsal; Slice D must pass before the
  live walk resumes.
- **Entry state:** Slice B audited PASS and accepted; Slice C public cutover,
  Google sign-in route and rollback rehearsal PASS with buying disabled; the
  account-flow reference is captured at
  `ACCOUNT-UX-REFERENCE.md` commit `efe0585`.
- **Build:**
  1. Resolve the signed-in account on the server and show `Hi, <FirstName>` plus
     `Sign Out` in desktop and mobile navigation. Use `accounts.first_name`,
     falling back to the first token of `accounts.full_name`; never render the
     email address as the display name.
  2. Keep `Get Started` for anonymous visitors. Open the shared account dialog on
     Sign In without changing route, with Escape, backdrop and top-right X close
     paths.
  3. Move initial focus to the email field on Sign In and first-name field on Sign
     Up; restore focus to the opening control on close. Preserve the originating
     internal `next` path through email and Google authentication.
  4. Map inline auth failures to plain copy for invalid credentials, unconfirmed
     email, rate limiting, unavailable service and unavailable/cancelled Google
     sign-in. Keep submitted non-secret form values filled after an error.
  5. Use the existing `DESIGN.md` tokens and current components. Cosmetic sign-up
     redesign, provider configuration, database changes, purchase changes and the
     live walk remain outside this slice.
- **Pass condition:** desktop and mobile show the correct anonymous or signed-in
  header state; dialog close, focus, return-path and inline-error behaviour match
  the accepted reference; the code passes the design-token and account-state
  tests; a no-domain candidate is verified through the cutover alias without
  moving `www` or the apex.
- **Gates:**
  - `pnpm verify` → exit 0.
  - `bash scripts/assert-design-tokens.sh` → exit 0.
  - Focused Vitest coverage for header state, modal keyboard/focus behaviour and
    auth error copy → pass.
  - Browser checks at desktop and mobile widths for anonymous, signed-in, modal
    close paths, focus restoration and return path → pass with screenshots.
  - `cutover.evolutionstables.nz` prior → candidate → prior rehearsal → pass;
    `www` and apex pointers remain unchanged.
  - `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → PASS.
  - Evidence artifact: `evidence/slice-d-account-state.md`,
    `evidence/slice-d-candidate-inspect.json`,
    `evidence/slice-d-account-state-desktop.png`,
    `evidence/slice-d-account-state-mobile.png`,
    `evidence/slice-d-alias-before.txt`, `evidence/slice-d-rollback.log` and
    `evidence/slice-d-alias-after.txt`.
- **Manual or external step:** Owner supplies the approved live-walk buyer for
  Slice C resume. The buyer remains `baddeley0@gmail.com`; no sign-in action or
  payment belongs to Slice D.
- **Out of bounds:** moving `www` or the apex to the 07D candidate, buying enabled,
  live payment, database migration or mutation, account deletion, Access or
  Supabase provider configuration and the live walk.
- **Hands to next slice:** a reviewed account state ready for the independent
  07D audit. Only after that PASS and Owner acceptance may `www` move to the
  candidate and Slice C resume.

### Slice E — Branded Google sign-in before the live walk

- **Serves:** the pre-live trust gate. The live walk must cross the Google consent
  screen, and that screen must name `evolutionstables.nz`, not
  `sjzhbssggonojtodcuzb.supabase.co`.
- **Entry state:** Slice 07D audited PASS and Owner-accepted; the legacy
  app-mediated route is available at
  `/home/evo/evolution/engine/website/apps/web` (`src/lib/google-oauth.ts`,
  `src/app/api/auth/google/route.ts`, `src/app/api/auth/google/callback/route.ts`
  and their two tests). Production Vercel currently has no
  `GOOGLE_OAUTH_CLIENT_ID`/`GOOGLE_OAUTH_CLIENT_SECRET`; they exist only on Preview
  and Development. Buying remains disabled and no public alias moves in this slice.
- **Build:**
  1. Port the three legacy files and their two tests into `website/src`,
     adapting imports to V2's Supabase server client and safe-next helper. Keep
     the flow as written: authorize → Google consent → callback → code exchange →
     `signInWithIdToken`. Do not rebuild it.
  2. Repoint the Google button to `/api/auth/google`. Email and password sign-in,
     recovery and the Supabase `/auth/callback` route are unchanged.
  3. Add `GOOGLE_OAUTH_CLIENT_ID` and `GOOGLE_OAUTH_CLIENT_SECRET` to the Vercel
     Production environment, server-only and without a `NEXT_PUBLIC_` prefix; add
     both names to `website/.env.example`.
  4. Register `https://www.evolutionstables.nz/api/auth/google/callback`,
     `https://cutover.evolutionstables.nz/api/auth/google/callback` and
     `http://127.0.0.1:3000/api/auth/google/callback` as authorised redirect URIs
     on the existing Google client in project `evolution-engine`.
  5. Preserve the internal `next` path through the round-trip and map Google
     denial, CSRF mismatch, token-exchange failure and `signInWithIdToken` failure
     to the existing inline auth error copy.
- **Pass condition:** Google sign-in completes without Google ever calling
  `*.supabase.co`; the consent screen shows `evolutionstables.nz`; the buyer
  returns to the same page and stake; the header shows `Hi, <FirstName>` and
  `Sign Out`; a cancelled or failed consent shows an inline error with the return
  path intact; email sign-in is unchanged.
- **Gates:**
  - `pnpm verify` → exit 0.
  - `pnpm --dir website exec vitest run tests/google-oauth.test.ts tests/google-start-next.test.ts`
    → all ported tests pass.
  - Browser walk at desktop and mobile widths on `cutover.evolutionstables.nz`:
    the consent screen screenshot shows `evolutionstables.nz`; the return lands on
    the originating page and stake; the signed-in header renders; a cancelled
    consent shows the inline error and preserves `next`.
  - The Google authorization request and page/HAR output contain neither
    `*.supabase.co` nor `GOOGLE_OAUTH_CLIENT_SECRET`.
  - Email sign-in and the entry-gate tests still pass.
  - `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → PASS.
  - Evidence artifact: `evidence/slice-e-consent-desktop.png`,
    `evidence/slice-e-consent-mobile.png`, `evidence/slice-e-return-path.log`,
    `evidence/slice-e-denied.png`, `evidence/slice-e-env-names.txt` and
    `evidence/slice-e-candidate-inspect.json`.
- **Manual or external step:** Owner adds the two Production environment values and
  registers the three redirect URIs, or explicitly authorises the executor to do
  both. Missing credentials or a redirect-URI mismatch stops the slice BLOCKED.
- **Out of bounds:** Supabase Google provider configuration, email/password auth,
  database migrations or mutation, custom domains, OAuth consent-screen branding or
  verification, the purchase flow and any `www`/apex alias change.
- **Hands to next slice:** Google sign-in completes through the website origin, and
  Slice C's live walk resumes unchanged.

## Cross-slice hard stops

- Sprint 05 is not COMPLETE or its recovery handoff is incomplete.
- Sprint 07 is not the active sprint in `CONTINUE.md` when execution begins.
  Activation rule: the Owner names Sprint 07 only after Sprint 06 is COMPLETE.
- Cloudflare Access cannot protect the private engine custom hostname.
- A public alias changes before the candidate and rollback rehearsal pass.
- A credential value appears in source, logs, HAR, evidence or browser output.
- A live walk needs fabricated identity, payment, webhook or database state.
- Any required gate fails after three focused fixes.

## Sprint close gate

Slices A–E must pass their independent audits and be accepted by the Owner.
`EVIDENCE.md`, cloud policy, candidate/rollback evidence, the launch sale, ledger,
pack hash, recovery pointer and final deployment pointers must all exist.
`pnpm verify`, `git diff --check` and the Sprint 07 freshness gate must pass in
the final run. Only then may `STATE.md` become `COMPLETE`.
