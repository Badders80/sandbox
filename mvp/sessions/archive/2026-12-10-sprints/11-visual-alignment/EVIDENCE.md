# Sprint 11 evidence

## Baseline

- Date: 2026-12-08
- Code branch: `main`
- Baseline commit: `245a65e852c18bbc0704df0adf2ef6154664022b`
- Record plan commit: `3400457`
- Cast: `CAST.md` owner-confirmed; executor Codex desktop agent; auditor Claude separate tab.

## 11-0 — Horse page and entry gate

Status: EVIDENCE READY — awaiting Claude-side Owner/audit review.

- Implementation commit: `86be6fd` (`feat(website): align horse offer rail and entry gate`).
- Record commit: this record commit; final SHA reported in the handoff.
- Scope: horse-page offer rail, existing campaign term, DESIGN 340px rail width and
  bevel shadow; `GET STARTED` entry mode; anonymous purchase entry remains sign-in.

### Targeted tests

Command:

`pnpm --filter website test -- tests/purchase-modal.test.ts tests/auth-entry.test.ts tests/entry-gate.test.ts`

Current output:

```text
Test Files  26 passed (26)
Tests       235 passed (235)
```

### Design and purchase fences

`pnpm run test:design`

```text
design enforcement: clean (158 files scanned, theme file exempt)
```

`pnpm run test:purchase-fences`

```text
purchase fences: clean (7 rule groups)
```

### Full verification

`pnpm verify` exited 0. Current output included:

```text
website test: Test Files 26 passed (26)
website test: Tests 235 passed (235)
engine test: Test Files 36 passed | 1 skipped (37)
engine test: Tests 490 passed | 1 skipped (491)
website build: ✓ Compiled successfully
engine build: ✓ Compiled successfully
website build: Done
engine build: Done
```

### Browser verification

Desktop `1280×900`:

```json
{"viewport":[1280,900],"scrollWidth":1280,"railWidth":340,"term":true,"cta":true}
```

The same browser measurement reported the applied dual shadow:

```text
rgba(0,0,0,0.6) 0px 0px 60px 0px, rgba(255,255,255,0.05) 0px 1px 0px 0px inset
```

Mobile `390×844`:

```json
{"viewport":[390,844],"scrollWidth":390,"railWidth":294,"mobileBar":true}
```

`GET STARTED` opened the entry gate with:

```text
heading "Create your account"
button "CREATE ACCOUNT & CONTINUE"
textbox "FIRST NAME"
textbox "LAST NAME"
```

### Screenshots

```text
evidence/11-0-desktop.png        PNG 1280x900
evidence/11-0-mobile.png         PNG 390x844
evidence/11-0-entry-signup.png   PNG 1280x900
```

### 21st review

`21st review` on the Slice 0 paths reported:

- `src/components/purchase/PurchaseModalTrigger.tsx:319` pre-existing
  `focus-outline-none` detector error; the purchase shell is out of bounds until
  Slice 1.
- Fixed-width warnings in the same pre-existing shell and a source-test string.
- No new token-colour, layout or component issue was introduced in Slice 0.

### Limitation

The live listing projection contains no pre-purchase PDS/SA document URLs.
No link or backend field was fabricated. The existing legal-disclosure copy remains,
and document access stays inside the verified purchase flow and MyStable.

## 11-1 — Pinned sheet and Step 1 terms

Status: EVIDENCE READY — awaiting Owner visual review.

- Implementation commit: `08ee746` (`feat(website): rebuild the purchase sheet and Step 1 terms`).
- Branch: `sprint-11/slice-1-sheet`, cut from `86be6fd` in the worktree
  `/home/evo/evolution/engine_v2-worktrees/sprint11-slice1`.
- Record commit: this record commit.
- Scope: the shared sheet anatomy, Step 1's composition, one back control, and
  the removal of the page-scale heading, the duplicate Back row and the
  persistent horse/pricing card. `website/DESIGN.md` carries the new contract
  ("Sheet contract — what every step inherits").
- No API, engine, schema, legal-template, pricing or money-path change. Every
  figure on the sheet still comes from the engine quote.

### Targeted tests

Command:

`pnpm --filter website test -- tests/purchase-modal.test.ts tests/purchase-journey-visual.test.ts`

Current output:

```text
Test Files  26 passed (26)
Tests       240 passed (240)
```

The suite is green at 240 tests (235 before this slice; five new assertions
cover the sheet anatomy, the single back control, the Step 1 card grid and the
footer fine print).

### Design and purchase fences

`pnpm run test:design`

```text
design enforcement: clean (158 files scanned, theme file exempt)
```

`pnpm run test:purchase-fences`

```text
purchase fences: clean (7 rule groups)
```

### Full verification

`pnpm verify` exited 0. Current output included:

```text
website test: Test Files 26 passed (26)
website test: Tests 240 passed (240)
engine test: Test Files 36 passed | 1 skipped (37)
engine test: Tests 490 passed | 1 skipped (491)
website build: ✓ Compiled successfully
engine build: ✓ Compiled successfully
```

### Browser verification

Local worktree stack: website dev server on `:3100`, local engine on `:3001`,
local Supabase. A throwaway local account (`slice11.visual@example.co.nz`) was
created through the real entry gate; no production system was touched.

Desktop `1280×900` (desktop modal over the horse page, `?buy=1`):

```json
{"dialog":{"x":384,"y":24,"width":512,"height":852},
 "footer":{"top":781.75,"bottom":875},
 "pane":{"scrollHeight":643,"clientHeight":624}}
```

The sheet is 512px wide, starts 24px from the top and ends 24px from the
bottom; the footer is pinned to the sheet's bottom edge and the body pane is
the only scrolling region.

Live quote behaviour through the new stepper (`+` from 0.1% to 0.2%):

```text
PRICE $13 NZD · Per month, for a 0.2% stake
INITIAL PAYMENT $65 NZD
MONTHLY THEREAFTER $13 NZD
url: /marketplace/mulan-the-brave?buy=1&view=terms&stake=0.2
```

Close (`✕`) returns to the horse page and drops `buy=1`.

Mobile `390×844` (`/marketplace/mulan-the-brave/invest`):

The sheet starts below the 112px fixed nav, fills the viewport, and keeps the
header and footer pinned while the pane scrolls.

### Screenshots

```text
evidence/11-1-desktop.png        PNG 1280x900
evidence/11-1-mobile.png         PNG 390x844
```

### Decisions recorded

- The reference sheet is a style guide with stale data. Its layout, wording and
  density were adopted; its figures were not. The live listing's campaign term
  is **Jun 2027** and its initial payment is **$33** — the reference sheet's
  Jun 2028 and $35 are mock values.
- The reference sheet's "Returns are distributed quarterly" and "22 months with
  option to extend" claims have no live source and were not copied. The
  governance card keeps the engine's refund sentence and the NZTR syndicator
  line.
- The step eyebrow now reads `INVESTMENT TERMS` (was `INVEST`) and the
  progress track tells a completed segment (`status-active`) from the active
  one (`gold`) by colour.
- `website/tests/listings.test.ts` fences status keys out of every component
  except the theme and `src/lib/status.ts`. DESIGN.md's locked purchase-sheet
  contract (`245a65e`, newer than the fence) prescribes `bg-status-active` for a
  completed progress segment and `text-status-active` for a positive investor
  return. The fence now strips exactly those two class names for exactly those
  two files; every other status key stays closed to them.

### Limitations

- The sheet is implemented on branch `sprint-11/slice-1-sheet` in a worktree, not
  on `main`: another agent session was editing `PurchaseJourney.tsx` and
  `PurchaseModalTrigger.tsx` in the shared checkout at the same time. The
  branch is cut from `86be6fd` and needs a merge or cherry-pick.
- Step 4 still owns its own `Pay` CTA inside `Step4Checkout` and the Step 4
  footer carries no action; Step 5's footer carries only the settlement status
  and the support exit, because the ownership exits live in its body. Both move
  in their own slices.
- `heroUrl` is still on the journey's prop contract but no surface reads it
  now that the persistent summary card is gone.
- Local capture needed three gitignored local-only env values in the worktree
  (`WEBSITE_BUY_ENABLED=true`, a local engine internal token, and dummy
  Cloudflare Access values). The shared checkout's env files were not changed.


## Purchase latency remediation — post-Slice 0

Status: ACCEPTED — Owner production walk confirmed the speed improvement (2026-12-08).

- Owner authorization: 2026-12-08.
- Implementation commits: `a46631d` (`perf(purchase): prewarm quote and co-locate functions`)
  and `b5d7911` (`fix(vercel): place region config at project root`).
- Separate from Slice 0, whose audit remains bound to `86be6fd`.

### Baseline

- Local preview React stage switch: `5.4 ms`.
- Local quote proxy cold: `2.08 s`; warm: `64 ms`.
- Production quote cold: `10.97 s`; follow-up calls: `0.82 s`, `1.49 s`.
- Production `x-vercel-id`: `syd1::iad1`.
- Fly config before change: `primary_region = "syd"`, `min_machines_running = 0`.

### Implemented

- Root `vercel.json`: Vercel functions in `["syd1"]`, beside the Fly engine.
- `fly.toml`: `min_machines_running = 1`.
- CTA prewarm: one quote request starts when the purchase trigger mounts, then
  deduplicates through hover, focus and pointer-down.
- `PurchaseJourney` consumes the single-use prewarmed quote for the initial
  request; a prewarm failure falls back to the ordinary quote request.

### Verification

Targeted tests:

```text
Test Files  27 passed (27)
Tests       238 passed (238)
```

Browser prewarm walk:

```text
POST http://localhost:3000/api/purchase/quote (Fetch) 200
resource duration: 1451 ms
hover/focus after prewarm: No requests captured
```

Full gate: `pnpm verify` exited 0.

```text
website tests: 238 passed
engine tests: 490 passed, 1 skipped
website build: Done
engine build: Done
```

### Deployment verification

Vercel production deployment:

```text
id: dpl_F9op8MzmxBsyy2narqJEGsSiWQ3v
status: Ready
aliases: www.evolutionstables.nz, evolution-3-0.vercel.app
functions: syd1
```

Fly deployment:

```text
app: engine-curious-dew-5954
image: deployment-01M99T6D2DA7250KG31QAJ3F28
machine: 8d9269be215098, version 32, region syd, started, health check passing
primary_region: syd
min_machines_running: 1
```

Post-deploy quote calls against `www.evolutionstables.nz`:

```text
quote_1 http=200 total=2.038124s
quote_2 http=200 total=0.758797s
quote_3 http=200 total=0.541156s
x-vercel-id: syd1::syd1
```

Deployed horse-page prewarm:

```text
POST https://www.evolutionstables.nz/api/purchase/quote (Fetch) 200
resource duration: 1135 ms
```

This is a lab observation after deployment. Real-user field improvement remains
pending normal traffic.

Owner acceptance: the production workflow was walked on 2026-12-08 and the
measured speed improvement was accepted. Field telemetry remains future context,
not an unfinished gate for this remediation.


## Identity-first side quest — Step 2 KYC, Step 3 documents

Status: IMPLEMENTED AND VERIFIED LOCALLY — not deployed.

- Implementation commit: `e759296`
  (`refactor(purchase): verify identity before legal documents`).
- Owner decision: KYC runs before documents; `accounts.full_name` remains the
  signup/system name; `accounts.kyc_verified_name` is the legal contract name.
- Removed the editable purchase `NameConfirmation` component/action.
- Identity API no longer requires PDS/SA acceptance or a signature.
- Documents compile from `kyc_verified_name`; the signature binds to that name.
- Stripe Identity retrieval expands `verified_outputs` and stores the verified
  first/last name when the webhook payload omits it.
- File/order mapping is now `Step2Kyc.tsx` → `Step3Documents.tsx`.

Verification:

```text
pnpm verify: PASS
website: 27 files, 237 tests passed
engine: 36 files passed, 1 skipped; 492 tests passed, 1 skipped
design enforcement: clean
purchase fences: clean
```

Browser preview:

```text
Step 2 · Identity check → START IDENTITY VERIFICATION
Step 2 · KYC verified → CONTINUE TO LEGAL DOCUMENTS
Step 3 · Verify and sign → document stage
Verified legal name shown: AROHA WILLIAMS
```

The side quest is not deployed. It currently lives on `main` while Slice 1 is on
the isolated `sprint-11/slice-1-sheet` branch; the integration overlap must be
resolved before Slice 2 execution.


## Integrated Slice 1 + identity-first flow

Status: EVIDENCE READY — Owner review pending.

- Integration worktree:
  `/home/evo/evolution/engine_v2-worktrees/sprint11-integration`.
- Branch: `sprint-11/integration`.
- Merge commit: `bcebcbb`
  (`merge: integrate identity-first flow with purchase sheet`).
- Ancestors: `main` at `e759296`; Slice 1 at `08ee746`.

Resolution:

- Slice 1 pinned header, scrolling pane, footer and Step 1 composition retained.
- Identity-first order retained:
  - 1 Investment terms
  - 2 Identity check
  - 3 Verify and sign
  - 4 Payment
  - 5 Ownership active
- `Step2Kyc` and `Step3Documents` retained.
- KYC-verified legal name remains the document/signature authority.
- No editable purchase name-confirmation surface remains.

Verification:

```text
pnpm verify: PASS
website: 27 files, 242 tests passed
engine: 36 files passed, 1 skipped; 492 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design enforcement: clean
purchase fences: clean
builds: PASS
```

Integrated browser preview:

```text
Pinned sheet header/footer: present
Step 1 preview: INVESTMENT TERMS & CONDITIONS
Step 2 verified KYC: LEGAL NAME FROM IDENTITY · AROHA WILLIAMS
Step 3: Verify and sign
390×844 scrollWidth: 390 (no horizontal overflow)
```

Captures:

- `evidence/11-integration-step1-desktop.png`
- `evidence/11-integration-step1-mobile.png`

Not deployed. Awaiting Owner acceptance of the integrated preview.


## Independent review remediation

- Follow-up commit: `bc5a0f6`
  (`fix(purchase): recover verified accounts missing legal names`).
- Official Stripe OpenAPI verification: document options support
  `allowed_types`, `require_id_number`, `require_live_capture`, and
  `require_matching_selfie`; there is no `options[document][name]` field. The
  review's first blocker would send an unsupported parameter.
- Verified accounts with `kyc_verified_name = NULL` can now start a new Identity
  session instead of dead-ending in a verified state.
- The KYC footer exposes `Re-run identity verification` when verified identity has
  no legal name.
- Purchase entry now returns to Terms after sign-in.
- Active purchase entry no longer routes through `/login/confirm-name`.

Combined gate after remediation:

```text
pnpm verify: PASS
website: 27 files, 243 tests passed
engine: 36 files passed, 1 skipped; 492 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design enforcement: clean
purchase fences: clean
builds: PASS
```

Remaining gate: one real Stripe Identity document walk must prove the provider
returns first/last names in the production-like environment. The integrated branch
is not merged or deployed.

## Slice 2A — KYC outcome completion

- Branch: `sprint-11/2a-kyc-outcomes`
- Baseline: `main` / `93bba26`
- Implementation commit: `b62b6c0` (`feat(purchase): complete KYC outcomes and founder alerts`)
- Migration: `00043_kyc_outcomes.sql`, applied locally; schema gate now expects
  `00043`.

Implemented:

- Retained Stripe VerificationSession id on the account and reused its refreshed
  hosted URL for pending/recoverable state instead of creating an unnecessary
  second session.
- Stored the latest Stripe `last_error.code` and `last_error.reason`.
- Mapped provider outcomes explicitly:
  - `processing` → pending;
  - `requires_input` → blocked failure with one founder lead alert and one buyer
    failure email;
  - `canceled` → unverified/restartable with no fraud/failure email;
  - `verified` → legal name stored for document compilation.
- Added the `founder_kyc_failed` email kind with account name/email/id, horse,
  stake, VerificationSession id, error code/reason, Stripe review link and
  notification time. The email contains no document, image or selfie data.
- Returning KYC-verified users now see their stored legal name, an explicit
  account-person checkbox and `Continue as <legal name>`; the CTA is disabled
  until checked.
- Failure UI now says Evolution Stables has been notified only when
  `kyc_failure_notified_at` is recorded, and ends at **Return to Marketplace**.
- Documents and Checkout remain blocked unless status is `verified` with a legal
  name.

Verification:

```text
pnpm verify: PASS
website: 28 files, 248 tests passed
engine: 36 files passed, 1 skipped; 492 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design enforcement: clean
purchase fences: clean
email fences: clean (exact five approved kinds)
builds: PASS
just verify-db: PASS (schema 00043)
git freshness/evidence gate: PASS
```

Browser evidence from implementation commit `b62b6c0`:

```text
Desktop 1280×900 and mobile 390×844 captures recorded for:
unverified, pending, verified, failed, cancelled-reset.
Mobile scrollWidth: 390 for every KYC state.
Verified-state checkbox: checked=false -> CTA disabled.
Verified-state checkbox: checked=true  -> CTA enabled.
Failure state: "Evolution Stables has been notified" + Return to Marketplace.
```

Captures:

- `evidence/11-2a-desktop-unverified.png`
- `evidence/11-2a-desktop-pending.png`
- `evidence/11-2a-desktop-verified.png`
- `evidence/11-2a-desktop-failed.png`
- `evidence/11-2a-desktop-cancelled.png`
- `evidence/11-2a-mobile-unverified.png`
- `evidence/11-2a-mobile-pending.png`
- `evidence/11-2a-mobile-verified.png`
- `evidence/11-2a-mobile-failed.png`
- `evidence/11-2a-mobile-cancelled.png`

External/provider gate:

- One Owner live Stripe Identity document walk remains the manual acceptance
  step. No live card charge is part of Slice 2A.
- The temporary `0.01% / 0.01%` settings remain in place until the post-testing
  rollback.

### Slice 2A independent audit

- Record commit: `d748756`
- Round: 2
- Result: implementation and mechanical gates PASS.
- Slice completion remains open: review deployment/migration `00043` and the Owner
  live Stripe Identity document walk are not yet evidenced.
- The Owner accepted the recorded boundary amendment for minimal
  `kyc_failure_notified_at` plumbing, the five-email fence/documentation, and the
  schema-00043 gate updates.

### Slice 2A review deployment

- Production Supabase pilot `sjzhbssggonojtodcuzb`: migration `00043` applied.
- Engine: Fly `engine-curious-dew-5954` release `v34`, healthy in `syd`.
- Website: Vercel deployment `dpl_DEwgwLHjrHVTqjxBkfZpfP2Dw1xs`, aliased to
  `https://evolution-3-0-money-preview.vercel.app`.
- Public Vercel project `www.evolutionstables.nz` was not redeployed by this
  review deployment.
- Preview checks: `/`, `/marketplace/mulan-the-brave` and the preview invest route
  return `200`; `/api/purchase/quote` accepts `0.01%` and returns `$4` initial /
  `$1` monthly.
- Account `baddeley0@gmail.com` remains `pending`, with no verified legal name or
  retained session id. No app KYC reset or Stripe redaction was performed.

### Slice 2A production promotion

- Code `main` fast-forwarded to `b62b6c0` and pushed.
- Public website: Vercel deployment `dpl_Ay9vPErE1bU19Cy991uxyFjuYEcw`, aliased to
  `https://www.evolutionstables.nz`; deployment `READY`.
- Engine: Fly `engine-curious-dew-5954` release `v34`, healthy in `syd`.
- Production Supabase pilot: schema `00043`.
- Production checks: Mulan page `200`; `/api/purchase/quote` accepts `0.01%` and
  returns `$4` initial / `$1` monthly; deployed pending-state copy is the Slice
  2A version.
- Account `baddeley0@gmail.com` remains `pending`, with no verified legal name or
  retained session id. No app KYC reset or Stripe redaction was performed.

### Slice 2A live provider walk

- Date: 2026-12-09
- Account: `baddeley0@gmail.com`
- Result: Stripe Identity document and biometric selfie completed successfully.
- Production account state after the walk: `kyc_status='verified'`; Stripe legal
  name captured; retained VerificationSession id stored.
- The live Step 2 rendered the verified state, legal-name confirmation checkbox and
  enabled `Continue as ALEXANDER RICHARD BADDELEY` CTA after confirmation.
- No card charge was performed.
- Follow-up decision requested from the Owner: whether to omit the middle name
  from the PDS/SA and signature name while retaining Stripe's full verified legal
  name as the audit source.

### Slice 2A first-and-last name policy correction

- Implementation commit: `5383028`
- Owner ruling: use first name plus the complete surname for the UI, PDS/SA and
  signature; retain Stripe's complete verified name for audit.
- Migration: `00044_kyc_identity_name.sql`; local and production schema are
  `00044`.
- Production account after correction:
  - `kyc_identity_name = ALEXANDER RICHARD BADDELEY`
  - `kyc_verified_name = ALEXANDER BADDELEY`
- Fly engine: `v35`, healthy in `syd`.
- Website code did not change for this correction; it continues to render the
  contract name from `kyc_verified_name`.
- Verification:

```text
pnpm verify: PASS
website: 28 files, 248 tests passed
engine: 36 files passed, 1 skipped; 493 tests passed, 1 skipped
just verify-db: PASS (schema 00044)
typecheck/lint/design/purchase/email fences/builds: PASS
```

- Focused independent re-audit and Owner ruling:
  - Mechanical gates at `5383028`: `pnpm verify` PASS (website 248; engine 493
    passed / 1 skipped), `scripts/verify-db.sh` PASS at schema `00044`, freshness
    PASS, and the changed-file boundary matched the recorded 11-file amendment.
  - Production read-only query: schema `00044`; verified account
    `25f49662-c92c-43de-b775-6fb4515e134f` carried contract name
    `ALEXANDER BADDELEY`, audit name `ALEXANDER RICHARD BADDELEY`, and signup
    name `Alex Baddeley`.
  - Independent audit verdict: implementation WARN; slice completion NOT COMPLETE.
    F1–F3 are recorded in `REVIEW.md` § Round 3. The second model's unsafe proposed
    production mutation was rejected and not applied.
  - Owner ruling, 2026-12-09: WARN accepted for screen-only Slice 3 only. F1–F3
    remain required work and Slice 2A is not complete.

## 11-3 — Investor Pack documents

Status: ACCEPTED — Owner visual review passed on 2026-12-09.

- Implementation commit: `e3b34ac` (`fix(purchase): raise legal read-bar contrast`),
  building on `401d8d0` (`feat(purchase): make the investor pack readable`).
- Branch: `sprint-11/3-documents`, based on code `main` `939188b`.
- Scope: screen-only safe Markdown renderer, compact PDS/SA disclosures,
  keyboard-scrollable read-to-end gate, declarations inside the SA and name-bound
  acceptance. No engine, schema, API, legal-template, pricing or money-path change.

### Targeted tests

`pnpm --filter website test -- tests/purchase-step3-documents.test.tsx tests/kyc-mismatch.test.ts tests/purchase-journey-visual.test.ts`

```text
Test Files  29 passed (29)
Tests       256 passed (256)
```

### Full verification

`pnpm verify` exited 0 at `401d8d0`:

```text
website: 29 files, 256 tests passed
engine: 36 files passed, 1 skipped; 493 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design/read/search/legal/purchase/email fences: PASS
website build: PASS
engine build: PASS
```

### Browser and accessibility walk

Existing verified local fixture; no identity state was fabricated and no production
system was touched.

```text
Collapsed PDS controls in tab order: 0
Collapsed SA controls in tab order: 0
PDS scrollport: scrollHeight 10650, clientHeight 350, scrollTop 0
PDS acceptance before scroll: disabled=true
Keyboard End after focusing .legal-doc: scrollTop 10157 / max 10157
PDS acceptance after keyboard scroll: disabled=false
Accept PDS -> PDS expanded=false, SA expanded=true
SA checkboxes: 5 (4 declarations + SA acceptance)
SA document region: tabIndex=0
Desktop 1280: scrollWidth=1280
Mobile 390: scrollWidth=390
axe WCAG A/AA: 0 violations, 1 incomplete (manual color review on the legal title)
```

`21st review` reported one pre-existing fixed-width warning for the locked 512px
purchase sheet; no new issue was introduced in the changed Slice 3 paths.

### Accessibility correction — resolved at `e3b34ac`

The original run at `401d8d0` incorrectly recorded zero violations. A fresh axe
run with the PDS open found one serious contrast failure in the new read bar:

```text
foreground #7c7c7c on background #f5f5f5 = 3.829:1 at 10px
```

Corrective commit `e3b34ac` changes the second read-bar label from
`text-muted-foreground` to `text-legal-ink` and adds a regression assertion for
the legal-surface bar. The same signed-in browser path was re-run with the PDS
open at `e3b34ac`:

```text
axe WCAG A/AA: 0 violations, 1 incomplete
Incomplete: manual color review on the Product Disclosure Statement title
```

The incomplete item is not a violation and uses `text-legal-ink` on the white
legal surface. All panel-open screenshots were retaken from `e3b34ac`.


### Screenshots

```text
evidence/11-3-desktop-landing.png         PNG 1280x900
evidence/11-3-desktop-pds.png             PNG 1280x900
evidence/11-3-desktop-sa.png              PNG 1280x900
evidence/11-3-desktop-declarations.png    PNG 1280x900
evidence/11-3-mobile-landing.png          PNG 390x844
evidence/11-3-mobile-pds.png              PNG 390x844
evidence/11-3-mobile-sa.png               PNG 390x844
evidence/11-3-mobile-declarations.png     PNG 390x844
```

### Limitation

This is screen-only. The delivered ReportLab PDF remains a separate renderer;
reader/PDF equivalence stays in the deferred execution-record work described in
`PLAN.md` § Deferred beyond Sprint 11.

### Slice 3 production promotion

- Code `main` fast-forwarded to `e3b34ac` and pushed.
- Vercel production `dpl_9Ba8EAUtKFFF8BieiZgSzPQCS5sZ` is READY.
- Aliases include `https://www.evolutionstables.nz`.
- Horse route public check: HTTP 200.
- Owner acceptance: Slice 3 accepted on 2026-12-09 after live production review.

## 11-4 — Checkout gate and Stripe trust

Status: EVIDENCE READY — Owner visual review pending.

- Implementation commit: `6987be3` (`feat(purchase): align checkout trust and payment recovery`).
- Branch: `sprint-11/4-checkout-trust`, based on code `main` `e3b34ac`.
- Scope: Step 4 composition, official Stripe provider attribution, footer-owned Pay/Try again, amber non-completed-payment recovery and support/marketplace exits. No checkout API, Stripe configuration, payment logic, email or database change.
- Declined state boundary: `declined-fixture` is visual fixture coverage only. Card declines remain inside Stripe Checkout; V2 has no live decline return.

### Targeted tests

`pnpm --filter website test -- tests/purchase-step4-checkout.test.tsx tests/purchase-journey-visual.test.ts tests/listings.test.ts`

```text
Test Files  30 passed (30)
Tests       263 passed (263)
```

### Full verification

`pnpm verify` exited 0 at `6987be3`:

```text
website: 30 files, 263 tests passed
engine: 36 files passed, 1 skipped; 493 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design/read/purchase/email/search/legal fences: PASS
website build: PASS
engine build: PASS
```

### Stripe wordmark provenance

- Official page: `https://stripe.com/newsroom/information`
- Official kit: `Stripe_logo_kit.zip`, retrieved 2026-12-09.
- Selected variant: `Stripe wordmark - White.svg` for the dark trust card.
- Logo kit SHA-256: `30f4308c21a8f6c3fe603354ce69222fd498afeb80f54fda193fb7291208906f`
- Committed asset SHA-256: `c3b7d6fce2f2beb40d808a094b02b32eaa60ff8fa2f97e8bc7a7785e7a859a2b`
- Full provenance: `evidence/11-4-stripe-wordmark-source.txt`.
- No `--color-stripe-*` token exists in `globals.css`; the wordmark is unmodified.

### Browser and accessibility walk

Existing verified local fixture. Checkout API responses for `opening`, `checkout-error` and `stalled` were browser-mocked; no Stripe session or live charge was created.

```text
Ready footer: Pay $33, enabled
Recovery footer: Try again
Recovery status: Payment wasn’t completed / No payment was taken. /
                 You can try again, or contact Evolution Stables for help.
Stripe wordmark loaded: /brand/providers/stripe-wordmark.svg,
                        complete=true, naturalWidth=360
Desktop 1280: scrollWidth=1280
Mobile 390: scrollWidth=390
axe WCAG A/AA: 0 violations, 1 incomplete
Incomplete: manual contrast review for decorative back/close glyphs
```

`21st review` reports no Step 4 component findings. It retains two responsive
fixed-width warnings for the locked 512px purchase sheet and its existing test
assertion; both are pre-existing sheet constraints, not Step 4 regressions.

### Screenshots

```text
evidence/11-4-desktop-ready.png              PNG 1280x900
evidence/11-4-desktop-opening.png            PNG 1280x900
evidence/11-4-desktop-checkout-error.png     PNG 1280x900
evidence/11-4-desktop-cancelled.png          PNG 1280x900
evidence/11-4-desktop-stalled.png            PNG 1280x900
evidence/11-4-desktop-declined-fixture.png   PNG 1280x900
evidence/11-4-mobile-ready.png               PNG 390x844
evidence/11-4-mobile-opening.png             PNG 390x844
evidence/11-4-mobile-checkout-error.png      PNG 390x844
evidence/11-4-mobile-cancelled.png           PNG 390x844
evidence/11-4-mobile-stalled.png             PNG 390x844
evidence/11-4-mobile-declined-fixture.png    PNG 390x844
```

### Limitation

Automatic founder notification for payment trouble and any live declined return
remain out of this slice. The support action opens an enquiry only and makes no
claim that Evolution has been notified.

### Slice 4 production promotion

- Code `main` fast-forwarded to `6987be3` and pushed.
- Vercel production `dpl_9K5SzEukkmVAdXQJVC9szCNVD7ph` is READY.
- Aliases include `https://www.evolutionstables.nz`.
- Horse route public check: HTTP 200.
- Stripe wordmark public asset: HTTP 200, `image/svg+xml`.

## 11-5 — Confirmation and MyStable exit

Status: ACCEPTED AND LIVE — Owner accepted Slice 5 and PR #5 is deployed.

- Implementation commit: `a66b444` on top of `9e640c7`; DESIGN authority `83a6d26`.
- Branch: `sprint-11/5-confirm-mystable`, based on code `main` `6987be3`.
- Scope: completion tick, ownership record, pinned footer exits, truthful pre-completion states, MyStable primary action and KYC-attention panel. No webhook, schema, query or settlement change.

### Targeted tests

`pnpm --filter website test -- tests/purchase-step5-confirm.test.tsx tests/purchase-journey-visual.test.ts tests/purchase-flow.test.ts tests/listings.test.ts tests/status.test.ts`

```text
Test Files  31 passed (31)
Tests       268 passed (268)
```

### Full verification

`pnpm verify` exited 0 at final implementation `a66b444`:

```text
website: 31 files, 268 tests passed
engine: 36 files passed, 1 skipped; 493 tests passed, 1 skipped
typecheck: PASS
lint: PASS
design/read/purchase/email/search/legal fences: PASS
website build: PASS
engine build: PASS
```

### Browser and accessibility walk

Complete was a preview fixture. Settling used the signed-in status route with a non-existent session id, creating no payment or sale.

```text
Desktop complete footer: 831–900px
Desktop exit pair:        844–888px
Mobile complete footer:   775–844px
Mobile exit pair:         788–832px, fully visible at 390×844
Desktop/mobile scrollWidth: 1280 / 390
Final progress track: all five segments rgb(16, 185, 129)
Complete axe: 0 violations, 1 incomplete (decorative back/close glyphs)
MyStable axe: 0 violations, 0 incomplete
MyStable mobile scrollWidth: 390
MyStable frozen documents: role=region, tabIndex=0
MyStable Investor Pack action: bg-heading text-on-light
```

`21st review` retains one pre-existing locked-sheet fixed-width warning; no new Step 5 component finding.

### Screenshots

```text
evidence/11-5-desktop-complete.png       PNG 1280x900
evidence/11-5-desktop-settling.png       PNG 1280x900
evidence/11-5-desktop-exception.png      PNG 1280x900
evidence/11-5-mobile-complete.png        PNG 390x844
evidence/11-5-mobile-settling.png        PNG 390x844
evidence/11-5-mobile-exception.png       PNG 390x844
evidence/11-5-mystable-desktop.png       PNG 1280x900
evidence/11-5-mystable-mobile.png        PNG 390x844
```

### Limitation

The local account inventory has no failed-KYC fixture. The MyStable identity-attention panel is covered by source tests but is not captured in the browser walk. No account state was fabricated.

### Slice 5 production promotion — 2026-12-10

- Release PR: `https://github.com/Badders80/engine-v2/pull/5`
- Final implementation head: `a22302e` (`fix(purchase): keep cent-level preview controls`)
- Merge commit on `main`: `1562681`
- Release-branch CI: all five checks successful; merge allowed through branch protection.
- Main CI run `48423909514`: PASS in 3m42s, including migrations and the SQL gate.
- Vercel production: `dpl_6fvcQwJFAkV5GQruHrSaBABVFKBM`, READY in `syd1`, aliased to
  `https://www.evolutionstables.nz`.
- Final merged gate at `a22302e`: website 32 files / 274 tests; engine 36 passed,
  1 skipped; 493 tests passed, 1 skipped; typecheck, lint, all fences and both
  builds clean.
- Final independent Kimi audit on the mergeable diff: `VERDICT: PASS` after the
  explicit ownership gate and cent-safe preview controls were added.
- Production Mulan DSL `ff316bf4-dce2-4160-b502-c89b58adf632`:
  `min_stake=0.01`, `step=0.01`, `stake_remaining=4.89`, `listed_stake=5.00`.
- Production quote at `0.01%`: accepted; `$4` initial, `$1` monthly, `maxStake=4.89`.
- Production browser walk, desktop 1280×900 and mobile 390×844:
  - terms, pending identity, `Pay $4`, complete, exception and MyStable returned 200;
  - no page errors and no horizontal overflow (`scrollWidth` equalled 1280/390);
  - complete used only the pinned `Back to horse` / `View MyStable` pair;
  - exception exposed only `Contact support`;
  - all five complete-state progress segments were `rgb(16, 185, 129)`.
- Home and Mulan horse route returned 200; `/login` returned 307 to the canonical
  `/?auth=signin` overlay; Fly engine health returned `{"ok":true}`.


## Auth entry side quest — 2026-12-09

Status: LIVE.

- Code `main`: `a379af0` (`c096693` nameless email signup; `a379af0` global
  account overlay and Google provider mark).
- Vercel production: `dpl_As1taK4m7wSvPToqi5rJ6JRKANe1`, READY, aliased to
  `www.evolutionstables.nz`.
- `pnpm verify` exit 0: website 31 files / 269 tests; engine 36 files passed,
  1 skipped; 493 tests passed, 1 skipped; both builds clean; design/read/search/
  legal/purchase/email fences clean; Impeccable detector `[]`.
- `/login?next=/marketplace/mulan-the-brave?buy=1&mode=signup` returns the
  underlying horse route as `/marketplace/mulan-the-brave?buy=1&auth=signup` and
  opens Create Account over it.
- Live desktop: dialog `520×545`, centre delta `0,0`; no first/last-name inputs;
  Google asset `/brand/providers/google-g.svg` loads.
- Live mobile 390×844: dialog `358×807`, centre delta `0,0`, no horizontal
  overflow, email focused.
- Closing the overlay removes auth-only query state and preserves `buy=1`.
