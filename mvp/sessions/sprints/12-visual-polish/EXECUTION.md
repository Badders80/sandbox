# Sprint execution — Sprint 12 — Round 1 remediation

Status: GATE GREEN — fixes for the independent-audit round are committed.

## Baseline

- Branch: `main`
- Round 1 audited code: `ca70840`
- Remediation code head: `883308f`
- Executor: Codex; independent auditor: Claude for the next 12G round

## Fixed findings

- Step 3 version metadata and instructional copy now use separate typography roles.
- Preview-only compiled pack data enables the required Step 3 visual states.
- Shared footer fine print uses body ink after axe found a 4.33:1 contrast failure.
- Four-file label-role scope ripple is recorded in `STATE.md`.
- `Campaign term` remains `label-spec`; D1 explicitly permits it as machine metadata.

## Gates

```text
pnpm verify
website: 34 files / 292 tests passed
engine: 36 files passed, 1 skipped / 494 tests passed, 1 skipped
website build: Done
engine build: Done
typecheck: Done
lint: Done
all fences: clean
```

Step 3 document walk: 10 desktop/mobile captures, single scroller and pane lock
measured, two complete rows, zero serious/critical axe findings.

## Next boundary

Claude re-audits code `883308f` independently. No further Codex audit is valid under
the signed cast.
