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
