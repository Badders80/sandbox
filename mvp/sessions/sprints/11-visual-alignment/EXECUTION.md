# Sprint execution — Sprint 11 — Slice 3

Status: EVIDENCE READY

## Baseline

- Code branch: `main` at `939188b` (`docs(design): finish identity-first document references`)
- Implementation branch: `sprint-11/3-documents`
- Worktree: `/home/evo/evolution/engine_v2/website`
- Record plan: `PLAN.md` § Slice 3
- Cast (`CAST.md`): executor = Codex desktop agent; auditor = Owner-selected separately
- Owner ruling: Round 3 WARN accepted for screen-only Slice 3 only; F1–F3 remain separate required work

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `sessions/sprints/11-visual-alignment/CAST.md`
- `sessions/sprints/11-visual-alignment/STATE.md`
- `sessions/sprints/11-visual-alignment/PLAN.md` § Slice 3
- `website/DESIGN.md` § Purchase flow, identity-first Step 2/Step 3 compositions and Rules 28–31

## Slice contract

- Slice: `11-3` — Investor Pack documents
- Contract: `PLAN.md` § Slice 3

## Run binding

- Executor: Codex desktop agent
- Worktree: `/home/evo/evolution/engine_v2/website`
- Baseline: `main` / `939188b`
- Implementation: `main` / `e3b34ac` (merged from `sprint-11/3-documents`)
- Production: `dpl_9Ba8EAUtKFFF8BieiZgSzPQCS5sZ`, Ready and aliased to `www.evolutionstables.nz`
- Environment: local website, engine and Supabase stack; no deploy or production mutation
- Commands to reproduce: see Gates below

## Bounds

- Allowed source:
  - `website/src/components/purchase/legalMarkdown.tsx` (new)
  - `website/src/components/purchase/Step3Documents.tsx`
  - `website/src/components/purchase/PurchaseJourney.tsx` for narrow Step 3 wiring only
- Allowed tests:
  - `website/tests/purchase-step3-documents.test.ts` (new)
  - `website/tests/kyc-mismatch.test.ts`
  - `website/tests/purchase-journey-visual.test.ts`
- Out of bounds: legal generation and compilation, engine, database, migrations, API routes, legal-template text, legal-pack version, account mutation, KYC, payment, settlement, PDF/screen parity, the deferred execution-record work, and all later slices.

## Gates

- Targeted Step 3: `pnpm --filter website test -- tests/purchase-step3-documents.test.ts tests/kyc-mismatch.test.ts tests/purchase-journey-visual.test.ts`
- Design fence: `pnpm run test:design`
- Purchase fence: `pnpm run test:purchase-fences`
- Full gate: `pnpm verify`
- Freshness: `just -f sessions/sprints/justfile check-sprint 11-visual-alignment`
- Browser evidence: 1280×900 and 390×844 captures for landing, PDS open, SA open and declarations; verify keyboard scroll, collapsed-panel tab order and no horizontal overflow.
- `21st review` on the changed Slice 3 paths.

## Evidence

Update `sessions/sprints/11-visual-alignment/EVIDENCE.md` § `11-3` with the implementation commit SHA, targeted/full gate output, browser measurements and screenshots.

## Stop conditions

- Any required gate fails after three focused fixes.
- A required renderer construct is absent from the compiled legal corpus.
- The work would cross into any out-of-bounds surface.
- The shared worktree contains unrelated material changes.

## Completion state

Implemented and mechanically verified at `e3b34ac`. Targeted and full gates pass;
the browser walk records collapsed-panel tab order, keyboard read-to-end,
PDS → SA transition, individual declarations and 390px containment. Owner visual
review is the remaining acceptance gate.
