# Sprint 12 — Evidence

## Block 1 — 12A–12C

Status: COMPLETE — full gate green; Block 2 not started.

### Implementation boundaries

- 12A: `7d5d176` — `feat(design): define sprint 12 visual contract`
- 12B: `c88eff2` — `feat(purchase): align shared content width`
- 12C: `bf4da19` — `feat(visual): unify figures labels and mono boundary`

### 12A — authority and guard

Command:

```text
pnpm --filter website test -- tests/design-mono.test.ts
```

Result:

```text
Test Files  33 passed (33)
Tests       283 passed (283)
```

Negative guard proof: a temporary `website/src/__mono_guard_fixture.tsx` containing
`font-mono text-card-heading` made `scripts/assert-design-tokens.sh` exit 1 with
`font-mono on figure-scale type`; the fixture was removed before the gate.

Final design fence:

```text
design enforcement: clean (161 files scanned, theme file exempt)
```

The temporary 12A migration allowlist was removed after the owned 12C surfaces were
clean.

### 12B — shared width

Command:

```text
pnpm --filter website test -- tests/purchase-journey-visual.test.ts
```

Result:

```text
Test Files  33 passed (33)
Tests       283 passed (283)
```

The same full website suite ran because the workspace test command executes the
Vitest suite. Source assertions prove Steps 2, the Step 3 list, Step 4 and Step 5 use
`max-w-[360px]`; the open reader and Step 1 stay full width.

### 12C — typography and mono inventory

Final targeted command:

```text
pnpm --filter website test -- tests/design-mono.test.ts tests/purchase-journey-visual.test.ts tests/purchase-step4-checkout.test.tsx tests/purchase-step5-confirm.test.tsx
```

Result:

```text
Test Files  33 passed (33)
Tests       283 passed (283)
```

Remaining `label-spec` uses are machine/version/session metadata only. Remaining
`font-mono` uses are machine IDs, hashes, session values, version-related source, and
numeric table cells.

Purchase fence:

```text
purchase fences: clean (7 rule groups)
```

### Block 1 full gate

Command:

```text
pnpm verify
```

Result:

```text
website: 33 test files passed; 283 tests passed
engine: 36 test files passed, 1 skipped; 494 tests passed, 1 skipped
website build: Done
engine build: Done
design enforcement: clean
purchase fences: clean
```

### Rendered walk

`evidence/12-block1-walk.json` records 18 desktop/mobile capture audits at
1280×900 and 390×844:

- landing
- marketplace
- horse page
- Step 0 horse rail
- Step 1 terms
- Step 2 identity
- Step 3 list
- Step 4 payment
- Step 5 complete

Result:

```text
axe_serious_critical=0
walk=PASS
```

Every audited page had no horizontal overflow. The local `?preview=1` fixture remains
in its existing “Compiling your Investor Pack” state for Step 3, so the open-document
capture is deferred to 12E, which owns the document flow. Width is covered by source
tests and the closed-list capture.

### Evidence limitations

- The local preview route does not expose the compiled Investor Pack payload at Step 3; this is
  existing preview-fixture behaviour, not a Block 1 defect.
- The rendered screenshots are evidence artifacts; no design opinion is recorded here.
- The local horse-page live quote proxy returned 500 because
  `WEBSITE_ENGINE_ACCESS_CLIENT_ID` is not configured in this shell. Marketing and
  purchase preview captures remained available; no live quote or money-path result
  is claimed from this walk.

## Block 2 — 12D–12F

Status: gate green — independent 12G audit pending.

### Implementation boundaries

- 12D: `c67933c` — `feat(purchase): complete identity gate states`
- 12E: `c07401b` — `feat(purchase): make documents own the pane`
- 12F: `ca70840` — `feat(purchase): align completion centring and exits`

### 12D — identity gate

Focused result:

```text
purchase-step2-kyc.test.tsx: 5 passed
website suite: 34 files passed; 291 tests passed
```

The rendered walk covers required, pending, verified and failed at both viewports.
Required/pending show the official Stripe wordmark; verified/failed do not. Failed
identity is amber with an identity-specific support link. Step 2 measures 360px at
desktop and 358px at mobile.

### 12E — document flow

Focused result:

```text
purchase-step3-documents.test.tsx: 10 passed
purchase-journey-visual.test.ts: 40 passed
website suite: 34 files passed; 291 tests passed
```

Source assertions prove one panel-owned scroller, no `max-h-[55dvh]`, PDS → SA
advance, complete-SA return to list, complete labels, disabled-row guard and the
one-shot `document-review-shimmer` with reduced-motion zeroing.

### 12F — completion and exits

Focused result:

```text
purchase-step4-checkout.test.tsx: 6 passed
purchase-step5-confirm.test.tsx: 4 passed
purchase-journey-visual.test.ts: 40 passed
```

Rendered checks:

```text
Step 4 Return to Marketplace href = /marketplace
Step 5 View MyStable = /mystable
Step 5 Return to Marketplace = /marketplace
Both Step 5 exits visible without scrolling at 390×844
```

### Block 2 full gate

Command:

```text
pnpm verify
```

Result:

```text
website: 34 test files passed; 291 tests passed
engine: 36 test files passed, 1 skipped; 494 tests passed, 1 skipped
website build: Done
engine build: Done
typecheck: Done
lint: Done
all fences: clean
```

### Rendered walk

`evidence/12-block2-walk.json` records 20 desktop/mobile capture audits at
1280×900 and 390×844:

- Step 2 required, pending, verified and failed
- Step 3 list
- Step 4 ready and cancelled
- Step 5 confirming, complete and exception

Result:

```text
axe_serious_critical=0
captures=20
walk=PASS
```

No audited state had horizontal overflow.

### Evidence limitations

- The local preview route still does not expose the compiled Investor Pack payload.
  The Step 3 open/list state machine is covered by component/source tests; the browser
  capture records the existing compiling state. This remains the same preview-fixture
  limitation recorded in Block 1.
- Stripe handoff and verified-without-name states are covered by component tests rather
  than live preview captures because the fixture has no provider URL and carries a
  verified name.

## Round 1 audit remediation

Status: gate green — independent Claude re-audit pending.

### Implementation boundary

- `883308f` — `fix(purchase): close audit typography and preview gaps`

### Dispositions

- **Step 3 mixed mono role — FIXED.** Version metadata remains `label-spec`; the
  instructional copy is now a separate UI-face micro line.
- **Campaign term label — REJECTED as a finding.** D1 explicitly allows one-line
  machine metadata such as `Campaign term · Jun 2027`; `label-spec` remains correct.
- **Auth/invest scope ripple — RECORDED.** `STATE.md` now contains the Owner-approved
  four-file scope amendment for the behaviour-neutral label-role replacements.
- **Step 3 visual evidence — CLOSED.** The preview fixture now supplies a representative
  compiled pack so all required states can be exercised without touching live
  compilation.

### Fixed gate

```text
pnpm verify
website: 34 test files passed; 292 tests passed
engine: 36 test files passed, 1 skipped; 494 tests passed, 1 skipped
website build: Done
engine build: Done
typecheck: Done
lint: Done
all fences: clean
```

### Step 3 document walk

`evidence/12-block2-docwalk.json` records 10 desktop/mobile captures:

- list
- PDS open
- SA declarations
- both rows complete
- PDS reopened

Measured checks at both viewports:

```text
single_scroller=true
pane_locked=true
complete_rows=2
axe_serious_critical=0
```

The prior Block 2 limitation about the missing compiled preview pack is superseded by
this walk.

## Round 2 audit remediation

Status: gate green — independent Claude Round 3 audit pending.

### Implementation boundary

- `fbe31aa` — `fix(purchase): close round 2 audit findings`

### Dispositions

- **Step 5 footer wrap — FIXED.** Mobile uses a stacked pair; desktop uses a wider
  secondary column. `Return to Marketplace` measures one text-line rect at both
  viewports.
- **Completed document copy — FIXED.** Completed rows now say `Accepted`; the stale
  `Read to the end to accept` instruction is absent from the complete state.
- **Step 2 authority contradiction — FIXED.** `DESIGN.md` names the provider block and
  raised state panel as the two bordered surfaces.
- **Preview fixture scope — RECORDED.** `STATE.md` now names
  `website/src/lib/purchasePreview.ts` as preview-only and `listings.test.ts` as the
  exact test-only status-colour ripple.
- **P3 verified intro copy — accepted as-is.** The state-aware heading and verified
  legal-name panel already carry the completed state.

### Full gate

```text
pnpm verify
website: 34 test files passed; 292 tests passed
engine: 36 test files passed, 1 skipped; 494 tests passed, 1 skipped
website build: Done
engine build: Done
typecheck: Done
lint: Done
all fences: clean
```

### Round 2 visual walk

`evidence/12-round2-walk.json` records desktop/mobile recaptures:

```text
Return to Marketplace label line rects = 1 at both viewports
Completed Step 3 rows = 2
Read-to-accept text in complete state = 0
axe serious/critical = 0
```

## Production promotion

- Code branch: `sprint-12/visual-polish`
- Protected PR: #9
- CI: `repo-verify`, `sql-verify`, `verify`, GitGuardian and Vercel checks passed
- Merge commit: `36dcbf1`
- Vercel production: `dpl_ZNF47DaZwcxbs12MXqnLdQEiAyC7`
- Alias: `https://www.evolutionstables.nz`

Live DOM verification:

```text
identity_provider_block=true
duplicate_step2_label=false
identity_available_badge=false
completion_marketplace_return=true
completion_back_to_horse=false
live_sprint12_markers=PASS
```

## Live P0 / rhythm remediation

Status: fixed, deployed and verified on production.

- Implementation commit: `7fb3c17`
- Protected PR: #10
- Merge commit: `9aad718`
- Vercel production: `dpl_BAkHTk34sm2PuuECX5D9EicN5U7m`

Measured live at 390×844 with the preview selector hidden:

```text
pane:      clientHeight 504, scrollHeight 504, overflow hidden
scroller:  clientHeight 424, scrollHeight 920
scrollTop: 0 → 400 after scrolling
```

Live desktop widths:

```text
terms=416
kyc=416
accept=416
pay=416
complete=416
```

Live mobile widths remain 358px. At 1280×1200, Step 2, Step 4 and Step 5 centre
symmetrically when their content fits. Zero serious/critical axe findings in the
height/width walk.
