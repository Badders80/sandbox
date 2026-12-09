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

Status: EVIDENCE READY — Owner visual review pending.

- Implementation commit: `401d8d0` (`feat(purchase): make the investor pack readable`).
- Branch: `sprint-11/3-documents`, based on code `main` `939188b`.
- Scope: screen-only safe Markdown renderer, compact PDS/SA disclosures,
  keyboard-scrollable read-to-end gate, declarations inside the SA and name-bound
  acceptance. No engine, schema, API, legal-template, pricing or money-path change.

### Targeted tests

`pnpm --filter website test -- tests/purchase-step3-documents.test.tsx tests/kyc-mismatch.test.ts tests/purchase-journey-visual.test.ts`

```text
Test Files  29 passed (29)
Tests       255 passed (255)
```

### Full verification

`pnpm verify` exited 0 at `401d8d0`:

```text
website: 29 files, 255 tests passed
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
axe WCAG A/AA: 0 violations, 1 incomplete (decorative back/close glyph contrast)
```

`21st review` reported one pre-existing fixed-width warning for the locked 512px
purchase sheet; no new issue was introduced in the changed Slice 3 paths.

### Correction — the axe line above is wrong

An independent re-run of axe (`axe-core` 4.12.0) against the live local build at
`401d8d0`, with a document panel open, reports **one serious violation**, not
zero:

```text
color-contrast (serious)
  target: .legal-doc .label-spec.text-muted-foreground[aria-hidden="true"]
  html:   <span aria-hidden="true" class="label-spec text-muted-foreground">End reached</span>
  foreground #7c7c7c on background #f5f5f5 — 3.83:1, 10px, requires 4.5:1
```

The element is the second label in the Scroll to read bar introduced by this
slice (`website/src/components/purchase/Step3Documents.tsx:113`). It uses
`text-muted-foreground` — the dark-flow dim type — over `bg-legal-surface-alt`,
which is the white legal surface. The same class on the dark sheet is fine; on
the legal surface it fails. `DESIGN.md` § Legal document surface scopes the legal
tokens to `.legal-doc` and lists no dim type for that surface.

The violation is present whenever a panel is open and absent when both are
collapsed, so it is a new defect in the changed Slice 3 paths, not the
pre-existing back/close glyph contrast the line above attributes. The
`incomplete` items the earlier run recorded — the `←` and `✕` glyphs plus three
legal-document text nodes — are still incomplete, not violations.

Fix: use a legal-surface type token (or `text-legal-ink`) for that label instead
of `text-muted-foreground`. Until it is fixed, the axe line above must read
"1 serious violation", and the bar's dim label must not ship as written.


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
