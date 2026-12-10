# Sprint execution — Sprint 12 — Block 1

Status: COMPLETE — 12A–12C passed the block gate.

## Baseline

- Branch: `main`
- Code baseline: `762b51e`
- Block 1 implementation head: `bf4da19`
- Plan: `PLAN.md`; cast: `CAST.md`
- Executor: Codex; independent auditor: Claude (12G only)

## Completed slices

- 12A: authority, design guard, keyframe exception, width and state contracts.
- 12B: shared 360px content width with full-pane document mode protected.
- 12C: figures/labels moved to UI/sans roles; mono narrowed to machine/table output;
  legacy `BuyFlowModal` kept inactive but made guard-compliant.

## Gates

```text
pnpm verify
website: 33 files / 283 tests passed
engine: 36 files passed, 1 skipped / 494 tests passed, 1 skipped
website build: Done
engine build: Done
design enforcement: clean
purchase fences: clean
```

Rendered walk: 18 desktop/mobile captures, axe serious/critical = 0, horizontal
overflow = none. Details in `EVIDENCE.md` § Block 1.

## Next boundary

Block 2 starts with 12D. Rewrite this file for the current slice before editing.
