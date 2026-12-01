# Sprint execution — 04-production-money-path — Slice B

Status: EVIDENCE READY — hosted public and authenticated purchase handoff; audit pending

## Baseline

- Implementation: `purchase-journey-visual` at `3a47db6`.
- Fly: `engine-curious-dew-5954`, release v6, Machine `8d9269be215098`, Sydney.
- Test target: `bnxytinikttypaxixemw`, schema `00035`, 0 checkouts, 0 sales,
  2 test Auth users/accounts.
- Dedicated Vercel project: `evolution-3-0-money-preview`
  (`prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`).
- Current Preview: `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` with
  `WEBSITE_BUY_ENABLED=false`; this deployment is the rollback pointer.
- Accepted Sprint 03 preview: `evolution-3-0-preview`; do not change.
- Plan: `PLAN.md` v1.4, Owner-authorized.

## Slice contract

- **Slice:** B — Hosted public and authenticated purchase handoff.
- **Serves:** LAUNCH-DOD D steps 9–10.
- **Entry state:** Slice A PASS accepted; buy false; no checkout/sale; Fly may be cold.
- **Build:** warm Fly and reverify the service boundary; prove the dedicated preview
  is disabled; enable buying in its Preview scope; deploy a new Preview; login with the
  owner test identity; complete legal name and all acceptance controls; reach the
  Identity-required boundary with a real quote and compiled documents; prove the direct
  unauthenticated route cannot start documents/identity/checkout; then stop.
- **Pass condition:** authenticated buyer reaches the Identity-required boundary from
  a server-authoritative quote and accepted legal pack, with no Identity call and
  0 checkouts/sales; Sprint 03 preview stays fail-closed.

## Pre-flip gate

1. Start/wake the Fly Machine and wait for `/api/health` HTTP 200.
2. Re-run the current engine auth probes: operator 401/200; purchase API 401 without
   bearer and accepted with bearer; unsigned webhook 400; expiry 401 without secret.
3. On the current dedicated preview, prove invest shows
   `data-purchase-state="disabled"` and quote/documents/identity/checkout return locked 503.
4. Record test DB guard before the walk: 0 checkouts, 0 sales.

## Enablement and walk

1. Upsert `WEBSITE_BUY_ENABLED=true` on project `prj_tKfheWfTFreTOMrX5q1fHtjuIZCj`,
   target `preview` only. Do not modify any production or Sprint 03 environment.
2. Deploy a new Preview from the current repo without a target flag, which Vercel CLI
   treats as Preview. Preserve `dpl_75LtCYwnPx7MDL8B3ie4PX8i5Hht` as rollback.
3. Verify new project env remains six Preview-only entries and the deployment is READY
   with target `preview`.
4. Use the protected credentials in
   `/home/evo/.supabase/pilots/sprint04-auth.env` for the owner test identity only.
5. Capture public Mulan, login and session-cookie behavior without recording cookie
   values. Complete legal-name confirmation if required.
6. Open Mulan invest, choose 0.5%, accept PDS, SA and all seven declarations, sign using
   exactly `Sprint 04 Owner Test`, complete legal review and reach the
   Identity-required boundary. Do not click Start Identity or create an Identity session.
7. Capture HAR/network evidence and the quote/documents response JSON. Confirm browser
   requests reach website-owned `/api/purchase/*` routes and the internal token is not
   visible in browser requests or page source.
8. Compare quote amount/stake/currency, legal versions, document hashes and account
   identity with the test DB.
9. In a fresh unauthenticated browser context, open the direct Mulan invest route. A
   quote request is allowed; document, identity and checkout requests must not occur.
10. Stop at the Identity-required boundary. Do not click Start Identity, the payment
    action, or create an Identity/Checkout Session.

## Gates

- `pnpm verify` from `/home/evo/evolution/engine_v2/website` → exit 0.
- Fly warm/health/auth matrix → PASS.
- Before guard → 0 checkouts and 0 sales.
- Dedicated Preview buy flag → true in Preview only; new deployment READY/preview.
- Login/session cookie metadata → secure cookie flags recorded without values.
- Browser legal-complete walk → quote and compiled documents visible; legal-name/signature
  match; nine acceptance controls checked; Start Identity enabled; no Identity call.
- Test DB quote comparison → account ID, legal name, KYC state, stake, amount and term
  match; pack version and PDS/SA hashes recorded from the engine response; 0 checkouts
  and 0 sales.
- Unauthenticated direct invest → no documents/identity/checkout request; sign-in or
  legal-name gate remains.
- Sprint 03 preview regression → disabled marker and locked 503 purchase probe.
- Sprint artifacts → `just -f sessions/sprints/justfile check-sprint
  04-production-money-path` PASS.

## Evidence

Write Slice B to `EVIDENCE.md` with:

- `slice-b-warmup.log`
- `slice-b-preflight.log`
- `slice-b-disabled-before.log`
- `slice-b-vercel-env.json`
- `slice-b-vercel-deployment.json`
- `slice-b-walk.log`
- `slice-b-quote.json`
- `slice-b-documents.json`
- `slice-b-cookie-metadata.json`
- `slice-b-auth.har`
- desktop/mobile legal-complete screenshots
- `slice-b-test-guard-before.tsv`
- `slice-b-test-guard-after.tsv`
- `slice-b-db-comparison.json`
- `slice-b-api-requests.json`
- `slice-b-old-preview-regression.log`
- `slice-b-secret-scan.log`
- `slice-b-full-secret-scan.log`
- `slice-b-final-verify.log`
- `slice-b-check-sprint.log`
- `slice-b-diff-check.log`

No credential, cookie value, JWT or private key may enter evidence.

## Out of bounds

- Stripe Identity or Checkout session creation; payment.
- Checkout reservation, new sales, inventory mutation.
- Pilot writes, production changes, Sprint 03 preview changes.
- Credential rotation.
- Enabling buy anywhere except the dedicated Sprint 04 Preview.

## Stop conditions

- Fly does not warm or the auth matrix regresses.
- The current preview is not disabled before the flip.
- Buy cannot remain Preview-only.
- Login, legal-name confirmation or legal acceptance fails.
- Any document/identity/checkout request appears in the unauthenticated walk.
- A checkout row, sale, pilot change or browser secret exposure occurs.
- The authenticated buyer cannot reach the Identity-required boundary with
  quote/documents matching the test DB.

## Standard handoff line

```text
Next: run the audit on Slice B from /home/evo/sandbox/mvp/sessions/sprints/04-production-money-path against implementation commit 3a47db6, Preview deployment dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib, Fly release v6 and the Slice B evidence in EVIDENCE.md.
```
