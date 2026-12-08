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
