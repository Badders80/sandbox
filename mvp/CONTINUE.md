# CONTINUE — MVP

> Shape: **Next action · Active sprint · Completed · Blockers · Pointers**.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Fix the corrupted `STRIPE_SECRET_KEY` on Fly (`engine-curious-dew-5954`
currently holds an `https://` URL instead of `sk_live_…`) and set the matching
live `STRIPE_WEBHOOK_SECRET` for `/api/stripe/webhook`, then test Google sign-in
once and complete one live Owner purchase walk on `https://www.evolutionstables.nz`.

**Active sprint:** None — Sprint 09 closed COMPLETE (2026-12-07). Both `main`
(`039ef81`), Fly Engine (`v23`, rollback `v22`), and Vercel Production
(`https://www.evolutionstables.nz` @ `evolution-3-0-qz67ulhs5`, rollback
`evolution-3-0-82fbot8xi`, `WEBSITE_BUY_ENABLED=true`) are live and verified for
public routes, live engine quote (`HTTP 200`), unauthenticated refusals (`401`),
and desktop/mobile Playwright checks.

## Completed

| Sprint | Verdict | Closed |
|---|---|---|
| 00 Authority reset | Complete | 2026-11-27 |
| 01 Purchase journey | Round 6 PASS | 2026-11-30 |
| 02 Sale and MyStable | Round 8 PASS | 2026-11-30 |
| 03 Persistent website | Round 7 PASS, Owner accepted | 2026-12-01 |
| 04 Production money path | Final Slice E audit PASS, Owner accepted | 2026-12-02 |
| 05 Recovery and launch assurance | Slices A–C audit PASS, Owner accepted | 2026-12-02 |
| 06 Investor entry and purchase surface | Slices 0–E audit PASS, Owner accepted | 2026-12-03 |
| 08 Purchase flow alignment | COMPLETE — baseline locked; Slice G transferred to Sprint 09 | 2026-12-06 |
| 09 Purchase flow completion | Slices 09A–09H PASS, Round 1 audit PASS (`05c4b34`), Owner accepted (`40f3007`) | 2026-12-07 |

## Blockers

- **Fly production `STRIPE_SECRET_KEY` malformed:** On `engine-curious-dew-5954`
  (`v23`), `STRIPE_SECRET_KEY` currently starts with `https://` (92 chars, no
  `sk_`/`rk_`), while `WEBSITE_BUY_ENABLED` is `true` on Vercel Production.
  Step 3 Stripe Identity and Step 4 Stripe Checkout will fail on
  `www.evolutionstables.nz` until Owner sets live `STRIPE_SECRET_KEY` and
  `STRIPE_WEBHOOK_SECRET` (endpoint `/api/stripe/webhook`) on Fly.
- **Unverified live Owner hops:** One interactive Google sign-in on
  `https://www.evolutionstables.nz` (confirming Google Cloud Console callback
  `/api/auth/google/callback`) and one live card/Identity walk remain Owner-only.
  (`ENGINE_EMAIL_API_KEY` is intentionally unset on Fly; webhook writes the sale
  cleanly with an email warning per `LAUNCH-DOD.md` manual-email launch plan.)

## Post-launch polish (non-blocking — optional Sprint 10 after live walk)

- `Step4Checkout.tsx`: `Pay $33` button uses whole-dollar `formatMoney` for a
  `NZ$32.50` charge while Step 5 / MyStable / ledger show exact `$32.50`.
- `Step5Confirm.tsx` (390px mobile): contract ref `ES-DSL-2026-900036` wraps
  across two lines and card `VIEW MYSTABLE` sits directly above sticky
  `OPEN MYSTABLE →`.
- `Step2Documents.tsx`: `.legal-doc` renders compiled markdown signature tables
  with raw `|` pipe characters (`whitespace-pre-wrap`).
- `Step1Terms.tsx`: sub-captions ("Five months upfront…" / "Billed monthly on
  the 1st starting Month 3") are hardcoded for `subscription_float` — branch on
  `paymentModel` before launching an `upfront` listing.
- `/mystable/page.tsx:73`: `DOWNLOAD INVESTOR PACK` CTA still uses legacy
  `bg-gold` (outside Sprint 09 scope).
- Optional UX tidy: `Get Started` opens on `Sign in` tab first (Google works on
  both tabs); `NameConfirmation` reloads the page rather than soft transition.

### Historical context — Sprint 07 (not active blockers)

- Sprint 07 Slice C live walk was resumed after the 07D audit PASS and Owner
  acceptance. Public `www` was on the audited 07D candidate
  `dpl_BLf79GrHvuzesvyjpDt4m8855WFo` at `d0046ac` (Round 3); buying remained disabled.
- 07D post-audit commit `e363b59` ("keep signed-in offer CTA out of login") was in
  the 07E candidate (`dpl_4ad1GeAMBVQ4gbgE4kQZk3o9cwyT`) but was not reviewed in Round 3.
- Slice 07E was blocked: Google rejected the `cutover` callback with
  `redirect_uri_mismatch`; three redirect URIs had to be registered on the Google
  client (`evolution-engine` project).
- Live Stripe binding was blocked: Fly held test-mode secrets and the local Stripe
  CLI had no usable live profile. Test-mode launch claims were refused by the plan.
- The 07D signed-in walk was blocked on an authenticated Google session; no user
  creation or database mutation was performed.

## Pointers

- Sprint law: `sessions/sprints/README.md`.
- Reusable pattern: `sessions/sprints/BUILD-PATTERN.md`.
- Launch order and sprint map: `LAUNCH-DOD.md`.
- Next resume point: `sessions/sprints/09-purchase-flow-completion/STATE.md`.
- Founder decisions: `sessions/sprints/founder-review/README.md`.
- Commercial trust floor: `DOD.md`.
- Historical state log (pre-2026-12-02 CONTINUE, ledger and work queue):
  `sessions/archive/2026-12-02-continue-history.md`.
