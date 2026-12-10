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
